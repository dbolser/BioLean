import BioLean
import BioLean.Lib.Diseases.Cystinosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystinosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Cystinosis

def st_extrarenalTissueCystineAccumulation_maleHypogonadism : Statement where
  id := "st_extrarenalTissueCystineAccumulation_maleHypogonadism"
  text := "extrarenal tissue cystine accumulation raises male hypogonadism"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_maleHypogonadism)
  evidence := [
    { pmid := 22903658, year := 2013, kind := .review, polarity := .supports, note := "Males manifest a high incidence of hypogonadism due to testicular cystine accumulation, fibrosis and subsequent infertility [31]." },
    { pmid := 34944047, year := 2021, kind := .review, polarity := .supports, note := "In parallel, cystine accumulation and macrophage infiltration results in interstitial inflammation in the testis, which is associated with alterations at the blood–testis barrier, and Sertoli and Leydig cell impairment, leading to a progressive primary hypogonadism." }
  ]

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

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_acidosis : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_acidosis"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises acidosis"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_acidosis)
  evidence := [
    { pmid := 31177550, year := 2019, kind := .review, polarity := .supports, note := "Perhaps the most devastating is early‐onset Fanconi syndrome, with its renal losses of phosphate, calcium, and bicarbonate and diminished synthesis of active vitamin D causing hypophosphatemia, acidosis, and sometimes hypocalcemia, leading to rickets and osteomalacia.26, 27 Acidosis due to tubular losses of bicarbonate impairs bone mineralization, and caloric and protein malnutrition due to ingestion of excess fluids lacking calories, along with CKD, may further contribute to poor bone health." },
    { pmid := 31920936, year := 2019, kind := .review, polarity := .supports, note := "One of the initial manifestations of juvenile cystinosis is renal Fanconi syndrome which manifests as dysfunction of the renal proximal tubule leading to polyuria, phosphaturia, glycosuria, proteinuria, acidosis, growth retardation, and rickets (18)." },
    { pmid := 36695235, year := 2023, kind := .observational, polarity := .supports, note := "In the 1930s, deToni, Debre, and Fanconi independently described Fanconi's syndrome in young children with hypophosphatemic rickets and glycosuria.[6] At present, Fanconi's syndrome is a well-defined syndrome described as a global proximal tubule dysfunction, leading to urinary excretion of amino acid, glucose, phosphate, bicarbonate, and uric acid, leading to acidosis, dehydration, and electrolyte derangement.[7]" },
    { pmid := 38256600, year := 2024, kind := .review, polarity := .supports, note := "It manifests with cataracts, glaucoma, hypotonia, intellectual disability, and Fanconi syndrome—necrosis of the proximal tubules resulting in acidosis, glucosuria, aminoaciduria, and loss of citrate, uric acid, and protein." },
    { pmid := 41623299, year := 2026, kind := .observational, polarity := .supports, note := "Fanconi syndrome refers to global dysfunction of the proximal tubule leading to excessive urinary excretion of amino acids, glucose, phosphate, bicarbonate, uric acid, and other solutes handled by this nephron segment. These losses lead to clinical problems of acidosis, electrolytes imbalance, rickets, and growth failure." }
  ]

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalTubulointerstitialMorphology: no sound quote, no statement.

-- st_progressiveKidneyFailure_abnormalTubulointerstitialMorphology: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_generalizedAminoaciduria : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_generalizedAminoaciduria"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises generalized aminoaciduria"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_generalizedAminoaciduria)
  evidence := [
    { pmid := 24386581, year := 2013, kind := .observational, polarity := .supports, note := "Primary de Toni-Debré-Fanconi syndrome is a non-FGF23-mediated hypophosphatemic disorder due to a primary defect in renal proximal tubule cell function resulting in hyperphosphaturia, renal tubular acidosis, glycosuria, and generalized aminoaciduria." },
    { pmid := 32204545, year := 2020, kind := .review, polarity := .supports, note := "This is characterized by a massive dysfunction of the proximal tubule that leads to glucosuria, phosphaturia, generalized aminoaciduria, and type 2 renal tubular acidosis [107]." },
    { pmid := 32647755, year := 2020, kind := .review, polarity := .supports, note := "Fanconi syndrome, in which underlying proximal tubulopathy results in glycosuria, hypokalemia, proximal renal tubular acidosis, hyperuricosuria, and generalized aminoaciduria also can have significant urinary phosphate loss resulting in hypophosphatemic rickets." },
    { pmid := 38069070, year := 2023, kind := .review, polarity := .supports, note := "Gitelman syndrome affects the distal tubule and causes more specialized losses, whereas Fanconi syndrome affects the proximal tubule and causes broader losses (i.e., glucosuria, phosphaturia, generalized aminoaciduria, and bicarbonate wasting)." },
    { pmid := 38178934, year := 2023, kind := .review, polarity := .supports, note := "In addition, Fanconi syndrome, a potential cause of type 2 RTA, may cause symptoms such as hypokalaemia, bicarbonate wasting, polyuria, low-molecular-weight proteinuria, glycosuria, generalized aminoaciduria, and phosphaturia, leading to hypophosphatemia[72,73]." }
  ]

def st_extrarenalTissueCystineAccumulation_abnormalityOfThyroidPhysiology : Statement where
  id := "st_extrarenalTissueCystineAccumulation_abnormalityOfThyroidPhysiology"
  text := "extrarenal tissue cystine accumulation raises abnormality of thyroid physiology"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_abnormalityOfThyroidPhysiology)
  evidence := [
    { pmid := 41595762, year := 2026, kind := .review, polarity := .supports, note := "For instance, cystine buildup in lysosomes of renal tissues gives rise to cystinosis, whereas its accumulation in other tissues can induce complications including portal hypertension, diabetes mellitus, photophobia, and thyroid dysfunction [19]." }
  ]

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
    { pmid := 40943162, year := 2025, kind := .review, polarity := .supports, note := "In the eyes, crystals accumulate in the cornea causing photophobia, loss of visual acuity, and corneal complications." },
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

def st_rickets_rachiticRosary : Statement where
  id := "st_rickets_rachiticRosary"
  text := "rickets raises rachitic rosary"
  claim := .effect p_rickets .pos (.phenotype p_rachiticRosary)
  evidence := [
    { pmid := 21274312, year := 2010, kind := .review, polarity := .supports, note := "Bending, fractures of the long bones resulting from thinning of the cortex due to general osteopenia, and expansions in the costochondral junctions (rachitic rosaries) are other radiological findings in cases of rickets (Figure 3, 4)." },
    { pmid := 30922365, year := 2019, kind := .observational, polarity := .supports, note := "Rickets is usually manifests as skeletal abnormalities, including frontal bossing, craniotabes, widening wrist, bowed legs and rachitic rosary [10]." },
    { pmid := 34199067, year := 2021, kind := .review, polarity := .supports, note := "Severe rickets may also present with “rachitic rosary” due to the expansion of the costo-chondral junctions." },
    { pmid := 34910242, year := 2022, kind := .review, polarity := .supports, note := "(b, c) Two infants with widening of the wrist and rachitic rosary, respectively, due to nutritional rickets." },
    { pmid := 35663328, year := 2022, kind := .observational, polarity := .supports, note := "Frontal bossing, rachitic rosary, wrist widening ( Figure 2 ), scoliosis with a bent spine, and bilateral genu valgum ( Figure 1 ), in addition to muscle hypotonia, were all visible signs of rickets." },
    { pmid := 38706696, year := 2024, kind := .review, polarity := .supports, note := "Other skeletal signs of rickets are rachitic rosary, caused by swelling of the costochondral joints of the ribs, deformity of the soft rib cage, and bone pain (2, 44)." },
    { pmid := 43174934, year := 2026, kind := .review, polarity := .supports, note := "Clinical manifestations of rickets are diverse and age-dependent, including rachitic rosary, craniotabes, delayed fontanel closure, frontal bossing, thoracic deformities, Harrison’s groove, and lower limb deformities, with additional extra-skeletal manifestations documented in older children and adolescents [11,12]." }
  ]

def st_rickets_frontalBossing : Statement where
  id := "st_rickets_frontalBossing"
  text := "rickets raises frontal bossing"
  claim := .effect p_rickets .pos (.phenotype p_frontalBossing)
  evidence := [
    { pmid := 30922365, year := 2019, kind := .observational, polarity := .supports, note := "Rickets is usually manifests as skeletal abnormalities, including frontal bossing, craniotabes, widening wrist, bowed legs and rachitic rosary [10]." },
    { pmid := 33304688, year := 2020, kind := .observational, polarity := .supports, note := "In severe cases, it manifests as rickets, characterized by frontal bossing, widening of wrists, bowing of legs, spontaneous fractures in infants, and can also lead to bony deformities, short stature, muscle weakness, and muscle pain in older children." },
    { pmid := 35663328, year := 2022, kind := .observational, polarity := .supports, note := "Frontal bossing, rachitic rosary, wrist widening ( Figure 2 ), scoliosis with a bent spine, and bilateral genu valgum ( Figure 1 ), in addition to muscle hypotonia, were all visible signs of rickets." },
    { pmid := 38706696, year := 2024, kind := .review, polarity := .supports, note := "In infants, other early signs of rickets are delayed fontanelle closure and frontal bossing (43, 44)." },
    { pmid := 42964745, year := 2026, kind := .review, polarity := .supports, note := "In infants and young children, rickets may present with cranial features such as craniotabes, frontal bossing, parietal flattening, widened cranial sutures, and a persistently large fontanelle." },
    { pmid := 43000822, year := 2026, kind := .review, polarity := .supports, note := "Rickets presents with delayed closure of the fontanelles, frontal bossing, craniotabes, dental abnormalities, enlargement of the wrists and ankles, and genu varum/valgum deformities that become apparent after the onset of walking [1,2]." },
    { pmid := 43174934, year := 2026, kind := .review, polarity := .supports, note := "Clinical manifestations of rickets are diverse and age-dependent, including rachitic rosary, craniotabes, delayed fontanel closure, frontal bossing, thoracic deformities, Harrison’s groove, and lower limb deformities, with additional extra-skeletal manifestations documented in older children and adolescents [11,12]." }
  ]

def st_rickets_genuValgum : Statement where
  id := "st_rickets_genuValgum"
  text := "rickets raises genu valgum"
  claim := .effect p_rickets .pos (.phenotype p_genuValgum)
  evidence := [
    { pmid := 22567455, year := 2012, kind := .observational, polarity := .supports, note := "Although many exist, the most frequent causes of pathologic genu varum and genu valgum are Blount's disease and renal rickets, respectively." },
    { pmid := 31177550, year := 2019, kind := .review, polarity := .supports, note := "In infants and young children, rickets causes bone deformities, including genu valgum (Figure 3) and genu varus, making walking painful enough to delay ambulation." },
    { pmid := 34910242, year := 2022, kind := .review, polarity := .supports, note := "(d) 14-year-old boy with genu valga due to nutritional rickets." },
    { pmid := 35663328, year := 2022, kind := .observational, polarity := .supports, note := "Frontal bossing, rachitic rosary, wrist widening ( Figure 2 ), scoliosis with a bent spine, and bilateral genu valgum ( Figure 1 ), in addition to muscle hypotonia, were all visible signs of rickets." },
    { pmid := 42318059, year := 2026, kind := .observational, polarity := .supports, note := "Rickets that develops during the physiologic valgus phase of childhood, approximately of ages 3 to 7 years, may be more likely to produce genu valgum, whereas disease manifesting in infancy, when physiologic varus predominates, often results in genu varum." }
  ]

def st_rickets_metaphysealWidening : Statement where
  id := "st_rickets_metaphysealWidening"
  text := "rickets raises metaphyseal widening"
  claim := .effect p_rickets .pos (.phenotype p_metaphysealWidening)
  evidence := [
    { pmid := 30288020, year := 2018, kind := .review, polarity := .supports, note := "This form features skeletal abnormalities that appear after 6 months, especially rickets manifesting as bowed legs and bony enlargement near joints due to widened metaphyses (Figure 2C and D)." },
    { pmid := 30357886, year := 2019, kind := .review, polarity := .supports, note := "Childhood‐onset rickets causes bowed legs, short stature, flared wrists and ankles from metaphyseal widening 10." },
    { pmid := 34910242, year := 2022, kind := .review, polarity := .supports, note := "Rickets is a disease of the growing child arising from alterations in calcium and phosphate homeostasis resulting in impaired apoptosis of hypertrophic chondrocytes in the growth plate. Its symptoms depend on the patients' age, duration of disease, and underlying disorder. Common features include thickened wrists and ankles due to widened metaphyses, growth failure, bone pain, muscle weakness, waddling gait, and leg bowing." },
    { pmid := 36786859, year := 2023, kind := .review, polarity := .supports, note := "Infants should be evaluated for clinical signs of rickets, i.e., widening of the forearm at the wrist due to widened metaphyses, thickening of the costochondral junctions, Harrison’s groove, and long bone bowing once they start weight bearing." },
    { pmid := 42964745, year := 2026, kind := .review, polarity := .supports, note := "Early radiographic features of rickets include loss of the sharply defined zone of provisional calcification at the growth plate, producing an indistinct metaphyseal margin[8]. With disease progression, the metaphysis show widening with characteristic fraying, cupping, and splaying, and the growth plate appears widened due to impaired mineralization; epiphyseal ossification may be delayed, with small and osteopenic epiphyses[8]." }
  ]

def st_myopathy_skeletalMuscleAtrophy : Statement where
  id := "st_myopathy_skeletalMuscleAtrophy"
  text := "myopathy raises skeletal muscle atrophy"
  claim := .effect p_myopathy .pos (.phenotype p_skeletalMuscleAtrophy)
  evidence := [
    { pmid := 41798907, year := 2026, kind := .review, polarity := .supports, note := "SIM is a myopathy resulting from sepsis, predominantly impacting limb muscles, respiratory muscles, and the diaphragm, leading to decreased muscle strength, muscle atrophy, and changes in the biological characteristics of muscle [3], 4]." }
  ]

def st_extrarenalTissueCystineAccumulation_cerebralAtrophy : Statement where
  id := "st_extrarenalTissueCystineAccumulation_cerebralAtrophy"
  text := "extrarenal tissue cystine accumulation raises cerebral atrophy"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_cerebralAtrophy)
  evidence := [
    { pmid := 35681534, year := 2022, kind := .review, polarity := .supports, note := "Early, continuous, and effective depletion therapy is able to modify the course of the disease, postponing ESKD and also reducing the incidence and severity of pathologies that are consequences of the systemic deposition of cystine, such as hypothyroidism, diabetes mellitus, neuromuscular dysfunction, and cerebral atrophy, with a general improvement in the both the quality of life and life expectancy [8,16,46,47,48,49]." }
  ]

-- st_extrarenalTissueCystineAccumulation_hypohidrosis: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalCirculatingVitaminDConcentration : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalCirculatingVitaminDConcentration"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises abnormal circulating vitamin d concentration"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_abnormalCirculatingVitaminDConcentration)
  evidence := [
    { pmid := 39414885, year := 2024, kind := .mechanistic, polarity := .refutes, note := "These findings suggest that megalin loss in SARS-CoV-2 infection may impact the local role of vitamin D in kidney immunomodulation, even when blood vitamin D levels remain unchanged." }
  ]

def st_extrarenalTissueCystineAccumulation_pigmentaryRetinopathy : Statement where
  id := "st_extrarenalTissueCystineAccumulation_pigmentaryRetinopathy"
  text := "extrarenal tissue cystine accumulation raises pigmentary retinopathy"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_pigmentaryRetinopathy)
  evidence := [
    { pmid := 31481649, year := 2019, kind := .observational, polarity := .supports, note := "The cystine crystals may also accumulate irreversibly in the retinal layers, leading to pigmentary retinopathy with degeneration of the photoreceptors, which shows a mottled pattern on fundus examination." }
  ]

def st_ctnsLysosomalCystineTransporterDeficiency_hypopigmentationOfTheSkin : Statement where
  id := "st_ctnsLysosomalCystineTransporterDeficiency_hypopigmentationOfTheSkin"
  text := "ctns lysosomal cystine transporter deficiency raises hypopigmentation of the skin"
  claim := .effect s_ctnsLysosomalCystineTransporterDeficiency .pos (.phenotype p_hypopigmentationOfTheSkin)
  evidence := [
    { pmid := 34502306, year := 2021, kind := .mechanistic, polarity := .supports, note := "Interestingly, we observed a hypopigmented spotted pattern of the skin of ctns−/− zebrafish, while wild-type fish presented the typical black striped pattern." }
  ]

def st_extrarenalTissueCystineAccumulation_maleInfertility : Statement where
  id := "st_extrarenalTissueCystineAccumulation_maleInfertility"
  text := "extrarenal tissue cystine accumulation raises male infertility"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_maleInfertility)
  evidence := [
    { pmid := 22903658, year := 2013, kind := .review, polarity := .supports, note := "Males manifest a high incidence of hypogonadism due to testicular cystine accumulation, fibrosis and subsequent infertility [31]." },
    { pmid := 34494673, year := 2021, kind := .mechanistic, polarity := .refutes, note := "While cystinosis mice were fertile despite high testicular cystine levels, which is in line with our previous study by Besouw et al., 28 these also displayed a disrupted BTB and cysteamine could neither sufficiently reduce cystine accumulation, nor could it restore the perturbed BTB." },
    { pmid := 37386678, year := 2022, kind := .observational, polarity := .supports, note := "Deposit of cystine in various organs causes hyperthyroidism, insulin-dependent diabetes, hepatosplenomegaly with portal hypertension, and muscle and brain involvement. The disease rapidly evolves toward kidney failure. The accumulation leads to retinal blindness and posterior ocular synechiae, diabetes mellitus, infertility in males due to primary hypogonadism, encephalopathy with confusion, memory loss, and cerebral atrophy of distal myopathy [5]." }
  ]

-- st_ctnsLysosomalCystineTransporterDeficiency_hypopigmentationOfHair: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_retinalPigmentEpithelialMottling: no sound quote, no statement.

def st_ctnsLysosomalCystineTransporterDeficiency_hepaticCystineAccumulation : Statement where
  id := "st_ctnsLysosomalCystineTransporterDeficiency_hepaticCystineAccumulation"
  text := "ctns lysosomal cystine transporter deficiency raises hepatic cystine accumulation"
  claim := .effect s_ctnsLysosomalCystineTransporterDeficiency .pos (.phenotype p_hepaticCystineAccumulation)
  evidence := [
    { pmid := 32727395, year := 2020, kind := .observational, polarity := .supports, note := "Cystinosis is a rare autosomal recessive lysosomal storage disorder which is characterized by deficient excretion of cystine from lysosome to cytoplasm resulting in cystine crystal accumulation in various organs including kidneys, cornea, bone marrow, thyroid gland, liver, spleen and muscles [1]." },
    { pmid := 35137071, year := 2022, kind := .mechanistic, polarity := .supports, note := "The Ctns−/− rats also showed an accumulation of cystine in the liver, leading to the formation of crystals and elevated markers of liver dysfunction." },
    { pmid := 38525388, year := 2024, kind := .observational, polarity := .supports, note := "The CTNS gene has 12 exons and exons 3-12 encodes cystinosin, a protein that transports the lysosomal-free cystin.[1] Imperfective cystinosin function make the accumulation of intralysosomal cystine crystals in the cells of various organs, especially the kidney, liver, cornea, lymph nodes, thyroid, bone marrow, and spleen.[2]" }
  ]

def st_ctnsLysosomalCystineTransporterDeficiency_boneMarrowCystineAccumulation : Statement where
  id := "st_ctnsLysosomalCystineTransporterDeficiency_boneMarrowCystineAccumulation"
  text := "ctns lysosomal cystine transporter deficiency raises bone marrow cystine accumulation"
  claim := .effect s_ctnsLysosomalCystineTransporterDeficiency .pos (.phenotype p_boneMarrowCystineAccumulation)
  evidence := [
    { pmid := 31878022, year := 2019, kind := .review, polarity := .supports, note := "A defect in this transporter induces cystine accumulation in many tissues, including the kidney, bone marrow, conjunctiva, thyroid, muscle, brain parenchyma, and others." },
    { pmid := 32727395, year := 2020, kind := .observational, polarity := .supports, note := "Cystinosis is a rare autosomal recessive lysosomal storage disorder which is characterized by deficient excretion of cystine from lysosome to cytoplasm resulting in cystine crystal accumulation in various organs including kidneys, cornea, bone marrow, thyroid gland, liver, spleen and muscles [1]." },
    { pmid := 38525388, year := 2024, kind := .observational, polarity := .supports, note := "The CTNS gene has 12 exons and exons 3-12 encodes cystinosin, a protein that transports the lysosomal-free cystin.[1] Imperfective cystinosin function make the accumulation of intralysosomal cystine crystals in the cells of various organs, especially the kidney, liver, cornea, lymph nodes, thyroid, bone marrow, and spleen.[2]" }
  ]

def st_cornealOpacity_blindness : Statement where
  id := "st_cornealOpacity_blindness"
  text := "corneal opacity raises blindness"
  claim := .effect p_cornealOpacity .pos (.phenotype p_blindness)
  evidence := [
    { pmid := 24461367, year := 2014, kind := .review, polarity := .supports, note := "Corneal opacities rank as the second most frequent cause of blindness." },
    { pmid := 38534547, year := 2024, kind := .other, polarity := .supports, note := "To enhance accessibility and quality of care, this study targets corneal opacity, which is a global cause of blindness." },
    { pmid := 38862465, year := 2024, kind := .mechanistic, polarity := .supports, note := "Corneal opacities can arise from a wide range of pathologies and aetiologies including trauma, infections, and autoimmunity, and often present as corneal scarring (the 4th leading cause of blindness in the world)2." },
    { pmid := 41038272, year := 2026, kind := .mechanistic, polarity := .supports, note := "Corneal opacity resulting from corneal injury is a leading cause of blindness." }
  ]

-- st_dysphagia_weightLoss: no sound quote, no statement.

def st_vomiting_weightLoss : Statement where
  id := "st_vomiting_weightLoss"
  text := "vomiting raises weight loss"
  claim := .effect p_vomiting .pos (.phenotype p_weightLoss)
  evidence := [
    { pmid := 40093934, year := 2025, kind := .observational, polarity := .supports, note := "In these cases, vomiting leads to further weight loss." },
    { pmid := 42292482, year := 2026, kind := .observational, polarity := .supports, note := "Despite extensive diagnostic evaluation, vomiting persisted throughout hospitalization, resulting in a weight loss of 2.5 kg over 9 days." },
    { pmid := 42362847, year := 2026, kind := .review, polarity := .supports, note := "Whilst the general focus of national guidance remains on the systemic management of HG, there is little recognition in the literature of the effects of hyperemesis and the oral cavity.Clinical features The effects of prolonged vomiting can result in malnutrition, electrolyte imbalances and weight loss, in addition to the effects on the oral cavity including increased risk of caries, erosion, taste disturbances and xerostomia." },
    { pmid := 42699961, year := 2026, kind := .observational, polarity := .supports, note := "A 55-year-old Caucasian female patient undergoing treatment with neoadjuvant folinic acid, fluorouracil, and oxaliplatin for locally advanced rectal adenocarcinoma presented with intractable nausea and vomiting resulting in clinically significant weight loss and malnutrition." }
  ]

def st_cornealOpacity_reducedVisualAcuity : Statement where
  id := "st_cornealOpacity_reducedVisualAcuity"
  text := "corneal opacity raises reduced visual acuity"
  claim := .effect p_cornealOpacity .pos (.phenotype p_reducedVisualAcuity)
  evidence := [
    { pmid := 39896888, year := 2025, kind := .observational, polarity := .supports, note := "CBK may cause reduction of visual acuity and glare due to corneal opacification, along with symptoms of pain and discomfort if epithelial breakdown occurs." },
    { pmid := 40530230, year := 2025, kind := .observational, polarity := .supports, note := "At three weeks post-MVA, the patient's visual acuity decreased to 20/100 secondary to significant corneal haze." },
    { pmid := 40937252, year := 2025, kind := .observational, polarity := .supports, note := "Progressive central stromal haze and lipid deposition can significantly impair visual acuity and reduce quality of life." },
    { pmid := 41497725, year := 2025, kind := .observational, polarity := .supports, note := "Along with distorted and blurred vision, corneal opacity can be made responsible for reduced visual acuity [9, 10]." }
  ]

def st_renalInsufficiency_abnormalCirculatingVitaminDConcentration : Statement where
  id := "st_renalInsufficiency_abnormalCirculatingVitaminDConcentration"
  text := "renal insufficiency raises abnormal circulating vitamin d concentration"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_abnormalCirculatingVitaminDConcentration)
  evidence := [
    { pmid := 28926112, year := 2017, kind := .review, polarity := .supports, note := "CKD mineral and bone disorder (CKD-MBD) is a systemic condition that links disorders of mineral and bone metabolism due to CKD to either one or all of the following: abnormalities of calcium, phosphorus, PTH, or vitamin D metabolism; abnormalities in bone turnover, mineralization, volume, linear growth or strength; and extraskeletal calcification." },
    { pmid := 39062256, year := 2024, kind := .review, polarity := .supports, note := "CKD–mineral bone disorder (CKD-MBD), a systemic disorder resulting from CKD, is characterized by abnormalities in calcium, phosphorus, parathyroid hormone (PTH), and vitamin D metabolism, resulting in irregularities in bone histology, linear growth, and strength." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_failureToThriveInInfancy : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_failureToThriveInInfancy"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises failure to thrive in infancy"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_failureToThriveInInfancy)
  evidence := [
    { pmid := 25114580, year := 2014, kind := .review, polarity := .supports, note := "Patients generally present before the age of 12 months with polyuria, polydipsia, and failure to thrive caused by generalized proximal tubular damage, also known as renal Fanconi syndrome." },
    { pmid := 28950840, year := 2017, kind := .observational, polarity := .supports, note := "At the age of 6–12 months, Fanconi syndrome causes polyuria, thirst, failure to thrive, growth retardation, vomiting, dehydration, constipation, developmental delays, and rickets." },
    { pmid := 30513914, year := 2018, kind := .review, polarity := .supports, note := "Infants with the classic nephropathic cystinosis show signs of renal Fanconi syndrome as early as six months of age which leads to failure to thrive in affected children [1,2]." },
    { pmid := 33764642, year := 2021, kind := .observational, polarity := .supports, note := "1 , 2 , 3 Most patients develop nephropathic cystinosis and present between the age of 6–12 months with polyuria, polydipsia, and failure to thrive due to generalized proximal tubular damage in the kidney, i.e. renal Fanconi syndrome." },
    { pmid := 38607085, year := 2024, kind := .inVitro, polarity := .supports, note := "Patients with nephropathic infantile cystinosis (OMIM 219800) appear normal at birth but early clinical manifestations (around 6–9 months of age) include a failure to thrive and rickets because of the generalized dysfunction of kidney proximal tubule cells (PTECs), also called renal Fanconi syndrome." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_proximalTubulopathy : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_proximalTubulopathy"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises proximal tubulopathy"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.phenotype p_proximalTubulopathy)
  evidence := [
    { pmid := 33661986, year := 2021, kind := .observational, polarity := .refutes, note := "These symptoms reflect proximal tubulopathy, which has an early onset in cystinosis and is not considered to be caused by cystine accumulation, but rather due to the absence of the cystinosin protein [7]." },
    { pmid := 38481491, year := 2024, kind := .review, polarity := .supports, note := "The accumulation of cystine leads to multisystemic complications, including proximal tubular dysfunction (renal Fanconi syndrome) and most often, KF.101 Half of affected individuals of Northern European descent are homozygous for a 57kb deletion at 17p13 and arising apparently through a founder effect.102 Cystinosis diagnosis can be established by detecting cystine crystals in the cornea, elevated cystine levels in leukocytes, or the identification of biallelic pathogenic variants in CTNS on molecular genetic testing, including modalities able to detect the 57kb deletion (or other deletions, e.g., MLPA)." },
    { pmid := 39507150, year := 2024, kind := .observational, polarity := .supports, note := "Cystinosis nephropathy is the most common complication, as cystine accumulation in renal glomeruli causes severe and early proximal tubulopathy, which, without cysteamine treatment, progresses to end-stage renal disease [5]." },
    { pmid := 42279471, year := 2026, kind := .review, polarity := .supports, note := "CTNS mutations cause cystine accumulation, oxidative stress, impaired autophagy, abnormal vesicular trafficking, and energy dysregulation, collectively resulting in severe proximal tubular dysfunction and renal Fanconi syndrome, the earliest and most prominent manifestation of cystinosis [117]." },
    { pmid := 42779591, year := 2026, kind := .observational, polarity := .supports, note := "Progressive intralysosomal accumulation triggers cellular injury and inflammatory responses in proximal tubular epithelial cells, ultimately resulting in proximal tubular dysfunction and the development of FS [4]." }
  ]

def st_nephrolithiasis_hematuria : Statement where
  id := "st_nephrolithiasis_hematuria"
  text := "nephrolithiasis raises hematuria"
  claim := .effect p_nephrolithiasis .pos (.phenotype p_hematuria)
  evidence := [
    { pmid := 20946626, year := 2010, kind := .review, polarity := .supports, note := "These patients may present with bone pain and difficulty in walking due to rickets, or symptoms of renal stones such as abdominal pain and haematuria." },
    { pmid := 38178934, year := 2023, kind := .review, polarity := .supports, note := "Kidney stones can cause symptoms such as nausea, vomiting, severe flank pain, haematuria, polyuria, polydipsia, and recurrent urinary tract infections[24]." },
    { pmid := 41295583, year := 2025, kind := .review, polarity := .supports, note := "These differentials sit alongside the common causes of haematuria affecting all patients regardless of HIV status, including simple UTIs, urinary tract or kidney stones." },
    { pmid := 42543789, year := 2026, kind := .observational, polarity := .supports, note := "There was no information available on other conditions that cause haematuria, such as kidney/bladder malignancies or nephrolithiasis." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_cornealCrystals : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_cornealCrystals"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises corneal crystals"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.phenotype p_cornealCrystals)
  evidence := [
    { pmid := 29152458, year := 2017, kind := .review, polarity := .supports, note := "Cystinosin transports cystine, the disulfide of the free thiol amino acid cysteine, from the lysosome into the cytoplasm [299]; failure to achieve this transport results in the accumulation of free (nonprotein) cystine in the lysosomes of most cells of the body. The crystals are birefringent under cross-polarizing light (Fig. 78) and form in the kidney, spleen, liver, intestine, cornea, conjunctiva, bone marrow, pancreas, testis, muscle, and other tissues due to cystine’s low solubility in aequeous fluids." },
    { pmid := 40421228, year := 2025, kind := .observational, polarity := .supports, note := "Corneal cystine deposits, a defining feature of the disease, arise from the accumulation of cystine in lysosomes and can severely affect vision (1)." },
    { pmid := 43123614, year := 2026, kind := .other, polarity := .supports, note := "Some forms are associated with crystallization of cystine in the cornea due to its accumulation (5)." }
  ]

def st_recurrentCornealErosions_ocularPain : Statement where
  id := "st_recurrentCornealErosions_ocularPain"
  text := "recurrent corneal erosions raises ocular pain"
  claim := .effect p_recurrentCornealErosions .pos (.phenotype p_ocularPain)
  evidence := [
    { pmid := 37239394, year := 2023, kind := .observational, polarity := .supports, note := "Symptoms may include visual impairment and eye pain from recurrent corneal erosions or disruptions of the corneal epithelium." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalCirculatingElectrolyteConcentration : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalCirculatingElectrolyteConcentration"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises abnormal circulating electrolyte concentration"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_abnormalCirculatingElectrolyteConcentration)
  evidence := [
    { pmid := 35137071, year := 2022, kind := .mechanistic, polarity := .supports, note := "This condition, referred to as renal Fanconi syndrome (RFS), may lead to severe electrolyte imbalance, growth and bone defects, and the development of chronic kidney disease (CKD) (1)." },
    { pmid := 38031005, year := 2023, kind := .other, polarity := .supports, note := "KF is a key complication of cystinosis along with dehydration and electrolyte imbalance due to renal tubular Fanconi syndrome [11]." },
    { pmid := 39888445, year := 2025, kind := .observational, polarity := .supports, note := "Fanconi syndrome (FS) is a defect in the proximal tubule of the kidney, inherited or acquired, leading to electrolyte disturbances [2]." },
    { pmid := 41749111, year := 2026, kind := .observational, polarity := .supports, note := "Dehydration and electrolyte imbalance due to renal tubular Fanconi syndrome were observed in all patients." }
  ]

-- st_ctnsLysosomalCystineTransporterDeficiency_globalDevelopmentalDelay: no sound quote, no statement.

def st_rickets_growthAbnormality : Statement where
  id := "st_rickets_growthAbnormality"
  text := "rickets raises growth abnormality"
  claim := .effect p_rickets .pos (.phenotype p_growthAbnormality)
  evidence := [
    { pmid := 18365315, year := 2008, kind := .review, polarity := .supports, note := "Hypophosphatemia in children leads to rickets resulting in abnormal growth and often skeletal deformities." },
    { pmid := 37387221, year := 2023, kind := .mechanistic, polarity := .supports, note := "Rickets is a metabolic bone disorder resulting from inadequate serum concentrations of active vitamin D (calcitriol) or inadequate vitamin D receptor functionality, leading to failure of osteoid in the growth plate to mineralize, with subsequent growth abnormalities in mammals with an actively growing skeleton." },
    { pmid := 38117452, year := 2024, kind := .review, polarity := .supports, note := "Clinical manifestations include hypophosphatemic rickets leading to growth abnormalities and osteomalacia, myopathy, bone pain and dental abscesses." }
  ]

def st_extrarenalTissueCystineAccumulation_progressiveNeurologicDeterioration : Statement where
  id := "st_extrarenalTissueCystineAccumulation_progressiveNeurologicDeterioration"
  text := "extrarenal tissue cystine accumulation raises progressive neurologic deterioration"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_progressiveNeurologicDeterioration)
  evidence := [
    { pmid := 11121245, year := 2000, kind := .mechanistic, polarity := .supports, note := "Other clinical signs, such as severe growth retardation, ocular anomalies, diabetes, portal hypertension, hypothyroidism as well as muscular and neurological deterioration, appear due to the accumulation of cystine in different organs [2, 4]." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_globalDevelopmentalDelay : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_globalDevelopmentalDelay"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises global developmental delay"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_globalDevelopmentalDelay)
  evidence := [
    { pmid := 28950840, year := 2017, kind := .observational, polarity := .supports, note := "At the age of 6–12 months, Fanconi syndrome causes polyuria, thirst, failure to thrive, growth retardation, vomiting, dehydration, constipation, developmental delays, and rickets." },
    { pmid := 33822926, year := 2021, kind := .observational, polarity := .supports, note := "Urinary losses of water, Na+, K+, HCO3-, Ca2+, Mg2+, phosphate, amino acids, glucose and proteins occur (De Toni Debré Fanconi syndrome), leading to polyuria, polydipsia, vomiting and dehydration (Cherqui and Courtoy, 2017). These losses also result in failure to thrive, developmental delay and rickets (Broyer et al., 1981; Veys et al., 2017)." }
  ]

def st_proteinuria_abnormalTubulointerstitialMorphology : Statement where
  id := "st_proteinuria_abnormalTubulointerstitialMorphology"
  text := "proteinuria raises abnormal tubulointerstitial morphology"
  claim := .effect p_proteinuria .pos (.phenotype p_abnormalTubulointerstitialMorphology)
  evidence := [
    { pmid := 21525165, year := 2011, kind := .mechanistic, polarity := .supports, note := "Recent studies have shown that urinary protein is renotoxic and contribute to the progression of renal injury by causing tubulointerstitial abnormalities [1–5]." }
  ]

end BioLean.Diseases.Cystinosis
