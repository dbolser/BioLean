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

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_myalgia : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_myalgia"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises myalgia"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_myalgia)
  evidence := [
    { pmid := 40851429, year := 2025, kind := .observational, polarity := .supports, note := "Several studies have demonstrated that impaired skeletal muscle perfusion—resulting from small fiber dysfunction—can lead to muscle pain and fatigue [42, 43]." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_paresthesia : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_paresthesia"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises paresthesia"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_paresthesia)
  evidence := [
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "The neurological manifestations primarily involve small-fiber neuropathy, which presents as pain, paresthesia, impaired thermal perception, and heat intolerance (162)." }
  ]

-- st_lysosomalGb3AndLysoGb3Accumulation_abnormalGlycosphingolipidMetabolism: no sound quote, no statement.

def st_cardiomyocyteGlycosphingolipidStorage_ventricularSeptalHypertrophy : Statement where
  id := "st_cardiomyocyteGlycosphingolipidStorage_ventricularSeptalHypertrophy"
  text := "cardiomyocyte glycosphingolipid storage raises ventricular septal hypertrophy"
  claim := .effect s_cardiomyocyteGlycosphingolipidStorage .pos (.phenotype p_ventricularSeptalHypertrophy)
  evidence := [
    { pmid := 42328111, year := 2026, kind := .observational, polarity := .supports, note := "Gb3 accumulation promotes inflammation and fibrotic cascades in various tissues, including the myocardium, where it contributes to arrhythmias, left ventricular hypertrophy, interventricular septal thickening, myocardial fibrosis, and hypoxia." }
  ]

-- st_myocardialHypertrophicAndFibroticRemodeling_ventricularSeptalHypertrophy: no sound quote, no statement.

-- st_cardiomyocyteAutophagyImpairmentAndOxidativeStress_ventricularSeptalHypertrophy: no sound quote, no statement.

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abnormalAutonomicNervousSystemPhysiology : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abnormalAutonomicNervousSystemPhysiology"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises abnormal autonomic nervous system physiology"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_abnormalAutonomicNervousSystemPhysiology)
  evidence := [
    { pmid := 38613662, year := 2024, kind := .review, polarity := .supports, note := "These complaints have frequently been explained by autonomic failure: as multiple studies have shown, minor fiber damage[34] and accumulation of lipids in the autonomic ganglia in Fabry patients create symptoms and signs compatible with autonomic dysfunction [35]." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_chronicPain : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_chronicPain"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises chronic pain"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_chronicPain)
  evidence := [
    { pmid := 41035025, year := 2025, kind := .observational, polarity := .supports, note := "Small fiber neuropathy (SFN) affects small-diameter sensory and autonomic nerve fibers, leading to chronic pain and autonomic dysfunction." },
    { pmid := 42909906, year := 2026, kind := .observational, polarity := .supports, note := "Small fibre neuropathy (SFN) is typically an acquired disease which can be a cause of chronic pain." }
  ]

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

def st_renalGlycosphingolipidStorageAndPodocyteInjury_lipiduria : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_lipiduria"
  text := "renal glycosphingolipid storage and podocyte injury raises lipiduria"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_lipiduria)
  evidence := [
    { pmid := 32045989, year := 2020, kind := .inVitro, polarity := .supports, note := "There is an increasing body of evidence suggesting that injury to podocytes leads to proteinuria and lipiduria (lipuria) in nephropathy [26,27,28] (Figure 1)." }
  ]

def st_renalInsufficiency_delayedPuberty : Statement where
  id := "st_renalInsufficiency_delayedPuberty"
  text := "renal insufficiency raises delayed puberty"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_delayedPuberty)
  evidence := [
    { pmid := 40258758, year := 2025, kind := .observational, polarity := .supports, note := "CKD can lead to delayed puberty and poor growth, and dialysis often exacerbates these issues." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_myocardialInfarction : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_myocardialInfarction"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises myocardial infarction"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_myocardialInfarction)
  evidence := [
    { pmid := 39125842, year := 2024, kind := .review, polarity := .supports, note := "AFD patients exhibit increased IMT in carotid and coronary arteries without significant atheromatous plaques, leading to myocardial infarctions not caused by occlusive coronary artery disease but rather by microvascular dysfunction and endothelial impairment." }
  ]

def st_fibrosisAndExtracellularMatrixRemodeling_atrioventricularBlock : Statement where
  id := "st_fibrosisAndExtracellularMatrixRemodeling_atrioventricularBlock"
  text := "fibrosis and extracellular matrix remodeling raises atrioventricular block"
  claim := .effect s_fibrosisAndExtracellularMatrixRemodeling .pos (.phenotype p_atrioventricularBlock)
  evidence := [
    { pmid := 37848591, year := 2024, kind := .review, polarity := .supports, note := "AV block is due to fibrosis in the AV node." },
    { pmid := 40248293, year := 2025, kind := .review, polarity := .supports, note := "Atrioventricular block is due to fibrosis in the AV node." }
  ]

-- st_cardiomyocyteGlycosphingolipidStorage_atrioventricularBlock: no sound quote, no statement.

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_diarrhea : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_diarrhea"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises diarrhea"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_diarrhea)
  evidence := [
    { pmid := 38053923, year := 2023, kind := .observational, polarity := .supports, note := "The main characteristic of SFN is the chronicity of the pain and the association with autonomic manifestations leading to decreased, absent or increased sweat, lachrymal and salivary production, and internal-organ smooth muscle involvement resulting in chronic diarrhea or constipation and blood pressure variations [23]." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]." }
  ]

def st_nephroticSyndrome_abnormalCirculatingLipidConcentration : Statement where
  id := "st_nephroticSyndrome_abnormalCirculatingLipidConcentration"
  text := "nephrotic syndrome raises abnormal circulating lipid concentration"
  claim := .effect p_nephroticSyndrome .pos (.phenotype p_abnormalCirculatingLipidConcentration)
  evidence := [
    { pmid := 41735917, year := 2026, kind := .mechanistic, polarity := .supports, note := "Nephrotic syndrome is known to cause dyslipidemia in patients [38], and CsA has been shown to exacerbate this alteration [39]." },
    { pmid := 41824887, year := 2026, kind := .review, polarity := .supports, note := "Nephrotic syndrome leads to dyslipidemia characterized by elevated total cholesterol, low-density lipoprotein, and triglyceride levels." },
    { pmid := 42298988, year := 2026, kind := .review, polarity := .supports, note := "Nephrotic syndrome produces a characteristic dyslipidemia that strongly promotes atherosclerosis [18]." },
    { pmid := 43096738, year := 2026, kind := .observational, polarity := .supports, note := "Nephrotic syndrome is a well-recognized cause of secondary dyslipidemia,5 the severity of which closely correlates with the magnitude of proteinuria." }
  ]

def st_renalInsufficiency_shortStature : Statement where
  id := "st_renalInsufficiency_shortStature"
  text := "renal insufficiency raises short stature"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_shortStature)
  evidence := [
    { pmid := 39697449, year := 2024, kind := .review, polarity := .supports, note := "Key risk factors for delayed final adult height include early age at transplantation, pre-existing short stature due to chronic kidney disease and dialysis, and the use of certain immunosuppressive drugs, particularly steroids." },
    { pmid := 39857834, year := 2024, kind := .review, polarity := .supports, note := "Most patients with chronic kidney disease (CKD) have decreased growth rates with consequent short stature, which is often not normalized by dialysis and results in reduced adult height [156]." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_airwayObstruction : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_airwayObstruction"
  text := "tissue-specific glycosphingolipid storage raises airway obstruction"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype p_airwayObstruction)
  evidence := [
    { pmid := 26557248, year := 2015, kind := .review, polarity := .supports, note := "Studies hypothesise that obstructive lung disease might be due to a constriction of airways caused by accumulation of glycosphingolipids in bronchial cells (24), smooth muscle (5), fibrosis, or hyperplasia of epithelia." },
    { pmid := 33927007, year := 2021, kind := .review, polarity := .supports, note := "Pathophysiological mechanisms of airway obstruction may be related to glycosphingolipid accumulation in the bronchiolar smooth muscle cells leading to small airway disease [98]." },
    { pmid := 37869133, year := 2023, kind := .review, polarity := .supports, note := "Nevertheless, deposits do accumulate in lung lysosomes, causing smooth muscle hyperplasia in the lower end of the bronchi, resulting in obstructive lung disease (41)." },
    { pmid := 42344794, year := 2026, kind := .observational, polarity := .supports, note := "In Fabry disease, the primary mechanism of ventilatory dysfunction is glycosphingolipid deposition within airway smooth muscle cells, autonomic nerves, and alveolar macrophages, leading to fixed or partially fixed airflow obstruction (Magage et al., 2007; Brown et al., 1997)." }
  ]

def st_fibrosisAndExtracellularMatrixRemodeling_bundleBranchBlock : Statement where
  id := "st_fibrosisAndExtracellularMatrixRemodeling_bundleBranchBlock"
  text := "fibrosis and extracellular matrix remodeling raises bundle branch block"
  claim := .effect s_fibrosisAndExtracellularMatrixRemodeling .pos (.phenotype p_bundleBranchBlock)
  evidence := [
    { pmid := 33922740, year := 2021, kind := .review, polarity := .supports, note := "As FD progresses, GB3 accumulation and fibrosis lead to the development of AV and bundle-branch blocks [22,109,110] (Figure 6) and sinus node dysfunction [111], which may require a pacemaker." }
  ]

-- st_cardiomyocyteGlycosphingolipidStorage_bundleBranchBlock: no sound quote, no statement.

def st_renalGlycosphingolipidStorageAndPodocyteInjury_urinaryMulberryCells : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_urinaryMulberryCells"
  text := "renal glycosphingolipid storage and podocyte injury raises urinary mulberry cells"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_urinaryMulberryCells)
  evidence := [
    { pmid := 29984754, year := 2018, kind := .observational, polarity := .supports, note := "GL-3 accumulated in proximal tubular epithelial cells is thought to be the source of the mulberry bodies and cells excreted in the urine." },
    { pmid := 32238663, year := 2020, kind := .observational, polarity := .supports, note := "Mulberry bodies, which are produced by GL-3 and accumulate on epithelial cells of the distal convoluted tubules to form Mulberry cells, are specific to FD (9)." }
  ]

def st_stroke_cognitiveImpairment : Statement where
  id := "st_stroke_cognitiveImpairment"
  text := "stroke raises cognitive impairment"
  claim := .effect p_stroke .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 41440097, year := 2025, kind := .review, polarity := .supports, note := "Stroke remains one of the leading causes of adult disability worldwide, with cognitive impairment representing one of its most devastating and persistent consequences [1,2]." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_cognitiveImpairment : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_cognitiveImpairment"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises cognitive impairment"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 40002499, year := 2025, kind := .observational, polarity := .supports, note := "WMLs secondary to CSVD can also produce cognitive dysfunction: about 30–41% of FD patients present defects in executive functions, information processing speed, and attention on neuropsychological tests [19,20,21,22]." },
    { pmid := 42211051, year := 2026, kind := .review, polarity := .supports, note := "Cerebrovascular lesions in FD are primarily associated with glycosphingolipid accumulation in cerebral vessels, secondary inflammatory responses, and vascular wall thickening and thrombosis resulting from endothelial dysfunction. These vascular injuries can result in transient ischemic attacks, ischemic stroke, and vascular cognitive impairment." }
  ]

def st_ocularGlycosphingolipidDeposition_cornealDystrophy : Statement where
  id := "st_ocularGlycosphingolipidDeposition_cornealDystrophy"
  text := "ocular glycosphingolipid deposition raises corneal dystrophy"
  claim := .effect s_ocularGlycosphingolipidDeposition .pos (.phenotype p_cornealDystrophy)
  evidence := [
    { pmid := 35300178, year := 2022, kind := .review, polarity := .supports, note := "The initial clinical symptoms are followed by gastrointestinal symptoms, particularly diarrhea, vomiting, abdominal pain, exercise intolerance, and ocular abnormalities (cornea verticillata), characteristic corneal dystrophy caused by Gb3 accumulation." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_malabsorption : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_malabsorption"
  text := "tissue-specific glycosphingolipid storage raises malabsorption"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype p_malabsorption)
  evidence := [
    { pmid := 35090382, year := 2022, kind := .review, polarity := .supports, note := "Globotriaosylceramide (Gb3) accumulation in muscle cells, endothelial cells, and nerve cells (submucosal and myenteric plexus)29,32,35–37 leads to enlargement of the villi, vasculopathy, and altered conduction of the enteric nerve signal, resulting in gastric dysfunction, including food malabsorption by the villi and postprandial abdominal pain, early satiety through food, nausea, and diarrhea, potentially leading to an imbalance of the gut microflora.13,26,29,32,36" },
    { pmid := 40218952, year := 2025, kind := .review, polarity := .supports, note := "Additionally, GL3 deposits within the villi may be a contributing factor in the diarrhea, causing inflammation, a reduction in villi activity, and eventual malabsorption [50,52]." },
    { pmid := 43005614, year := 2026, kind := .review, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]. These pathological mechanisms result in alterations such as accelerated intestinal transit, impaired peristalsis with subsequent small intestine bacterial overgrowth, nutrient malabsorption, gastroparesis and ischemic or neuropathic injury, which contribute to the GI manifestations associated with FD [11, 12, 13]." }
  ]

def st_abdominalPain_anorexia : Statement where
  id := "st_abdominalPain_anorexia"
  text := "abdominal pain raises anorexia"
  claim := .effect p_abdominalPain .pos (.phenotype p_anorexia)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Patients may complain of abdominal pain (often after eating), diarrhea, nausea, and vomiting, which are a significant cause of anorexia [50]." },
    { pmid := 33927007, year := 2021, kind := .review, polarity := .supports, note := "Gastrointestinal involvement, related to autonomic nervous system involvement, is common: abdominal pain (particularly after eating), diarrhoea, nausea and vomiting, a cause of anorexia [81]." },
    { pmid := 34609404, year := 2021, kind := .review, polarity := .supports, note := "They consist of nausea, vomiting, diarrhea, abdominal pain (especially after eating). These symptoms may lead to anorexia, and they may be explained by the accumulation of Gb3 in the mesenteric blood vessels [26]." },
    { pmid := 35300178, year := 2022, kind := .review, polarity := .supports, note := "In some studies, GI problems were reported in 33% of males, and 20% of females with the classic phenotype of FD,5 while males with later-onset phenotypes reported GI symptoms much less frequently at baseline as compared with classic patients.39 Children’s frequent complaints are abdominal pain after meals, diarrhea, nausea, vomits, and which can be a significant cause of anorexia." }
  ]

def st_alphaGalactosidaseADeficiency_abnormalGlycosphingolipidMetabolism : Statement where
  id := "st_alphaGalactosidaseADeficiency_abnormalGlycosphingolipidMetabolism"
  text := "alpha-galactosidase a deficiency raises abnormal glycosphingolipid metabolism"
  claim := .effect s_alphaGalactosidaseADeficiency .pos (.phenotype p_abnormalGlycosphingolipidMetabolism)
  evidence := [
    { pmid := 31446751, year := 2019, kind := .observational, polarity := .supports, note := "FD is a rare X-linked recessive hereditary lysosomal storage disorder due to α-galactosidase A enzyme (AGE) deficiency caused by various mutations in the GLA gene resulting in abnormal glycosphingolipid metabolism (3)." },
    { pmid := 34576250, year := 2021, kind := .review, polarity := .supports, note := "AFD is caused by an abnormal glycosphingolipid metabolism due to the lack or absence of lysosomal α-galactosidase A activity." },
    { pmid := 36386210, year := 2022, kind := .review, polarity := .supports, note := "GLA deficiency in patients with Fabry disease results in abnormal glycosphingolipid metabolism and the progressive accumulation of Gb3 (Aerts et al., 2008; Kang et al., 2019)." },
    { pmid := 38940325, year := 2024, kind := .observational, polarity := .supports, note := "Fabry disease (FD) is a rare X-linked lysosomal storage disorder with an estimated prevalence of 1/40,000-1/60,000 in males and 1/339,000 in females.1 It is characterized by abnormal glycosphingolipid metabolism due to the absence or deficiency of the alpha-galactosidase A enzyme (α-Gal)." },
    { pmid := 41935257, year := 2026, kind := .observational, polarity := .supports, note := "Reduced or absent α-Gal A activity disrupts glycosphingolipid metabolism, leading to accumulation of the metabolic substrate globotriaosylceramide (Gb3) and its derivative deacetylated Gb3 (globotriaosylsphingosine, Lyso-Gb3) in multiple organs, resulting in multisystemic pathology." },
    { pmid := 42023058, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease is a rare, X-linked lysosomal storage disorder caused by mutations in the GLA gene, leading to α-galactosidase A deficiency that impairs glycosphingolipid metabolism and causes subsequent accumulation of globotriaosylceramide (Gb3) in various organs, including the heart." },
    { pmid := 42596563, year := 2026, kind := .review, polarity := .supports, note := "The variants cause reduced or complete loss of α-Gal A enzyme activity, leading to impaired cleavage of α-galactose residues from neutral glycosphingolipids. This results in abnormal glycosphingolipid metabolism and progressive accumulation of the enzyme’s substrates-globotriaosylceramide (Gb3) and its deacetylated derivative, globotriaosylsphingosine (Lyso-Gb3)-within the lysosomes of cells throughout multiple organs and tissues." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_mitralRegurgitation : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_mitralRegurgitation"
  text := "tissue-specific glycosphingolipid storage raises mitral regurgitation"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype p_mitralRegurgitation)
  evidence := [
    { pmid := 38645290, year := 2024, kind := .observational, polarity := .supports, note := "Transesophageal echocardiography (TEE) to further determine the etiology of his DMR revealed bileaflet mitral valve (MV) prolapse with marked leaflet thickening consistent with sphingolipid infiltration, resulting in severe MV regurgitation (Videos 1 and 2)." }
  ]

def st_renalMicrovascularEndothelialGlycosphingolipidStorage_renalInsufficiency : Statement where
  id := "st_renalMicrovascularEndothelialGlycosphingolipidStorage_renalInsufficiency"
  text := "renal microvascular endothelial glycosphingolipid storage raises renal insufficiency"
  claim := .effect s_renalMicrovascularEndothelialGlycosphingolipidStorage .pos (.phenotype p_renalInsufficiency)
  evidence := [
    { pmid := 38370571, year := 2024, kind := .review, polarity := .supports, note := "In the kidney, the progressive deposition of Gb3 in podocytes, tubular epithelial cells, mesangial cells, glomerular, and vascular endothelial cells leads to proteinuria and a progressive decline in renal function, ultimately resulting in terminal renal failure [1]." },
    { pmid := 40725422, year := 2025, kind := .mechanistic, polarity := .supports, note := "In human Fabry disease, Gb3 primarily accumulates in glomerular podocytes, endothelial cells, and mesangial cells, leading to proteinuria, progressive glomerulosclerosis, and decline in glomerular filtration rate." },
    { pmid := 42430296, year := 2026, kind := .review, polarity := .supports, note := "The condition is defined by ongoing lysosomal Gb3 deposition within podocytes and across endothelial, epithelial, and tubular cell populations, resulting in proteinuria and declining glomerular filtration rate (GFR) that ultimately progress toward renal failure and end-stage renal disease (ESRD) in at least 50% of patients by the age of 53 [2, 5, 6, 10, 13, 14]." },
    { pmid := 42452673, year := 2026, kind := .review, polarity := .supports, note := "Similarly, Fabry disease, an X-linked lysosomal storage disorder caused by deficient α-galactosidase A activity, results in glycosphingolipid accumulation in podocytes, tubular epithelial cells, endothelial cells, and vascular smooth muscle cells, causing albuminuria, progressive renal dysfunction, and systemic cardiovascular and neurological involvement [13]." }
  ]

def st_mitochondrialDysfunctionAndOxidativeStress_renalInsufficiency : Statement where
  id := "st_mitochondrialDysfunctionAndOxidativeStress_renalInsufficiency"
  text := "mitochondrial dysfunction and oxidative stress raises renal insufficiency"
  claim := .effect s_mitochondrialDysfunctionAndOxidativeStress .pos (.phenotype p_renalInsufficiency)
  evidence := [
    { pmid := 40507673, year := 2025, kind := .review, polarity := .supports, note := "Similarly, in CKD, oxidative stress causes kidney cell injury, exacerbates inflammation, and promotes interstitial fibrosis, driving the decline in renal function and progression to ESKD [90,91]." }
  ]

<<<<<<< HEAD
def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_ischaemicOpticNeuropathy : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_ischaemicOpticNeuropathy"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises ischaemic optic neuropathy"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_ischaemicOpticNeuropathy)
  evidence := [
    { pmid := 31246960, year := 2019, kind := .observational, polarity := .supports, note := "Alteration of vascular insufficiency may lead to the development of optic nerve ischemia. Enlargement of the blind spot, and central defects in visual field testing, is related to optic neuropathy probably second to this phenomenon[36]." },
    { pmid := 37369321, year := 2023, kind := .review, polarity := .supports, note := "With respect to the vasculopathy theory, a set of prothrombotic effects originating from endothelial dysfunction due to direct involvement of vascular tissue, associated with a state of hypercoagulability, platelet activation and stasis, results in ischemic optic neuropathy which can consequently manifest as optic nerve atrophy." }
  ]

def st_ischaemicOpticNeuropathy_opticAtrophy : Statement where
  id := "st_ischaemicOpticNeuropathy_opticAtrophy"
  text := "ischaemic optic neuropathy raises optic atrophy"
  claim := .effect p_ischaemicOpticNeuropathy .pos (.phenotype p_opticAtrophy)
  evidence := [
    { pmid := 23626457, year := 2013, kind := .observational, polarity := .supports, note := "In this study, we performed repeated optical coherence tomography scans in eyes with optic atrophy secondary to NAION and were able to demonstrate long-term stability in RNFL loss following the acute event." },
    { pmid := 38983551, year := 2022, kind := .review, polarity := .supports, note := "In the acute phase, AAION classically presents with severe vision loss (no light perception in up to 19% (48), and a swollen and chalky-white optic disc ( Figure 1 ], progressing to optic atrophy within 6 to 8 weeks ( Figure 2 ] (50)." },
    { pmid := 37238209, year := 2023, kind := .observational, polarity := .supports, note := "Both LHON and NA-AION lead to optic disc atrophy in the chronic stage." },
    { pmid := 37369321, year := 2023, kind := .review, polarity := .supports, note := "With respect to the vasculopathy theory, a set of prothrombotic effects originating from endothelial dysfunction due to direct involvement of vascular tissue, associated with a state of hypercoagulability, platelet activation and stasis, results in ischemic optic neuropathy which can consequently manifest as optic nerve atrophy." },
    { pmid := 37373893, year := 2023, kind := .review, polarity := .supports, note := "Less reported ocular manifestations are chronic uveitis [98], subfoveal choroidal neovascularization [93,99], disc edema, and optic atrophy caused by ischemic optic neuropathy with enlargement of the blind spot at the visual field [81]." },
    { pmid := 38778943, year := 2024, kind := .observational, polarity := .supports, note := "Nonarteritic anterior ischemic optic neuropathy (NAAION), the most common form of ischemic optic neuropathy, is characterized by sudden painless loss of vision and visual field (VF) defects accompanied by optic disk edema, which leads to optic atrophy in several months [[1], [2], [3]]." }
||||||| parent of c720653e (G3.31-a-a: three SemMedDB sign-to-sign links join (Fabry 48 -> 49 of 67, ALD 24 -> 26 of 92))
=======
def st_angiokeratomas_hyperkeratosis : Statement where
  id := "st_angiokeratomas_hyperkeratosis"
  text := "angiokeratoma raises hyperkeratosis"
  claim := .effect p_angiokeratomas .pos (.phenotype p_hyperkeratosis)
  evidence := [
    { pmid := 23723496, year := 2013, kind := .observational, polarity := .supports, note := "Angiokeratoma corporis diffusum (Fabry disease) is a widespread form associated with deficiency of Galactosidase A. The localized form includes solitary angiokeratoma, angiokeratoma circumscriptum neviforme, angiokeratoma of Mibelli and angiokeratoma of Fordyce.[2] Angiokeratomas are a group of telangiectasias with secondary epidermal hyperkeratosis." },
    { pmid := 25165655, year := 2014, kind := .observational, polarity := .supports, note := "The term angiokeratoma (AK) is derived from three Greek words meaning vessels, horn, and tumor.[1] These lesions are not true angiomas but are merely telangiectasias of preexisting vessels.[1] The basic abnormality is dilatation of the papillary capillaries with resultant secondary epidermal changes of hyperkeratosis and acanthosis, as a means of preventing further dilatation and rupture.[1] Angiokeratoma circumscriptum (AC) is one of the types of localized angiokeratoma (LAK) and is a rare vascular malformation characterized by asymptomatic hyperkeratotic vascular skin lesions." },
    { pmid := 25396132, year := 2014, kind := .observational, polarity := .supports, note := "Angiokeratomas are a group of vascular ectasias that involve the papillary dermis and may produce papillomatosis, acanthosis and hyperkeratosis of the epidermis." }
>>>>>>> c720653e (G3.31-a-a: three SemMedDB sign-to-sign links join (Fabry 48 -> 49 of 67, ALD 24 -> 26 of 92))
  ]

end BioLean.Diseases.FabryDisease
