import BioLean
import BioLean.Lib.Diseases.Cystinosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystinosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Cystinosis

-- st_extrarenalTissueCystineAccumulation_maleHypogonadism: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_polyuria : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_polyuria"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises polyuria"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_polyuria)
  evidence := [
    { pmid := 20301574, year := 1993, kind := .review, polarity := .supports, note := "Failure to gain weight is generally noticed after approximately age six months; signs of renal tubular Fanconi syndrome (polyuria, polydipsia, dehydration, and acidosis) appear as early as age six months and progress to end-stage kidney disease within the first 12 years of life if untreated; corneal crystals can be present before age one year and are typically present after age 16 months." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "Infantile nephropathic cystinosis typically presents with renal Fanconi syndrome, manifesting as failure to thrive, polyuria, and type 2 RTA in early infancy, before progressing to hypophosphatemic rickets, proteinuria, and progressive chronic kidney disease [1]." }
  ]

-- st_progressiveKidneyFailure_polyuria: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_proximalTubulopathy: no sound quote, no statement.

-- st_progressiveKidneyFailure_proximalTubulopathy: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_abnormalCorneaMorphology: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_cornealCrystals: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_blindness: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_hematuria: no sound quote, no statement.

-- st_progressiveKidneyFailure_hematuria: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_diabetesMellitus : Statement where
  id := "st_extrarenalTissueCystineAccumulation_diabetesMellitus"
  text := "extrarenal tissue cystine accumulation raises diabetes mellitus"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_diabetesMellitus)
  evidence := [
    { pmid := 17032466, year := 2006, kind := .review, polarity := .supports, note := "Accumulation of cystine in other body parts leads to hypothyroidism, diabetes mellitus, and renal failure." },
    { pmid := 40369127, year := 2026, kind := .review, polarity := .supports, note := "Diabetes mellitus (DM) is a prominent complication of cystinosis, particularly in post-transplant patients, with an incidence as high as 50% in some cohorts [55, 56]. This results from progressive cystine accumulation in beta cells of the pancreas, impairing insulin secretion." }
  ]

-- st_extrarenalTissueCystineAccumulation_growthAbnormality: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_growthAbnormality: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_failureToThriveInInfancy: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_acidosis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_acidosis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalTubulointerstitialMorphology: no sound quote, no statement.

-- st_progressiveKidneyFailure_abnormalTubulointerstitialMorphology: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_generalizedAminoaciduria: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_abnormalityOfThyroidPhysiology: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_abnormalCirculatingElectrolyteConcentration: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_lowMolecularWeightProteinuria : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_lowMolecularWeightProteinuria"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises low-molecular-weight proteinuria"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_lowMolecularWeightProteinuria)
  evidence := [
    { pmid := 20946626, year := 2010, kind := .review, polarity := .supports, note := "Dent's disease is a renal tubular disorder characterized by manifestations of proximal tubule dysfunction, including low-molecular-weight proteinuria, hypercalciuria, nephrolithiasis, nephrocalcinosis, and progressive renal failure." },
    { pmid := 42964745, year := 2026, kind := .review, polarity := .supports, note := "FS are combined defects characterized by proximal tubular dysfunction causing glycosuria, aminoaciduria, low molecular weight proteinuria, urinary Na loss and phosphaturia." },
    { pmid := 43176226, year := 2026, kind := .review, polarity := .supports, note := "However, when cellular uptake exceeds efflux, intracellular ANP accumulation can impair mitochondrial ATP synthesis and tubular reabsorption, leading to tubular proteinuria, normoglycemic glycosuria, phosphate wasting, and aminoaciduria. Severe cases can progress to Fanconi syndrome [60,61,82]." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_elevatedCirculatingAlkalinePhosphataseConcentration : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_elevatedCirculatingAlkalinePhosphataseConcentration"
  text := "electrolyte wasting, rickets, and growth failure raises elevated circulating alkaline phosphatase concentration"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_elevatedCirculatingAlkalinePhosphataseConcentration)
  evidence := [
    { pmid := 42647288, year := 2026, kind := .observational, polarity := .supports, note := "The extensive skeletal remodeling driven by chronic phosphate wasting triggers a robust osteoblast response, which explains the isolated elevation of serum alkaline phosphatase observed upon her admission." }
  ]

def st_progressiveKidneyFailure_stage5ChronicKidneyDisease : Statement where
  id := "st_progressiveKidneyFailure_stage5ChronicKidneyDisease"
  text := "progressive kidney failure raises stage 5 chronic kidney disease"
  claim := .effect s_progressiveKidneyFailure .pos (.phenotype p_stage5ChronicKidneyDisease)
  evidence := [
    { pmid := 21713524, year := 2012, kind := .review, polarity := .supports, note := "Chronic kidney disease (CKD) refers to a condition related to irreversible kidney damage that can further progress to end-stage renal disease (ESRD)." },
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "The renal phenotype consists of renal Fanconi syndrome, and a consecutively progressive loss of glomerular function leading to end-stage renal failure [4, 21, 22]." },
    { pmid := 43053038, year := 2026, kind := .review, polarity := .supports, note := "The nephropathic form, the most common and severe type, usually presents in infancy with Fanconi syndrome, growth retardation, and progressive kidney dysfunction that can progress to end-stage renal disease." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_stage5ChronicKidneyDisease : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_stage5ChronicKidneyDisease"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises stage 5 chronic kidney disease"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_stage5ChronicKidneyDisease)
  evidence := [
    { pmid := 41876818, year := 2026, kind := .inVitro, polarity := .supports, note := "The current substrate reduction therapy for cystinosis, cysteamine, delays disease progression but does not prevent renal Fanconi syndrome, eventually leading to end-stage renal failure (Cherqui, 2012)." }
  ]

-- st_electrolyteWastingRicketsAndGrowthFailure_episodicMetabolicAcidosis: no sound quote, no statement.

def st_electrolyteWastingRicketsAndGrowthFailure_hypophosphatemicRickets : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_hypophosphatemicRickets"
  text := "electrolyte wasting, rickets, and growth failure raises hypophosphatemic rickets"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_hypophosphatemicRickets)
  evidence := [
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "Phosphaturia, increased urinary losses of vitamin D binding protein and decreased renal vitamin D conversion due to decreased activity of alpha-1 hydroxylase in renal proximal tubules, can lead to vitamin D resistant hypophosphatemic rickets in children (Fig. 3) and osteomalacia in adults [33]." },
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "HR disorders can be divided into disorders of phosphate absorption from the diet in the gut and due to chronic renal phosphate wasting, which in turn can be FGF23-dependent, Parathyroid Hormone (PTH)-dependent, and FGF23/PTH-independent, each with specific genetic and pathophysiological mechanisms (7,11,12)." },
    { pmid := 43000822, year := 2026, kind := .review, polarity := .supports, note := "Hypophosphatemic rickets (HR) results from impaired renal phosphate reabsorption caused either by genetic defects in renal phosphate cotransporters or by increased levels of phosphaturic mediators (phosphatonins)." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_hyperchloremicMetabolicAcidosis : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_hyperchloremicMetabolicAcidosis"
  text := "electrolyte wasting, rickets, and growth failure raises hyperchloremic metabolic acidosis"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_hyperchloremicMetabolicAcidosis)
  evidence := [
    { pmid := 41835731, year := 2026, kind := .observational, polarity := .supports, note := "Proximal renal tubular acidosis (RTA) results from impaired bicarbonate reabsorption in the proximal renal tubule, leading to a normal anion gap metabolic acidosis and electrolyte abnormalities." },
    { pmid := 41918597, year := 2026, kind := .review, polarity := .supports, note := "Renal tubular acidosis (RTA) is generally defined by an inability of the renal tubules to excrete acid ions or absorb bicarbonate in a background of normal renal glomerular function, leading to normal anion gap metabolic acidosis with hyperchloremia." }
  ]

def st_cornealCystineCrystalDeposition_reducedVisualAcuity : Statement where
  id := "st_cornealCystineCrystalDeposition_reducedVisualAcuity"
  text := "corneal cystine crystal deposition raises reduced visual acuity"
  claim := .effect s_cornealCystineCrystalDeposition .pos (.phenotype p_reducedVisualAcuity)
  evidence := [
    { pmid := 40369127, year := 2026, kind := .review, polarity := .refutes, note := "The corneal crystals themselves do not impair vision, nor does the peripheral retinopathy that occurs early in life [66]." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_medullaryNephrocalcinosis : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_medullaryNephrocalcinosis"
  text := "electrolyte wasting, rickets, and growth failure raises medullary nephrocalcinosis"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_medullaryNephrocalcinosis)
  evidence := [
    { pmid := 22903658, year := 2013, kind := .review, polarity := .supports, note := "Hyperphosphaturia and hypercalciuria contribute to medullary nephrocalcinosis (Fig) [21]." },
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "Calciuria and phosphaturia, in combination with phosphate, calcium, vitamin D and alkalinizing agent supplementation can cause medullary nephrocalcinosis and nephrolithiasis in a subset of patients [32]." }
  ]

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_medullaryNephrocalcinosis: no sound quote, no statement.

-- st_progressiveKidneyFailure_medullaryNephrocalcinosis: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_oralMotorHypotonia: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_cystineNephrolithiasis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_cystineNephrolithiasis: no sound quote, no statement.

-- st_progressiveKidneyFailure_cystineNephrolithiasis: no sound quote, no statement.

def st_cornealCystineCrystalDeposition_recurrentCornealErosions : Statement where
  id := "st_cornealCystineCrystalDeposition_recurrentCornealErosions"
  text := "corneal cystine crystal deposition raises recurrent corneal erosions"
  claim := .effect s_cornealCystineCrystalDeposition .pos (.phenotype p_recurrentCornealErosions)
  evidence := [
    { pmid := 3821824, year := 1987, kind := .observational, polarity := .supports, note := "In patients with nephropathic cystinosis, corneal crystals develop by one year of age; they progressively accumulate and eventually cause recurrent corneal erosions and photophobia." },
    { pmid := 34943781, year := 2021, kind := .review, polarity := .supports, note := "The main ocular manifestation is the crystal deposition in the cornea, which begins in infancy, increases with age, and gradually leads to pain, photophobia, blepharospasm, and recurrent corneal erosions [6]." },
    { pmid := 39357989, year := 2025, kind := .observational, polarity := .supports, note := "Crystal accumulation increases with age and gradually leads to photophobia, blepharospasm, superficial punctate keratopathy and recurrent corneal erosions.6,8" },
    { pmid := 41102237, year := 2025, kind := .observational, polarity := .supports, note := "Moreover, corneal crystal accumulation can lead to recurrent corneal erosions, filamentary keratopathy, band-shaped keratopathy, severe peripheral corneal neovascularization, and scarring7,8." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_hypomagnesemia : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_hypomagnesemia"
  text := "electrolyte wasting, rickets, and growth failure raises hypomagnesemia"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_hypomagnesemia)
  evidence := [
    { pmid := 39447551, year := 2024, kind := .observational, polarity := .supports, note := "However, thiazide downregulates the Mg2+-channel expression in the distal tubular cells raising magnesium urinary excretion. These magnesium urinary losses can result in hypomagnesemia [4]." },
    { pmid := 40868117, year := 2025, kind := .review, polarity := .supports, note := "Chemotherapeutic agents, particularly platinum-based compounds like cisplatin, carboplatin, and oxaliplatin, are common causes of inducing renal magnesium wasting, leading to hypomagnesemia [41]." },
    { pmid := 42894630, year := 2026, kind := .observational, polarity := .supports, note := "Pathogenic variants in TRPM6 or TRPM7 cause hypomagnesemia through renal magnesium wasting and defects in intestinal magnesium absorption." }
  ]

-- st_cornealCystineCrystalDeposition_ocularPain: no sound quote, no statement.

end BioLean.Diseases.Cystinosis
