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
    { pmid := 29872723, year := 2018, kind := .review, polarity := .supports, note := "A key event in the synergistic cooperation between Wnt/β-catenin and RAS-ERK pathways is a stabilization of both β-catenin and RAS especially mutant KRAS by APC loss, and pathological significance of this was indicated by correlation of increased β-catenin and RAS levels in human CRC where APC mutations occur as high as 90% of CRC patients." },
    { pmid := 30459318, year := 2018, kind := .inVitro, polarity := .supports, note := "Both APC and KRAS mutations synergistically promote cellular transformation and tumor growth3–5, which is attributed to the activation of the RAS-ERK pathway via the aberrant activation of the Wnt/β-catenin signaling caused the loss of APC6–8." }
  ]

def gene_AXIN2_emtLinkedInvasiveDissemination : Statement where
  id := "gene_AXIN2_emtLinkedInvasiveDissemination"
  text := "AXIN2 raises EMT-linked invasive dissemination"
  claim := .effect g_axin2 .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 17072303, year := 2006, kind := .inVitro, polarity := .supports, note := "Here, we demonstrate that canonical Wnt signalling engages tumour cell dedifferentiation and tissue-invasive activity through an Axin2-dependent pathway that stabilizes the Snail1 zinc-transcription factor, a key regulator of normal and neoplastic EMT programmes." },
    { pmid := 22745173, year := 2012, kind := .inVitro, polarity := .supports, note := "Silencing Axin2 expression decreases Snail1 activity, reverses EMT, and inhibits CRC invasive and metastatic activities in concert with global effects on the Wnt-regulated cancer cell transcriptome." },
    { pmid := 41873832, year := 2026, kind := .inVitro, polarity := .supports, note := "The levels of Axin2, another Wnt target gene shown to promote the Wnt/β-catenin initiated EMT program in CRCs, 60 were increased only at the mRNA level, further demonstrating the intricate relationship between the two pathways." },
    { pmid := 42374479, year := 2026, kind := .inVitro, polarity := .supports, note := "AXIN2 further promoted EMT and malignant progression, and AXIN2 overexpression partially reversed the inhibitory effects of PTHR1 knockdown." }
  ]

def gene_BMP2_emtLinkedInvasiveDissemination : Statement where
  id := "gene_BMP2_emtLinkedInvasiveDissemination"
  text := "BMP2 raises EMT-linked invasive dissemination"
  claim := .effect g_bmp2 .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 15110716, year := 2004, kind := .inVitro, polarity := .supports, note := "When BMP-2 protein was added to the 16-18 somite stage (ED 9.25) AV endocardial endothelium in culture, cushion mesenchymal cells were formed in the absence of AV myocardium, which invaded into collagen gels and expressed the mesenchymal marker, smooth muscle (SM) alpha-actin; whereas the endothelial marker, PECAM-1, was lost from the invaded cells." },
    { pmid := 16769811, year := 2006, kind := .inVitro, polarity := .refutes, note := "BMP2 slowed wound closure, and transfection of SMAD4 into SW480 cells did not change BMP-specific transcriptional activity over controls due to receptor stimulation by endogenously produced ligand." },
    { pmid := 18184661, year := 2008, kind := .inVitro, polarity := .supports, note := "Using a biologically relevant model for TbetaRIII function, we demonstrate that BMP-2 specifically stimulates TbetaRIII-mediated epithelial to mesenchymal cell transformation." },
    { pmid := 19639199, year := 2009, kind := .inVitro, polarity := .supports, note := "During the first 24 h of exposure to BMP2, these cells were growth-inhibited, whereas surviving cells became resistant to growth inhibition, showing epithelial-to-mesenchymal transformation (EMT) and enhanced motility and invasiveness. Interestingly, in highly metastatic mesenchymal colon carcinoma cells (CT26), blockade of BMP2 signaling by BMP2 siRNA prevented EMT, motility and invasiveness; rather, blockade of BMP2 signaling caused a mesenchymal-to-epithelial transition (MET)." },
    { pmid := 20848249, year := 2011, kind := .inVitro, polarity := .supports, note := "In our studies, we have focused on bone morphogenetic protein 2(BMP-2) because it induces an epithelial to mesenchymal transition (EMT) and accelerates invasion in the human pancreatic cancer cell line Panc-1." },
    { pmid := 24993644, year := 2014, kind := .inVitro, polarity := .refutes, note := "BMP2 was shown to suppress colon cancer cell migration and invasiveness." },
    { pmid := 26124007, year := 2015, kind := .inVitro, polarity := .supports, note := "Furthermore, siRNA-mediated knockdown of signal transducer and activator of transcription 3 (STAT3) in HCT-116 cells reversed BMP-2-induced EMT and stem cell formation. Taken together, our results suggest that the BMP-2 induced STAT3-mediated induction of colon cancer cell metastasis requires an EMT and/or changes in CSC markers." },
    { pmid := 31974473, year := 2020, kind := .mechanistic, polarity := .supports, note := "Our results suggest the existence of a reciprocal loop in which TRAIL from SMAD4-deficient CRC cells induces BMP2 in fibroblasts, which enhances CRC invasiveness and metastasis." },
    { pmid := 33614644, year := 2021, kind := .other, polarity := .supports, note := "Furthermore, the proinvasive effects of BMP2 have been reported in the EMT-related carcinogenesis of various cancers including breast, colon, gastric, and pancreatic cancers (Clement et al., 2005; Kang et al., 2010; Chen et al., 2011; Kim et al., 2015; Yang et al., 2015)." },
    { pmid := 40288441, year := 2025, kind := .inVitro, polarity := .refutes, note := "Furthermore, BMP2 overexpression or rBMP2 treatment in HCT116, HT29, and CT26 cells effectively reversed CAF CM-induced cell invasion and migration (Figure 10C–H), indicating that CAF-derived PLN/β-catenin/GREM1 axis promoted CRC cell EMT by inhibiting BMP2 signaling." },
    { pmid := 42366126, year := 2026, kind := .inVitro, polarity := .refutes, note := "These alterations in protein expression show that rhBMP-2 promotes a shift toward an epithelial phenotype, consistent with EMT suppression." }
  ]

def gene_BMP4_angiogenicRemodeling : Statement where
  id := "gene_BMP4_angiogenicRemodeling"
  text := "BMP4 raises angiogenesis"
  claim := .effect g_bmp4 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 38937783, year := 2024, kind := .review, polarity := .supports, note := "Downregulation of BMP4 by shRNA was reported to inhibit angiogenesis and promote the apoptosis of retinal endothelial cell in experimental DR both in vivo and in vitro by decreasing both p-Smad1/5 and VEGF [235]." },
    { pmid := 40768586, year := 2025, kind := .mechanistic, polarity := .supports, note := "Together, these data show that, in contrast to Osx-conditional YAP/TAZ knockout mice, BMP4 delivery in WT mice increases osteogenic activity and angiogenesis but not periosteal expansion or proliferation." },
    { pmid := 40684938, year := 2026, kind := .inVitro, polarity := .supports, note := "To confirm BMP4’s role in promoting the angiogenic capacity of HUVECs, we supplemented BMP4 protein (60 ng/ml) and observed a significant increase in total vessel length in a tube formation assay (Suppl." },
    { pmid := 41923125, year := 2026, kind := .mechanistic, polarity := .refutes, note := "On the one hand, BMP4 downregulates angiogenesis-related signaling pathways and suppresses endothelial tip cell formation as well as tip–stalk cell dynamic remodeling at the ultrastructural level, thereby directly targeting the core sprouting angiogenesis process in CoNV [9]." }
  ]

-- gene_BRAF_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_BRCA1_angiogenicRemodeling : Statement where
  id := "gene_BRCA1_angiogenicRemodeling"
  text := "BRCA1 raises angiogenesis"
  claim := .effect g_brca1 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 42776262, year := 2026, kind := .review, polarity := .refutes, note := "Loss of BRCA1 relieves its transcriptional repression of VEGFA, resulting in enhanced angiogenesis in HRD tumors." }
  ]

def gene_CTNNB1_wntAndRASPathwayCooperation : Statement where
  id := "gene_CTNNB1_wntAndRASPathwayCooperation"
  text := "CTNNB1 raises cooperative WNT and RAS/MAPK pathway activation"
  claim := .effect g_ctnnb1 .pos (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 39031216, year := 2024, kind := .review, polarity := .supports, note := "Aberrant Wnt signaling can enhance EGFR signaling, as β-catenin has been shown to increase the expression of EGFR, leading to enhanced MAPK signaling." },
    { pmid := 42649883, year := 2026, kind := .review, polarity := .supports, note := "Crosstalk studies have demonstrated that Wnt/β-catenin activation can stabilize RAS and enhance MAPK signaling in CRC [134], while ERK and PI3K/AKT pathways converge on shared downstream effectors [135,136], providing multiple redundant routes to sustain CCSC survival and therapeutic resistance even when single pathways are inhibited." }
  ]

-- gene_DUSP10_wntAndRASPathwayCooperation: no sound quote, no statement.

-- gene_EP300_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "ERBB2 raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_erbb2 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 26690310, year := 2016, kind := .observational, polarity := .supports, note := "HER2 has the ability to form heterodimers with EGFR and HER3, and to activate the MAPK and AKT pathways." },
    { pmid := 32773196, year := 2020, kind := .review, polarity := .supports, note := "HER2 (ERBB2) is a member of the ERBB family of receptor tyrosine kinases and functions to drive signaling in the RAS/RAF/MEK/ERK and PI3K/AKT/mTOR pathways." },
    { pmid := 34663410, year := 2021, kind := .review, polarity := .supports, note := "Upregulated receptor tyrosine kinases (RTKs), including ERBB2, MET and IGF-1R, activate the PI3K/AKT axis or reactivate the ERK pathway independently of EGFR [73–76]." },
    { pmid := 38875362, year := 2024, kind := .review, polarity := .supports, note := "HER2-mediated modulation of PI3K/AKT signaling pathway activity not only plays a key role in promoting cell proliferation and inhibiting cell death, but has also been shown to mediate multidrug resistance in human breast cancer." },
    { pmid := 42515723, year := 2026, kind := .review, polarity := .supports, note := "HER2 amplification activates the MEK-ERK (MAPK) and PI3K-AKT pathways, rendering EGFR signal blockade irrelevant [10]." }
  ]

def gene_FBXO11_emtLinkedInvasiveDissemination : Statement where
  id := "gene_FBXO11_emtLinkedInvasiveDissemination"
  text := "FBXO11 lowers EMT-linked invasive dissemination"
  claim := .effect g_fbxo11 .neg (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 25827072, year := 2015, kind := .inVitro, polarity := .supports, note := "Overexpression of FBXO11 in mesenchymal cells reduces Snail protein abundance and cellular invasiveness." },
    { pmid := 42469172, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, FBXO11 deficiency facilitates tumor development and metastasis by deregulating the cell cycle progression, enhancing cell migration and invasion, and driving epithelial-mesenchymal transition (EMT)." }
  ]

def gene_FGFR2_angiogenicRemodeling : Statement where
  id := "gene_FGFR2_angiogenicRemodeling"
  text := "FGFR2 raises angiogenesis"
  claim := .effect g_fgfr2 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 36068613, year := 2022, kind := .mechanistic, polarity := .supports, note := "In subsequent experiments, we also found that FGFR2 does have a promotive effect on angiogenesis, which may be an important factor in its ability to enhance tissue repair." },
    { pmid := 40764444, year := 2025, kind := .mechanistic, polarity := .supports, note := "FGF2 was the first endothelial cells growth factor identified [48], and subsequent studies have shown that FGF/FGFR2 signaling induces angiogenesis by promoting endothelial cell proliferation, migration, and differentiation [74]." },
    { pmid := 41230809, year := 2025, kind := .mechanistic, polarity := .supports, note := "FGFR2 plays a pivotal role in ADSCs' mediated DFU healing by driving angiogenesis." }
  ]

def gene_FGFR3_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_FGFR3_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "FGFR3 raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_fgfr3 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 42337603, year := 2026, kind := .inVitro, polarity := .supports, note := "The results show that knockdown of FGFR3 attenuated PI3K/AKt pathway, while overexpression of FGFR3 activated PI3K/AKt pathway in CRC cells." },
    { pmid := 42882896, year := 2026, kind := .review, polarity := .supports, note := "Fibroblast growth factor receptor 3 (FGFR3) is a cell-surface receptor tyrosine kinase that activates downstream pathways, including mitogen-activated protein kinase (MAPK) and PI3K/protein kinase B (AKT), after ligand binding." }
  ]

def gene_FLCN_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_FLCN_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "FLCN lowers phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_flcn .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 29018350, year := 2017, kind := .mechanistic, polarity := .supports, note := "Mechanically, FLCN deficiency in mice facilitates the activation of RAF, MEK, ERK1/2 and AKT (Baba et al., 2008; Hasumi et al., 2009), which are the key transducers of EGFR signaling." },
    { pmid := 30733432, year := 2019, kind := .inVitro, polarity := .supports, note := "FLCN KO resulted in increased phosphorylation of mTOR, S6, and AKT(S473) in naïve cells (5iLA and 2iL-I-F) but not in cells exiting the naïve state (FGF and TeSR) (Fig. 5b; Supplementary Fig. 6B)." },
    { pmid := 32850947, year := 2020, kind := .inVitro, polarity := .refutes, note := "Then, we detected the expression of FLCN and found that the silencing or the overexpression of this gene had no effect on p-AKT S473, an indicator of mTORC2 activity (Figure 6E)." },
    { pmid := 33459596, year := 2021, kind := .inVitro, polarity := .refutes, note := "However, phosphorylation levels of two direct mTORC1 targets, 4E-BP1 (as judged by its electrophoretic mobility shift) and S6 kinase (S6K_T389) were not changed by FLCN loss in RPTECs, while also AKT/PKB_S437 phosphorylation remained intact (Figure 4A)." },
    { pmid := 36421797, year := 2022, kind := .review, polarity := .supports, note := "Preclinical FLCN-deficient mouse models demonstrated activation of AKT-mTOR pathway, with the mTOR inhibitor rapamycin halting renal cyst and tumor growth in these animals [209,210]." },
    { pmid := 43116067, year := 2026, kind := .review, polarity := .supports, note := "Studies using the Flcn-knockout mouse models support its role as a tumour suppressor gene, with downstream activation of the AKT-mTOR and the RAS-RAF-MEK-ERK signalling pathways [11]." }
  ]

-- gene_NRAS_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_PIK3CA_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_PIK3CA_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "PIK3CA raises phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_pik3ca .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 15930273, year := 2005, kind := .inVitro, polarity := .supports, note := "All the mutants strongly activated Akt and p70S6K compared with wild-type p110alpha as determined by immunoblotting using phospho-specific antibodies." },
    { pmid := 18676830, year := 2008, kind := .observational, polarity := .refutes, note := "Thus, despite the clear association between PTEN protein levels and PI3K pathway activation, no clear association was present between PIK3CA mutation (or mutation subtype) and PI3K pathway activation in either human tumors (Fig. 2) or breast cancer cell lines (Fig. 3)." },
    { pmid := 18755892, year := 2008, kind := .inVitro, polarity := .supports, note := "Down-regulation of PIK3CA in colorectal cancer cells harboring mutations in PIK3CA inhibited downstream PI3K signaling and cell growth." },
    { pmid := 18755892, year := 2008, kind := .inVitro, polarity := .refutes, note := "Surprisingly, PIK3CA depletion affected neither PI3K signaling nor cell growth in 3 PTEN-deficient cancer cell lines." },
    { pmid := 21473780, year := 2011, kind := .observational, polarity := .supports, note := "Furthermore, increased signalling mediated by the PI3K/AKT pathway, achieved via mutations in PIK3CA or loss of PTEN expression are not mutually exclusive, suggesting that independent growth advantages are provided by these two cancer promoting changes in colorectal cancer." },
    { pmid := 24231454, year := 2013, kind := .observational, polarity := .supports, note := "BACKGROUND: Somatic mutations in PIK3CA (phosphatidylinositol-4,5-bisphosphonate 3-kinase [PI3K], catalytic subunit alpha gene) activate the PI3K-AKT signaling pathway and contribute to pathogenesis of various malignancies, including colorectal cancer." },
    { pmid := 29970892, year := 2018, kind := .observational, polarity := .supports, note := "PIK3CA mutation induced PI3K/Akt signaling activation to increase LGR5+ CRC stem cells survival and proliferation, from which lead to chemotherapy resistance." },
    { pmid := 30001368, year := 2018, kind := .mechanistic, polarity := .supports, note := "Here, C-KRAS-esiRNA treatment did not change AKT phosphorylation in DLD1 (A) as well as HT29 (B) tumors as compared to control siRNA treatment, but C-PIK3CA-esiRNA treatment and C-KRAS/PIK3CA-esiRNA markedly reduced phosphorylation of AKT indicating deactivation of PI3K signaling pathway." },
    { pmid := 31704733, year := 2020, kind := .inVitro, polarity := .supports, note := "While aberrant activation of the PI3K/AKT pathway has been implicated in CRC progression, single nucleotide PIK3CA mutations that activate the PI3K/AKT pathway are not significantly associated with alterations in patient survival(6). These findings indicate that PI3K-pathway activating mutations may require additional factors for full activation of the pathway." },
    { pmid := 33537093, year := 2021, kind := .inVitro, polarity := .supports, note := "The class IA PI3K catalytic subunit encoded by the PIK3CA gene, p110α, is ubiquitously expressed in mammalian tissues. Upon activation by membrane receptors, p110α catalyzes the phosphorylation of phosphatidylinositol 4,5-bisphosphate (PIP2) to form phosphatidylinositol-3, 4, 5-triphosphate (PIP3), which acts as a docking site for the recruitment of kinases containing pleckstrin-homology (PH) domains, such as PDK1 and Akt 9." }
  ]

-- gene_PTGER4_wntAndRASPathwayCooperation: no sound quote, no statement.

def gene_SH2B3_pi3kAktMTORActivationUnderChemotherapeuticStress : Statement where
  id := "gene_SH2B3_pi3kAktMTORActivationUnderChemotherapeuticStress"
  text := "SH2B3 lowers phosphatidylinositol 3-kinase/protein kinase B signal transduction"
  claim := .effect g_sh2b3 .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)
  evidence := [
    { pmid := 22028877, year := 2011, kind := .inVitro, polarity := .supports, note := "SH2B3 does so by repressing NGF-induced activation of PLCγ, MEK-ERK1/2 and PI3K-AKT pathways and the expression of Egr-1." },
    { pmid := 27430239, year := 2016, kind := .mechanistic, polarity := .supports, note := "Platelet LNK deficiency increases myeloproliferative leukemia virus oncogene signaling and AKT activation, whereas cholesterol loading decreases SHIP-1 phosphorylation, acting convergently to increase AKT and platelet activation." }
  ]

def gene_SMAD4_adenomaCarcinomaSequence : Statement where
  id := "gene_SMAD4_adenomaCarcinomaSequence"
  text := "SMAD4 lowers the adenoma-carcinoma sequence"
  claim := .effect g_smad4 .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 9506519, year := 1998, kind := .mechanistic, polarity := .supports, note := "In such mice, intestinal polyps developed into more malignant tumors than those in the simple Apc(delta716) heterozygotes, showing an extensive stromal cell proliferation, submucosal invasion, cell type heterogeneity, and in vivo transplantability. These results indicate that mutations in DPC4 (SMAD4) play a significant role in the malignant progression of colorectal tumors." },
    { pmid := 10626800, year := 1999, kind := .mechanistic, polarity := .supports, note := "We recently inactivated its mouse homologue Smad4 and demonstrated its role in the malignant progression of benign adenomas to invasive adenocarcinomas by analyzing mice with Apc and Smad4 compound mutations." },
    { pmid := 40348815, year := 2025, kind := .mechanistic, polarity := .supports, note := "Histological grading of small intestinal adenoma showed low-grade dysplasia in all genotypes, whereas more advanced high grade dysplasia with cytonuclear and architectural changes including foci of microinvasion were more frequently observed in regions of Apcfl/flSmad4fl/flLgr5-CreERT2 in the caecum (Supplementary Fig. 1, author HM pathological review)." },
    { pmid := 40348815, year := 2025, kind := .mechanistic, polarity := .refutes, note := "These observations suggest that introducing Smad4 LOF in Apc LOF intestinal adenoma does not result in overwhelming tumour progression and metastasis." }
  ]

def gene_SMAD7_seedAndSoilMicroenvironmentSupport : Statement where
  id := "gene_SMAD7_seedAndSoilMicroenvironmentSupport"
  text := "SMAD7 lowers negative regulation of immune response"
  claim := .effect g_smad7 .neg (.process s_seedAndSoilMicroenvironmentSupport)
  evidence := [
    { pmid := 41956539, year := 2026, kind := .mechanistic, polarity := .supports, note := "Conditional deletion of SMAD7 in NK cells markedly impaired their antitumor cytotoxicity, leading to accelerated tumor progression in mouse models of both pancreatic and liver cancers. In contrast, SMAD7 overexpression enhanced NK cell cytotoxicity and alleviated functional exhaustion, partly by counteracting TGF-β-mediated suppression." },
    { pmid := 42204565, year := 2026, kind := .review, polarity := .supports, note := "Exploiting this pathway, the co-expression of SMAD7 in CAR-T cells has been shown to effectively suppress TGF-β signal transduction, abrogating its suppressive effects. This results in enhanced antitumor efficacy and persistence, along with mitigated toxicity [67, 109, 110]." },
    { pmid := 42478557, year := 2026, kind := .mechanistic, polarity := .supports, note := "Since Smad7 is an inhibitor of the TGF‐β signaling pathway, this blocks its anti‐inflammatory effects. This signaling pathway was re‐established after the inhibition of Smad7." },
    { pmid := 42650029, year := 2026, kind := .inVitro, polarity := .refutes, note := "Consistent with these observations, we found that SMAD7 inhibition reduced lactate production by CRC cells and impaired the ability of tumor cell-conditioned medium to induce the expression of macrophage-associated immunoregulatory markers, including CD163, CD206, ARG1, and IL-10, while increasing IL-1β expression. Importantly, supplementation with lactate restored these effects, supporting a contribution of lactate to the SMAD7-induced modulation of macrophage markers." },
    { pmid := 42920913, year := 2026, kind := .inVitro, polarity := .refutes, note := "Knockdown of Smad7 or Ski alone mimicked the effect of miR-21 overexpression, leading to increased Th17 and decreased Treg frequencies." },
    { pmid := 43084099, year := 2026, kind := .review, polarity := .supports, note := "More importantly, Cbl-b amplifies the immunosuppressive effects of TGF-β by ubiquitinating and degrading Smad7 [97], thereby promoting the generation of induced Tregs [96]." },
    { pmid := 43155490, year := 2026, kind := .review, polarity := .supports, note := "This hypothesis was subsequently validated by studies demonstrating that transgenic overexpression of Smad7 in both T cells and intestinal epithelial cells. It renders T cells resistant to Treg-mediated suppression and exacerbates colitis in mouse models (Fantini et al. 2009)." },
    { pmid := 43155490, year := 2026, kind := .review, polarity := .refutes, note := "Moreover, Smad7 knockdown induces ER stress and triggers an anti-cancer immune response in CRC, thus being a negative regulator of immunogenic cell death (Maresca et al. 2025)." }
  ]

def gene_TGFBR2_angiogenicRemodeling : Statement where
  id := "gene_TGFBR2_angiogenicRemodeling"
  text := "TGFBR2 raises angiogenesis"
  claim := .effect g_tgfbr2 .pos (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 27080303, year := 2016, kind := .mechanistic, polarity := .supports, note := "Further study showed that miR-17~92 inhibited the progression of CRC via suppressing tumor angiogenesis through targeting multiple tumor angiogenesis-inducing genes, TGFBR2, HIF1α, and VEGFA in vivo and in vitro." },
    { pmid := 39758992, year := 2024, kind := .mechanistic, polarity := .refutes, note := "In this study, we employed genetic approaches with mice in which the TβRII gene is conditionally deleted in ECs using Pdgfb-icreER transgenic mice.25 We demonstrated that endothelial TβRII deletion in adult mice does not affect tumor growth but increases tumor angiogenesis." },
    { pmid := 41432545, year := 2025, kind := .mechanistic, polarity := .supports, note := "Postnatal EC-specific loss of TGFBR2 leads to defective retinal angiogenesis, the absence of an intraretinal capillary plexus, and choroidal neovascularization (CNV) (Allinson et al., 2012, Schlecht et al., 2017; Zarkada et al., 2021)." },
    { pmid := 41461650, year := 2025, kind := .mechanistic, polarity := .supports, note := "Moreover, endothelial-specific deletion of TGFBR2 impairs vascular regeneration, underscoring its essential role in angiogenesis20." },
    { pmid := 41577680, year := 2026, kind := .inVitro, polarity := .supports, note := "In addition, we found that overexpression of TGFBR2 significantly promoted the angiogenesis capacity and viability of endothelial cells, which further confirmed its key role in the regulation of angiogenesis." }
  ]

def drug_bevacizumab_angiogenicRemodeling : Statement where
  id := "drug_bevacizumab_angiogenicRemodeling"
  text := "bevacizumab lowers tumour angiogenesis (VEGF-A inhibitor (monoclonal antibody that binds VEGF-A))"
  claim := .effect bevacizumab .neg (.process s_angiogenicRemodeling)
  evidence := [
    { pmid := 14745444, year := 2004, kind := .observational, polarity := .supports, note := "Here we show here that a single infusion of the VEGF-specific antibody bevacizumab decreases tumor perfusion, vascular volume, microvascular density, interstitial fluid pressure and the number of viable, circulating endothelial and progenitor cells, and increases the fraction of vessels with pericyte coverage in rectal carcinoma patients." },
    { pmid := 27571927, year := 2016, kind := .observational, polarity := .supports, note := "Genes associated with the neo-vasculature, which reflect VEGF downstream signalling activity were significantly decreased at both on-treatment time points in all patients (Fig. 2), confirming anti-angiogenic activity of bevacizumab12." },
    { pmid := 41181630, year := 2025, kind := .other, polarity := .supports, note := "The core mechanism of action lies in the binding of bevacizumab to VEGF with high affinity, blocking the interaction between VEGF and receptors on the surface of endothelial cells, thereby effectively inhibiting tumor angiogenesis (6,7)." },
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
    { pmid := 43016036, year := 2026, kind := .other, polarity := .supports, note := "Fruquintinib is a selective, oral inhibitor of vascular endothelial growth factor receptors (‐1, ‐2, and ‐3), which restricts tumor growth and progression through inhibition of angiogenesis [1]." }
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

def gene_MLH1_mismatchRepair : Statement where
  id := "gene_MLH1_mismatchRepair"
  text := "MLH1 raises DNA mismatch repair"
  claim := .effect g_mlh1 .pos (.process s_mismatchRepair)
  evidence := [
    { pmid := 16873062, year := 2006, kind := .other, polarity := .supports, note := "Half of hereditary nonpolyposis colon cancer kindreds harbor mutations that inactivate MutLalpha (MLH1*PMS2 heterodimer). MutLalpha is required for mismatch repair, but its function in this process is unclear." },
    { pmid := 23603115, year := 2013, kind := .other, polarity := .supports, note := "As anticipated, the T9URA3 marker was highly unstable in the MMR-deficient msh2 or mlh1 strains; we observed a 64- and 52-fold increase in mutation rates relative to WT, respectively (Table 2)." }
  ]

def gene_MLH3_mismatchRepair : Statement where
  id := "gene_MLH3_mismatchRepair"
  text := "MLH3 raises DNA mismatch repair"
  claim := .effect g_mlh3 .pos (.process s_mismatchRepair)
  evidence := [
    { pmid := 41154599, year := 2025, kind := .review, polarity := .refutes, note := "Functional experiments demonstrated that while MLH3 mutations alone do not impair MMR, they may elevate cancer risk through synergistic interactions with other MMR genes, such as MSH2 mutations [89]." }
  ]

def gene_MSH2_mismatchRepair : Statement where
  id := "gene_MSH2_mismatchRepair"
  text := "MSH2 raises DNA mismatch repair"
  claim := .effect g_msh2 .pos (.process s_mismatchRepair)
  evidence := [
    { pmid := 9677427, year := 1998, kind := .inVitro, polarity := .supports, note := "Human MutSalpha (hMutSalpha), a heterodimer of hMSH2 and hMSH6, efficiently supports the repair of single-nucleotide I/D mismatches, base-base mispairs, and all substrates tested that were repaired by hMutSbeta." },
    { pmid := 23603115, year := 2013, kind := .inVitro, polarity := .supports, note := "We first generated a substrate containing a single rCMP residue (rC) 54 nucleotides 5′ from the mispaired T (rC-T/G), as well as a homoduplex (rC-C/G) control, and incubated them with extracts of LoVo cells, which lack the major mismatch recognition factor MSH2/MSH6 (MutSα) and are thus MMR deficient." }
  ]

def gene_MSH6_mismatchRepair : Statement where
  id := "gene_MSH6_mismatchRepair"
  text := "MSH6 raises DNA mismatch repair"
  claim := .effect g_msh6 .pos (.process s_mismatchRepair)
  evidence := [
    { pmid := 23603115, year := 2013, kind := .inVitro, polarity := .supports, note := "We first generated a substrate containing a single rCMP residue (rC) 54 nucleotides 5′ from the mispaired T (rC-T/G), as well as a homoduplex (rC-C/G) control, and incubated them with extracts of LoVo cells, which lack the major mismatch recognition factor MSH2/MSH6 (MutSα) and are thus MMR deficient." },
    { pmid := 42670257, year := 2026, kind := .inVitro, polarity := .supports, note := "In U2OS cell lines with the key MMR genes, MLH1 or MSH6, inactivated by CRISPR–Cas9-mediated knockout (Fig. 3C and D), and in cancer cell lines that lack expression of key MMR proteins (Fig. 3E and F), we consistently observed a strong defect in mismatch correction relative to the repair proficient controls." },
    { pmid := 42781119, year := 2026, kind := .review, polarity := .supports, note := "MMR deficiency results from loss or inactivation of MLH1, PMS2, MSH2, or MSH6." }
  ]

def gene_PMS2_mismatchRepair : Statement where
  id := "gene_PMS2_mismatchRepair"
  text := "PMS2 raises DNA mismatch repair"
  claim := .effect g_pms2 .pos (.process s_mismatchRepair)
  evidence := [
    { pmid := 9618520, year := 1998, kind := .inVitro, polarity := .supports, note := "By using a biochemical assay, we confirmed that tandem mispairs were repaired by wild-type cells but not by Pms2(-/-) human or murine cells." },
    { pmid := 16873062, year := 2006, kind := .other, polarity := .supports, note := "Half of hereditary nonpolyposis colon cancer kindreds harbor mutations that inactivate MutLalpha (MLH1*PMS2 heterodimer). MutLalpha is required for mismatch repair, but its function in this process is unclear." },
    { pmid := 23709753, year := 2013, kind := .observational, polarity := .supports, note := "Overall 25 different PMS2 DNA variants were detected. Fourteen were classified as polymorphisms. Nine variants were classified as pathogenic: seven alterations based on their molecular nature and two after demonstrating a functional defect (c.538-3C>G affected mRNA processing and c.137G>T impaired MMR activity)." }
  ]

def gene_EPCAM_mismatchRepair : Statement where
  id := "gene_EPCAM_mismatchRepair"
  text := "EPCAM raises DNA mismatch repair"
  claim := .effect g_epcam .pos (.process s_mismatchRepair)
  evidence := [
    { pmid := 35311082, year := 2022, kind := .observational, polarity := .supports, note := "However, there are only a few reports of LS-associated endometrial cancer (LS-EC) induced by the inactivation of the MSH2 gene due to EPCAM deletions." },
    { pmid := 36518767, year := 2022, kind := .observational, polarity := .supports, note := "The main cause of LS is a germline mutation in one of the four mismatch repair (MMR) genes (MLH1, MSH2, MSH6, and PMS2), and a large fragment deletion of the epithelial cell adhesion molecule (EPCAM) gene which leads to methylation of the promoter of MSH2 and results in gene silencing of MSH2 can also cause LS (3)." },
    { pmid := 37434947, year := 2023, kind := .observational, polarity := .supports, note := "Moreover, 3% of LS cases are related to variants of the 3′ end of EPCAM gene, which is immediately adjacent to MSH2, resulting in hypermethylation of the MSH2 promoter of partial deletion of MSH2 (Tiwari et al., 2016)." },
    { pmid := 37894428, year := 2023, kind := .observational, polarity := .supports, note := "Moreover, germline deletions affecting the EPCAM gene and leading to transcriptional silencing of the MSH2 gene have also been identified in LS patients." },
    { pmid := 37928863, year := 2023, kind := .observational, polarity := .supports, note := "Moreover, by silencing MSH2 expression, EPCAM deletions can cause Lynch syndrome." },
    { pmid := 42970717, year := 2026, kind := .observational, polarity := .supports, note := "Studies have shown that EPCAM 3' deletions induce MSH2 promoter methylation in an allele- and tissue-specific manner.8 Methylation occurs in cis with the EPCAM 3'-deleted allele and correlates with tissue-specific EPCAM expression, resulting in localized patterns of MSH2 inactivation." }
  ]

def gene_TP53_adenomaCarcinomaSequence : Statement where
  id := "gene_TP53_adenomaCarcinomaSequence"
  text := "TP53 lowers the adenoma-carcinoma sequence"
  claim := .effect g_tp53 .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 40287431, year := 2025, kind := .review, polarity := .supports, note := "In the ultimate stages, adenoma progression involves the loss of the tumour suppressor p53, believed to be a crucial factor in the transformation from adenoma to adenocarcinoma1,3." },
    { pmid := 40740230, year := 2025, kind := .mechanistic, polarity := .supports, note := "Loss of the p53-mediated apoptosis pathway is an important determinant of the progression from adenoma to malignant tumors." },
    { pmid := 41228231, year := 2025, kind := .review, polarity := .supports, note := "Disruption of additional pathways, including TP53 inactivation and loss of chromosomal integrity, contributes to malignant transformation, culminating in invasive adenocarcinoma [94]." },
    { pmid := 41294868, year := 2025, kind := .review, polarity := .supports, note := "Allelic deletions of chromosome 17p and 18q usually occur at a later stage of tumorigenesis, causing the inactivation of the TP53 tumor suppressor, driving the transition from late-stage adenoma to invasive carcinoma [60]." },
    { pmid := 41826571, year := 2026, kind := .review, polarity := .supports, note := "Concomitantly, activating mutations in the oncogene KRAS, present in approximately 40% of CRCs, promote adenoma growth by constitutively activating the MAPK/ERK pathway, whereas inactivation of the tumor suppressor gene TP53 facilitates the progression of adenomas to CRCs." },
    { pmid := 41898417, year := 2026, kind := .review, polarity := .supports, note := "At the stage of adenoma-carcinoma transition, invasion, and metastasis, driven by TP53 loss, SQLE and SOAT1 emerge as predominant cholesterol regulators." },
    { pmid := 42516388, year := 2026, kind := .mechanistic, polarity := .supports, note := "This finding is distinct from the view that TP53 loss drives the transition from the late stage of adenoma to malignant carcinoma (3)." },
    { pmid := 42516388, year := 2026, kind := .mechanistic, polarity := .refutes, note := "More importantly, among the persistent polyps at 9 months, we found p53 inactivation did not significantly accelerate their morphological or malignant progression in FAP pigs, consistent with the canonical CRC model in which p53 exerts its functional impact predominantly in later stages of tumor progression (42)." }
  ]

def gene_MUTYH_adenomaCarcinomaSequence : Statement where
  id := "gene_MUTYH_adenomaCarcinomaSequence"
  text := "MUTYH lowers the adenoma-carcinoma sequence"
  claim := .effect g_mutyh .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 40225933, year := 2024, kind := .review, polarity := .supports, note := "MUTYH -associated polyposis (MAP) is an autosomal recessive disorder where the inheritance of constitutional biallelic pathogenic MUTYH variants predisposes a person to the development of adenomas and colorectal cancer (CRC)." },
    { pmid := 42353038, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, MUTYH, a base excision repair glycosylase requiring an Fe–S cluster for catalytic function, represents a direct mechanistic link between CIA pathway dysfunction and colorectal adenoma formation, as biallelic MUTYH inactivation causes MUTYH-associated polyposis [114,115]." }
  ]

def gene_POLE_adenomaCarcinomaSequence : Statement where
  id := "gene_POLE_adenomaCarcinomaSequence"
  text := "POLE lowers the adenoma-carcinoma sequence"
  claim := .effect g_pole .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 36756361, year := 2023, kind := .observational, polarity := .supports, note := "Germline mutations in the proofreading domains of POLE and POLD1 predispose to colorectal adenomas and adenocarcinomas (Palles et al., 2013) but also to extra-intestinal neoplasia such as ovarian, endometrial and brain tumors (Valle et al., 2019; Magrin et al., 2021)." },
    { pmid := 36856825, year := 2023, kind := .observational, polarity := .supports, note := "Germline pathogenic variants affecting the proofreading activity of POLE (OMIM *174,762) and POLD1 (OMIM *174,761) cause a dominantly inherited colorectal cancer (CRC) predisposing syndrome called polymerase proofreading-associated polyposis (PPAP) (OMIM 615083 and 612591) (Briggs and Tomlinson 2013; Rayner et al. 2016)." },
    { pmid := 40237887, year := 2025, kind := .review, polarity := .supports, note := "In the case of POLE, tumour and normal tissue data, as well as evidence in yeast, indicate that polymerase ε proofreading deficiency is haploinsufficient, not requiring the inactivation of the second allele to promote DNA damage (hypermutation) and adenoma/cancer initiation [17, 100]." }
  ]

def gene_POLD1_adenomaCarcinomaSequence : Statement where
  id := "gene_POLD1_adenomaCarcinomaSequence"
  text := "POLD1 lowers the adenoma-carcinoma sequence"
  claim := .effect g_pold1 .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 36756361, year := 2023, kind := .observational, polarity := .supports, note := "Germline mutations in the proofreading domains of POLE and POLD1 predispose to colorectal adenomas and adenocarcinomas (Palles et al., 2013) but also to extra-intestinal neoplasia such as ovarian, endometrial and brain tumors (Valle et al., 2019; Magrin et al., 2021)." },
    { pmid := 36856825, year := 2023, kind := .review, polarity := .supports, note := "Germline pathogenic variants affecting the proofreading activity of POLE (OMIM *174,762) and POLD1 (OMIM *174,761) cause a dominantly inherited colorectal cancer (CRC) predisposing syndrome called polymerase proofreading-associated polyposis (PPAP) (OMIM 615083 and 612591)." },
    { pmid := 37848928, year := 2023, kind := .review, polarity := .supports, note := "Heterozygous germline pathogenic variants affecting the proofreading activity of Polε and Polδ cause increased risk to develop adenomatous polyposis and colorectal cancer (CRC), as well as endometrial, ovarian, breast, brain and upper gastrointestinal cancers, among other tumors [3–6]." },
    { pmid := 37990341, year := 2023, kind := .observational, polarity := .supports, note := "Pathogenic germline variants in the DNA polymerase genes POLE and POLD1 cause polymerase proofreading-associated polyposis, a dominantly inherited disorder with increased risk of colorectal carcinomas and other tumors." },
    { pmid := 38658779, year := 2024, kind := .observational, polarity := .supports, note := "Heterozygous carriers of constitutional pathogenic variants in the exonuclease domain of POLD1 are mainly predisposed to multiple adenomatous gastrointestinal polyps, as well as colorectal and endometrial cancers, among other tumor types, which largely overlap the phenotypic features of other autosomal dominant colorectal cancer predisposition syndromes associated with defects in DNA repair components, such as those caused by POLE proofreading deficiency or dMMR (Lynch syndrome)." }
  ]

end BioLean.Diseases.ColorectalCancer
