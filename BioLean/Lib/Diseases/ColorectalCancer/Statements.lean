import BioLean
import BioLean.Lib.Diseases.ColorectalCancer

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/colorectal_cancer/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.ColorectalCancer

def st_apcLossInIntestinalStemCells_wntAndRASPathwayCooperation : Statement where
  id := "st_apcLossInIntestinalStemCells_wntAndRASPathwayCooperation"
  text := "apc loss in intestinal stem cells raises wnt and ras pathway cooperation"
  claim := .effect s_apcLossInIntestinalStemCells .pos (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 42782784, year := 2026, kind := .review, polarity := .supports, note := "In conventional adenomas, APC loss establishes a permissive, WNT-driven stem-like background upon which additional alterations act cumulatively." },
    { pmid := 42782861, year := 2026, kind := .review, polarity := .supports, note := "However, mutations in APC disrupt the pathway regulation, resulting in β-catenin accumulation and therefore hyperactivation of Wnt signalling." },
    { pmid := 42919442, year := 2026, kind := .review, polarity := .supports, note := "APC loss establishes constitutive Wnt/β-catenin signaling in CRC, creating a background on which oncogenic KRAS can accelerate plasticity and progression [83, 89]." }
  ]

def st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence : Statement where
  id := "st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence"
  text := "receptor guanylyl cyclase signaling pathway lowers adenoma-carcinoma sequence"
  claim := .effect s_gucy2cTumorSuppressiveAxisSilencing .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 41960141, year := 2025, kind := .review, polarity := .supports, note := "Silencing GUCY2C is a universal characteristic of colorectal tumorigenesis, which contributes to the promotion of crypt hyperplasia, acceleration of the cell cycle, induction of DNA damage, and higher susceptibility to tumor development." },
    { pmid := 42502958, year := 2026, kind := .review, polarity := .supports, note := "Deficiency in GUCY2C signaling accelerates tumorigenesis in the context of APC mutations in mice by enhancing proliferation and reducing genomic stability." }
  ]

def st_wntAndRASPathwayCooperation_emtLinkedInvasiveDissemination : Statement where
  id := "st_wntAndRASPathwayCooperation_emtLinkedInvasiveDissemination"
  text := "wnt and ras pathway cooperation raises emt-linked invasive dissemination"
  claim := .effect s_wntAndRASPathwayCooperation .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 42613325, year := 2026, kind := .review, polarity := .supports, note := "By promoting EMT, WNT signaling enhances the invasive capacity of cancer cells, facilitating local tissue infiltration and distant metastasis." },
    { pmid := 43141547, year := 2026, kind := .inVitro, polarity := .supports, note := "Moreover, Wnt-driven transcriptional programs play a pivotal role in promoting the epithelial-mesenchymal transition (EMT), which facilitates tumor invasion, metastasis, and resistance to therapy [12]. The crosstalk between the Wnt pathway and other signaling cascades, such as the PI3K/Akt, MAPK/ERK, and TGF-β pathways, further amplifies its oncogenic effects in CRC [13]." }
  ]

def st_liverTropismAndHepaticColonization_seedAndSoilMicroenvironmentSupport : Statement where
  id := "st_liverTropismAndHepaticColonization_seedAndSoilMicroenvironmentSupport"
  text := "liver tropism and hepatic colonization raises seed-and-soil microenvironment support"
  claim := .effect s_liverTropismAndHepaticColonization .pos (.process s_seedAndSoilMicroenvironmentSupport)
  evidence := [
    { pmid := 42511550, year := 2026, kind := .review, polarity := .supports, note := "Tumor colonization can induce the release of inflammatory mediators, including CCL2, CCL5, and CXCL5, which recruit MDSCs, tumor-associated macrophages (TAMs), and Tregs into the hepatic niche and contribute to an immunosuppressive microenvironment [48,49]. These recruited populations can further reinforce hepatic immunosuppression." }
  ]

-- st_liverTropismAndHepaticColonization_angiogenicRemodeling: no sound quote, no statement.

def st_emtLinkedInvasiveDissemination_anoikisEscape : Statement where
  id := "st_emtLinkedInvasiveDissemination_anoikisEscape"
  text := "emt-linked invasive dissemination raises anoikis escape"
  claim := .effect s_emtLinkedInvasiveDissemination .pos (.phenotype s_anoikisEscape)
  evidence := [
    { pmid := 42157790, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, EMT may contribute to the acquisition of anoikis resistance by altering the biochemical composition and mechanical properties of the ECM." }
  ]

-- st_anoikisEscape_liverTropismAndHepaticColonization: no sound quote, no statement.

-- st_pdlim4UpregulationAfterChemotherapy_pi3kAktMTORActivationUnderChemotherapeuticStress: no sound quote, no statement.

def st_pi3kAktMTORActivationUnderChemotherapeuticStress_sphingomyelinAccumulation : Statement where
  id := "st_pi3kAktMTORActivationUnderChemotherapeuticStress_sphingomyelinAccumulation"
  text := "pi3k/akt/mtor activation under chemotherapeutic stress raises sphingomyelin accumulation"
  claim := .effect s_pi3kAktMTORActivationUnderChemotherapeuticStress .pos (.process s_sphingomyelinAccumulation)
  evidence := [
    { pmid := 42436219, year := 2026, kind := .inVitro, polarity := .supports, note := "Constitutively active PI3K/Akt/mTOR signaling drives lipid metabolism reprogramming, promoting chemoresistance. Thus, we propose that PDLIM4 regulates SM accumulation via PI3K/Akt/mTOR activation, thereby modulating CSCs' stemness and chemoresistance in CRC." }
  ]

-- st_sphingomyelinAccumulation_chemoresistantCancerStemCellPhenotype: no sound quote, no statement.

end BioLean.Diseases.ColorectalCancer
