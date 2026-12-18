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

def gene_AXIN2_emtLinkedInvasiveDissemination : Statement where
  id := "gene_AXIN2_emtLinkedInvasiveDissemination"
  text := "AXIN2 raises EMT-linked invasive dissemination"
  claim := .effect g_axin2 .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 17072303, year := 2006, kind := .inVitro, polarity := .supports, note := "Here, we demonstrate that canonical Wnt signalling engages tumour cell dedifferentiation and tissue-invasive activity through an Axin2-dependent pathway that stabilizes the Snail1 zinc-transcription factor, a key regulator of normal and neoplastic EMT programmes." },
    { pmid := 29534875, year := 2018, kind := .mechanistic, polarity := .supports, note := "Moreover, the ability of ES to inhibit tumor growth and metastasis via Axin2 suppression was further supported in an HCT116-implanted orthotopic mouse model." }
  ]

def gene_BMP2_emtLinkedInvasiveDissemination : Statement where
  id := "gene_BMP2_emtLinkedInvasiveDissemination"
  text := "BMP2 raises EMT-linked invasive dissemination"
  claim := .effect g_bmp2 .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 15110716, year := 2004, kind := .inVitro, polarity := .supports, note := "When BMP-2 protein was added to the 16-18 somite stage (ED 9.25) AV endocardial endothelium in culture, cushion mesenchymal cells were formed in the absence of AV myocardium, which invaded into collagen gels and expressed the mesenchymal marker, smooth muscle (SM) alpha-actin; whereas the endothelial marker, PECAM-1, was lost from the invaded cells." },
    { pmid := 18184661, year := 2008, kind := .inVitro, polarity := .supports, note := "Using a biologically relevant model for TbetaRIII function, we demonstrate that BMP-2 specifically stimulates TbetaRIII-mediated epithelial to mesenchymal cell transformation." },
    { pmid := 19639199, year := 2009, kind := .inVitro, polarity := .supports, note := "Interestingly, in highly metastatic mesenchymal colon carcinoma cells (CT26), blockade of BMP2 signaling by BMP2 siRNA prevented EMT, motility and invasiveness; rather, blockade of BMP2 signaling caused a mesenchymal-to-epithelial transition (MET)." },
    { pmid := 24993644, year := 2014, kind := .inVitro, polarity := .refutes, note := "BMP2 was shown to suppress colon cancer cell migration and invasiveness as assessed by cell wound healing assay and Boyden chamber Transwell assay." },
    { pmid := 27708551, year := 2016, kind := .inVitro, polarity := .refutes, note := "Concordantly, lentiviral-mediated re-expression of BMP2 inhibited HCT116 CRC growth, sphere formation, clonogenic potential, cell migration, and sensitized CRC cells to 5-fluorouracil (5-FU) in vitro." },
    { pmid := 40288441, year := 2025, kind := .inVitro, polarity := .supports, note := "Knockdown of BMP2 and VEGFR2 reversed CAFs' CM induced EMT and angiogenesis effects, respectively (P < .01)." },
    { pmid := 40288441, year := 2025, kind := .inVitro, polarity := .refutes, note := "Furthermore, BMP2 overexpression or rBMP2 treatment in HCT116, HT29, and CT26 cells effectively reversed CAF CM-induced cell invasion and migration (Figure 10C–H), indicating that CAF-derived PLN/β-catenin/GREM1 axis promoted CRC cell EMT by inhibiting BMP2 signaling." },
    { pmid := 42366126, year := 2026, kind := .inVitro, polarity := .refutes, note := "These alterations in protein expression show that rhBMP-2 promotes a shift toward an epithelial phenotype, consistent with EMT suppression. Collectively, these findings show that rhBMP-2 inhibits CRC cell migration, at least in part, by modulating EMT-associated molecular pathways." }
  ]

def gene_BMP4_angiogenicRemodeling : Statement where
  id := "gene_BMP4_angiogenicRemodeling"
  text := "BMP4 raises angiogenesis"
  claim := .effect g_bmp4 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 24013228, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Here, we showed that BMP4 paracrinically inhibited tumor angiogenesis via the induction of Thrombospondin-1 (TSP1), and consequently suppressed tumor growth in vivo." }
  ]

-- gene_BRAF_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_BRCA1_angiogenicRemodeling : Statement where
  id := "gene_BRCA1_angiogenicRemodeling"
  text := "BRCA1 raises angiogenesis"
  claim := .effect g_brca1 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 23415688, year := 2013, kind := .mechanistic, polarity := .supports, note := "BRCA1 overexpression also improved capillary density and promoted blood flow restoration in mice subjected to hind-limb ischemia." }
  ]

-- gene_CTNNB1_wntAndRASPathwayCooperation: no sound quote, no statement.

-- gene_DUSP10_wntAndRASPathwayCooperation: no sound quote, no statement.

-- gene_EP300_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "ERBB2 raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_erbb2 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 23200669, year := 2013, kind := .inVitro, polarity := .supports, note := "HER2-mediated transformation of mammary epithelial cells activates the PI3K/AKT survival pathway [2]." },
    { pmid := 23811285, year := 2013, kind := .inVitro, polarity := .refutes, note := "The PI3K/AKT signaling pathway was demonstrated to be resistant to HER2 inhibition in SK-BR-3-LR cells." },
    { pmid := 34663410, year := 2021, kind := .review, polarity := .supports, note := "Upregulated receptor tyrosine kinases (RTKs), including ERBB2, MET and IGF-1R, activate the PI3K/AKT axis or reactivate the ERK pathway independently of EGFR [73–76]." }
  ]

def gene_FBXO11_emtLinkedInvasiveDissemination : Statement where
  id := "gene_FBXO11_emtLinkedInvasiveDissemination"
  text := "FBXO11 lowers EMT-linked invasive dissemination"
  claim := .effect g_fbxo11 .neg (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 25827072, year := 2015, kind := .inVitro, polarity := .supports, note := "Overexpression of FBXO11 in mesenchymal cells reduces Snail protein abundance and cellular invasiveness." },
    { pmid := 29278851, year := 2018, kind := .inVitro, polarity := .refutes, note := "Mechanistically, FBXO11 obviously facilitated epithelial-mesenchymal transition (EMT) process as suggested by immunoblotting and immunofluorescence data." },
    { pmid := 39309441, year := 2024, kind := .inVitro, polarity := .supports, note := "Consistent with the EMT-promoting effect of NDR1, FBXO11 overexpression significantly suppressed the healing, migration and invasion of PC3 cells (Fig. 2J-L)." },
    { pmid := 39409891, year := 2024, kind := .inVitro, polarity := .supports, note := "Depletion of endogenous FBXO11 causes ZEB1 protein accumulation and EMT in A549 and H1299 cells, while overexpression of FBXO11 reduces ZEB1 protein abundance and cellular invasiveness." }
  ]

def gene_FGFR2_angiogenicRemodeling : Statement where
  id := "gene_FGFR2_angiogenicRemodeling"
  text := "FGFR2 raises angiogenesis"
  claim := .effect g_fgfr2 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 22701813, year := 2012, kind := .review, polarity := .supports, note := "its specific ligand, FGF7, enhanced angiogenesis and adhesion to type-IV collagen via FGFR2 IIIb in CRC." }
  ]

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
    { pmid := 17284614, year := 2007, kind := .mechanistic, polarity := .supports, note := "Newly developed single-cell immunostaining demonstrated significant enhancement of both p38 MAPK inactivation and STAT5 and Akt activation in Lnk-deficient HSCs after stimulation with TPO." },
    { pmid := 22028877, year := 2011, kind := .inVitro, polarity := .supports, note := "SH2B3 does so by repressing NGF-induced activation of PLCγ, MEK-ERK1/2 and PI3K-AKT pathways and the expression of Egr-1." },
    { pmid := 24704825, year := 2015, kind := .inVitro, polarity := .refutes, note := "LNK augmented the p-AKT and p-MAPK pathways, enhanced cell adhesion and slowed cell migration, and promoted the in vivo tumor growth in murine xenograft model." },
    { pmid := 27430239, year := 2016, kind := .mechanistic, polarity := .supports, note := "Platelet LNK deficiency increases myeloproliferative leukemia virus oncogene signaling and AKT activation, whereas cholesterol loading decreases SHIP-1 phosphorylation, acting convergently to increase AKT and platelet activation." },
    { pmid := 28526415, year := 2017, kind := .inVitro, polarity := .refutes, note := "LNK specific siRNA further decreased the Akt Ser-473 phosphorylation reduced by palmitate and located on upstream of Bax and cytochrome C." },
    { pmid := 33495419, year := 2021, kind := .inVitro, polarity := .supports, note := "LNK overexpression in KGN cells inhibited insulin-induced AKT/FOXO3 signaling pathway, causing nucleus translocation of FOXO3 and promoting granulosa cell apoptosis." },
    { pmid := 35589677, year := 2022, kind := .inVitro, polarity := .supports, note := "Together, these data show that SH2B3 binds to SHP2 to inhibit the SHP2/Grb2/PI3K/AKT signaling pathway." }
  ]

def gene_SMAD4_emtLinkedInvasiveDissemination : Statement where
  id := "gene_SMAD4_emtLinkedInvasiveDissemination"
  text := "SMAD4 lowers EMT-linked invasive dissemination"
  claim := .effect g_smad4 .neg (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 25264609, year := 2014, kind := .inVitro, polarity := .refutes, note := "Both invasion and migration were greatly diminished after knockdown of SMAD4 in the HPNE/shSMAD4 cells (p<0.001)." },
    { pmid := 29483830, year := 2018, kind := .review, polarity := .refutes, note := "When knocking down SMAD4 in mammary gland epithelial cell NMuMG, the TGF-β induced EMT was potently blocked with the failure of E-cadherin reduction and N-cadherin induction, as well as morphologic transformation 97." },
    { pmid := 30741461, year := 2019, kind := .inVitro, polarity := .refutes, note := "Here we found that knocked down SMAD4 could partially reverse TGF-β-induced migration, invasion, and EMT progression in the ESCC cell line EC-1." },
    { pmid := 36991117, year := 2023, kind := .mechanistic, polarity := .refutes, note := "Furthermore, we emphasized that PRMT5 interacting and methylating SMAD4 was required for TGF-β1-induced epithelial-mesenchymal transition (EMT) and colorectal cancer (CRC) metastasis, and SMAD4 R361 mutation diminished PRMT5 and TGF-β1-induced metastasis." },
    { pmid := 42014683, year := 2026, kind := .inVitro, polarity := .supports, note := "Ectopic SMAD4 or 14-3-3σ promoted mesenchymal-to-epithelial transition (MET) and suppressed invasion, migration, and autophagy of CRC cells." }
  ]

-- gene_SMAD7_seedAndSoilMicroenvironmentSupport: no sound quote, no statement.

def gene_TGFBR2_angiogenicRemodeling : Statement where
  id := "gene_TGFBR2_angiogenicRemodeling"
  text := "TGFBR2 raises angiogenesis"
  claim := .effect g_tgfbr2 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 25333263, year := 2014, kind := .mechanistic, polarity := .supports, note := "By conditional knockout of TGF-β Receptor II (TβRII) and overexpression of a dominant negative Smad3 in prostate stromal cells in LNCaP DRS xenograft model, we have demonstrated that Smad3-mediated TGF-β signaling in prostate stroma promotes prostate tumor growth and angiogenesis [16, 18] and this stromal TGF-β action is partially mediated by Connective Tissue Growth Factor (CTGF) and Fibroblast Growth Factor 2 (FGF-2) signaling [17, 18]." },
    { pmid := 27080303, year := 2016, kind := .mechanistic, polarity := .supports, note := "Further study showed that miR-17~92 inhibited the progression of CRC via suppressing tumor angiogenesis through targeting multiple tumor angiogenesis-inducing genes, TGFBR2, HIF1α, and VEGFA in vivo and in vitro." }
  ]

def drug_bevacizumab_angiogenicRemodeling : Statement where
  id := "drug_bevacizumab_angiogenicRemodeling"
  text := "bevacizumab lowers tumour angiogenesis (VEGF-A inhibitor (monoclonal antibody that binds VEGF-A))"
  claim := .effect bevacizumab .neg (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 14745444, year := 2004, kind := .observational, polarity := .supports, note := "Here we show here that a single infusion of the VEGF-specific antibody bevacizumab decreases tumor perfusion, vascular volume, microvascular density, interstitial fluid pressure and the number of viable, circulating endothelial and progenitor cells, and increases the fraction of vessels with pericyte coverage in rectal carcinoma patients." },
    { pmid := 27571927, year := 2016, kind := .observational, polarity := .supports, note := "Genes associated with the neo-vasculature, which reflect VEGF downstream signalling activity were significantly decreased at both on-treatment time points in all patients (Fig. 2), confirming anti-angiogenic activity of bevacizumab12." },
    { pmid := 41181630, year := 2025, kind := .review, polarity := .supports, note := "The core mechanism of action lies in the binding of bevacizumab to VEGF with high affinity, blocking the interaction between VEGF and receptors on the surface of endothelial cells, thereby effectively inhibiting tumor angiogenesis (6,7)." },
    { pmid := 41480214, year := 2025, kind := .observational, polarity := .supports, note := "Bevacizumab, as the first United States Food And Drug Administration-approved humanized monoclonal antibody against VEGF, competitively binds to VEGF receptors on the surface of vascular endothelial cells, effectively inhibits VEGF activity, thereby hindering endothelial cell proliferation and inhibiting angiogenesis, exerting a significant anti-tumor effect[18,19]." },
    { pmid := 42019900, year := 2026, kind := .mechanistic, polarity := .supports, note := "The overexpression of vascular endothelial growth factor (VEGF) is considered a significant cause of hyaline cartilage repair failure, while bevacizumab, a commonly used clinical VEGF inhibitor, exhibits a potent anti-angiogenic effect." },
    { pmid := 42255214, year := 2026, kind := .review, polarity := .supports, note := "Ferrara et al. (6) established a nude mouse model of colorectal cancer xenografts and administered bevacizumab. They found that bevacizumab significantly reduced microvessel density in the tumor tissue and inhibited colorectal cancer metastasis." },
    { pmid := 42429583, year := 2026, kind := .mechanistic, polarity := .supports, note := "A 33.3% reduction in vessel density at 3 weeks following bevacizumab treatment was observed in angiogenesis-type CRLMs (untreated, 15.66% ± 4.38 vs treated at 3 weeks, 10.44% ± 4.91; P = .047), with no evidence of a difference in vessel co-option-type CRLMs (untreated, 31.44% ± 6.95 vs treated at 3 weeks, 28.82% ± 3.56; P = .56)." },
    { pmid := 42981239, year := 2026, kind := .observational, polarity := .supports, note := "Bevacizumab, a humanized monoclonal antibody, inhibits tumor angiogenesis by targeting the vascular endothelial growth factor (VEGF) signaling pathway [20]." }
  ]

def drug_aflibercept_angiogenicRemodeling : Statement where
  id := "drug_aflibercept_angiogenicRemodeling"
  text := "aflibercept lowers tumour angiogenesis (VEGF trap (decoy receptor binding VEGF-A, VEGF-B and PlGF))"
  claim := .effect aflibercept .neg (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 42060355, year := 2026, kind := .review, polarity := .supports, note := "Intravitreal Aflibercept has been safe and effective, showing favorable functional and anatomical outcomes in AMD, DME, RVO, and myopic CNVM. Its mechanism of action: It binds to VEGF-A, VEGF-B, and PlGF and inhibits pathological angiogenesis, endothelial proliferation, and neovascularization." },
    { pmid := 42511923, year := 2026, kind := .review, polarity := .supports, note := "The anti-EMT, anti-MMP, and anti-Wnt phytochemicals act on molecular nodes that are exploited by current and emerging mCRC-targeted agents: bevacizumab and aflibercept (which restrict not only angiogenesis but also VEGF-driven invasion of liver sinusoids), regorafenib (which blocks PDGFRβ on stromal pericytes and TIE-2 on endothelial cells, both critical for the EMT–stromal interface), and the developmental Wnt/β-catenin and TGF-β inhibitors entering clinical trials in mCRC." }
  ]

def drug_fruquintinib_angiogenicRemodeling : Statement where
  id := "drug_fruquintinib_angiogenicRemodeling"
  text := "fruquintinib lowers tumour angiogenesis (VEGFR-1/2/3 tyrosine-kinase inhibitor)"
  claim := .effect fruquintinib .neg (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 42533327, year := 2026, kind := .inVitro, polarity := .supports, note := "Fruquintinib inhibited tube formation in both HUVECs and HDLECs." },
    { pmid := 42765734, year := 2026, kind := .review, polarity := .supports, note := "Separate assays confirmed that fruquintinib is able to inhibit endothelial cell proliferation in human umbilical vein endothelial cells (HUVECs) and human lymphatic endothelial cells, as well as tubule formation in HUVECs [1]." },
    { pmid := 43016036, year := 2026, kind := .review, polarity := .supports, note := "Fruquintinib is a selective, oral inhibitor of vascular endothelial growth factor receptors (‐1, ‐2, and ‐3), which restricts tumor growth and progression through inhibition of angiogenesis [1]." }
  ]

def drug_regorafenib_angiogenicRemodeling : Statement where
  id := "drug_regorafenib_angiogenicRemodeling"
  text := "regorafenib lowers tumour angiogenesis (multikinase inhibitor with anti-angiogenic VEGFR-1/2/3 activity)"
  claim := .effect regorafenib .neg (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 21170960, year := 2011, kind := .mechanistic, polarity := .supports, note := "The antiangiogenic effect of regorafenib was demonstrated in vivo by dynamic contrast-enhanced magnetic resonance imaging. Regorafenib administered once orally at 10 mg/kg significantly decreased the extravasation of Gadomer in the vasculature of rat GS9L glioblastoma tumor xenografts." },
    { pmid := 41517566, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, regorafenib functions as a competitive ATP-binding inhibitor that simultaneously disrupts angiogenesis, oncogenic signaling, and metastatic processes [106]. Inhibition of VEGFR and TIE2 reduces endothelial cell proliferation, migration, and vessel maturation, thereby suppressing tumor angiogenesis and inducing vascular normalization [107]." },
    { pmid := 41551762, year := 2026, kind := .mechanistic, polarity := .supports, note := "From the perspective of its mechanism of action, REG exerts anti-tumor effects through multiple pathways. Its potent anti-angiogenic effect significantly disrupts tumor blood and oxygen supply, while the drug can also directly induce tumor cell apoptosis and cell cycle arrest." },
    { pmid := 42538573, year := 2026, kind := .mechanistic, polarity := .supports, note := "Similar patterns have been observed with direct anti-angiogenic agents: in a VEGFR2-targeted CEUS study monitoring regorafenib, WiAUC was significantly lower in treated tumors compared to controls, with CD31 staining showing > 60% lower CD31 expression [36]." },
    { pmid := 42602254, year := 2026, kind := .mechanistic, polarity := .supports, note := "Regorafenib (Reg), a multi-target tyrosine kinase inhibitor, effectively inhibits angiogenesis and tumor proliferation in CRC by precisely modulating key signaling pathways such as the vascular endothelial growth factor receptor (VEGFR) [8,9]." },
    { pmid := 43080320, year := 2026, kind := .observational, polarity := .supports, note := "By inhibiting the activity of, among others, VEGFR, TIE2, and PDGFR receptors, as well as RAF kinases, regorafenib demonstrates antiangiogenic and antitumor activity (8–10, 38, 39)." }
  ]

def drug_cetuximab_wntAndRASPathwayCooperation : Statement where
  id := "drug_cetuximab_wntAndRASPathwayCooperation"
  text := "cetuximab lowers WNT and RAS/MAPK pathway cooperation (anti-EGFR monoclonal antibody (blocks EGFR activation of RAS/MAPK))"
  claim := .effect cetuximab .neg (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 41801133, year := 2026, kind := .inVitro, polarity := .supports, note := "The pan-FGFR inhibitor (pan-FGFRi) BGJ combined with KRASi suppressed RAS–MAPK activity, measured by the expression of DUSP6 and other substrates downstream of the MAPK pathway, specifically in mesenchymal models (Fig. 2D; Supplementary Figs. S5 and S6A), whereas the anti-EGFR antibody CTX or two pan-HER inhibitors (afatinib and lapatinib) combined with KRASi did so in the majority of epithelial models (Fig. 2D; Supplementary Figs. S5 and S6B)." },
    { pmid := 42310679, year := 2026, kind := .review, polarity := .refutes, note := "(2) The anti-EGFR monoclonal antibody cetuximab activates ERK and AKT pathways through the EGFR effector phospholipase Cγ1 (PLCγ1)." },
    { pmid := 42737462, year := 2026, kind := .review, polarity := .supports, note := "The phase III BEACON CRC trial established encorafenib plus cetuximab as an effective targeted strategy in previously treated BRAF V600E-mutated mCRC, demonstrating that simultaneous inhibition of BRAF and EGFR can overcome, at least in part, adaptive MAPK pathway reactivation [59]." },
    { pmid := 43091971, year := 2026, kind := .review, polarity := .supports, note := "Anti-EGFR monoclonal antibodies, cetuximab and panitumumab, represent one of the earliest successful applications of precision medicine in mCRC [2,22]. These agents bind to the extracellular domain of EGFR and prevent ligand-induced receptor activation and downstream signaling through the RAS-RAF-MEK-ERK and PI3K-AKT-mTOR pathways [96]." }
  ]

def drug_panitumumab_wntAndRASPathwayCooperation : Statement where
  id := "drug_panitumumab_wntAndRASPathwayCooperation"
  text := "panitumumab lowers WNT and RAS/MAPK pathway cooperation (anti-EGFR monoclonal antibody (blocks EGFR activation of RAS/MAPK))"
  claim := .effect panitumumab .neg (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 43091971, year := 2026, kind := .review, polarity := .supports, note := "Anti-EGFR monoclonal antibodies, cetuximab and panitumumab, represent one of the earliest successful applications of precision medicine in mCRC [2,22]. These agents bind to the extracellular domain of EGFR and prevent ligand-induced receptor activation and downstream signaling through the RAS-RAF-MEK-ERK and PI3K-AKT-mTOR pathways [96]." }
  ]

def drug_encorafenib_wntAndRASPathwayCooperation : Statement where
  id := "drug_encorafenib_wntAndRASPathwayCooperation"
  text := "encorafenib lowers WNT and RAS/MAPK pathway cooperation (BRAF (V600E) kinase inhibitor (blocks mutant BRAF in the RAS/MAPK cascade))"
  claim := .effect encorafenib .neg (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 41899309, year := 2026, kind := .review, polarity := .supports, note := "Encorafenib inhibits mutant BRAF by binding to the ATP-binding pocket of the kinase, suppressing ERK phosphorylation and downstream oncogenic signaling." },
    { pmid := 42093086, year := 2026, kind := .observational, polarity := .supports, note := "(C) Combined encorafenib plus cetuximab abrogates feedback reactivation of EGFR and more effectively suppresses MAPK pathway signaling." }
  ]

def drug_panitumumab_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "drug_panitumumab_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "panitumumab lowers PI3K/Akt/mTOR signal transduction (anti-EGFR monoclonal antibody)"
  claim := .effect panitumumab .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 34916492, year := 2021, kind := .review, polarity := .supports, note := "EGFR antibodies, such as cetuximab and panitumumab, inhibit PI3K/Akt signal transduction by competitively binding to EGFRs, thus inhibiting the occurrence and development of cancer." },
    { pmid := 43091971, year := 2026, kind := .review, polarity := .supports, note := "Anti-EGFR monoclonal antibodies, cetuximab and panitumumab, represent one of the earliest successful applications of precision medicine in mCRC [2,22]. These agents bind to the extracellular domain of EGFR and prevent ligand-induced receptor activation and downstream signaling through the RAS-RAF-MEK-ERK and PI3K-AKT-mTOR pathways [96]." }
  ]

def drug_cetuximab_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "drug_cetuximab_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "cetuximab lowers PI3K/Akt/mTOR signal transduction (anti-EGFR monoclonal antibody)"
  claim := .effect cetuximab .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 16106023, year := 2005, kind := .inVitro, polarity := .refutes, note := "Gefitinib treatment decreased EGFR, ERK1/2, and Akt phosphorylation in EGFR mutant cell lines whereas cetuximab had relatively little effect." },
    { pmid := 43091971, year := 2026, kind := .review, polarity := .supports, note := "Anti-EGFR monoclonal antibodies, cetuximab and panitumumab, represent one of the earliest successful applications of precision medicine in mCRC [2,22]. These agents bind to the extracellular domain of EGFR and prevent ligand-induced receptor activation and downstream signaling through the RAS-RAF-MEK-ERK and PI3K-AKT-mTOR pathways [96]." }
  ]

end BioLean.Diseases.ColorectalCancer
