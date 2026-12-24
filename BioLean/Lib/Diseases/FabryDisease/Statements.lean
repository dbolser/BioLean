import BioLean
import BioLean.Lib.Diseases.FabryDisease

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/fabry_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.FabryDisease

def st_alphaGalactosidaseADeficiency_lysosomalGb3AndLysoGb3Accumulation : Statement where
  id := "st_alphaGalactosidaseADeficiency_lysosomalGb3AndLysoGb3Accumulation"
  text := "alpha-galactosidase a deficiency raises lysosomal gb3 and lyso-gb3 accumulation"
  claim := .effect s_alphaGalactosidaseADeficiency .pos (.phenotype s_lysosomalGb3AndLysoGb3Accumulation)
  evidence := [
    { pmid := 18707907, year := 2008, kind := .inVitro, polarity := .supports, note := "Fabry disease, an X-linked systemic vasculopathy, is caused by a deficiency of alpha-galactosidase A resulting in globotriaosylceramide (Gb(3)) storage in cells." },
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Deficient activity of lysosomal α-galactosidase A results in progressive accumulation of globotriaosylceramide within lysosomes, believed to trigger a cascade of cellular events." },
    { pmid := 33309881, year := 2021, kind := .review, polarity := .supports, note := "Fabry disease is characterized by deficient activity of α-galactosidase A (α-Gal A), resulting in accumulation of glycolipids (globotriaoslyceramide [Gb3] and globotriaosylsphingosine [LysoGb3]) in various tissues." },
    { pmid := 41487523, year := 2025, kind := .review, polarity := .supports, note := "Deficient activity of α-Gal A leads to the accumulation of globotriaosylceramide (Gb3) and other related glycosphingolipids within the lysosomes of different organs and tissues (Hilz et al., 2018), seriously affecting the kidneys, heart and the cerebrovascular system (Clarke, 2007)." },
    { pmid := 42205978, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease is a rare X-linked lysosomal storage disorder caused by alpha-galactosidase A deficiency, leading to globotriaosylceramide accumulation in multiple organs, including the eye, where corneal verticillata represents a typical sign." },
    { pmid := 42212514, year := 2026, kind := .review, polarity := .supports, note := "These GLA-deficient cells displayed marked Gb3 accumulation and characteristic multilamellar inclusions within lysosomes, reflecting the typical storage phenotype observed in Fabry disease (Jehn et al., 2021)." },
    { pmid := 42415116, year := 2026, kind := .observational, polarity := .supports, note := "These variants result in reduced or absent α-GAL enzymatic activity, leading to the progressive accumulation of sphingolipids, predominantly globotriaosylceramide (Gb3), within various tissues and body fluids [1]." },
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) results in the complete absence or partial deficiency of the alpha-galactosidase A enzyme, leading to accumulation of various glycosphingolipids, including globotriaosylceramide (Gb3) and globotriaosyl-sphingosine (Lyso-Gb3), in both plasma and tissue lysosomes [1,2]." },
    { pmid := 42903206, year := 2026, kind := .observational, polarity := .supports, note := "Deficiency of α-GalA leads to progressive accumulation of Gb3 (globotriaosylceramide) and its deacylated derivative, Lyso-Gb3 (globotriaosylsphingosine), in various cell types (3), resulting in a multisystemic disorder characterized by renal, cardiac, and cerebrovascular complications and reduced life expectancy (4)." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "The lack of AGAL activity leads to the progressive intracellular accumulation of glycosphingolipids—globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso‐Gb3)—within lysosomes of multiple cell types, including vascular endothelial cells, smooth muscle cells, cardiomyocytes, renal cells and nerve cells [1, 2]." },
    { pmid := 43027371, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) is a rare, X-linked, lysosomal storage disease caused by pathogenic variants in the galactosidase alpha (GLA) gene leading to absent or reduced activity of α-galactosidase A (α-Gal A). The direct consequence is a systemic intracellular accumulation of the neutral glycosphingolipid globotriaosylceramide (Gb3) and of its deacylated derivative globotriaosylsphingosine (Lyso-Gb3) [1,2]." },
    { pmid := 43089385, year := 2026, kind := .observational, polarity := .supports, note := "These variants may disrupt the catalytic center or impair protein folding and stability, leading to reduced α-Gal A activity. This results in accumulation of globotriaosylceramide (Gb3) in multiple tissues, predominantly in vascular endothelial cells, but also in podocytes, cardiomyocytes, vascular smooth muscle cells, and neurons, with elevated plasma levels of its deacylated form, lyso-Gb3 [1,2]." },
    { pmid := 43141235, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) is a rare X-linked lysosomal storage disorder caused by deficient α-galactosidase A activity, leading to progressive accumulation of globotriaosylceramide in multiple organs.1" }
  ]

def st_alphaGalactosidaseADeficiency_endoplasmicReticulumStressAndUnfoldedProteinResponse : Statement where
  id := "st_alphaGalactosidaseADeficiency_endoplasmicReticulumStressAndUnfoldedProteinResponse"
  text := "alpha-galactosidase a deficiency raises endoplasmic reticulum stress and unfolded protein response"
  claim := .effect s_alphaGalactosidaseADeficiency .pos (.phenotype s_endoplasmicReticulumStressAndUnfoldedProteinResponse)
  evidence := [
    { pmid := 42212514, year := 2026, kind := .review, polarity := .supports, note := "In the Gb3-independent or partly substrate-independent compartment, α-galactosidase A deficiency and variant-specific protein misfolding can promote ER stress, UPR activation, mitochondrial oxidative stress, autophagy and lysosomal dysfunction, and pathological endothelial–podocyte crosstalk." }
  ]

-- st_lysosomalGb3AndLysoGb3Accumulation_lysoGb3: no sound quote, no statement.

-- st_lysosomalGb3AndLysoGb3Accumulation_elevatedCirculatingGlobotriaosylceramideConcentration: no sound quote, no statement.

def st_alphaGalactosidaseADeficiency_elevatedCirculatingGlobotriaosylceramideConcentration : Statement where
  id := "st_alphaGalactosidaseADeficiency_elevatedCirculatingGlobotriaosylceramideConcentration"
  text := "alpha-galactosidase a deficiency raises elevated circulating globotriaosylceramide concentration"
  claim := .effect s_alphaGalactosidaseADeficiency .pos (.phenotype p_elevatedCirculatingGlobotriaosylceramideConcentration)
  evidence := [
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) results in the complete absence or partial deficiency of the alpha-galactosidase A enzyme, leading to accumulation of various glycosphingolipids, including globotriaosylceramide (Gb3) and globotriaosyl-sphingosine (Lyso-Gb3), in both plasma and tissue lysosomes [1,2]." }
  ]

def st_lysosomalGb3AndLysoGb3Accumulation_tissueSpecificGlycosphingolipidStorage : Statement where
  id := "st_lysosomalGb3AndLysoGb3Accumulation_tissueSpecificGlycosphingolipidStorage"
  text := "lysosomal gb3 and lyso-gb3 accumulation raises tissue-specific glycosphingolipid storage"
  claim := .effect s_lysosomalGb3AndLysoGb3Accumulation .pos (.phenotype s_tissueSpecificGlycosphingolipidStorage)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Absent or deficient activity of lysosomal exoglycohydrolase α-galactosidase A (α-D-galactoside galactohydrolase, EC 3.2.1.22; α-gal A) [4,5] results in progressive accumulation of globotriaosylceramide (Gb3 or GL-3; also known as ceramidetrihexoside or CTH) and related glycosphingolipids (galabiosylceramide) within lysosomes which are ubiquitous subcellular organelles [6], in a variety of cell types, including capillary endothelial cells, renal (podocytes, tubular cells, glomerular endothelial, mesangial and intersticial cells), cardiac (cardiomyocytes and fibroblasts) and nerve cells [7]." },
    { pmid := 36334424, year := 2022, kind := .review, polarity := .supports, note := "Fabry disease (FD) is a rare lysosomal storage disorder, characterized by a reduction in α-galactosidase A enzyme activity and the progressive accumulation of globotriaosylceramide (GL3) and its metabolites in the cells of various organs." },
    { pmid := 42212514, year := 2026, kind := .review, polarity := .supports, note := "In the kidney, the resulting lysosomal accumulation of glycosphingolipids, particularly globotriaosylceramide (Gb3), occurs in key renal cell types, including podocytes, glomerular endothelial cells and tubular epithelial cells, which are illustrated in the anatomical context of the nephron in Fig. 1 (Najafian et al., 2020; Ortiz et al., 2018; Tondel et al., 2015)." },
    { pmid := 42511866, year := 2026, kind := .observational, polarity := .supports, note := "The enzymatic defect leads to progressive intracellular accumulation of glycosphingolipids, predominantly globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso-Gb3), in a wide range of tissues including vascular endothelial cells, podocytes, cardiomyocytes, neurons, and smooth muscle cells [3,4,5]." },
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) results in the complete absence or partial deficiency of the alpha-galactosidase A enzyme, leading to accumulation of various glycosphingolipids, including globotriaosylceramide (Gb3) and globotriaosyl-sphingosine (Lyso-Gb3), in both plasma and tissue lysosomes [1,2]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Reduced or absent α-GalA activity impairs the degradation of glycosphingolipids, resulting primarily in lysosomal accumulation of globotriaosylceramide (Gb3) and increased levels of its soluble deacylated derivative, globotriaosylsphingosine (lyso-Gb3), a bioactive metabolite and established biomarker of disease burden [1,2,3]. Progressive substrate accumulation affects multiple cell types, including endothelial cells, cardiomyocytes, podocytes, neurons, and immune cells, ultimately leading to multisystemic tissue injury." },
    { pmid := 42850619, year := 2026, kind := .observational, polarity := .supports, note := "This enzymatic deficiency results in tissue accumulation of globotriaosylceramide (Gb3), in the vascular endothelium, kidneys, heart, and nervous system." },
    { pmid := 42997795, year := 2026, kind := .observational, polarity := .supports, note := "Deficiency of this enzyme results in globotriaosylceramide (Gb3) accumulation, a substrate of GLA, in various tissues." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "The lack of AGAL activity leads to the progressive intracellular accumulation of glycosphingolipids—globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso‐Gb3)—within lysosomes of multiple cell types, including vascular endothelial cells, smooth muscle cells, cardiomyocytes, renal cells and nerve cells [1, 2]." }
  ]

def st_lysosomalGb3AndLysoGb3Accumulation_innateImmuneActivationAndInflammation : Statement where
  id := "st_lysosomalGb3AndLysoGb3Accumulation_innateImmuneActivationAndInflammation"
  text := "lysosomal gb3 and lyso-gb3 accumulation raises innate immune activation and inflammation"
  claim := .effect s_lysosomalGb3AndLysoGb3Accumulation .pos (.phenotype s_innateImmuneActivationAndInflammation)
  evidence := [
    { pmid := 39978321, year := 2025, kind := .review, polarity := .supports, note := "It has been demonstrated that intralysosomal accumulation of Gb3 and LysoGb3 triggers an inflammatory response." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_renalGlycosphingolipidStorageAndPodocyteInjury : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_renalGlycosphingolipidStorageAndPodocyteInjury"
  text := "tissue-specific glycosphingolipid storage raises renal glycosphingolipid storage and podocyte injury"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_renalGlycosphingolipidStorageAndPodocyteInjury)
  evidence := [
    { pmid := 27129690, year := 2016, kind := .observational, polarity := .supports, note := "Despite normal renal function and urinalysis, renal biopsy showed abnormal structure, with marked accumulation of GL-3 in podocytes, partial effacement of foot processes and irregularly reduced expression of nephrin in the slit diaphragm." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_renalMicrovascularEndothelialGlycosphingolipidStorage : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_renalMicrovascularEndothelialGlycosphingolipidStorage"
  text := "tissue-specific glycosphingolipid storage raises renal microvascular endothelial glycosphingolipid storage"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_renalMicrovascularEndothelialGlycosphingolipidStorage)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "In classically affected Fabry patients, renal lesions result from Gb3 deposition in the glomerular endothelial, mesangial, intersticial cells and in podocytes (Figures 3 and 4), which are terminally-differenciated epithelial cells that accumulate numerous myelin-like inclusions in their lysosomes (Figure 5)." },
    { pmid := 35322595, year := 2022, kind := .inVitro, polarity := .supports, note := "Fabry nephropathy results from an accumulation of Gb3 in renal cells such as podocytes, glomerular endothelial cells, mesangial cells, tubular epithelial cells, and vascular endothelial cells, and it eventually causes end‐stage renal disease." },
    { pmid := 42212514, year := 2026, kind := .review, polarity := .supports, note := "In the kidney, the resulting lysosomal accumulation of glycosphingolipids, particularly globotriaosylceramide (Gb3), occurs in key renal cell types, including podocytes, glomerular endothelial cells and tubular epithelial cells, which are illustrated in the anatomical context of the nephron in Fig. 1 (Najafian et al., 2020; Ortiz et al., 2018; Tondel et al., 2015)." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Likewise, renal involvement results from progressive glycolipid deposition in podocytes, mesangial cells, glomerular endothelial cells, and tubular epithelial cells, causing proteinuria, chronic kidney disease, and, in untreated patients, end-stage renal disease." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_cardiomyocyteGlycosphingolipidStorage : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_cardiomyocyteGlycosphingolipidStorage"
  text := "tissue-specific glycosphingolipid storage raises cardiomyocyte glycosphingolipid storage"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_cardiomyocyteGlycosphingolipidStorage)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Absent or deficient activity of lysosomal exoglycohydrolase α-galactosidase A (α-D-galactoside galactohydrolase, EC 3.2.1.22; α-gal A) [4,5] results in progressive accumulation of globotriaosylceramide (Gb3 or GL-3; also known as ceramidetrihexoside or CTH) and related glycosphingolipids (galabiosylceramide) within lysosomes which are ubiquitous subcellular organelles [6], in a variety of cell types, including capillary endothelial cells, renal (podocytes, tubular cells, glomerular endothelial, mesangial and intersticial cells), cardiac (cardiomyocytes and fibroblasts) and nerve cells [7]." },
    { pmid := 28992817, year := 2017, kind := .review, polarity := .supports, note := "These changes include specific disease pathways related to mainly intracellular disturbances of the cardiomyocyte (e.g., iron overload, or glycosphingolipid accumulation in Anderson-Fabry disease); extracellular disturbances in the myocardial interstitium (e.g., myocardial fibrosis or cardiac amyloidosis from accumulation of collagen or amyloid proteins, respectively); or both (myocardial edema with increased intracellular and/or extracellular water)." },
    { pmid := 42346158, year := 2026, kind := .review, polarity := .supports, note := "Anderson–Fabry disease (FD) is a rare X-linked lysosomal storage disorder caused by mutations in the GLA gene, resulting in deficiency in the enzyme α-galactosidase A and systemic accumulation of glycosphingolipids, primarily globotriaosylceramide (Gb3) and its deacylated form globotriaosylsphingosine (lyso-Gb3) [18]. Accumulation occurs in virtually all cardiac cell types, including cardiomyocytes, endothelial cells, vascular smooth muscle cells, fibroblasts, and the conduction system, leading to structural and functional abnormalities such as left ventricular hypertrophy, myocardial fibrosis, diastolic dysfunction, arrhythmias, and progressive heart failure [19]." },
    { pmid := 42511762, year := 2026, kind := .review, polarity := .supports, note := "Deficiency of α-galactosidase A, encoded by the X-linked GLA gene, leads to the accumulation of globotriaosylceramide (Gb3) and its deacylated form, lyso-Gb3, in cardiomyocytes, the conduction system, and the vasculature, resulting in concentric left ventricular hypertrophy, myocardial fibrosis, diastolic dysfunction, and arrhythmias." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Reduced or absent α-GalA activity impairs the degradation of glycosphingolipids, resulting primarily in lysosomal accumulation of globotriaosylceramide (Gb3) and increased levels of its soluble deacylated derivative, globotriaosylsphingosine (lyso-Gb3), a bioactive metabolite and established biomarker of disease burden [1,2,3]. Progressive substrate accumulation affects multiple cell types, including endothelial cells, cardiomyocytes, podocytes, neurons, and immune cells, ultimately leading to multisystemic tissue injury." },
    { pmid := 42756359, year := 2026, kind := .observational, polarity := .supports, note := "Fabry’s disease (Anderson-Fabry disease) is an X-linked lysosomal storage disorder caused by deficiency of α-galactosidase A, resulting in progressive accumulation of globotriaosylceramide (Gb3) and its derivatives in lysosomes of various cell types, including cardiomyocytes and vascular endothelium1." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "The lack of AGAL activity leads to the progressive intracellular accumulation of glycosphingolipids—globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso‐Gb3)—within lysosomes of multiple cell types, including vascular endothelial cells, smooth muscle cells, cardiomyocytes, renal cells and nerve cells [1, 2]." },
    { pmid := 43141066, year := 2026, kind := .review, polarity := .supports, note := "Fabry disease (FD) is an X-linked lysosomal storage disorder caused by pathogenic GLA variants that reduce alpha-Gal A activity, causing globotriaosylceramide (Gb3) and globotriaosylsphingosine (lyso-Gb3) to accumulate in cardiomyocytes, endothelial cells, smooth muscle, fibroblasts and the conduction system (1, 2)." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_vascularEndothelialGlycosphingolipidStorageAndDysfunction : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_vascularEndothelialGlycosphingolipidStorageAndDysfunction"
  text := "tissue-specific glycosphingolipid storage raises vascular endothelial glycosphingolipid storage and dysfunction"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Fabry disease (FD, OMIM 301500) [1,2] is a devastating, progressive inborn error of metabolism with, particularly in the early stages, important roles being played by cellular dysfunction and microvascular pathology induced by lysosomal glycosphingolipid deposition [3]." },
    { pmid := 36334424, year := 2022, kind := .review, polarity := .supports, note := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage, as a result of sclerosis, fibrosis, apoptosis, inflammation, and endothelial dysfunction." },
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "The accumulation of glycosphingolipids within endothelial and vascular smooth muscle cells promotes endothelial activation, oxidative stress, impaired nitric oxide bioavailability and progressive microvascular dysfunction, ultimately leading to tissue hypoperfusion and organ damage." },
    { pmid := 42379398, year := 2026, kind := .mechanistic, polarity := .supports, note := "In the human brain, Gb3 deposition is reported predominantly within the endothelium of small cerebral vessels and is associated with cerebrovascular dysfunction, seizures, cognitive impairment, and neuropsychiatric symptoms." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "In classically affected individuals, progressive glycosphingolipid accumulation, particularly in the vascular endothelium, leads to manifestations including angiokeratoma, acroparesthesia, gastrointestinal symptoms, and corneal opacities during childhood or adolescence." },
    { pmid := 42450239, year := 2026, kind := .review, polarity := .supports, note := "Interestingly, the endothelial dysfunction observed in FD is primarily due to Gb3 accumulation and not α-galactosidase A deficiency [86]." },
    { pmid := 42584677, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) is a progressive X-linked lysosomal storage disorder characterized by the accumulation of pathological glycosphingolipids in a wide range of cells, leading, among others, to vascular endothelial dysfunction." },
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Angiokeratomas are small, dark red or purple skin lesions that appear in the groin, hip, or periumbilical areas due to the lysosomal accumulation of glycosphingolipids in vascular endothelial cells [2,11]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Accumulation of Gb3 in endothelial cells, together with oxidative and inflammatory stress, can impair nitric oxide (NO) bioavailability and disrupt vascular homeostasis, resulting in impaired vasodilation, increased vascular stiffness, and a pro-thrombotic and pro-inflammatory vascular environment." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "The lack of AGAL activity leads to the progressive intracellular accumulation of glycosphingolipids—globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso‐Gb3)—within lysosomes of multiple cell types, including vascular endothelial cells, smooth muscle cells, cardiomyocytes, renal cells and nerve cells [1, 2]." },
    { pmid := 43089385, year := 2026, kind := .observational, polarity := .supports, note := "This results in accumulation of globotriaosylceramide (Gb3) in multiple tissues, predominantly in vascular endothelial cells, but also in podocytes, cardiomyocytes, vascular smooth muscle cells, and neurons, with elevated plasma levels of its deacylated form, lyso-Gb3 [1,2]." },
    { pmid := 43169453, year := 2026, kind := .observational, polarity := .supports, note := "The alteration of αGAL enzyme induces the progressive accumulation of glycosphingolipids in different parenchymal, causing a multisystem pathology with predominantly cardiac, renal, neural, cutaneous, endothelial, and gastrointestinal involvement [1, 2]." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage"
  text := "tissue-specific glycosphingolipid storage raises peripheral small-fiber and autonomic glycosphingolipid storage"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage)
  evidence := [
    { pmid := 38203231, year := 2023, kind := .review, polarity := .supports, note := "While Gb3 deposits have been observed in ganglion locations, explaining the autonomic and peripheral nervous system involvement [32], no definitive evidence of Gb3 deposits in central neurons has been reported." },
    { pmid := 38613662, year := 2024, kind := .review, polarity := .supports, note := "Additionally, elevated levels of Gb3 are also found in the autonomic ganglia, dorsal root ganglia, renal glomerulus, renal tubule and interstitial cells, cardiac muscle cells, corneal endothelial cells, valvular fibrocytes, cardiac conduction cells, resulting in a range of disease symptoms." },
    { pmid := 40564187, year := 2025, kind := .observational, polarity := .supports, note := "DRG neurons are one of the earliest sites of glycosphingolipid accumulation and exhibit key pathological features, including endoplasmic reticulum stress, ion channel dysregulation, and ultimately apoptosis [11,12]." },
    { pmid := 41134821, year := 2025, kind := .mechanistic, polarity := .supports, note := "With impaired α-GAL function, intracellular glycosphingolipids, predominantly globotriaosylceramide (Gb3), accumulate in cells of different organs including in the dorsal root ganglion (DRG) neurons [2–4]." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "Accumulation of Gb3 is considered one of the key contributors to peripheral neuropathic pain in FD. Deposits have been documented in the perineurium, endothelial cells of the vasa nervorum, dorsal root ganglia, and Schwann cells, along with associated ion-channel dysfunction within peripheral nerves (167). Pain crises in FD is attributed to Gb3 deposition within pain-sensitive dorsal root ganglion neurons (168)." },
    { pmid := 42725114, year := 2026, kind := .observational, polarity := .supports, note := "In the peripheral nervous system, GL3 deposits in the autonomic and dorsal root ganglia disrupt the function of voltage-gated ion channels and small nerve fibers (Michaud et al., 2020)." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_ocularGlycosphingolipidDeposition : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_ocularGlycosphingolipidDeposition"
  text := "tissue-specific glycosphingolipid storage raises ocular glycosphingolipid deposition"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_ocularGlycosphingolipidDeposition)
  evidence := [
    { pmid := 31939530, year := 2020, kind := .review, polarity := .supports, note := "Gb3 accumulates in lysosomes of different types of cells of the heart, kidneys, skin, eyes, central nervous system, and gastrointestinal system, and may lead to different clinical scenarios." },
    { pmid := 39768240, year := 2024, kind := .review, polarity := .supports, note := "As a result, there is reduced or absent activity of α-galactosidase A enzyme, leading to the slow and progressive accumulation of glycolipids in plasma and various tissues throughout the body, including smooth muscle and the corneal epithelium." },
    { pmid := 42417999, year := 2027, kind := .review, polarity := .supports, note := "In the ocular system, deposition of glycosphingolipids in corneal epithelial cells manifests as cornea verticillata, a pathognomonic finding present in more than 80% of patients [1]. Additionally, Gb3 accumulation in conjunctival and retinal vessels leads to vascular tortuosity, observed in up to 90% of cases, along with lens opacities (Fabry cataract) and angiokeratomas [42, 43]." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_cutaneousVascularGlycosphingolipidStorage : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_cutaneousVascularGlycosphingolipidStorage"
  text := "tissue-specific glycosphingolipid storage raises cutaneous vascular glycosphingolipid storage"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_cutaneousVascularGlycosphingolipidStorage)
  evidence := [
    { pmid := 11179018, year := 2001, kind := .observational, polarity := .supports, note := "GL-3 deposits were cleared to near normal or were markedly reduced in the vascular endothelium of liver, skin, heart, and kidney, on the basis of light- and electron-microscopic evaluation." },
    { pmid := 18346516, year := 2008, kind := .observational, polarity := .supports, note := "Before treatment, results of skin biopsies from 12 male patients showed moderate or severe GL-3 accumulation in superficial dermal capillary endothelial cells; with treatment, these cells were completely cleared of GL-3 in week-24 biopsies from all 12 male patients and in all available week-48 biopsies." },
    { pmid := 42211051, year := 2026, kind := .review, polarity := .supports, note := "Angiokeratomas are acquired benign vascular malformations that arise from Gb3 accumulation in dermal vascular endothelial cells and smooth muscle cells and dermal capillary dilation." }
  ]

-- st_renalGlycosphingolipidStorageAndPodocyteInjury_autophagyImpairment: no sound quote, no statement.

def st_renalGlycosphingolipidStorageAndPodocyteInjury_mitochondrialDysfunctionAndOxidativeStress : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_mitochondrialDysfunctionAndOxidativeStress"
  text := "renal glycosphingolipid storage and podocyte injury raises mitochondrial dysfunction and oxidative stress"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)
  evidence := [
    { pmid := 42596563, year := 2026, kind := .review, polarity := .supports, note := "Emerging evidence suggests that the accumulation of Fabry-related glycosphingolipids (Gb3 and Lyso-Gb3) can further disrupt mitochondrial structure, metabolism, and turnover in renal cells, manifesting as abnormal mitochondrial morphology and dysregulated energy metabolism, which may be particularly relevant in podocytes and distal nephron segments [96–99]." },
    { pmid := 42882495, year := 2026, kind := .observational, polarity := .supports, note := "Mechanistically, the elevation of NGAL in FD nephropathy may increase through several cellular pathways. The accumulation of Gb3 and lyso-Gb3 disrupts lysosomal function and impairs autophagic flux. Consequently, it triggers excessive generation of reactive oxygen species (oxidative stress) and activates the NF-κB and Notch1 pathways, which serve as a major inflammatory bridge that may directly intersect with and amplify the EGFR/HIF-1α/NGAL axis [21,51,52,53]." }
  ]

def st_renalGlycosphingolipidStorageAndPodocyteInjury_proteinuria : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_proteinuria"
  text := "renal glycosphingolipid storage and podocyte injury raises proteinuria"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_proteinuria)
  evidence := [
    { pmid := 32792490, year := 2020, kind := .review, polarity := .supports, note := "Podocytopathies are kidney diseases in which direct or indirect podocyte injury drives proteinuria or nephrotic syndrome." },
    { pmid := 36932062, year := 2023, kind := .review, polarity := .supports, note := "Podocyte injury is responsible for proteinuria." },
    { pmid := 40045253, year := 2025, kind := .review, polarity := .supports, note := "While lower levels of attrition (~ 20%) result in persistent albuminuria without scarring, evidence from genetically generated glomerulosclerosis rodent models indicated that podocyte loss surpassing a threshold of 40% causes irreversible disease development and progression [21]." },
    { pmid := 41463452, year := 2025, kind := .review, polarity := .supports, note := "Podocyte damage and loss can result in proteinuria; thus, alleviating podocyte injury may reduce proteinuria development and exert a protective effect on renal function [14]." },
    { pmid := 42212514, year := 2026, kind := .review, polarity := .supports, note := "Podocyte injury contributes to proteinuria." },
    { pmid := 42430296, year := 2026, kind := .review, polarity := .supports, note := "As terminally differentiated cells with negligible regenerative capacity in adult kidneys, podocytes accumulate Gb3 more extensively than other renal cell types, resulting in podocyte foot process effacement and podocyte loss to urine [16, 41, 61, 83, 84]. The urinary loss of podocytes compromises glomerular filtration selectivity and causes albuminuria/proteinuria, leading to glomerulosclerosis and fibrosis [18, 85]." },
    { pmid := 42609911, year := 2026, kind := .review, polarity := .supports, note := "The vascular-inflammatory axis is most clearly illustrated in Fabry nephropathy, where lyso-Gb3 accumulation contributes to podocyte dysfunction, albuminuria or proteinuria, progressive glomerular injury, and subsequent decline in renal function (Sanchez-Niño et al., 2011; Hwang et al., 2023; Ramaswami et al., 2025)." }
  ]

def st_renalGlycosphingolipidStorageAndPodocyteInjury_chronicKidneyDisease : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_chronicKidneyDisease"
  text := "renal glycosphingolipid storage and podocyte injury raises chronic kidney disease"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_chronicKidneyDisease)
  evidence := [
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "As one of the most severe organ manifestations of FD, renal involvement frequently progresses to kidney failure and represents a major cause of both morbidity and mortality (122). The mechanisms include podocyte injury, microvascular disease, and tubulointerstitial injury (123)." },
    { pmid := 42596563, year := 2026, kind := .review, polarity := .supports, note := "Progressive accumulation of enzyme metabolic substrates occurs in all renal cell types, leading to renal manifestations such as proteinuria and reduced glomerular filtration rate. These manifestations may gradually progress to chronic kidney diseases (CKD) and ultimately end-stage renal disease (ESRD) [8–10], which became one of the common causes of mortality in Fabry disease prior to the availability of dialysis, kidney transplantation, and enzyme replacement therapy (ERT) [11–13]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Likewise, renal involvement results from progressive glycolipid deposition in podocytes, mesangial cells, glomerular endothelial cells, and tubular epithelial cells, causing proteinuria, chronic kidney disease, and, in untreated patients, end-stage renal disease." }
  ]

def st_renalGlycosphingolipidStorageAndPodocyteInjury_nephroticSyndrome : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_nephroticSyndrome"
  text := "renal glycosphingolipid storage and podocyte injury raises nephrotic syndrome"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_nephroticSyndrome)
  evidence := [
    { pmid := 32792490, year := 2020, kind := .review, polarity := .supports, note := "Podocytopathies are kidney diseases in which direct or indirect podocyte injury drives proteinuria or nephrotic syndrome." },
    { pmid := 42290669, year := 2026, kind := .observational, polarity := .refutes, note := "Although a kidney biopsy revealed the presence of zebrabodies caused by Gb3 accumulation, podocyte foot process effacement was not prominent and could not explain the nephrotic syndrome phenotype." }
  ]

def st_renalGlycosphingolipidStorageAndPodocyteInjury_renalGlobotriaosylceramideInclusions : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_renalGlobotriaosylceramideInclusions"
  text := "renal glycosphingolipid storage and podocyte injury raises globotriaosylceramide measurement"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype o_renalGlobotriaosylceramideInclusions)
  evidence := [
    { pmid := 41759999, year := 2026, kind := .observational, polarity := .supports, note := "Renal involvement can be confirmed by electron microscopy, which classically shows deposits of GL-3 that appear primarily as lamellated membrane structures called myeloid or zebra bodies that occur within enlarged secondary lysosomes." }
  ]

-- st_renalMicrovascularEndothelialGlycosphingolipidStorage_renalGlobotriaosylceramideInclusions: no sound quote, no statement.

-- st_cardiomyocyteGlycosphingolipidStorage_cardiomyocyteAutophagyImpairmentAndOxidativeStress: no sound quote, no statement.

-- st_cardiomyocyteGlycosphingolipidStorage_atrialCardiomyocyteElectrophysiologicalRemodeling: no sound quote, no statement.

def st_cardiomyocyteGlycosphingolipidStorage_myocardialHypertrophicAndFibroticRemodeling : Statement where
  id := "st_cardiomyocyteGlycosphingolipidStorage_myocardialHypertrophicAndFibroticRemodeling"
  text := "cardiomyocyte glycosphingolipid storage raises myocardial hypertrophic and fibrotic remodeling"
  claim := .effect s_cardiomyocyteGlycosphingolipidStorage .pos (.phenotype s_myocardialHypertrophicAndFibroticRemodeling)
  evidence := [
    { pmid := 33922740, year := 2021, kind := .review, polarity := .supports, note := "GB3 accumulation occurs in virtually all cardiac cells (cardiomyocytes, conduction system cells, fibroblasts, and endothelial and smooth muscle vascular cells), ultimately leading to ventricular hypertrophy and fibrosis, heart failure, valve disease, angina, dysrhythmias, cardiac conduction abnormalities, and sudden death." },
    { pmid := 42346158, year := 2026, kind := .review, polarity := .supports, note := "Accumulation occurs in virtually all cardiac cell types, including cardiomyocytes, endothelial cells, vascular smooth muscle cells, fibroblasts, and the conduction system, leading to structural and functional abnormalities such as left ventricular hypertrophy, myocardial fibrosis, diastolic dysfunction, arrhythmias, and progressive heart failure [19]." },
    { pmid := 42426782, year := 2026, kind := .review, polarity := .supports, note := "The accumulation of Gb3 in myocytes, vascular endothelial cells and smooth muscle cells, as well as in endocardial, conduction, and valvular tissue, triggers functional impairment in cardiac myocytes, and activates hypertrophic pathways." },
    { pmid := 42511762, year := 2026, kind := .review, polarity := .supports, note := "Deficiency of α-galactosidase A, encoded by the X-linked GLA gene, leads to the accumulation of globotriaosylceramide (Gb3) and its deacylated form, lyso-Gb3, in cardiomyocytes, the conduction system, and the vasculature, resulting in concentric left ventricular hypertrophy, myocardial fibrosis, diastolic dysfunction, and arrhythmias." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Glycosphingolipid accumulation within cardiomyocytes, endothelial cells, and cardiac fibroblasts promotes hypertrophic remodeling, microvascular dysfunction, and fibrotic progression, ultimately leading to left ventricular hypertrophy, myocardial fibrosis, conduction abnormalities, arrhythmias, and heart failure [39,53,54]." }
  ]

-- st_myocardialHypertrophicAndFibroticRemodeling_fibrosisAndExtracellularMatrixRemodeling: no sound quote, no statement.

def st_myocardialHypertrophicAndFibroticRemodeling_congestiveHeartFailure : Statement where
  id := "st_myocardialHypertrophicAndFibroticRemodeling_congestiveHeartFailure"
  text := "myocardial hypertrophic and fibrotic remodeling raises congestive heart failure"
  claim := .effect s_myocardialHypertrophicAndFibroticRemodeling .pos (.phenotype p_congestiveHeartFailure)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "In end-stage patients, transmural replacement fibrosis gradually reduces cardiac function to the stage of congestive heart failure [19,84-86]." },
    { pmid := 27899132, year := 2016, kind := .review, polarity := .supports, note := "Heart failure is the final common pathway of many cardiomyopathies. Myocardial fibrosis – regardless of the aetiology – is a key mechanism in the development of diastolic and systolic heart failure." },
    { pmid := 43022790, year := 2026, kind := .review, polarity := .supports, note := "Within this pathological spectrum, myocardial fibrosis is not only an important consequence of disease progression but also a key histological substrate for heart failure, ventricular arrhythmias, and increased mortality risk [27], [28]." }
  ]

def st_cardiomyocyteAutophagyImpairmentAndOxidativeStress_leftVentricularHypertrophy : Statement where
  id := "st_cardiomyocyteAutophagyImpairmentAndOxidativeStress_leftVentricularHypertrophy"
  text := "cardiomyocyte autophagy impairment and oxidative stress raises left ventricular hypertrophy"
  claim := .effect s_cardiomyocyteAutophagyImpairmentAndOxidativeStress .pos (.phenotype p_leftVentricularHypertrophy)
  evidence := [
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "This disruption is particularly evident in cardiomyocytes and podocytes, where impaired autophagy contributes to hypertrophy, proteinuria, and organ-specific damage." },
    { pmid := 42511762, year := 2026, kind := .review, polarity := .supports, note := "At the same time, mitochondrial dysfunction and reactive oxygen species promote the maladaptive signaling pathways that drive this growth [12]. The result, across Fabry, Pompe, and Danon disease alike, is the concentric left ventricular hypertrophy that first brings many of these patients to clinical attention [1]." },
    { pmid := 42666408, year := 2026, kind := .review, polarity := .supports, note := "Mitochondrial dysfunction impairs cardiomyocyte energetics, calcium homeostasis, and redox balance, resulting in a self-perpetuating loop of oxidative stress, defective mitophagy, and cellular damage that directly contributes to cardiac hypertrophy, dilatation, arrhythmia, and failure." },
    { pmid := 42945215, year := 2026, kind := .mechanistic, polarity := .supports, note := "Using a humanized FD mouse model (R301Q-Tg/GLA knockout), embryonic fibroblasts, and neonatal and adult cardiomyocytes, we found impaired mitophagy and mitochondrial respiration, increased reactive oxygen species, and a vicious cycle aggravating lysosomal dysfunction. These defects progressed with age, causing accumulation of dysfunctional mitochondria, energetic failure, apoptosis, cardiac hypertrophy, and diastolic dysfunction." }
  ]

def st_atrialCardiomyocyteElectrophysiologicalRemodeling_earlyAtrialECGChanges : Statement where
  id := "st_atrialCardiomyocyteElectrophysiologicalRemodeling_earlyAtrialECGChanges"
  text := "atrial cardiomyocyte electrophysiological remodeling raises abnormal ekg"
  claim := .effect s_atrialCardiomyocyteElectrophysiologicalRemodeling .pos (.phenotype p_earlyAtrialECGChanges)
  evidence := [
    { pmid := 40557493, year := 2025, kind := .inVitro, polarity := .supports, note := "Atrial GLA p. N215S iPSC-CMs demonstrated a more positive diastolic membrane potential, faster action potential upstroke velocity, greater incidence of delayed afterdepolarizations, greater contraction force, and alterations in calcium handling compared with wild-type iPSC-CMs. Simulations with these changes in the in silico models resulted in similar P-wave morphology changes to those seen in early FD cardiomyopathy and increased atrial fibrillation vulnerability." }
  ]

def st_atrialCardiomyocyteElectrophysiologicalRemodeling_cardiacArrhythmia : Statement where
  id := "st_atrialCardiomyocyteElectrophysiologicalRemodeling_cardiacArrhythmia"
  text := "atrial cardiomyocyte electrophysiological remodeling raises arrhythmia"
  claim := .effect s_atrialCardiomyocyteElectrophysiologicalRemodeling .pos (.phenotype p_cardiacArrhythmia)
  evidence := [
    { pmid := 40557493, year := 2025, kind := .inVitro, polarity := .supports, note := "Atrial GLA p. N215S iPSC-CMs demonstrated a more positive diastolic membrane potential, faster action potential upstroke velocity, greater incidence of delayed afterdepolarizations, greater contraction force, and alterations in calcium handling compared with wild-type iPSC-CMs. Simulations with these changes in the in silico models resulted in similar P-wave morphology changes to those seen in early FD cardiomyopathy and increased atrial fibrillation vulnerability." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_stroke : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_stroke"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises stroke"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_stroke)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Some of the most devastating neurological features of FD are caused by cerebrovascular lesions - the result of multifocal involvement of small blood vessels [110,111]. Cerebrovascular involvement can lead to a wide variety of signs and symptoms, ranging from mild to severe, including headache, vertigo/dizziness, transient ischemic attacks, ischemic strokes (Figure 17) [111-113] and more rarely vascular dementia [114,115]." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "In classically affected individuals, progressive glycosphingolipid accumulation, particularly in the vascular endothelium, leads to manifestations including angiokeratoma, acroparesthesia, gastrointestinal symptoms, and corneal opacities during childhood or adolescence. With advancing age, the progressive vascular involvement results in renal insufficiency, cardiac disease, and strokes (6)." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Small-fiber neuropathy is responsible for the characteristic acroparesthesias frequently observed during childhood, whereas cerebrovascular complications, including transient ischemic attacks and stroke, reflect endothelial dysfunction, chronic neuroinflammation, and microvascular injury." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_transientIschemicAttack : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_transientIschemicAttack"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises transient ischemic attack"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_transientIschemicAttack)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Some of the most devastating neurological features of FD are caused by cerebrovascular lesions - the result of multifocal involvement of small blood vessels [110,111]. Cerebrovascular involvement can lead to a wide variety of signs and symptoms, ranging from mild to severe, including headache, vertigo/dizziness, transient ischemic attacks, ischemic strokes (Figure 17) [111-113] and more rarely vascular dementia [114,115]." },
    { pmid := 41402951, year := 2025, kind := .observational, polarity := .supports, note := "It has been hypothesized that FD patients develop a cerebral vasculopathy due to endothelial accumulation of Gb3 [4]. which may lead to an up to 12-fold increased risk of strokes and TIA at a young age, where classical cardiovascular risk factors, heart failure and arrhythmia are still uncommon [5]." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_hearingImpairment : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_hearingImpairment"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises hearing impairment"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_hearingImpairment)
  evidence := [
    { pmid := 12377100, year := 2002, kind := .observational, polarity := .supports, note := "Therefore, hearing loss and more specifically sudden deafness could also be potentially caused by vascular mechanisms due to the accumulation of glycosphingolipids within lysosomes of endothelial and smooth muscle cells leading to progressive narrowing, ischaemia, and frank occlusion in the vessels feeding the cochlea." },
    { pmid := 42395872, year := 2026, kind := .observational, polarity := .supports, note := "Temporal bone pathology studies in patients with Fabry disease further confirm that glycosphingolipid accumulation within cochlear vascular endothelium results in chronic microvascular insufficiency and irreversible inner ear injury (7), which accounts for the patient's cerebral white matter lesions, lacunar infarcts, vertigo, and hearing loss." },
    { pmid := 43077426, year := 2026, kind := .observational, polarity := .supports, note := "The pathogenesis of hearing impairment in FD is thought to involve vasculopathy—Gb3 accumulation in the stria vascularis, disturbing cochlear blood flow and direct neurotoxicity affecting spiral ganglion neurons [18,19]." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_tinnitus : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_tinnitus"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises tinnitus"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_tinnitus)
  evidence := [
    { pmid := 36556012, year := 2022, kind := .observational, polarity := .supports, note := "Vascular pathology is the leading cause of hearing-related disorders, including hearing loss, sudden deafness, and tinnitus." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_acroparesthesia : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_acroparesthesia"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises acroparesthesia"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_acroparesthesia)
  evidence := [
    { pmid := 35595648, year := 2022, kind := .observational, polarity := .supports, note := "Furthermore, recent findings also suggest that the symptoms of acroparesthesias in Fabry patients are due to small and unmyelinated fiber neuropathy [2,[6], [7], [8]]." },
    { pmid := 39362930, year := 2024, kind := .observational, polarity := .supports, note := "Accordingly, we found no difference in sNfL-concentration in PwFD with respect to acroparesthesia, which is thought to be partly due to a small fiber neuropathy28,29." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Small-fiber neuropathy is responsible for the characteristic acroparesthesias frequently observed during childhood, whereas cerebrovascular complications, including transient ischemic attacks and stroke, reflect endothelial dysfunction, chronic neuroinflammation, and microvascular injury." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_neuropathicPain : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_neuropathicPain"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises pain"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_neuropathicPain)
  evidence := [
    { pmid := 40564187, year := 2025, kind := .observational, polarity := .supports, note := "Fabry disease (FD) is a lysosomal storage disorder often associated with early-onset neuropathic pain, attributed to small fibre neuropathy (SFN)." },
    { pmid := 42004908, year := 2026, kind := .observational, polarity := .supports, note := "Since FD pain manifests much earlier than cardiac or renal symptoms and is assumed to ground on small fiber neuropathy, this approach was considered particularly valuable for accurate stratification of prognosis and potentially also therapeutic guidance." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "Pain crises in FD is attributed to Gb3 deposition within pain-sensitive dorsal root ganglion neurons (168)." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_hypohidrosis : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_hypohidrosis"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises hypohidrosis"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_hypohidrosis)
  evidence := [
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "Abdominal pain and diarrhea are among the earliest and most frequent symptoms, while reduced sweating reflects selective injury to peripheral autonomic fibers (170)." },
    { pmid := 42909177, year := 2026, kind := .review, polarity := .supports, note := "Among the earliest clinical manifestations, hypohidrosis, hyperhidrosis or anhidrosis may develop in early childhood as a consequence of autonomic dysfunction, leading to impaired thermoregulation and heat intolerance (4)." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_heatIntolerance : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_heatIntolerance"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises heat intolerance"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_heatIntolerance)
  evidence := [
    { pmid := 40052625, year := 2025, kind := .review, polarity := .supports, note := "It may be a result of Gb3 accumulation in sweat glands and/or in their respective vascular and neuronal networks. 12 , 16 , 17 As a result, it may impair a patient's tolerance to heat and exercise." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "The neurological manifestations primarily involve small-fiber neuropathy, which presents as pain, paresthesia, impaired thermal perception, and heat intolerance (162)." },
    { pmid := 42725114, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease primarily affects sensory and autonomic fibers, resulting in burning pain, heat intolerance, and altered sweating due to degeneration of small myelinated Aδ and unmyelinated C fibers, while motor fibers are typically preserved." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abdominalPain : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abdominalPain"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises abdominal pain"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_abdominalPain)
  evidence := [
    { pmid := 17919989, year := 2007, kind := .observational, polarity := .supports, note := "Fabry disease is an X-linked deficiency of alpha-galactosidase A, resulting in lysosomal deposition of globotriaosylceramide in nearly all tissues. The disease frequently causes diarrhea and abdominal pain, which are assumed to arise from malfunction of enteric neurons and which mimic diarrhea-predominant irritable bowel syndrome (IBS)." },
    { pmid := 41388265, year := 2025, kind := .observational, polarity := .supports, note := "Small fiber neuropathy is a recognized complication of Fabry disease and significantly contributes to disease-related morbidity. It is characterized by symptoms such as limb paresthesias, hypohidrosis, abdominal pain, cold hypoesthesia, and diarrhea." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_nauseaAndVomiting : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_nauseaAndVomiting"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises nausea and vomiting"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_nauseaAndVomiting)
  evidence := [
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]." }
  ]

def st_ocularGlycosphingolipidDeposition_corneaVerticillata : Statement where
  id := "st_ocularGlycosphingolipidDeposition_corneaVerticillata"
  text := "ocular glycosphingolipid deposition raises cornea verticillata"
  claim := .effect s_ocularGlycosphingolipidDeposition .pos (.phenotype p_corneaVerticillata)
  evidence := [
    { pmid := 27123349, year := 2016, kind := .observational, polarity := .supports, note := "One of the earliest and most distinctive ocular findings of FD is a bilateral, whorl-shaped keratopathy known as cornea verticillata which results from accumulation of Gb-3, deposited by limbal blood vessels at the level of the epithelial basement membrane and visualized as yellowish brown inclusions emanating radially from a single vortex." },
    { pmid := 35870972, year := 2022, kind := .observational, polarity := .supports, note := "The most frequent ocular sign, and sometimes the only sign in heterozygous females, is cornea verticillata, a yellow–brown whorl-like opacity at the inferior part of the cornea caused by the storage of glycolipids within the basal corneal epithelial cells [3, 4, 14–17]." },
    { pmid := 37373893, year := 2023, kind := .review, polarity := .supports, note := "The gradual accumulation of this glycosphingolipid in numerous eye tissues causes conjunctival vascular abnormalities, corneal epithelial opacities (cornea verticillata), lens opacities, and retinal vascular abnormalities." },
    { pmid := 39768240, year := 2024, kind := .review, polarity := .supports, note := "It appears as a whorl-like corneal yellow-brown opacity in the inferior emicornea, resulting from lipid inclusion of unmetabolized Gb-3 [39]." },
    { pmid := 39975669, year := 2025, kind := .observational, polarity := .supports, note := "The hypothesis has been proposed that deposition of undegraded glycosphingolipids accumulate in the LESCs, which differentiate and migrate toward the corneal center and are attributed to the peculiar whorl pattern of keratopathy (31)." }
  ]

def st_ocularGlycosphingolipidDeposition_cornealOpacity : Statement where
  id := "st_ocularGlycosphingolipidDeposition_cornealOpacity"
  text := "ocular glycosphingolipid deposition raises corneal opacity"
  claim := .effect s_ocularGlycosphingolipidDeposition .pos (.phenotype p_cornealOpacity)
  evidence := [
    { pmid := 37373893, year := 2023, kind := .review, polarity := .supports, note := "The gradual accumulation of this glycosphingolipid in numerous eye tissues causes conjunctival vascular abnormalities, corneal epithelial opacities (cornea verticillata), lens opacities, and retinal vascular abnormalities." }
  ]

def st_ocularGlycosphingolipidDeposition_cataract : Statement where
  id := "st_ocularGlycosphingolipidDeposition_cataract"
  text := "ocular glycosphingolipid deposition raises cataract"
  claim := .effect s_ocularGlycosphingolipidDeposition .pos (.phenotype p_cataract)
  evidence := [
    { pmid := 31253878, year := 2019, kind := .mechanistic, polarity := .supports, note := "Second, lens lipid changes, such as accumulation of α-galactosyl glycosphingolipids may lead to cataract development." }
  ]

def st_ocularGlycosphingolipidDeposition_conjunctivalTelangiectasia : Statement where
  id := "st_ocularGlycosphingolipidDeposition_conjunctivalTelangiectasia"
  text := "ocular glycosphingolipid deposition raises conjunctival telangiectasia"
  claim := .effect s_ocularGlycosphingolipidDeposition .pos (.phenotype p_conjunctivalTelangiectasia)
  evidence := [
    { pmid := 42211051, year := 2026, kind := .review, polarity := .supports, note := "Gb3 accumulation in ocular tissues can cause conjunctival and retinal vascular tortuosity, aneurysmal-like changes, cornea verticillata, and cataracts." },
    { pmid := 42417999, year := 2027, kind := .review, polarity := .supports, note := "Additionally, Gb3 accumulation in conjunctival and retinal vessels leads to vascular tortuosity, observed in up to 90% of cases, along with lens opacities (Fabry cataract) and angiokeratomas [42, 43]." }
  ]

def st_cutaneousVascularGlycosphingolipidStorage_angiokeratomas : Statement where
  id := "st_cutaneousVascularGlycosphingolipidStorage_angiokeratomas"
  text := "cutaneous vascular glycosphingolipid storage raises angiokeratoma"
  claim := .effect s_cutaneousVascularGlycosphingolipidStorage .pos (.phenotype p_angiokeratomas)
  evidence := [
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Angiokeratomas are small, dark red or purple skin lesions that appear in the groin, hip, or periumbilical areas due to the lysosomal accumulation of glycosphingolipids in vascular endothelial cells [2,11]." }
  ]

def st_endoplasmicReticulumStressAndUnfoldedProteinResponse_innateImmuneActivationAndInflammation : Statement where
  id := "st_endoplasmicReticulumStressAndUnfoldedProteinResponse_innateImmuneActivationAndInflammation"
  text := "endoplasmic reticulum stress and unfolded protein response raises innate immune activation and inflammation"
  claim := .effect s_endoplasmicReticulumStressAndUnfoldedProteinResponse .pos (.phenotype s_innateImmuneActivationAndInflammation)
  evidence := [
    { pmid := 39978321, year := 2025, kind := .review, polarity := .supports, note := "Emergence of misfolded proteins may generate stress of the endoplasmic reticulum, leading to induction of the unfolded protein response (UPR). The UPR causes the release of pro-inflammatory cytokines and contributes to inflammatory status." }
  ]

def st_autophagyImpairment_proteinuria : Statement where
  id := "st_autophagyImpairment_proteinuria"
  text := "autophagy lowers proteinuria"
  claim := .effect s_autophagyImpairment .neg (.phenotype p_proteinuria)
  evidence := [
    { pmid := 39100494, year := 2024, kind := .inVitro, polarity := .supports, note := "Autophagy disruption may lead to the accumulation of misfolded proteins and damaged organelles within podocytes [79]. Consequently, this impairment may contribute to podocyte injury and the subsequent proteinuria, hallmark of kidney dysfunction [78]." }
  ]

def st_autophagyImpairment_chronicKidneyDisease : Statement where
  id := "st_autophagyImpairment_chronicKidneyDisease"
  text := "autophagy lowers chronic kidney disease"
  claim := .effect s_autophagyImpairment .neg (.phenotype p_chronicKidneyDisease)
  evidence := [
    { pmid := 34459017, year := 2021, kind := .review, polarity := .supports, note := "As an example, the Six2 (sine oculis‐related homeobox 2) promoter‐driven expression of Cre recombinase in Atg5fl / fl or Atg7fl / fl mice, which renders the entire nephron incompetent for autophagy, is accompanied by the detrimental remodeling of tubular and glomerular structures and leads to irreversible renal failure (Kawakami et al, 2015)." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "In the kidney, glycolipid deposition within podocytes and tubular cells, combined with inflammatory signaling, ER stress, and autophagy defects, promotes proteinuria, tubulointerstitial fibrosis, and progressive renal dysfunction." }
  ]

def st_innateImmuneActivationAndInflammation_renalGlycosphingolipidStorageAndPodocyteInjury : Statement where
  id := "st_innateImmuneActivationAndInflammation_renalGlycosphingolipidStorageAndPodocyteInjury"
  text := "innate immune activation and inflammation raises renal glycosphingolipid storage and podocyte injury"
  claim := .effect s_innateImmuneActivationAndInflammation .pos (.phenotype s_renalGlycosphingolipidStorageAndPodocyteInjury)
  evidence := [
    { pmid := 41714434, year := 2026, kind := .review, polarity := .supports, note := "Concomitantly, complement activation leads to the formation of the C5b-9 membrane attack complex, which forms a pore in the cell membrane, leading to cell lysis and death [137]. In podocytes, it disrupts cytoskeletal integrity and slit diaphragm function, leading to increased glomerular permeability and proteinuria [140]." },
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "Complement deposition within renal tissue has been documented in Fabry nephropathy, where C5b-9 membrane attack complex contributes to podocyte injury and proteinuria, linking complement dysregulation to glomerular dysfunction [18]." },
    { pmid := 41859161, year := 2026, kind := .review, polarity := .supports, note := "Complement activation, particularly through the membrane attack complex (MAC/C5b-9), drives podocyte damage and proteinuria; the alternative pathway is essential, as demonstrated by the absence of glomerular C5b-9 deposition and albuminuria in factor B-deficient mice (43, 44)." }
  ]

def st_innateImmuneActivationAndInflammation_vascularEndothelialGlycosphingolipidStorageAndDysfunction : Statement where
  id := "st_innateImmuneActivationAndInflammation_vascularEndothelialGlycosphingolipidStorageAndDysfunction"
  text := "innate immune activation and inflammation raises vascular endothelial glycosphingolipid storage and dysfunction"
  claim := .effect s_innateImmuneActivationAndInflammation .pos (.phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction)
  evidence := [
    { pmid := 40806187, year := 2025, kind := .review, polarity := .supports, note := "Another early sign of cardiac involvement is impaired myocardial perfusion, reflecting microvascular dysfunction driven by both storage and inflammation [133,140]." },
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "Concurrently, activation of innate immune pathways, particularly the TLR4/NF-κB axis, induces pro-inflammatory cytokine release and endothelial dysfunction, while complement activation and adaptive immune responses contribute to chronic inflammation and fibrosis." },
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "Moreover, Gb3 promotes cyclooxygenase-2 (COX-2) upregulation, enhancing endothelial inflammation and ROS production. This creates a positive feedback loop that further exacerbates endothelial dysfunction." },
    { pmid := 42450239, year := 2026, kind := .review, polarity := .supports, note := "Aging, inflammation, oxidative stress, impaired autophagy and other factors contribute significantly to ED development." },
    { pmid := 42589505, year := 2026, kind := .observational, polarity := .supports, note := "This endothelial injury is further amplified by the complement-mediated mechanisms described above, with elevated C3a and C5a promoting leukocyte recruitment and worsening vascular damage [11]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Accumulation of Gb3 in endothelial cells, together with oxidative and inflammatory stress, can impair nitric oxide (NO) bioavailability and disrupt vascular homeostasis, resulting in impaired vasodilation, increased vascular stiffness, and a pro-thrombotic and pro-inflammatory vascular environment." }
  ]

def st_innateImmuneActivationAndInflammation_fibrosisAndExtracellularMatrixRemodeling : Statement where
  id := "st_innateImmuneActivationAndInflammation_fibrosisAndExtracellularMatrixRemodeling"
  text := "innate immune activation and inflammation raises fibrosis and extracellular matrix remodeling"
  claim := .effect s_innateImmuneActivationAndInflammation .pos (.phenotype s_fibrosisAndExtracellularMatrixRemodeling)
  evidence := [
    { pmid := 22772564, year := 2012, kind := .review, polarity := .supports, note := "Here we discuss how key components of the innate and adaptive immune response contribute to the pathogenesis of fibrosis." },
    { pmid := 26982353, year := 2016, kind := .review, polarity := .supports, note := "Disturbances in macrophage function can lead to aberrant repair, such that uncontrolled production of inflammatory mediators and growth factors, deficient generation of anti-inflammatory macrophages, or failed communication between macrophages and epithelial cells, endothelial cells, fibroblasts, and stem or tissue progenitor cells all contribute to a state of persistent injury, and this could lead to the development of pathological fibrosis." },
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "Concurrently, activation of innate immune pathways, particularly the TLR4/NF-κB axis, induces pro-inflammatory cytokine release and endothelial dysfunction, while complement activation and adaptive immune responses contribute to chronic inflammation and fibrosis." },
    { pmid := 41997053, year := 2026, kind := .mechanistic, polarity := .supports, note := "These findings suggest that S100A8/A9 may drives M2 macrophage-mediated MMT via the TLR4/NF-κB pathway, thereby promoting renal fibrosis." },
    { pmid := 42346158, year := 2026, kind := .review, polarity := .supports, note := "These stimuli activate innate and adaptive immune cascades, notably the Toll-like receptors, the NF-κB pathway, and the NLRP3 inflammasome. This immune activation establishes a pro-inflammatory microenvironment that promotes fibroblast reprogramming, myocardial edema, and progressive fibrotic or fibro-fatty remodeling." },
    { pmid := 42622762, year := 2026, kind := .review, polarity := .supports, note := "Deposits act as danger-associated molecular patterns (DAMPs), engaging pattern recognition receptors (PRRs) and NLRP3 inflammasomes, leading to chronic cytokine and chemokine production, matrix metalloproteinase activation, fibrosis, and structural distortion [6, 9, 50, 99, 144, 145]." },
    { pmid := 42663285, year := 2026, kind := .review, polarity := .supports, note := "M2 macrophages, on the other hand, secrete TGF-β, which induces fibroblast proliferation, activation and myofibroblast differentiation, ultimately promoting fibrosis (109,110)." },
    { pmid := 42960445, year := 2026, kind := .review, polarity := .supports, note := "These findings support a feed-forward model in which tissue injury releases S100 ligands, receptor activation amplifies inflammation, and persistent inflammation accelerates fibrosis and vascular damage." }
  ]

def st_fibrosisAndExtracellularMatrixRemodeling_chronicKidneyDisease : Statement where
  id := "st_fibrosisAndExtracellularMatrixRemodeling_chronicKidneyDisease"
  text := "fibrosis and extracellular matrix remodeling raises chronic kidney disease"
  claim := .effect s_fibrosisAndExtracellularMatrixRemodeling .pos (.phenotype p_chronicKidneyDisease)
  evidence := [
    { pmid := 36334424, year := 2022, kind := .review, polarity := .supports, note := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage, as a result of sclerosis, fibrosis, apoptosis, inflammation, and endothelial dysfunction. Damage leads to renal dysfunction and end-stage renal disease; myocardial hypertrophy with heart failure and arrhythmias; ischemic stroke; neuropathic pain; skin lesions; intestinal ischemia and dysmotility; and hearing loss." },
    { pmid := 42278429, year := 2026, kind := .mechanistic, polarity := .supports, note := "Renal fibrosis is the final common pathway for the progression of CKD to end-stage renal disease, which can eventually lead to renal failure." },
    { pmid := 42346120, year := 2026, kind := .mechanistic, polarity := .supports, note := "Tubulointerstitial fibrosis (TIF) represents the final common pathway leading to end-stage renal disease (ESRD) in chronic kidney disease (CKD)." },
    { pmid := 42757157, year := 2026, kind := .review, polarity := .supports, note := "These mutually reinforcing mechanisms promote maladaptive tubular repair, progressive fibrosis, endothelial dysfunction, and further microvascular rarefaction, resulting in CKD progression and increased susceptibility to recurrent AKI, thereby establishing a self-perpetuating vicious cycle." }
  ]

def st_fibrosisAndExtracellularMatrixRemodeling_leftVentricularHypertrophy : Statement where
  id := "st_fibrosisAndExtracellularMatrixRemodeling_leftVentricularHypertrophy"
  text := "fibrosis and extracellular matrix remodeling raises left ventricular hypertrophy"
  claim := .effect s_fibrosisAndExtracellularMatrixRemodeling .pos (.phenotype p_leftVentricularHypertrophy)
  evidence := [
    { pmid := 33720773, year := 2021, kind := .review, polarity := .supports, note := "Cardiac fibrosis in patients with CKD is characterized by diffuse collagen deposition between capillaries and cardiomyocytes funneling into the maladaptive ventricular hypertrophy with subsequent dilatation of the heart." }
  ]

def st_fibrosisAndExtracellularMatrixRemodeling_cardiacArrhythmia : Statement where
  id := "st_fibrosisAndExtracellularMatrixRemodeling_cardiacArrhythmia"
  text := "fibrosis and extracellular matrix remodeling raises arrhythmia"
  claim := .effect s_fibrosisAndExtracellularMatrixRemodeling .pos (.phenotype p_cardiacArrhythmia)
  evidence := [
    { pmid := 42385210, year := 2026, kind := .observational, polarity := .supports, note := "Third, the patient's age (72 years) represents a potential confounder, as age‐related atrial fibrosis may have contributed to the electrophysiologic substrate for advanced interatrial block." },
    { pmid := 42783044, year := 2026, kind := .review, polarity := .supports, note := "Patient-specific computational models, or digital twins, offer a promising digital representation of valve–ventricle biomechanics and enable prediction of fibrosis-induced arrhythmogenesis." },
    { pmid := 42872427, year := 2026, kind := .review, polarity := .supports, note := "The pathogenesis of ventricular arrhythmias involves fibrosis of normal conduction pathways as well as alterations in ion channels and increased calcium sensitivity secondary to genetic variants.14,61" },
    { pmid := 42992109, year := 2026, kind := .observational, polarity := .supports, note := "The efficacy of ERT may be limited once significant cardiac fibrosis has developed, as fibrosis is a substrate for VT and poses challenges for management." },
    { pmid := 43105511, year := 2026, kind := .review, polarity := .supports, note := "Myocardial fibrosis is an important structural substrate for VA in DCM. Fibrosis alters the electrophysiological properties of myocardial tissue: collagen deposition increases anisotropy of electrical conduction, causes local conduction slowing, and forms re-entrant circuits, which are classic mechanisms sustaining ventricular tachycardia and fibrillation (46)." }
  ]

def st_renalMicrovascularEndothelialGlycosphingolipidStorage_proteinuria : Statement where
  id := "st_renalMicrovascularEndothelialGlycosphingolipidStorage_proteinuria"
  text := "renal microvascular endothelial glycosphingolipid storage raises proteinuria"
  claim := .effect s_renalMicrovascularEndothelialGlycosphingolipidStorage .pos (.phenotype p_proteinuria)
  evidence := [
    { pmid := 38370571, year := 2024, kind := .review, polarity := .supports, note := "In the kidney, the progressive deposition of Gb3 in podocytes, tubular epithelial cells, mesangial cells, glomerular, and vascular endothelial cells leads to proteinuria and a progressive decline in renal function, ultimately resulting in terminal renal failure [1]." },
    { pmid := 40725422, year := 2025, kind := .mechanistic, polarity := .supports, note := "In human Fabry disease, Gb3 primarily accumulates in glomerular podocytes, endothelial cells, and mesangial cells, leading to proteinuria, progressive glomerulosclerosis, and decline in glomerular filtration rate." },
    { pmid := 42430296, year := 2026, kind := .review, polarity := .supports, note := "The condition is defined by ongoing lysosomal Gb3 deposition within podocytes and across endothelial, epithelial, and tubular cell populations, resulting in proteinuria and declining glomerular filtration rate (GFR) that ultimately progress toward renal failure and end-stage renal disease (ESRD) in at least 50% of patients by the age of 53 [2, 5, 6, 10, 13, 14]." },
    { pmid := 42452673, year := 2026, kind := .review, polarity := .supports, note := "Similarly, Fabry disease, an X-linked lysosomal storage disorder caused by deficient α-galactosidase A activity, results in glycosphingolipid accumulation in podocytes, tubular epithelial cells, endothelial cells, and vascular smooth muscle cells, causing albuminuria, progressive renal dysfunction, and systemic cardiovascular and neurological involvement [13]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Likewise, renal involvement results from progressive glycolipid deposition in podocytes, mesangial cells, glomerular endothelial cells, and tubular epithelial cells, causing proteinuria, chronic kidney disease, and, in untreated patients, end-stage renal disease." },
    { pmid := 42871784, year := 2027, kind := .review, polarity := .supports, note := "Fabry disease, an X-linked lysosomal storage disorder caused by galactosidase alpha (GLA) variants, exemplifies systemic metabolic nephropathies.124 Deficient α-galactosidase A activity leads to globotriaosylceramide (Gb3) accumulation in podocytes, vascular endothelial cells, and tubular epithelia, manifesting as proteinuria, progressive CKD, and characteristic podocyte vacuolization on biopsy.125 Renal involvement often precedes cardiomyopathy or stroke, with males developing ESKD by age 42 on average." }
  ]

def st_mitochondrialDysfunctionAndOxidativeStress_proteinuria : Statement where
  id := "st_mitochondrialDysfunctionAndOxidativeStress_proteinuria"
  text := "mitochondrial dysfunction and oxidative stress raises proteinuria"
  claim := .effect s_mitochondrialDysfunctionAndOxidativeStress .pos (.phenotype p_proteinuria)
  evidence := [
    { pmid := 35457062, year := 2022, kind := .review, polarity := .supports, note := "Lyso-Gb3 was shown to cause podocyte loss and foot process effacement leading to albuminuria due to receptor interacting protein kinase 3 (RIPK3)-induced cytoskeleton remodeling and ROS generation [72]." },
    { pmid := 41323976, year := 2025, kind := .review, polarity := .supports, note := "Hyperglycemia and metabolic disturbances induce excess ROS, which directly damage podocytes, mesangial cells, and endothelial cells, disrupting the filtration barrier and causing proteinuria (41)." },
    { pmid := 41463452, year := 2025, kind := .review, polarity := .supports, note := "Our prior research demonstrated that mitochondrial dysfunction in podocytes contributes to podocyte apoptosis and proteinuria formation in DKD, and enhancing mitochondrial recovery can effectively mitigate podocyte apoptosis and proteinuria [28]." },
    { pmid := 41750548, year := 2026, kind := .review, polarity := .supports, note := "This review underscores the pivotal role of oxidative stress in the pathophysiology of Fabry disease, arising as a downstream consequence of glycosphingolipid (Gb3 and lyso-Gb3) accumulation. This process contributes to mitochondrial dysfunction, activation of NADPH oxidases, impairment of antioxidant defenses, and initiation of inflammatory pathways, ultimately leading to multi-organ involvement, including cardiac (left ventricular hypertrophy, arrhythmias), renal (proteinuria, progressive nephropathy), and neurological (neuropathic pain, cerebrovascular events) manifestations." }
  ]

def st_cardiacArrhythmia_congestiveHeartFailure : Statement where
  id := "st_cardiacArrhythmia_congestiveHeartFailure"
  text := "arrhythmia raises congestive heart failure"
  claim := .effect p_cardiacArrhythmia .pos (.phenotype p_congestiveHeartFailure)
  evidence := [
    { pmid := 39995634, year := 2025, kind := .observational, polarity := .supports, note := "In addition, atrial fibrillation occurred because of cardiac conduction defects, resulting in heart failure symptoms, and pulmonary vein isolation was performed using catheter ablation." },
    { pmid := 40804726, year := 2025, kind := .review, polarity := .supports, note := "Bradyarrhythmias can cause syncope, light-headedness/dizziness and near syncope, CHF, exercise intolerance, fatigue, and confusional states [62], and FD is known to be associated with significant impairment (linked to bradycardia and diastolic dysfunction) of exercise tolerance [63]." },
    { pmid := 41659041, year := 2026, kind := .review, polarity := .supports, note := "Even if advanced, catheter ablation may be worth attempting once for AF/AFL/AT causing heart failure or accompanied by palpitations (Figure 2)." },
    { pmid := 42074815, year := 2026, kind := .review, polarity := .supports, note := "Maintaining sinus rhythm is a particularly important therapeutic target, as the onset of AF in patients with HOCM significantly increases the risk of thromboembolic events, worsens heart failure symptoms, and leads to hemodynamic deterioration and unfavorable prognosis among these patients." }
  ]

end BioLean.Diseases.FabryDisease
