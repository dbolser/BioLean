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

def st_renalGlycosphingolipidStorageAndPodocyteInjury_hematuria : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_hematuria"
  text := "renal glycosphingolipid storage and podocyte injury raises hematuria"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_hematuria)
  evidence := [
    { pmid := 27960019, year := 2016, kind := .review, polarity := .supports, note := "Lipid deposition causes parenchymal structural changes especially of glomeruli resulting in renal function impairment and proteinuria and haematuria appearance." }
  ]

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

end BioLean.Diseases.FabryDisease
