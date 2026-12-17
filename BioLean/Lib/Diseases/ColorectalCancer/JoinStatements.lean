import BioLean
import BioLean.Lib.Diseases.ColorectalCancer.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/colorectal_cancer/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.ColorectalCancer

-- gene_AMER1_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_APC_wntAndRASPathwayCooperation : Statement where
  id := "gene_APC_wntAndRASPathwayCooperation"
  text := "APC lowers cooperative WNT and RAS/MAPK pathway activation"
  claim := .effect g_apc .neg (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 29872723, year := 2018, kind := .review, polarity := .supports, note := "A key event in the synergistic cooperation between Wnt/β-catenin and RAS-ERK pathways is a stabilization of both β-catenin and RAS especially mutant KRAS by APC loss, and pathological significance of this was indicated by correlation of increased β-catenin and RAS levels in human CRC where APC mutations occur as high as 90% of CRC patients." }
  ]

-- gene_AXIN2_emtLinkedInvasiveDissemination: no sound quote, no statement.

def gene_BMP2_emtLinkedInvasiveDissemination : Statement where
  id := "gene_BMP2_emtLinkedInvasiveDissemination"
  text := "BMP2 raises EMT-linked invasive dissemination"
  claim := .effect g_bmp2 .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 15110716, year := 2004, kind := .inVitro, polarity := .supports, note := "When BMP-2 protein was added to the 16-18 somite stage (ED 9.25) AV endocardial endothelium in culture, cushion mesenchymal cells were formed in the absence of AV myocardium, which invaded into collagen gels and expressed the mesenchymal marker, smooth muscle (SM) alpha-actin; whereas the endothelial marker, PECAM-1, was lost from the invaded cells." },
    { pmid := 19639199, year := 2009, kind := .inVitro, polarity := .supports, note := "Interestingly, in highly metastatic mesenchymal colon carcinoma cells (CT26), blockade of BMP2 signaling by BMP2 siRNA prevented EMT, motility and invasiveness; rather, blockade of BMP2 signaling caused a mesenchymal-to-epithelial transition (MET)." },
    { pmid := 40288441, year := 2025, kind := .inVitro, polarity := .refutes, note := "Furthermore, BMP2 overexpression or rBMP2 treatment in HCT116, HT29, and CT26 cells effectively reversed CAF CM-induced cell invasion and migration (Figure 10C–H), indicating that CAF-derived PLN/β-catenin/GREM1 axis promoted CRC cell EMT by inhibiting BMP2 signaling." }
  ]

def gene_BMP4_angiogenicRemodeling : Statement where
  id := "gene_BMP4_angiogenicRemodeling"
  text := "BMP4 raises angiogenesis"
  claim := .effect g_bmp4 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 24013228, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Here, we showed that BMP4 paracrinically inhibited tumor angiogenesis via the induction of Thrombospondin-1 (TSP1), and consequently suppressed tumor growth in vivo." }
  ]

-- gene_BRAF_wntAndRASPathwayCooperation: no sound quote, no statement.

-- gene_BRCA1_angiogenicRemodeling: no sound quote, no statement.

-- gene_CTNNB1_wntAndRASPathwayCooperation: no sound quote, no statement.

-- gene_DUSP10_wntAndRASPathwayCooperation: no sound quote, no statement.

-- gene_EP300_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "ERBB2 raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_erbb2 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 23200669, year := 2013, kind := .inVitro, polarity := .supports, note := "HER2-mediated transformation of mammary epithelial cells activates the PI3K/AKT survival pathway [2]." },
    { pmid := 34663410, year := 2021, kind := .review, polarity := .supports, note := "Upregulated receptor tyrosine kinases (RTKs), including ERBB2, MET and IGF-1R, activate the PI3K/AKT axis or reactivate the ERK pathway independently of EGFR [73–76]." }
  ]

def gene_FBXO11_emtLinkedInvasiveDissemination : Statement where
  id := "gene_FBXO11_emtLinkedInvasiveDissemination"
  text := "FBXO11 lowers EMT-linked invasive dissemination"
  claim := .effect g_fbxo11 .neg (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 25827072, year := 2015, kind := .inVitro, polarity := .supports, note := "Overexpression of FBXO11 in mesenchymal cells reduces Snail protein abundance and cellular invasiveness." },
    { pmid := 39309441, year := 2024, kind := .inVitro, polarity := .supports, note := "Consistent with the EMT-promoting effect of NDR1, FBXO11 overexpression significantly suppressed the healing, migration and invasion of PC3 cells (Fig. 2J-L)." },
    { pmid := 39409891, year := 2024, kind := .inVitro, polarity := .supports, note := "Depletion of endogenous FBXO11 causes ZEB1 protein accumulation and EMT in A549 and H1299 cells, while overexpression of FBXO11 reduces ZEB1 protein abundance and cellular invasiveness." }
  ]

-- gene_FGFR2_angiogenicRemodeling: no sound quote, no statement.

def gene_FGFR3_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_FGFR3_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "FGFR3 raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_fgfr3 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 42337603, year := 2026, kind := .inVitro, polarity := .supports, note := "The results show that knockdown of FGFR3 attenuated PI3K/AKt pathway, while overexpression of FGFR3 activated PI3K/AKt pathway in CRC cells." }
  ]

-- gene_FLCN_pi3kAktMTORActivationUnderChemotherapeuticStress: no sound quote, no statement.

-- gene_NRAS_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_PIK3CA_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_PIK3CA_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "PIK3CA raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_pik3ca .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 23275335, year := 2013, kind := .inVitro, polarity := .supports, note := "p110α inhibition partially reduced B cell receptor (BCR)-dependent AKT activation and proliferation, and diminished survival supported by the cytokines BAFF and IL-4." },
    { pmid := 33318517, year := 2020, kind := .inVitro, polarity := .supports, note := "The PI3Kα selective inhibitor alpelisib blocked PI3K/AKT activation and inhibited spheroid growth, suggesting an essential role for the PI3Kα catalytic isoform." }
  ]

-- gene_PTGER4_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_SH2B3_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_SH2B3_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "SH2B3 lowers phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_sh2b3 .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 22028877, year := 2011, kind := .inVitro, polarity := .supports, note := "SH2B3 does so by repressing NGF-induced activation of PLCγ, MEK-ERK1/2 and PI3K-AKT pathways and the expression of Egr-1." },
    { pmid := 24704825, year := 2015, kind := .inVitro, polarity := .refutes, note := "LNK augmented the p-AKT and p-MAPK pathways, enhanced cell adhesion and slowed cell migration, and promoted the in vivo tumor growth in murine xenograft model." },
    { pmid := 27430239, year := 2016, kind := .mechanistic, polarity := .supports, note := "Platelet LNK deficiency increases myeloproliferative leukemia virus oncogene signaling and AKT activation, whereas cholesterol loading decreases SHIP-1 phosphorylation, acting convergently to increase AKT and platelet activation." },
    { pmid := 35589677, year := 2022, kind := .inVitro, polarity := .supports, note := "Together, these data show that SH2B3 binds to SHP2 to inhibit the SHP2/Grb2/PI3K/AKT signaling pathway." }
  ]

def gene_SMAD4_emtLinkedInvasiveDissemination : Statement where
  id := "gene_SMAD4_emtLinkedInvasiveDissemination"
  text := "SMAD4 lowers EMT-linked invasive dissemination"
  claim := .effect g_smad4 .neg (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 25264609, year := 2014, kind := .inVitro, polarity := .refutes, note := "Both invasion and migration were greatly diminished after knockdown of SMAD4 in the HPNE/shSMAD4 cells (p<0.001)." },
    { pmid := 30741461, year := 2019, kind := .inVitro, polarity := .refutes, note := "Here we found that knocked down SMAD4 could partially reverse TGF-β-induced migration, invasion, and EMT progression in the ESCC cell line EC-1." },
    { pmid := 42014683, year := 2026, kind := .inVitro, polarity := .supports, note := "Ectopic SMAD4 or 14-3-3σ promoted mesenchymal-to-epithelial transition (MET) and suppressed invasion, migration, and autophagy of CRC cells." }
  ]

-- gene_SMAD7_seedAndSoilMicroenvironmentSupport: no sound quote, no statement.

def gene_TGFBR2_angiogenicRemodeling : Statement where
  id := "gene_TGFBR2_angiogenicRemodeling"
  text := "TGFBR2 raises angiogenesis"
  claim := .effect g_tgfbr2 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 25333263, year := 2014, kind := .mechanistic, polarity := .supports, note := "By conditional knockout of TGF-β Receptor II (TβRII) and overexpression of a dominant negative Smad3 in prostate stromal cells in LNCaP DRS xenograft model, we have demonstrated that Smad3-mediated TGF-β signaling in prostate stroma promotes prostate tumor growth and angiogenesis [16, 18] and this stromal TGF-β action is partially mediated by Connective Tissue Growth Factor (CTGF) and Fibroblast Growth Factor 2 (FGF-2) signaling [17, 18]." }
  ]

end BioLean.Diseases.ColorectalCancer
