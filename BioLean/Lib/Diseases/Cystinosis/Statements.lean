import BioLean
import BioLean.Lib.Diseases.Cystinosis

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystinosis/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Cystinosis

def st_ctnsLysosomalCystineTransporterDeficiency_intralysosomalCystineAccumulationAndLysosomalDysfunction : Statement where
  id := "st_ctnsLysosomalCystineTransporterDeficiency_intralysosomalCystineAccumulationAndLysosomalDysfunction"
  text := "ctns lysosomal cystine transporter deficiency raises intralysosomal cystine accumulation and lysosomal dysfunction"
  claim := .effect s_ctnsLysosomalCystineTransporterDeficiency .pos (.phenotype s_intralysosomalCystineAccumulationAndLysosomalDysfunction)
  evidence := [
    { pmid := 27990015, year := 2017, kind := .review, polarity := .supports, note := "It is caused by a defect in the lysosomal cystine transporter, cystinosin, which results in an accumulation of cystine in all organs." },
    { pmid := 40111391, year := 2025, kind := .observational, polarity := .supports, note := "A deficiency of Cystinosin results in lysosomal cystine accumulation and cystine crystal formation in virtually all tissues and organs (Kalatzis et al., 2001)." },
    { pmid := 40546328, year := 2025, kind := .review, polarity := .supports, note := "The reason for the lysosomal cystine accumulation was unknown until the 1980s when it was found that the lysosomal transporter for cystine (CTNS) is mutated in cystinosis leading to an increase of cystine in lysosomes about 100-fold above normal [1]." },
    { pmid := 41208577, year := 2025, kind := .inVitro, polarity := .supports, note := "Cystinosis is a rare multisystem, autosomal recessive disease caused by dysfunction or loss of cystinosin (CTNS), which results in lysosomal cystine accumulation, primarily affecting the kidneys." },
    { pmid := 40369127, year := 2026, kind := .review, polarity := .supports, note := "Nephropathic cystinosis is a lysosomal storage disease due to biallelic pathogenic variants in the CTNS gene encoding the cystine transport protein cystinosin. Dysfunction of cystinosin results in the intralysosomal accumulation of the disulfide cystine, which crystallizes in some tissues and damages many parenchymal organs." },
    { pmid := 41596280, year := 2026, kind := .review, polarity := .supports, note := "Intra-lysosomal cystine accumulation, caused by cystinosin transporter defects, is the main characteristic of cystinosis [4]." },
    { pmid := 41876818, year := 2026, kind := .inVitro, polarity := .supports, note := "Cystinosis is a systemic lysosomal storage disease resulting from mutations in the CTNS gene encoding the lysosomal cystine transporter cystinosin, leading to cystine accumulation in all organs." },
    { pmid := 42060142, year := 2026, kind := .inVitro, polarity := .supports, note := "Cystinosis is a rare, lysosomal storage disorder caused by mutations in the CTNS gene encoding the lysosomal cystine transporter, resulting in lysosomal cystine accumulation, the phenotypic hallmark of cystinosis, and progressive cellular dysfunction." },
    { pmid := 42506432, year := 2026, kind := .review, polarity := .supports, note := "Loss of cystinosin function leads to the progressive intralysosomal accumulation of cystine, with the kidneys being the first and most severely affected organs." },
    { pmid := 42647159, year := 2026, kind := .review, polarity := .supports, note := "Loss of cystinosin function leads to cystine accumulation in the lysosomal lumen." },
    { pmid := 42779591, year := 2026, kind := .observational, polarity := .supports, note := "Defective cystinosin leads to intralysosomal cystine accumulation, causing progressive multisystem involvement, including the eyes, kidneys, nervous system, heart, and endocrine glands." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "Defective cystinosin leads to intralysosomal cystine crystal accumulation, causing cellular injury via adenosine triphosphate depletion, chronic oxidative stress, and tissue inflammation, ultimately resulting in multiorgan damage." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises proximal tubule cell dysfunction and renal fanconi syndrome"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.phenotype s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome)
  evidence := [
    { pmid := 41596280, year := 2026, kind := .review, polarity := .supports, note := "The available evidence indicates that cystine accumulation disrupts mitochondrial morphology, impairs oxidative phosphorylation, and increases oxidative stress. This, in turn, compromises proximal tubular cell viability and systemic energy balance (see Figure 4)." },
    { pmid := 41876818, year := 2026, kind := .mechanistic, polarity := .refutes, note := "Our study supports that the renal FS in cystinosis is due to cystinosin-specific function in the PTCs, and not due to the toxic impact of the cystine storage." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_cornealCystineCrystalDeposition : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_cornealCystineCrystalDeposition"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises corneal cystine crystal deposition"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.amount s_cornealCystineCrystalDeposition)
  evidence := [
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "Corneal cystine accumulation with crystal formation is the first extra-renal finding affecting all cystinosis patients [8]." },
    { pmid := 29152458, year := 2017, kind := .review, polarity := .supports, note := "Cystinosin transports cystine, the disulfide of the free thiol amino acid cysteine, from the lysosome into the cytoplasm [299]; failure to achieve this transport results in the accumulation of free (nonprotein) cystine in the lysosomes of most cells of the body. The crystals are birefringent under cross-polarizing light (Fig. 78) and form in the kidney, spleen, liver, intestine, cornea, conjunctiva, bone marrow, pancreas, testis, muscle, and other tissues due to cystine’s low solubility in aequeous fluids." },
    { pmid := 40421228, year := 2025, kind := .observational, polarity := .supports, note := "Corneal cystine deposits, a defining feature of the disease, arise from the accumulation of cystine in lysosomes and can severely affect vision (1)." },
    { pmid := 40943162, year := 2025, kind := .review, polarity := .supports, note := "Cystinosis is a rare lysosomal storage disease characterised by cystine crystal formation within cells. In the eyes, crystals accumulate in the cornea causing photophobia, loss of visual acuity, and corneal complications." },
    { pmid := 43123614, year := 2026, kind := .review, polarity := .supports, note := "Some forms are associated with crystallization of cystine in the cornea due to its accumulation (5)." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_extrarenalTissueCystineAccumulation : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_extrarenalTissueCystineAccumulation"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises extrarenal tissue cystine accumulation"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.phenotype s_extrarenalTissueCystineAccumulation)
  evidence := [
    { pmid := 20301574, year := 1993, kind := .review, polarity := .supports, note := "Nephropathic (infantile) cystinosis: Characterized in untreated infants/children by renal Fanconi syndrome, poor growth, hypophosphatemic/calcipenic rickets, impaired glomerular function resulting in complete glomerular failure, and accumulation of cystine in almost all cells, leading to cellular dysfunction with tissue and organ impairment." },
    { pmid := 35053306, year := 2022, kind := .review, polarity := .supports, note := "Defective cystinosin function leads to a multisystemic intra-lysosomal cystine accumulation." },
    { pmid := 39980044, year := 2025, kind := .inVitro, polarity := .supports, note := "Cystinosin is ubiquitously expressed, and mutations in this protein lead to lysosomal cystine accumulation in all cells of the body." },
    { pmid := 40369127, year := 2026, kind := .review, polarity := .supports, note := "Dysfunction of cystinosin results in the intralysosomal accumulation of the disulfide cystine, which crystallizes in some tissues and damages many parenchymal organs." },
    { pmid := 41707137, year := 2026, kind := .observational, polarity := .supports, note := "In patients with cystinosis, cystine accumulates within lysosomes in all organs." },
    { pmid := 41783883, year := 2026, kind := .observational, polarity := .supports, note := "Cystinosis is characterized by intracellular accumulation of cystine in various organs and tissues, which may lead to impairment of organ function." }
  ]

-- st_intralysosomalCystineAccumulationAndLysosomalDysfunction_elevatedLeukocyteCystine: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_progressiveKidneyFailure : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_progressiveKidneyFailure"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises progressive kidney failure"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype s_progressiveKidneyFailure)
  evidence := [
    { pmid := 20301574, year := 1993, kind := .review, polarity := .supports, note := "Failure to gain weight is generally noticed after approximately age six months; signs of renal tubular Fanconi syndrome (polyuria, polydipsia, dehydration, and acidosis) appear as early as age six months and progress to end-stage kidney disease within the first 12 years of life if untreated; corneal crystals can be present before age one year and are typically present after age 16 months." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_electrolyteWastingRicketsAndGrowthFailure : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_electrolyteWastingRicketsAndGrowthFailure"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises electrolyte wasting, rickets, and growth failure"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype s_electrolyteWastingRicketsAndGrowthFailure)
  evidence := [
    { pmid := 41918597, year := 2026, kind := .review, polarity := .supports, note := "Proximal RTA can present as a component of generalised proximal tubular reabsorption dysfunction (Fanconi syndrome), characterised by loss of glucose, low-molecular weight protein, amino acids, phosphate, organic ions, and uric acid.[404142] Its clinical spectrum varies according to the underlying aetiology and age of onset. Inherited forms usually manifest in infancy or early childhood and are often severe, with growth retardation, rickets, polyuria, polydipsia, and recurrent dehydration due to renal salt and water wasting." },
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "Genetic causes of Fanconi syndrome present early in life, leading to progressive renal dysfunction, growth retardation, and metabolic bone disease." },
    { pmid := 43000822, year := 2026, kind := .review, polarity := .supports, note := "In addition to the conditions described above, many genetic and acquired causes of proximal renal tubulopathy can lead to hypophosphatemia through increased renal phosphate loss. These disorders can cause urinary losses of phosphate, calcium, sodium, amino acids, glucose, and bicarbonate." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "The primary renal manifestation of infantile nephropathic cystinosis is renal Fanconi syndrome, characterized by generalized proximal tubular dysfunction causing urinary wasting of amino acids, proteins, glucose, phosphate, and bicarbonate [1]." },
    { pmid := 42714584, year := 2027, kind := .observational, polarity := .supports, note := "Proximal tubular losses of electrolytes and nutrients associated with Fanconi syndrome [3, 10], including phosphate, potassium, bicarbonate, and calcium are presumed to impair energy balance and bone mineralization [14], even before a decline in glomerular filtration becomes apparent." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_renalFanconiSyndrome : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_renalFanconiSyndrome"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises renal fanconi syndrome"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_renalFanconiSyndrome)
  evidence := [
    { pmid := 8598044, year := 1996, kind := .mechanistic, polarity := .supports, note := "Mutant mice also suffer from severe Fanconi syndrome caused by renal proximal tubular dysfunction." },
    { pmid := 39434668, year := 2024, kind := .inVitro, polarity := .supports, note := "Proximal tubular cell (PTC) dedifferentiation including the loss of the apical receptor megalin (LRP2) contributes to the development of Fanconi syndrome in cystinosis." },
    { pmid := 41876818, year := 2026, kind := .observational, polarity := .supports, note := "Despite ubiquitous expression of cystinosin, its first manifestation is renal Fanconi syndrome before one year of age, revealing early severe dysfunction of the proximal tubular cells and reflecting their unique vulnerability in this disease." }
  ]

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_renalTubularDysfunction: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_renalTubularSoluteWasting : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_renalTubularSoluteWasting"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises renal tubular solute wasting"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype o_renalTubularSoluteWasting)
  evidence := [
    { pmid := 8598044, year := 1996, kind := .mechanistic, polarity := .supports, note := "Mutant mice also suffer from severe Fanconi syndrome caused by renal proximal tubular dysfunction. The resulting massive urinary glucose loss leads to energy and water wasting." },
    { pmid := 20354761, year := 2010, kind := .review, polarity := .supports, note := "An early and sensitive manifestation of chronic Cd renal toxicity, which can be useful in individual and population screening, is impaired reabsorption of low molecular weight proteins (LMWP) (also a receptor-mediated process in the proximal tubule) such as retinol binding protein (RBP). This so-called 'tubular proteinuria' is a good index of proximal tubular damage, but it is not usually detected by routine clinical dipstick testing for proteinuria." },
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "The earlier loss of expression of apical proximal tubular receptors megalin/cubilin and SGLT-2, and NaPi-IIa transporters preceding cell atrophy in a mouse model of cystinosis, provides an explanation for the early proteinuria, glucosuria, and phosphaturia [26, 27]." },
    { pmid := 41918597, year := 2026, kind := .review, polarity := .supports, note := "Proximal RTA can present as a component of generalised proximal tubular reabsorption dysfunction (Fanconi syndrome), characterised by loss of glucose, low-molecular weight protein, amino acids, phosphate, organic ions, and uric acid." },
    { pmid := 41943637, year := 2026, kind := .mechanistic, polarity := .supports, note := "Congenital or acquired disorders, as well as exposure to drugs and toxins, may impair the endolysosomal machinery in PT cells, causing defective reabsorption and inappropriate loss of LMW proteins and vital nutrients into the urine (Devuyst and Luciani, 2015; Festa et al., 2023; van der Wijst et al., 2019)." },
    { pmid := 42123522, year := 2026, kind := .review, polarity := .supports, note := "Dent disease is an X-linked disorder characterized by a PT dysfunction that leads to the development of LMW proteinuria, which is the main clinical manifestation [32]." },
    { pmid := 42440446, year := 2026, kind := .observational, polarity := .supports, note := "A consistent finding in HNF4a-associated FRTS4 is low-molecular-weight proteinuria. This condition was present in all patients included in the study and represents a surrogate marker for disrupted receptor-mediated endocytosis in the proximal tubules." },
    { pmid := 42694758, year := 2026, kind := .mechanistic, polarity := .supports, note := "Approximately 95% of patients suffer from the more severe form of cystinosis, termed infantile nephropathic cystinosis, which typically manifests during the first year of life with renal Fanconi syndrome, leading to excessive wasting of electrolytes and metabolites in urine 5-11." },
    { pmid := 42964745, year := 2026, kind := .review, polarity := .supports, note := "FS are combined defects characterized by proximal tubular dysfunction causing glycosuria, aminoaciduria, low molecular weight proteinuria, urinary Na loss and phosphaturia." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "The primary renal manifestation of infantile nephropathic cystinosis is renal Fanconi syndrome, characterized by generalized proximal tubular dysfunction causing urinary wasting of amino acids, proteins, glucose, phosphate, and bicarbonate [1]." },
    { pmid := 42714584, year := 2027, kind := .observational, polarity := .supports, note := "Renal Fanconi syndrome, one of the earliest manifestations of INC, results from generalized proximal tubular dysfunction and typically becomes apparent around 6 months of age, characterized by polyuria, polydipsia, dehydration, electrolyte losses, and failure to thrive, despite largely preserved glomerular kidney function [3, 7, 10]." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_decreasedCirculatingCarnitineConcentration : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_decreasedCirculatingCarnitineConcentration"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises decreased circulating carnitine concentration"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_decreasedCirculatingCarnitineConcentration)
  evidence := [
    { pmid := 20398344, year := 2010, kind := .review, polarity := .supports, note := "Secondary carnitine deficiency can be caused by increased losses, pharmacological therapy, a number of inherited metabolic disorders [38], poor diet or malabsorption of carnitine, from increased renal tubular loss of free carnitine (Fanconi syndrome), haemodialysis, peritoneal dialysis, or the increased excretion of acylcarnitines[39] with certain drugs." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_proteinuria : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_proteinuria"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises proteinuria"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_proteinuria)
  evidence := [
    { pmid := 22069563, year := 2010, kind := .review, polarity := .supports, note := "The urine output is usually preserved (non-oliguric) and the urine may contain glucose and small amounts of protein, indicative of proximal tubular dysfunction." },
    { pmid := 42417999, year := 2027, kind := .review, polarity := .supports, note := "When renal involvement is present, damage to the proximal convoluted tubule occurs through cystine accumulation and crystallization, leading to loss of the brush border, cell flattening, and BM thickening [46]. This process triggers interstitial inflammation, apoptosis, and oxidative stress, resulting in the loss of solute transporters and endocytic receptors, with the early appearance of solute loss and proteinuria (apical dedifferentiation) [46]." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_glycosuria : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_glycosuria"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises glycosuria"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_glycosuria)
  evidence := [
    { pmid := 8598044, year := 1996, kind := .mechanistic, polarity := .supports, note := "Mutant mice also suffer from severe Fanconi syndrome caused by renal proximal tubular dysfunction. The resulting massive urinary glucose loss leads to energy and water wasting." },
    { pmid := 40059893, year := 2025, kind := .review, polarity := .supports, note := "Glycosuria can occur as a symptom of generalized proximal tubular dysfunction or when the reabsorption threshold is exceeded or the glucose threshold is reduced, as seen in familial renal glycosuria (FRG)." },
    { pmid := 42130929, year := 2026, kind := .observational, polarity := .supports, note := "Fanconi syndrome results from impaired solute transport in the proximal renal tubule. The classical features of electrolyte derangement, proteinuria, glucosuria in the absence of hyperglycaemia, and metabolic acidosis were all present in this case[1]." },
    { pmid := 42282999, year := 2026, kind := .observational, polarity := .supports, note := "FRTS is characterized by generalized dysfunction of the renal proximal tubules, resulting in excessive urinary excretion of amino acids, glucose, phosphate, uric acid, bicarbonate, low-molecular-weight proteins, and other solutes." },
    { pmid := 42952746, year := 2026, kind := .observational, polarity := .supports, note := "Fanconi syndrome is a proximal tubular dysfunction characterized by impaired reabsorption of phosphate, bicarbonate, potassium, glucose, amino acids, and low-molecular-weight proteins, resulting in glycosuria, aminoaciduria, phosphaturia, proximal renal tubular acidosis, hypokalemia, and hypophosphatemia." },
    { pmid := 42974523, year := 2026, kind := .observational, polarity := .supports, note := "Aminoaciduria can be part of extensive renal PT transport dysfunction, known as a disease called renal Fanconi syndrome (FS), clinically manifested as glycosuria, hyperphosphaturia with or without hypophosphatemia, hyperuricosuria with or without hypouricemia, hypokalemia, and type II proximal renal tubular acidosis (RTA) beyond aminoaciduria." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_aminoaciduria : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_aminoaciduria"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises aminoaciduria"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_aminoaciduria)
  evidence := [
    { pmid := 28498320, year := 2017, kind := .review, polarity := .supports, note := "A reduced ability to absorb substrates taken up normally by proximal tubular cells can lead to the presence of a Fanconi’s syndrome characterized by glucosuria, aminoaciduria, hyperphosphaturia, and hypercalciuria [88,147]." },
    { pmid := 39607686, year := 2025, kind := .review, polarity := .supports, note := "Because mTOR inhibition is implicated in reducing megalin expression and proteinuria,33 other studies revealed that mTORC1 may not affect the levels of megalin and cubilin, but it may affect the endocytic machinery resulting in Fanconi-like syndrome of glucosuria, phosphaturia, aminoaciduria, LMW proteinuria, and albuminuria,77 which is consistent with megalin knockout studies.73,74" },
    { pmid := 41749111, year := 2026, kind := .observational, polarity := .supports, note := "The diagnosis of disease was conducted by a pediatric clinician who confirmed the positive cystinosis diagnosis using standard protocols i.e. the assessment of frequency and severity of symptoms (patient/parents reported) and the use of objective the measurement of serum electrolytes such as sodium, potassium, bicarbonates, phosphate, renal function markers such as blood creatinine and urea levels, and features of proximal tubular dysfunction such as glycosuria without hyperglycemia, generalized aminoaciduria, low-molecular-weight proteinuria, and metabolic acidosis." },
    { pmid := 42254393, year := 2026, kind := .observational, polarity := .supports, note := "Due to generalized proximal renal tubular dysfunction, FS is characterized by low-molecular-weight proteinuria, aminoaciduria, hypophosphatemia, hypouricemia, renal glycosuria, and proximal renal tubular acidosis (7)." },
    { pmid := 42282999, year := 2026, kind := .observational, polarity := .supports, note := "FRTS is characterized by generalized dysfunction of the renal proximal tubules, resulting in excessive urinary excretion of amino acids, glucose, phosphate, uric acid, bicarbonate, low-molecular-weight proteins, and other solutes." },
    { pmid := 42440446, year := 2026, kind := .observational, polarity := .supports, note := "Additional features of Fanconi syndrome included hypouricemia, aminoaciduria, and glycosuria (Table 1 and Figure 1)." },
    { pmid := 42964745, year := 2026, kind := .review, polarity := .supports, note := "FS are combined defects characterized by proximal tubular dysfunction causing glycosuria, aminoaciduria, low molecular weight proteinuria, urinary Na loss and phosphaturia." },
    { pmid := 42974523, year := 2026, kind := .observational, polarity := .supports, note := "The impairment of these transporters results in aminoaciduria, one of the features of extensive proximal tubular (PT) dysfunction, namely renal Fanconi syndrome (FS)." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_hyperphosphaturia : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_hyperphosphaturia"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises hyperphosphaturia"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_hyperphosphaturia)
  evidence := [
    { pmid := 41008628, year := 2025, kind := .review, polarity := .supports, note := "Fanconi syndrome is a congenital or acquired complex dysfunction of the proximal tubule of the nephron, characterized by impaired reabsorption of amino acids, glucose, phosphate, bicarbonate, uric acid, and other substances, resulting in their massive loss in the urine and associated clinical sequelae." },
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "Fanconi Syndrome represents a generalized dys-function of the proximal renal tubules, resulting in impaired reabsorption of multiple solutes, including phosphate, glucose, amino acids, and bicarbonate (2,84)." },
    { pmid := 42283442, year := 2026, kind := .review, polarity := .supports, note := "Filtered FLCs specifically inhibit solute transport in proximal tubules, causing phosphaturia and glucosuria, among others, the so-called light-chain Fanconi syndrome, characterized by proximal tubulopathy pathologically." },
    { pmid := 43000822, year := 2026, kind := .review, polarity := .supports, note := "In addition to the conditions described above, many genetic and acquired causes of proximal renal tubulopathy can lead to hypophosphatemia through increased renal phosphate loss. These disorders can cause urinary losses of phosphate, calcium, sodium, amino acids, glucose, and bicarbonate." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "The primary renal manifestation of infantile nephropathic cystinosis is renal Fanconi syndrome, characterized by generalized proximal tubular dysfunction causing urinary wasting of amino acids, proteins, glucose, phosphate, and bicarbonate [1]." }
  ]

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_aciduria: no sound quote, no statement.

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_nephrogenicDiabetesInsipidus : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_nephrogenicDiabetesInsipidus"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises nephrogenic diabetes insipidus"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_nephrogenicDiabetesInsipidus)
  evidence := [
    { pmid := 28261380, year := 2017, kind := .review, polarity := .supports, note := "Nephrotoxicity results from proximal tubular damage and presents with elevated serum creatinine, proteinuria, nephrogenic diabetes insipidus, hypophosphatemia or the more severe form, Fanconi syndrome[15]." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_polydipsia : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_polydipsia"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises polydipsia"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_polydipsia)
  evidence := [
    { pmid := 40924182, year := 2026, kind := .review, polarity := .supports, note := "In nephropathic cystinosis, polyuria/polydipsia is a typical feature of the disease, and it is in part due to decreased proximal solute and fluid reabsorption." },
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "Patients with Fanconi syndrome exhibit profound metabolic disturbances, often presenting with polyuria, polydipsia, rickets, growth failure, and muscle weakness due to chronic electrolyte imbalances." },
    { pmid := 42714584, year := 2027, kind := .observational, polarity := .supports, note := "Renal Fanconi syndrome, one of the earliest manifestations of INC, results from generalized proximal tubular dysfunction and typically becomes apparent around 6 months of age, characterized by polyuria, polydipsia, dehydration, electrolyte losses, and failure to thrive, despite largely preserved glomerular kidney function [3, 7, 10]." }
  ]

def st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_dehydration : Statement where
  id := "st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_dehydration"
  text := "proximal tubule cell dysfunction and renal fanconi syndrome raises dehydration"
  claim := .effect s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome .pos (.phenotype p_dehydration)
  evidence := [
    { pmid := 41710743, year := 2026, kind := .review, polarity := .supports, note := "The most common presentation of cystinosis, which causes an infantile or nephropathic disease affecting 95% of patients, is detected several months after birth in the form of Fanconi renal tubulopathy. This syndrome is caused by the failure of renal tubules to reabsorb small molecules, and the symptoms observed include vomiting, dehydration, electrolyte imbalances, or a failure to grow." },
    { pmid := 41749111, year := 2026, kind := .observational, polarity := .supports, note := "Dehydration and electrolyte imbalance due to renal tubular Fanconi syndrome were observed in all patients." },
    { pmid := 41918597, year := 2026, kind := .review, polarity := .supports, note := "Proximal RTA can present as a component of generalised proximal tubular reabsorption dysfunction (Fanconi syndrome), characterised by loss of glucose, low-molecular weight protein, amino acids, phosphate, organic ions, and uric acid.[404142] Its clinical spectrum varies according to the underlying aetiology and age of onset. Inherited forms usually manifest in infancy or early childhood and are often severe, with growth retardation, rickets, polyuria, polydipsia, and recurrent dehydration due to renal salt and water wasting." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "Early proximal tubular dysfunction causes obligatory urinary wasting of solutes, including glucose, amino acids, phosphate, sodium, chloride, and potassium, and increases the solute load delivered to the distal nephron, which impairs the medullary osmotic gradient in the loop of Henle and the urinary concentrating mechanism. The resulting renal salt and water wasting leads to chronic intravascular depletion [1]." },
    { pmid := 42714584, year := 2027, kind := .observational, polarity := .supports, note := "Renal Fanconi syndrome, one of the earliest manifestations of INC, results from generalized proximal tubular dysfunction and typically becomes apparent around 6 months of age, characterized by polyuria, polydipsia, dehydration, electrolyte losses, and failure to thrive, despite largely preserved glomerular kidney function [3, 7, 10]." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_rickets : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_rickets"
  text := "electrolyte wasting, rickets, and growth failure raises rickets"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_rickets)
  evidence := [
    { pmid := 41079531, year := 2025, kind := .review, polarity := .supports, note := "The progression to Fanconi syndrome and chronic kidney disease leads to the failure of renal tubules to reabsorb small molecules and results in wasting of important inorganic components important to bone health including calcium and phosphate. This leads to poor bone mineralization, rickets and osteomalacia." },
    { pmid := 42359178, year := 2026, kind := .observational, polarity := .supports, note := "The identified PHEX (phosphate-regulating endopeptidase homolog, X-linked) variant (c.2192T>G; p.Phe731Cys) leads to fibroblast growth factor 23 (FGF23) accumulation, causing renal phosphate wasting and reduced calcitriol synthesis, resulting in chronic hypophosphatemia and defective bone mineralization with clinical manifestations of rickets." },
    { pmid := 43069799, year := 2026, kind := .observational, polarity := .supports, note := "FGF23 promotes renal phosphate wasting and inhibits the synthesis of 1,25-dihydroxyvitamin D (1,25(OH)2D), leading to impaired bone mineralization, which manifests as rickets in children and osteomalacia in adults [1,2]." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_shortStature : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_shortStature"
  text := "electrolyte wasting, rickets, and growth failure raises short stature"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_shortStature)
  evidence := [
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "FGF23-dependent hypophosphatemic rickets refers to a group of disorders characterized by overproduction or reduced degradation of FGF23, resulting in renal phosphate wasting and reduced calcitriol levels (6). Chronic hypophosphatemia impairs bone mineralization and causes bowing and short stature in children and stress fractures in adults (6,7)." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_hypophosphatemia : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_hypophosphatemia"
  text := "electrolyte wasting, rickets, and growth failure raises hypophosphatemia"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_hypophosphatemia)
  evidence := [
    { pmid := 25772309, year := 2015, kind := .review, polarity := .supports, note := "Tumors that over-produce FGF23 also cause tumor-induced osteomalacia (TIO), which is a paraneoplastic disease characterized by renal phosphate wasting and resulting hypophosphatemia." },
    { pmid := 31068690, year := 2019, kind := .review, polarity := .supports, note := "These effects explain most of the characteristic features of the disease, including renal phosphate wasting with consequent hypophosphataemia, diminished synthesis of active vitamin D (1,25(OH)2 vitamin D), rickets, osteomalacia, odontomalacia and disproportionate short stature4–6." },
    { pmid := 32791255, year := 2020, kind := .observational, polarity := .supports, note := "In this cohort of patients hospitalized for SARS-CoV-2 infection, we provide direct evidence that PT dysfunction develops in a subset of patients with COVID-19 and is characterized by LMW proteinuria, hypophosphatemia, and hypouricemia due to inappropriate urinary loss of phosphate and uric acid, and neutral aminoaciduria." },
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "Loss of NPT2c leads to isolated renal phosphate wasting, resulting in hypophosphatemia, increased proximal tubular 1-alpha hydroxylase (encoded by CYP27B1) and reduced 24-hydroxylase (encoded by CYP24A1) activity, which may be a consequence of appropriately suppressed FGF23 levels (18)." },
    { pmid := 42733133, year := 2026, kind := .review, polarity := .supports, note := "Hypophosphataemia is a common electrolyte disorder which can have clinically significant consequences for bone, muscle, neurological and haematological function. Its causes range from transient transcellular shifts in hospitalised patients to chronic renal phosphate-wasting disorders mediated by fibroblast growth factor 23 (FGF23)." },
    { pmid := 42859988, year := 2026, kind := .observational, polarity := .supports, note := "Laboratory evaluation revealed hypophosphataemia due to isolated renal phosphate wasting." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_hypokalemia : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_hypokalemia"
  text := "electrolyte wasting, rickets, and growth failure raises hypokalemia"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_hypokalemia)
  evidence := [
    { pmid := 22903658, year := 2013, kind := .review, polarity := .supports, note := "The excess bicarbonate that reaches the distal tubule enhances potassium excretion, resulting in low serum potassium levels and, with severe hypokalemia, the risk of cardiac dysfunction [20]." },
    { pmid := 40700075, year := 2025, kind := .review, polarity := .supports, note := "Concerning hypokalemia, Li et al. evaluated the value of a spot urine test and 24-h urine potassium excretion in 67 patients for diagnosing hypokalemia caused by renal loss (use of diuretics, glucocorticoids, primary hyperaldosteronism, renal tubular acidosis, Bartter/Gitelman’s syndrome)." },
    { pmid := 43169747, year := 2026, kind := .observational, polarity := .supports, note := "Fanconi syndrome is an uncommon disorder characterized by generalized dysfunction of the proximal renal tubules, resulting in impaired reabsorption of filtered solutes, including phosphate, glucose, bicarbonate, uric acid, amino acids, and low-molecular-weight proteins. This results in a variable combination of normoglycemic glycosuria, phosphaturia, hypophosphatemia, metabolic acidosis, hypokalemia, and tubular proteinuria." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_metabolicAcidosis : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_metabolicAcidosis"
  text := "electrolyte wasting, rickets, and growth failure raises metabolic acidosis"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_metabolicAcidosis)
  evidence := [
    { pmid := 22903658, year := 2013, kind := .review, polarity := .supports, note := "The threshold for bicarbonate reabsorption is greatly reduced in cystinosis and serum bicarbonate concentrations falls, creating metabolic acidosis, which is partially responsible for the poor growth of affected children [20]." },
    { pmid := 41835731, year := 2026, kind := .observational, polarity := .supports, note := "Proximal renal tubular acidosis (RTA) results from impaired bicarbonate reabsorption in the proximal renal tubule, leading to a normal anion gap metabolic acidosis and electrolyte abnormalities." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "Studies show that this alkalosis phase is transient and that patients develop metabolic acidosis over time. As proximal tubular function worsens and cystine crystals progressively accumulate in the absence of cystine-depleting therapy, the tubular threshold for HCO3− reabsorption further decreases, eventually resulting in a massive loss of HCO3− that overrides contraction alkalosis." }
  ]

-- st_electrolyteWastingRicketsAndGrowthFailure_hypocalcemia: no sound quote, no statement.

def st_electrolyteWastingRicketsAndGrowthFailure_hyponatremia : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_hyponatremia"
  text := "electrolyte wasting, rickets, and growth failure raises hyponatremia"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_hyponatremia)
  evidence := [
    { pmid := 42146936, year := 2026, kind := .observational, polarity := .supports, note := "Variants in NR3C2 result in mineralocorticoid receptor dysfunction, rendering the distal renal tubules unresponsive to aldosterone, thereby impairing sodium reabsorption, inducing hyponatraemia, and triggering compensatory activation of the renin–angiotensin–aldosterone system (RAAS) (2)." },
    { pmid := 43095644, year := 2026, kind := .observational, polarity := .supports, note := "In combination, this renal sodium loss with accompanying water loss results in a state of hypovolemic hyponatremia." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_osteomalacia : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_osteomalacia"
  text := "electrolyte wasting, rickets, and growth failure raises osteomalacia"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_osteomalacia)
  evidence := [
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "Phosphaturia, increased urinary losses of vitamin D binding protein and decreased renal vitamin D conversion due to decreased activity of alpha-1 hydroxylase in renal proximal tubules, can lead to vitamin D resistant hypophosphatemic rickets in children (Fig. 3) and osteomalacia in adults [33]." },
    { pmid := 40868444, year := 2025, kind := .review, polarity := .supports, note := "Manifestations of CMBD include hypophosphatemic rickets in infancy and renal osteodystrophy associated with CKD, resulting in bone deformities, osteomalacia, osteoporosis, fractures, and short stature [7]." },
    { pmid := 41079531, year := 2025, kind := .review, polarity := .supports, note := "The progression to Fanconi syndrome and chronic kidney disease leads to the failure of renal tubules to reabsorb small molecules and results in wasting of important inorganic components important to bone health including calcium and phosphate. This leads to poor bone mineralization, rickets and osteomalacia." },
    { pmid := 42495511, year := 2026, kind := .observational, polarity := .supports, note := "Although vitamin D deficiency remains the most common global cause, chronic phosphate depletion and renal phosphate-wasting disorders are increasingly recognized causes of adult hypophosphatemic osteomalacia in endocrine and metabolic bone practice [2,3]." },
    { pmid := 42647288, year := 2026, kind := .observational, polarity := .supports, note := "When severe, the resulting chronic phosphate wasting can lead to metabolic osteomalacia, visible as a characteristic “super scan” on nuclear imaging." },
    { pmid := 43000822, year := 2026, kind := .review, polarity := .supports, note := "These disorders can cause urinary losses of phosphate, calcium, sodium, amino acids, glucose, and bicarbonate. They may therefore cause metabolic acidosis, hyponatremia, hypophosphatemia, hypokalemia, and hypochloremia. Hypophosphatemia leads to rickets of varying severity, osteomalacia, and short stature." },
    { pmid := 43069799, year := 2026, kind := .review, polarity := .supports, note := "FGF23 promotes renal phosphate wasting and inhibits the synthesis of 1,25-dihydroxyvitamin D (1,25(OH)2D), leading to impaired bone mineralization, which manifests as rickets in children and osteomalacia in adults [1,2]." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_failureToThrive : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_failureToThrive"
  text := "electrolyte wasting, rickets, and growth failure raises failure to thrive"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_failureToThrive)
  evidence := [
    { pmid := 33822926, year := 2021, kind := .observational, polarity := .supports, note := "Urinary losses of water, Na+, K+, HCO3-, Ca2+, Mg2+, phosphate, amino acids, glucose and proteins occur (De Toni Debré Fanconi syndrome), leading to polyuria, polydipsia, vomiting and dehydration (Cherqui and Courtoy, 2017). These losses also result in failure to thrive, developmental delay and rickets (Broyer et al., 1981; Veys et al., 2017)." },
    { pmid := 36695235, year := 2023, kind := .observational, polarity := .supports, note := "Proximal renal tubular impairment can have varied presentations, such as proximal muscle weakness and constipation due to hypokalaemia, osteomalacia in adults, and rickets and failure to thrive in children due to phosphorus loss.[910] Antibiotics such as tetracycline, cisplatin, and antiepileptics such as valproic acid and heavy metal exposure (cadmium, mercury, and lead) are a few well-known causes of drug-induced proximal RTA.[11]" }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_growthDelay : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_growthDelay"
  text := "electrolyte wasting, rickets, and growth failure raises growth delay"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_growthDelay)
  evidence := [
    { pmid := 42714584, year := 2027, kind := .observational, polarity := .supports, note := "Our biochemical findings further support the notion that growth failure in INC is driven less by reduced kidney function alone and more by disease-specific tubular electrolyte disturbances and alterations in bone and mineral metabolism [4, 14], prompting a detailed analysis of biochemical and prenatal determinants of statural growth." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_nephrocalcinosis : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_nephrocalcinosis"
  text := "electrolyte wasting, rickets, and growth failure raises nephrocalcinosis"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_nephrocalcinosis)
  evidence := [
    { pmid := 41800319, year := 2026, kind := .review, polarity := .supports, note := "In renal phosphate-wasting disorders, pharmacological strategies aim either to reduce calciuria (and thereby the lithiasis/nephrocalcinosis risk, see category 1) or to directly modulate tubular phosphate handling." },
    { pmid := 41918597, year := 2026, kind := .review, polarity := .supports, note := "The combination of hypercalciuria along with hypocitraturia often leads to nephrocalcinosis and nephrolithiasis, seen in 65% of patients with dRTA on plain X-rays." },
    { pmid := 42074253, year := 2026, kind := .review, polarity := .supports, note := "Pathogenic variants in SLC34A1 or SLC34A3 reduce phosphate reclamation in the proximal tubule, producing a characteristic biochemical signature of hypophosphatemia, elevated 1,25(OH)2D levels, hypercalciuria, and nephrocalcinosis [73]." },
    { pmid := 43000822, year := 2026, kind := .review, polarity := .supports, note := "Loss of NaPi-2c function results in increased renal phosphate wasting and consequent hypophosphatemia [2,4]. Secondary to hypophosphatemia, serum 1,25(OH)2D levels rise, intestinal calcium absorption increases, PTH is suppressed, and hypercalciuria and/or nephrocalcinosis may develop [2]." }
  ]

def st_electrolyteWastingRicketsAndGrowthFailure_nephrolithiasis : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_nephrolithiasis"
  text := "electrolyte wasting, rickets, and growth failure raises nephrolithiasis"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_nephrolithiasis)
  evidence := [
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "Calciuria and phosphaturia, in combination with phosphate, calcium, vitamin D and alkalinizing agent supplementation can cause medullary nephrocalcinosis and nephrolithiasis in a subset of patients [32]." },
    { pmid := 41918597, year := 2026, kind := .review, polarity := .supports, note := "The combination of hypercalciuria along with hypocitraturia often leads to nephrocalcinosis and nephrolithiasis, seen in 65% of patients with dRTA on plain X-rays." }
  ]

def st_progressiveKidneyFailure_renalInsufficiency : Statement where
  id := "st_progressiveKidneyFailure_renalInsufficiency"
  text := "progressive kidney failure raises renal insufficiency"
  claim := .effect s_progressiveKidneyFailure .pos (.phenotype p_renalInsufficiency)
  evidence := [
    { pmid := 42282999, year := 2026, kind := .observational, polarity := .supports, note := "Patients with GATM variants exhibited a progressive decline in kidney function over time, reaching kidney failure at a median age of approximately 52 years." },
    { pmid := 42417999, year := 2027, kind := .review, polarity := .supports, note := "Renal disease is characterized by nephronophthisis, a tubulointerstitial nephropathy that leads to impaired urinary concentrating ability, polyuria, polydipsia, and progressive CKD, frequently culminating in kidney failure during childhood or adolescence [19]." }
  ]

-- st_progressiveKidneyFailure_nephropathy: no sound quote, no statement.

def st_cornealCystineCrystalDeposition_photophobia : Statement where
  id := "st_cornealCystineCrystalDeposition_photophobia"
  text := "corneal cystine crystal deposition raises photophobia"
  claim := .effect s_cornealCystineCrystalDeposition .pos (.phenotype p_photophobia)
  evidence := [
    { pmid := 20301574, year := 1993, kind := .review, polarity := .supports, note := "Non-nephropathic adult (ocular) cystinosis: Characterized by photophobia resulting from corneal cystine crystal accumulation." },
    { pmid := 11001803, year := 2000, kind := .observational, polarity := .supports, note := "Although renal disease is the most prominent feature of the lysosomal storage disease cystinosis, corneal cystine crystal formation remains a major complication, leading to photophobia, corneal erosions, and keratopathies." },
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "The adult, non-nephropathic ocular form of cystinosis is characterized only by photophobia due to corneal cystine accumulation, and rarely presents before adulthood [39]." },
    { pmid := 29260317, year := 2019, kind := .review, polarity := .supports, note := "Untreated patients with infantile nephropathic cystinosis develop corneal cystine crystal accumulation that leads to ocular discomfort and photophobia [1, 13]." },
    { pmid := 31324063, year := 2019, kind := .review, polarity := .supports, note := "The ability of α-CD to enhance corneal penetration for cysteamine (β-mercaptoethylamine; medication used to treat cystinosis, which is a rare, genetic disorder with abnormal accumulation of cystine within the corneal stroma resulting in photophobia) [78] was established by Pescina et al. [79] in ex vivo experiments with freshly excised pig corneas." },
    { pmid := 39357989, year := 2025, kind := .observational, polarity := .supports, note := "The most described ocular manifestation of cystinosis is crystal deposition in the cornea.6 7 Crystal accumulation increases with age and gradually leads to photophobia, blepharospasm, superficial punctate keratopathy and recurrent corneal erosions.6,8" },
    { pmid := 40421228, year := 2025, kind := .observational, polarity := .supports, note := "The juvenile form manifests later in childhood with milder renal impairment, while the adult form primarily involves ocular symptoms, such as photophobia due to corneal cystine crystal deposition." },
    { pmid := 40943162, year := 2025, kind := .review, polarity := .supports, note := "Cystinosis is a rare lysosomal storage disease characterised by cystine crystal formation within cells. In the eyes, crystals accumulate in the cornea causing photophobia, loss of visual acuity, and corneal complications." },
    { pmid := 41102237, year := 2025, kind := .observational, polarity := .supports, note := "One of the major clinical manifestations of cystinosis is corneal crystalline keratopathy, where cystine crystals deposit within the cornea, leading to photophobia, blepharospasm, and potential vision loss if untreated3,6." },
    { pmid := 41321547, year := 2025, kind := .observational, polarity := .supports, note := "The deposition of cystine crystals in the avascular corneal tissue leads to a range of symptoms, including photophobia, foreign body sensation, ocular irritation, and in advanced cases, punctate keratopathy or recurrent epithelial erosions [6]." }
  ]

def st_cornealCystineCrystalDeposition_cornealOpacity : Statement where
  id := "st_cornealCystineCrystalDeposition_cornealOpacity"
  text := "corneal cystine crystal deposition raises corneal opacity"
  claim := .effect s_cornealCystineCrystalDeposition .pos (.phenotype p_cornealOpacity)
  evidence := [
    { pmid := 27571217, year := 2016, kind := .mechanistic, polarity := .supports, note := "Corneal cystinosis is a rare metabolic disease that causes the accumulation of cystine crystals in the cornea resulting in corneal opacity and loss of vision." }
  ]

def st_cornealCystineCrystalDeposition_bandKeratopathy : Statement where
  id := "st_cornealCystineCrystalDeposition_bandKeratopathy"
  text := "corneal cystine crystal deposition raises band keratopathy"
  claim := .effect s_cornealCystineCrystalDeposition .pos (.phenotype p_bandKeratopathy)
  evidence := [
    { pmid := 41102237, year := 2025, kind := .observational, polarity := .supports, note := "One of the major clinical manifestations of cystinosis is corneal crystalline keratopathy, where cystine crystals deposit within the cornea, leading to photophobia, blepharospasm, and potential vision loss if untreated3,6. Moreover, corneal crystal accumulation can lead to recurrent corneal erosions, filamentary keratopathy, band-shaped keratopathy, severe peripheral corneal neovascularization, and scarring7,8." }
  ]

def st_cornealCystineCrystalDeposition_visualImpairment : Statement where
  id := "st_cornealCystineCrystalDeposition_visualImpairment"
  text := "corneal cystine crystal deposition raises visual impairment"
  claim := .effect s_cornealCystineCrystalDeposition .pos (.phenotype p_visualImpairment)
  evidence := [
    { pmid := 41102237, year := 2025, kind := .observational, polarity := .supports, note := "One of the major clinical manifestations of cystinosis is corneal crystalline keratopathy, where cystine crystals deposit within the cornea, leading to photophobia, blepharospasm, and potential vision loss if untreated3,6." }
  ]

def st_extrarenalTissueCystineAccumulation_retinopathy : Statement where
  id := "st_extrarenalTissueCystineAccumulation_retinopathy"
  text := "extrarenal tissue cystine accumulation raises retinopathy"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_retinopathy)
  evidence := [
    { pmid := 37264930, year := 2023, kind := .review, polarity := .supports, note := "The disease always affects the kidneys and eyes first, and the accumulation of crystals in the eye often causes photophobia, blepharospasm, corneal scarring, retinopathy, cataract, and even blindness (Biswas et al., 2018; Castro-Balado et al., 2020)." }
  ]

def st_extrarenalTissueCystineAccumulation_hypothyroidism : Statement where
  id := "st_extrarenalTissueCystineAccumulation_hypothyroidism"
  text := "extrarenal tissue cystine accumulation raises hypothyroidism"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_hypothyroidism)
  evidence := [
    { pmid := 17032466, year := 2006, kind := .review, polarity := .supports, note := "Accumulation of cystine in other body parts leads to hypothyroidism, diabetes mellitus, and renal failure." }
  ]

def st_extrarenalTissueCystineAccumulation_hypogonadism : Statement where
  id := "st_extrarenalTissueCystineAccumulation_hypogonadism"
  text := "extrarenal tissue cystine accumulation raises hypogonadism"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_hypogonadism)
  evidence := [
    { pmid := 34944047, year := 2021, kind := .review, polarity := .supports, note := "Therefore, future research should be aimed at further elucidating the exact pathogenesis of hypogonadism, which is now presumed to be related to inflammation and fibrosis caused by cystine deposition." }
  ]

-- st_extrarenalTissueCystineAccumulation_delayedPuberty: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_azoospermia: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_glucoseIntolerance: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_abnormalityOfEndocrinePancreasPhysiology : Statement where
  id := "st_extrarenalTissueCystineAccumulation_abnormalityOfEndocrinePancreasPhysiology"
  text := "extrarenal tissue cystine accumulation raises abnormality of endocrine pancreas physiology"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_abnormalityOfEndocrinePancreasPhysiology)
  evidence := [
    { pmid := 40369127, year := 2026, kind := .review, polarity := .supports, note := "Diabetes mellitus (DM) is a prominent complication of cystinosis, particularly in post-transplant patients, with an incidence as high as 50% in some cohorts [55, 56]. This results from progressive cystine accumulation in beta cells of the pancreas, impairing insulin secretion." }
  ]

def st_extrarenalTissueCystineAccumulation_typeIDiabetesMellitus : Statement where
  id := "st_extrarenalTissueCystineAccumulation_typeIDiabetesMellitus"
  text := "extrarenal tissue cystine accumulation raises type i diabetes mellitus"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_typeIDiabetesMellitus)
  evidence := [
    { pmid := 37386678, year := 2022, kind := .observational, polarity := .supports, note := "Deposit of cystine in various organs causes hyperthyroidism, insulin-dependent diabetes, hepatosplenomegaly with portal hypertension, and muscle and brain involvement." }
  ]

def st_extrarenalTissueCystineAccumulation_myopathy : Statement where
  id := "st_extrarenalTissueCystineAccumulation_myopathy"
  text := "extrarenal tissue cystine accumulation raises myopathy"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_myopathy)
  evidence := [
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "Cysteamine has also been shown to prevent or postpone the development of some extra-renal complications. It reduces the need for thyroid hormone replacement therapy, depletes the muscle parenchyma of cystine hereby reducing myopathy, delays pulmonary and pancreatic dysfunction and prevents growth failure when initiated in early infancy [30, 99–101]." }
  ]

-- st_extrarenalTissueCystineAccumulation_muscleWeakness: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_emgMyopathicAbnormalities: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_hypotonia: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_gaitDisturbance: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_dysphagia : Statement where
  id := "st_extrarenalTissueCystineAccumulation_dysphagia"
  text := "extrarenal tissue cystine accumulation raises dysphagia"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_dysphagia)
  evidence := [
    { pmid := 38393360, year := 2024, kind := .review, polarity := .supports, note := "Gastrointestinal (GI) sequelae, such as vomiting, hyperacidity, dysphagia, dysmotility, and diarrhea, are nearly universal among patients with nephropathic cystinosis. These complications result from disease processes (e.g., kidney disease, cystine crystal accumulation in the GI tract) and side effects of treatments (e.g., cysteamine, immunosuppressive therapy)." },
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "Oromotor dysfunction and esophageal dysmotility affect approximately 40%–75% of patients with infantile nephropathic cystinosis [15], with common symptoms including dysphagia, recurrent vomiting, and gastroesophageal reflux. Potential underlying mechanisms include esophageal smooth muscle inflammation, cystine crystal deposition in mucosal cells, uremic gastritis due to fluctuating renal function, and mucosal irritation from high-dose oral solute supplementation [16]." }
  ]

-- st_extrarenalTissueCystineAccumulation_feedingDifficulties: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_vomiting : Statement where
  id := "st_extrarenalTissueCystineAccumulation_vomiting"
  text := "extrarenal tissue cystine accumulation raises vomiting"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_vomiting)
  evidence := [
    { pmid := 43016260, year := 2026, kind := .observational, polarity := .supports, note := "Oromotor dysfunction and esophageal dysmotility affect approximately 40%–75% of patients with infantile nephropathic cystinosis [15], with common symptoms including dysphagia, recurrent vomiting, and gastroesophageal reflux. Potential underlying mechanisms include esophageal smooth muscle inflammation, cystine crystal deposition in mucosal cells, uremic gastritis due to fluctuating renal function, and mucosal irritation from high-dose oral solute supplementation [16]." }
  ]

-- st_extrarenalTissueCystineAccumulation_constipation: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_malabsorption : Statement where
  id := "st_extrarenalTissueCystineAccumulation_malabsorption"
  text := "extrarenal tissue cystine accumulation raises malabsorption"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_malabsorption)
  evidence := [
    { pmid := 40369127, year := 2026, kind := .review, polarity := .supports, note := "Chronic diarrhea is believed to result from cystine crystal accumulation in the intestinal lining and lamina propria, causing inflammation, malabsorption, and impaired motility." }
  ]

-- st_extrarenalTissueCystineAccumulation_exocrinePancreaticInsufficiency: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_hepatomegaly : Statement where
  id := "st_extrarenalTissueCystineAccumulation_hepatomegaly"
  text := "extrarenal tissue cystine accumulation raises hepatomegaly"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_hepatomegaly)
  evidence := [
    { pmid := 38393360, year := 2024, kind := .review, polarity := .supports, note := "Liver biopsies from case reports and small cohort studies have shown significant cystine deposition in Kupffer cells, presumed to be the cause of hepatomegaly and liver-protein synthetic dysfunction in cystinosis [7, 82, 83, 86–88]." }
  ]

-- st_extrarenalTissueCystineAccumulation_splenomegaly: no sound quote, no statement.

def st_extrarenalTissueCystineAccumulation_portalHypertension : Statement where
  id := "st_extrarenalTissueCystineAccumulation_portalHypertension"
  text := "extrarenal tissue cystine accumulation raises portal hypertension"
  claim := .effect s_extrarenalTissueCystineAccumulation .pos (.phenotype p_portalHypertension)
  evidence := [
    { pmid := 39801789, year := 2025, kind := .observational, polarity := .supports, note := "The accumulation of cystine crystals activates Kupffer cells, prompting the release of vasoactive substances that induce vasoconstriction in the microcirculation, ultimately leading to portal hypertension [8]." }
  ]

-- st_extrarenalTissueCystineAccumulation_mildIntellectualDisability: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_aphasia: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_cranialNerveParalysis: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_fatigue: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_fever: no sound quote, no statement.

def st_dysphagia_feedingDifficulties : Statement where
  id := "st_dysphagia_feedingDifficulties"
  text := "dysphagia raises feeding difficulties"
  claim := .effect p_dysphagia .pos (.phenotype p_feedingDifficulties)
  evidence := [
    { pmid := 40814945, year := 2025, kind := .review, polarity := .supports, note := "As the disease progresses, swallowing challenges can become more pronounced, making it difficult for patients to consume food and liquids safely." },
    { pmid := 40369127, year := 2026, kind := .review, polarity := .supports, note := "Dysphagia and oral motor dysfunction leading to difficulties with feeding and swallowing can present in early childhood." },
    { pmid := 42809591, year := 2026, kind := .observational, polarity := .supports, note := "Abnormal swallowing is characterized as dysphagia, a condition that compromises feeding efficiency and safety [1]." }
  ]

-- st_vomiting_failureToThrive: no sound quote, no statement.

def st_renalInsufficiency_hypocalcemia : Statement where
  id := "st_renalInsufficiency_hypocalcemia"
  text := "renal insufficiency raises hypocalcemia"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_hypocalcemia)
  evidence := [
    { pmid := 3407650, year := 1988, kind := .observational, polarity := .supports, note := "Known causes of hypocalcemia could be identified in only 28 patients (45 percent). These included hypomagnesemia (17, 28 percent), renal insufficiency (five, 8 percent), alkalosis (four, 6 percent), and acute pancreatitis (two, 3 percent)." },
    { pmid := 42640765, year := 2026, kind := .observational, polarity := .supports, note := "Chronic renal failure leads to impaired renal phosphate excretion, resulting in hyperphosphatemia. Elevated serum phosphate binds with calcium to form calcium-phosphate complexes, causing hypocalcemia." },
    { pmid := 43022898, year := 2026, kind := .review, polarity := .supports, note := "As CKD advances, renal 1α-hydroxylation declines, rising FGF23 further suppresses 1,25(OH)2D, intestinal calcium absorption falls, and the resulting hypocalcemia drives PTH secretion." },
    { pmid := 43047671, year := 2027, kind := .observational, polarity := .supports, note := "There was no history of medications, malabsorption, renal insufficiency, or other common causes of hypocalcemia." }
  ]

def st_renalInsufficiency_fatigue : Statement where
  id := "st_renalInsufficiency_fatigue"
  text := "renal insufficiency raises fatigue"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 20630261, year := 2010, kind := .review, polarity := .supports, note := "Anemia, the major side effect of impaired kidney function, results in increased fatigue." },
    { pmid := 42512534, year := 2026, kind := .observational, polarity := .supports, note := "In addition to cognitive impairment, fatigue is another prevalent and debilitating symptom of CKD and kidney failure, affecting up to 70% of patients [12,13]." }
  ]

def st_hypokalemia_muscleWeakness : Statement where
  id := "st_hypokalemia_muscleWeakness"
  text := "hypokalemia raises muscle weakness"
  claim := .effect p_hypokalemia .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 42781636, year := 2026, kind := .observational, polarity := .supports, note := "Muscle weakness due to hypokalemia secondary to dRTA is an uncommon presentation of Sjögren's syndrome, but such cases have been reported before." }
  ]

def st_hypokalemia_constipation : Statement where
  id := "st_hypokalemia_constipation"
  text := "hypokalemia raises constipation"
  claim := .effect p_hypokalemia .pos (.phenotype p_constipation)
  evidence := [
    { pmid := 41716915, year := 2026, kind := .observational, polarity := .supports, note := "Polyuria, polydipsia, dehydration, vomiting, anorexia, constipation, and muscle weakness are additional features that primarily result from hypokalemia [8]." }
  ]

def st_myopathy_muscleWeakness : Statement where
  id := "st_myopathy_muscleWeakness"
  text := "myopathy raises muscle weakness"
  claim := .effect p_myopathy .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 27102039, year := 2016, kind := .review, polarity := .supports, note := "A distal vacuolar myopathy presenting as progressive distal muscle wasting and weakness, has been observed in about 24 % of renal transplant cystinosis patients [64, 65]." },
    { pmid := 41678358, year := 2026, kind := .observational, polarity := .supports, note := "TUBA4A-related myopathy presents with variable patterns of muscle weakness, most consistently affecting axial muscles." },
    { pmid := 41707137, year := 2026, kind := .observational, polarity := .supports, note := "With respect to peripheral nervous system involvement, cystinosis patients present with distal vacuolar myopathy leading to progressive distal muscle wasting and weakness." }
  ]

def st_hypothyroidism_fatigue : Statement where
  id := "st_hypothyroidism_fatigue"
  text := "hypothyroidism raises fatigue"
  claim := .effect p_hypothyroidism .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 40950756, year := 2025, kind := .observational, polarity := .supports, note := "Although fatigue is a recognized symptom of both hypothyroidism and mood disorders, the severity and multidimensional nature observed in our sample exceeds typical clinical presentations, supporting the hypothesis of a distinct post-infectious syndrome." },
    { pmid := 42249773, year := 2026, kind := .review, polarity := .supports, note := "Undertreatment arises when thyroid hormone levels are insufficient to restore normal metabolic function, leaving patients with persistent symptoms of hypothyroidism, such as fatigue, depression, impaired cognitive function, and diminished quality of life [11], while also increasing the risk for long-term complications like cardiovascular disease, infertility, and dementia [14,15]." },
    { pmid := 42504229, year := 2026, kind := .observational, polarity := .supports, note := "Despite its high prevalence, hypothyroidism often goes unrecognized because the onset is insidious and symptoms are nonspecific. Classic clinical manifestations include fatigue, weakness, weight gain, cold intolerance, and constipation [6]." }
  ]

def st_hypothyroidism_constipation : Statement where
  id := "st_hypothyroidism_constipation"
  text := "hypothyroidism raises constipation"
  claim := .effect p_hypothyroidism .pos (.phenotype p_constipation)
  evidence := [
    { pmid := 42024121, year := 2026, kind := .observational, polarity := .supports, note := "On the other hand, hypothyroidism can cause constipation symptoms, and although it is considered a rare symptom, thyroid function should be evaluated in the presence of refractory constipation." },
    { pmid := 42626238, year := 2026, kind := .review, polarity := .supports, note := "Secondary causes of constipation are often completely reversible upon removing the causative factor. Commonly, medications such as anticholinergics, antipsychotics, calcium channel blockers, iron supplements, and antihistamines impair motility or reduce secretion. Endocrine and metabolic disorders such as hypothyroidism, hypercalcemia, diabetes, and pregnancy can also alter neuromuscular and hormonal regulation." },
    { pmid := 42713188, year := 2026, kind := .observational, polarity := .supports, note := "Although constipation is a common gastrointestinal manifestation of hypothyroidism, progression to paralytic ileus, intestinal pseudo-obstruction, or bowel obstruction-like presentations is rare and may delay the recognition of the underlying endocrine disorder [1,2]." },
    { pmid := 42820476, year := 2026, kind := .observational, polarity := .supports, note := "In patients on dialysis, symptoms of hypothyroidism, such as muscle cramps, shoulder stiffness, constipation, cold intolerance, dry skin, and decreased motivation, may be overlooked, as they can be attributed to dialysis-related conditions [39]." },
    { pmid := 42926915, year := 2026, kind := .observational, polarity := .supports, note := "Several manifestations of hypothyroidism, including developmental delay, reduced cognitive function, decreased activity, constipation, hypotonia, and behavioral changes may overlap with features of Down syndrome, leading to delayed diagnosis and treatment." },
    { pmid := 42952535, year := 2026, kind := .observational, polarity := .supports, note := "Other causes of chronic constipation, including primary structural bowel problems, endocrine disorders (such as hypothyroidism), metabolic disturbances, and medication-induced dysmotility, must be carefully distinguished and ruled out [2]." }
  ]

def st_hypogonadism_delayedPuberty : Statement where
  id := "st_hypogonadism_delayedPuberty"
  text := "hypogonadism raises delayed puberty"
  claim := .effect p_hypogonadism .pos (.phenotype p_delayedPuberty)
  evidence := [
    { pmid := 29395989, year := 2018, kind := .review, polarity := .supports, note := "Delayed puberty due to hypogonadism is a potential complication of glucocorticoid therapy and can be psychologically distressing, impairing quality of life." },
    { pmid := 41019007, year := 2025, kind := .observational, polarity := .supports, note := "Congenital hypogonadotropic hypogonadism (CHH) is a rare disorder that results in delayed puberty and infertility due to impaired secretion of gonadotropin-releasing hormone (GnRH)." },
    { pmid := 41312956, year := 2025, kind := .review, polarity := .supports, note := "Finally, primary (or hypergonadotropic) hypogonadism can be the underlying cause for the absence of puberty." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_renalTubularDysfunction : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_renalTubularDysfunction"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises renal tubular dysfunction"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.phenotype p_renalTubularDysfunction)
  evidence := [
    { pmid := 21750641, year := 2011, kind := .observational, polarity := .supports, note := "Tubular dysfunction resulting from cystine accumulation may cause these findings, but the pathogenesis of intralysosomal cystine accumulation leading to the dysfunction of the proximal tubule has not yet been resolved." },
    { pmid := 41614773, year := 2025, kind := .review, polarity := .supports, note := "Loss of function results in lysosomal dysfunction with impaired GluCer degradation, leading to neuronal damage, demyelinating neuropathy, and renal tubular dysfunction." },
    { pmid := 42138629, year := 2026, kind := .review, polarity := .supports, note := "Cystine accumulation within lysosomes lead to tubular damage and dysfunction, manifesting as Fanconi syndrome in infancy." }
  ]

def st_metabolicAcidosis_aciduria : Statement where
  id := "st_metabolicAcidosis_aciduria"
  text := "metabolic acidosis raises aciduria"
  claim := .effect p_metabolicAcidosis .pos (.phenotype p_aciduria)
  evidence := [
    { pmid := 33770395, year := 2021, kind := .review, polarity := .supports, note := "The normal kidney response to systemic acidosis is to increase acid secretion and consequently to lower urine pH." },
    { pmid := 37888569, year := 2023, kind := .mechanistic, polarity := .supports, note := "According to Goff [12], anionic diets induce metabolic acidosis through the compensatory increase in extracellular hydrogen ions (H+), where the kidneys excrete the H+ excess to maintain electroneutrality, producing more acidic urine." },
    { pmid := 40520658, year := 2025, kind := .observational, polarity := .supports, note := "While the usual renal response to acute metabolic acidosis with acidemia is to reduce the urine pH to 5.3 or less, the urine pH in case of chronic hyperchloremic metabolic acidosis can be relatively high despite a normal kidney response due to increased ammoniagenesis, especially when associated with hypokalemia and volume depletion (15, 17)." }
  ]

def st_intralysosomalCystineAccumulationAndLysosomalDysfunction_nephropathy : Statement where
  id := "st_intralysosomalCystineAccumulationAndLysosomalDysfunction_nephropathy"
  text := "intralysosomal cystine accumulation and lysosomal dysfunction raises nephropathy"
  claim := .effect s_intralysosomalCystineAccumulationAndLysosomalDysfunction .pos (.phenotype p_nephropathy)
  evidence := [
    { pmid := 31641587, year := 2019, kind := .observational, polarity := .supports, note := "(Bottom) The biallelic mutations of the CTNS gene lead to elevated cystine levels in nearly all cells, resulting in renal damage corneal cystine crystals, myopathy, and rickets due to hypophosphatemia." },
    { pmid := 37175875, year := 2023, kind := .review, polarity := .supports, note := "(2) Berlingerio et al. demonstrated that cystinosis, a disease characterized by cystine accumulation in the lysosome resulting in nephropathy and vision problems in humans, was recapitulated in ctns gene mutant zebrafish." },
    { pmid := 37621073, year := 2024, kind := .mechanistic, polarity := .supports, note := "Defective cystine mobilization from lysosomes through CTNS (cystinosin, lysosomal cystine transporter), which is mutated in cystinosis, triggers the dedifferentiation and dysfunction of the PT cells, causing kidney disease and severe metabolic complications." },
    { pmid := 42123522, year := 2026, kind := .review, polarity := .supports, note := "This disorder is characterized by lysosomal accumulation of cystine crystals, leading to progressive kidney damage." }
  ]

def st_hepatomegaly_splenomegaly : Statement where
  id := "st_hepatomegaly_splenomegaly"
  text := "hepatomegaly raises splenomegaly"
  claim := .effect p_hepatomegaly .pos (.phenotype p_splenomegaly)
  evidence := [
    { pmid := 38393360, year := 2024, kind := .review, polarity := .supports, note := "Hepatomegaly without liver failure is relatively common in cystinosis, typically characterized by nodular regenerative hyperplasia without accompanying fibrosis but sometimes causing splenomegaly and portal hypertension [5, 7, 8]." }
  ]

end BioLean.Diseases.Cystinosis
