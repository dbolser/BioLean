import BioLean
import BioLean.Lib.Diseases.Type1Diabetes.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_1_diabetes/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type1Diabetes

-- gene_CTSH_autoimmuneDestructionOfBetaCells: no sound quote, no statement.

def gene_IFIH1_interferonDrivenBetaCellResponse : Statement where
  id := "gene_IFIH1_interferonDrivenBetaCellResponse"
  text := "IFIH1 raises the type I interferon response that drives beta cell injury"
  claim := .effect g_ifih1 .pos (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 30567413, year := 2018, kind := .mechanistic, polarity := .supports, note := "Previous studies have shown that Mda5 has a dual role in cellular immune responses, because high Mda5 expression levels resulted in decreased susceptibility to viral infection, but also induced a chronic type 1 interferon signature which accelerated autoimmunity [40,58]." },
    { pmid := 32635205, year := 2020, kind := .review, polarity := .supports, note := "Conversely, mutations in IFIH1 that lead to loss-of-function and reduced expression of MDA5 can potentially provide protection from T1D by reducing basal and virus-induced IFN-α/β synthesis." }
  ]

-- gene_IL10_autoimmuneDestructionOfBetaCells: no sound quote, no statement.

-- gene_PTPN2_interferonDrivenBetaCellResponse: no sound quote, no statement.

def gene_TYK2_interferonDrivenBetaCellResponse : Statement where
  id := "gene_TYK2_interferonDrivenBetaCellResponse"
  text := "TYK2 raises the type I interferon response that drives beta cell injury"
  claim := .effect g_tyk2 .pos (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 28062922, year := 2017, kind := .inVitro, polarity := .supports, note := "RESULTS: IFNα upregulates HLA class I, inflammation and ER stress markers in human beta cells via activation of the candidate gene TYK2, and the transcription factors signal transducer and activator of transcription 2 and IFN regulatory factor 9." },
    { pmid := 32476252, year := 2020, kind := .inVitro, polarity := .supports, note := "Consistent with this observation, a partial inhibition of TYK2 expression in human beta cells using siRNAs protects them against the viral by-product, double-stranded RNA (dsRNA) used in the synthetic version poly-IC-induced apoptosis, lowering the production of IFNα and the chemokine, C-X-C motif chemokine ligand 10 (CXCL10), and expression of major histocompatibility complex (MHC) class I proteins." },
    { pmid := 36289205, year := 2022, kind := .inVitro, polarity := .supports, note := "In the SC-islets, the loss or inhibition of TYK2 prevents IFNα-induced antigen processing and presentation, including MHC Class Ι and Class ΙΙ expression, enhancing their survival against CD8+ T-cell cytotoxicity." },
    { pmid := 37854597, year := 2023, kind := .inVitro, polarity := .supports, note := "In mature stem cell-islets, TYK2 knockout or pharmacologic inhibition decreased T-cell-mediated cytotoxicity by preventing IFNα-induced antigen processing and presentation, including MHC class I expression (22)." },
    { pmid := 40335415, year := 2025, kind := .inVitro, polarity := .supports, note := "In vitro studies showed that TYK2is prevented IFNα-induced β cell HLA class I up-regulation, endoplasmic reticulum stress, and chemokine production." },
    { pmid := 41480350, year := 2025, kind := .review, polarity := .supports, note := "In this same study, TYK2 knockdown in EndoC-BH1 and primary human islet cells decreased apoptosis, STAT1 and STAT2 phosphorylation, IFNα and CXCL10 secretion, and class I HLA protein expression (67)." }
  ]

end BioLean.Diseases.Type1Diabetes
