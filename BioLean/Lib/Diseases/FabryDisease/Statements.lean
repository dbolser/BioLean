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
    { pmid := 42212514, year := 2026, kind := .inVitro, polarity := .supports, note := "Persistent α-galactosidase A depletion results in sustained intracellular Gb3 accumulation and reduced cell viability, with associated lysosomal storage abnormalities in renal epithelial cells (Schumann et al., 2021; Thomaidis et al., 2009)." },
    { pmid := 42415116, year := 2026, kind := .observational, polarity := .supports, note := "These variants result in reduced or absent α-GAL enzymatic activity, leading to the progressive accumulation of sphingolipids, predominantly globotriaosylceramide (Gb3), within various tissues and body fluids [1]." },
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) results in the complete absence or partial deficiency of the alpha-galactosidase A enzyme, leading to accumulation of various glycosphingolipids, including globotriaosylceramide (Gb3) and globotriaosyl-sphingosine (Lyso-Gb3), in both plasma and tissue lysosomes [1,2]." },
    { pmid := 42903206, year := 2026, kind := .observational, polarity := .supports, note := "Deficiency of α-GalA leads to progressive accumulation of Gb3 (globotriaosylceramide) and its deacylated derivative, Lyso-Gb3 (globotriaosylsphingosine), in various cell types (3), resulting in a multisystemic disorder characterized by renal, cardiac, and cerebrovascular complications and reduced life expectancy (4)." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "The lack of AGAL activity leads to the progressive intracellular accumulation of glycosphingolipids—globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso‐Gb3)—within lysosomes of multiple cell types, including vascular endothelial cells, smooth muscle cells, cardiomyocytes, renal cells and nerve cells [1, 2]." },
    { pmid := 43027371, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) is a rare, X-linked, lysosomal storage disease caused by pathogenic variants in the galactosidase alpha (GLA) gene leading to absent or reduced activity of α-galactosidase A (α-Gal A). The direct consequence is a systemic intracellular accumulation of the neutral glycosphingolipid globotriaosylceramide (Gb3) and of its deacylated derivative globotriaosylsphingosine (Lyso-Gb3) [1,2]." },
    { pmid := 43089385, year := 2026, kind := .observational, polarity := .supports, note := "These variants may disrupt the catalytic center or impair protein folding and stability, leading to reduced α-Gal A activity. This results in accumulation of globotriaosylceramide (Gb3) in multiple tissues, predominantly in vascular endothelial cells, but also in podocytes, cardiomyocytes, vascular smooth muscle cells, and neurons, with elevated plasma levels of its deacylated form, lyso-Gb3 [1,2]." }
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

def st_lysosomalGb3AndLysoGb3Accumulation_tissueSpecificGlycosphingolipidStorage : Statement where
  id := "st_lysosomalGb3AndLysoGb3Accumulation_tissueSpecificGlycosphingolipidStorage"
  text := "lysosomal gb3 and lyso-gb3 accumulation raises tissue-specific glycosphingolipid storage"
  claim := .effect s_lysosomalGb3AndLysoGb3Accumulation .pos (.phenotype s_tissueSpecificGlycosphingolipidStorage)
  evidence := [
    { pmid := 42212514, year := 2026, kind := .review, polarity := .supports, note := "In the kidney, the resulting lysosomal accumulation of glycosphingolipids, particularly globotriaosylceramide (Gb3), occurs in key renal cell types, including podocytes, glomerular endothelial cells and tubular epithelial cells, which are illustrated in the anatomical context of the nephron in Fig. 1 (Najafian et al., 2020; Ortiz et al., 2018; Tondel et al., 2015)." },
    { pmid := 42614830, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease (FD) results in the complete absence or partial deficiency of the alpha-galactosidase A enzyme, leading to accumulation of various glycosphingolipids, including globotriaosylceramide (Gb3) and globotriaosyl-sphingosine (Lyso-Gb3), in both plasma and tissue lysosomes [1,2]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Reduced or absent α-GalA activity impairs the degradation of glycosphingolipids, resulting primarily in lysosomal accumulation of globotriaosylceramide (Gb3) and increased levels of its soluble deacylated derivative, globotriaosylsphingosine (lyso-Gb3), a bioactive metabolite and established biomarker of disease burden [1,2,3]. Progressive substrate accumulation affects multiple cell types, including endothelial cells, cardiomyocytes, podocytes, neurons, and immune cells, ultimately leading to multisystemic tissue injury." },
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "The lack of AGAL activity leads to the progressive intracellular accumulation of glycosphingolipids—globotriaosylceramide (Gb3) and its deacylated derivative globotriaosylsphingosine (lyso‐Gb3)—within lysosomes of multiple cell types, including vascular endothelial cells, smooth muscle cells, cardiomyocytes, renal cells and nerve cells [1, 2]." }
  ]

def st_lysosomalGb3AndLysoGb3Accumulation_innateImmuneActivationAndInflammation : Statement where
  id := "st_lysosomalGb3AndLysoGb3Accumulation_innateImmuneActivationAndInflammation"
  text := "lysosomal gb3 and lyso-gb3 accumulation raises innate immune activation and inflammation"
  claim := .effect s_lysosomalGb3AndLysoGb3Accumulation .pos (.phenotype s_innateImmuneActivationAndInflammation)
  evidence := [
    { pmid := 39978321, year := 2025, kind := .review, polarity := .supports, note := "It has been demonstrated that intralysosomal accumulation of Gb3 and LysoGb3 triggers an inflammatory response." }
  ]

-- st_tissueSpecificGlycosphingolipidStorage_renalGlycosphingolipidStorageAndPodocyteInjury: no sound quote, no statement.

-- st_tissueSpecificGlycosphingolipidStorage_renalMicrovascularEndothelialGlycosphingolipidStorage: no sound quote, no statement.

-- st_tissueSpecificGlycosphingolipidStorage_cardiomyocyteGlycosphingolipidStorage: no sound quote, no statement.

def st_tissueSpecificGlycosphingolipidStorage_vascularEndothelialGlycosphingolipidStorageAndDysfunction : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_vascularEndothelialGlycosphingolipidStorageAndDysfunction"
  text := "tissue-specific glycosphingolipid storage raises vascular endothelial glycosphingolipid storage and dysfunction"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "Fabry disease (FD, OMIM 301500) [1,2] is a devastating, progressive inborn error of metabolism with, particularly in the early stages, important roles being played by cellular dysfunction and microvascular pathology induced by lysosomal glycosphingolipid deposition [3]." },
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "The accumulation of glycosphingolipids within endothelial and vascular smooth muscle cells promotes endothelial activation, oxidative stress, impaired nitric oxide bioavailability and progressive microvascular dysfunction, ultimately leading to tissue hypoperfusion and organ damage." },
    { pmid := 42450239, year := 2026, kind := .review, polarity := .supports, note := "Interestingly, the endothelial dysfunction observed in FD is primarily due to Gb3 accumulation and not α-galactosidase A deficiency [86]." },
    { pmid := 42738907, year := 2026, kind := .review, polarity := .supports, note := "Accumulation of Gb3 in endothelial cells, together with oxidative and inflammatory stress, can impair nitric oxide (NO) bioavailability and disrupt vascular homeostasis, resulting in impaired vasodilation, increased vascular stiffness, and a pro-thrombotic and pro-inflammatory vascular environment." },
    { pmid := 43089385, year := 2026, kind := .observational, polarity := .supports, note := "Accumulation of Gb3 in endothelial cells, vascular smooth muscle cells and pericytes is thought to cause endothelial dysfunction, impaired nitric oxide-dependent vasoregulation, oxidative stress and a prothrombotic state [25]." }
  ]

def st_tissueSpecificGlycosphingolipidStorage_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage : Statement where
  id := "st_tissueSpecificGlycosphingolipidStorage_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage"
  text := "tissue-specific glycosphingolipid storage raises peripheral small-fiber and autonomic glycosphingolipid storage"
  claim := .effect s_tissueSpecificGlycosphingolipidStorage .pos (.phenotype s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage)
  evidence := [
    { pmid := 38203231, year := 2023, kind := .review, polarity := .supports, note := "While Gb3 deposits have been observed in ganglion locations, explaining the autonomic and peripheral nervous system involvement [32], no definitive evidence of Gb3 deposits in central neurons has been reported." },
    { pmid := 41134821, year := 2025, kind := .mechanistic, polarity := .supports, note := "A study in a Fabry mouse model suggested that Gb3 accumulation in DRG impairs neuronal integrity and ion channel function, causing pain and small fiber pathology in Fabry disease [4]." },
    { pmid := 42725114, year := 2026, kind := .observational, polarity := .supports, note := "In the peripheral nervous system, GL3 deposits in the autonomic and dorsal root ganglia disrupt the function of voltage-gated ion channels and small nerve fibers (Michaud et al., 2020)." }
  ]

-- st_tissueSpecificGlycosphingolipidStorage_ocularGlycosphingolipidDeposition: no sound quote, no statement.

-- st_tissueSpecificGlycosphingolipidStorage_cutaneousVascularGlycosphingolipidStorage: no sound quote, no statement.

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
    { pmid := 40045253, year := 2025, kind := .mechanistic, polarity := .supports, note := "While lower levels of attrition (~ 20%) result in persistent albuminuria without scarring, evidence from genetically generated glomerulosclerosis rodent models indicated that podocyte loss surpassing a threshold of 40% causes irreversible disease development and progression [21]." },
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

-- st_renalGlycosphingolipidStorageAndPodocyteInjury_renalGlobotriaosylceramideInclusions: no sound quote, no statement.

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
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "In classically affected individuals, progressive glycosphingolipid accumulation, particularly in the vascular endothelium, leads to manifestations including angiokeratoma, acroparesthesia, gastrointestinal symptoms, and corneal opacities during childhood or adolescence. With advancing age, the progressive vascular involvement results in renal insufficiency, cardiac disease, and strokes (6)." }
  ]

def st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_transientIschemicAttack : Statement where
  id := "st_vascularEndothelialGlycosphingolipidStorageAndDysfunction_transientIschemicAttack"
  text := "vascular endothelial glycosphingolipid storage and dysfunction raises transient ischemic attack"
  claim := .effect s_vascularEndothelialGlycosphingolipidStorageAndDysfunction .pos (.phenotype p_transientIschemicAttack)
  evidence := [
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

-- st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_acroparesthesia: no sound quote, no statement.

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_neuropathicPain : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_neuropathicPain"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises pain"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_neuropathicPain)
  evidence := [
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
    { pmid := 42725114, year := 2026, kind := .observational, polarity := .supports, note := "Fabry disease primarily affects sensory and autonomic fibers, resulting in burning pain, heat intolerance, and altered sweating due to degeneration of small myelinated Aδ and unmyelinated C fibers, while motor fibers are typically preserved." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abdominalPain : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abdominalPain"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises abdominal pain"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_abdominalPain)
  evidence := [
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]." }
  ]

-- st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_nauseaAndVomiting: no sound quote, no statement.

-- st_ocularGlycosphingolipidDeposition_corneaVerticillata: no sound quote, no statement.

-- st_ocularGlycosphingolipidDeposition_cornealOpacity: no sound quote, no statement.

-- st_ocularGlycosphingolipidDeposition_cataract: no sound quote, no statement.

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
    { pmid := 34459017, year := 2021, kind := .mechanistic, polarity := .supports, note := "As an example, the Six2 (sine oculis‐related homeobox 2) promoter‐driven expression of Cre recombinase in Atg5fl / fl or Atg7fl / fl mice, which renders the entire nephron incompetent for autophagy, is accompanied by the detrimental remodeling of tubular and glomerular structures and leads to irreversible renal failure (Kawakami et al, 2015)." }
  ]

def st_innateImmuneActivationAndInflammation_renalGlycosphingolipidStorageAndPodocyteInjury : Statement where
  id := "st_innateImmuneActivationAndInflammation_renalGlycosphingolipidStorageAndPodocyteInjury"
  text := "innate immune activation and inflammation raises renal glycosphingolipid storage and podocyte injury"
  claim := .effect s_innateImmuneActivationAndInflammation .pos (.phenotype s_renalGlycosphingolipidStorageAndPodocyteInjury)
  evidence := [
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "Complement deposition within renal tissue has been documented in Fabry nephropathy, where C5b-9 membrane attack complex contributes to podocyte injury and proteinuria, linking complement dysregulation to glomerular dysfunction [18]." },
    { pmid := 41859161, year := 2026, kind := .mechanistic, polarity := .supports, note := "Complement activation, particularly through the membrane attack complex (MAC/C5b-9), drives podocyte damage and proteinuria; the alternative pathway is essential, as demonstrated by the absence of glomerular C5b-9 deposition and albuminuria in factor B-deficient mice (43, 44)." }
  ]

def st_innateImmuneActivationAndInflammation_vascularEndothelialGlycosphingolipidStorageAndDysfunction : Statement where
  id := "st_innateImmuneActivationAndInflammation_vascularEndothelialGlycosphingolipidStorageAndDysfunction"
  text := "innate immune activation and inflammation raises vascular endothelial glycosphingolipid storage and dysfunction"
  claim := .effect s_innateImmuneActivationAndInflammation .pos (.phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction)
  evidence := [
    { pmid := 40806187, year := 2025, kind := .review, polarity := .supports, note := "Another early sign of cardiac involvement is impaired myocardial perfusion, reflecting microvascular dysfunction driven by both storage and inflammation [133,140]." },
    { pmid := 41827876, year := 2026, kind := .review, polarity := .supports, note := "Concurrently, activation of innate immune pathways, particularly the TLR4/NF-κB axis, induces pro-inflammatory cytokine release and endothelial dysfunction, while complement activation and adaptive immune responses contribute to chronic inflammation and fibrosis." },
    { pmid := 42589505, year := 2026, kind := .observational, polarity := .supports, note := "This endothelial injury is further amplified by the complement-mediated mechanisms described above, with elevated C3a and C5a promoting leukocyte recruitment and worsening vascular damage [11]." }
  ]

def st_innateImmuneActivationAndInflammation_fibrosisAndExtracellularMatrixRemodeling : Statement where
  id := "st_innateImmuneActivationAndInflammation_fibrosisAndExtracellularMatrixRemodeling"
  text := "innate immune activation and inflammation raises fibrosis and extracellular matrix remodeling"
  claim := .effect s_innateImmuneActivationAndInflammation .pos (.phenotype s_fibrosisAndExtracellularMatrixRemodeling)
  evidence := [
    { pmid := 22772564, year := 2012, kind := .review, polarity := .supports, note := "Here we discuss how key components of the innate and adaptive immune response contribute to the pathogenesis of fibrosis." },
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
    { pmid := 42346120, year := 2026, kind := .review, polarity := .supports, note := "Tubulointerstitial fibrosis (TIF) represents the final common pathway leading to end-stage renal disease (ESRD) in chronic kidney disease (CKD)." }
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
    { pmid := 42872427, year := 2026, kind := .review, polarity := .supports, note := "The pathogenesis of ventricular arrhythmias involves fibrosis of normal conduction pathways as well as alterations in ion channels and increased calcium sensitivity secondary to genetic variants.14,61" },
    { pmid := 42992109, year := 2026, kind := .observational, polarity := .supports, note := "The efficacy of ERT may be limited once significant cardiac fibrosis has developed, as fibrosis is a substrate for VT and poses challenges for management." },
    { pmid := 43105511, year := 2026, kind := .review, polarity := .supports, note := "Myocardial fibrosis is an important structural substrate for VA in DCM. Fibrosis alters the electrophysiological properties of myocardial tissue: collagen deposition increases anisotropy of electrical conduction, causes local conduction slowing, and forms re-entrant circuits, which are classic mechanisms sustaining ventricular tachycardia and fibrillation (46)." }
  ]

end BioLean.Diseases.FabryDisease
