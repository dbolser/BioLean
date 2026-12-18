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
    { pmid := 30567413, year := 2018, kind := .mechanistic, polarity := .supports, note := "Previous studies have shown that Mda5 has a dual role in cellular immune responses, because high Mda5 expression levels resulted in decreased susceptibility to viral infection, but also induced a chronic type 1 interferon signature which accelerated autoimmunity [40,58]." }
  ]

-- gene_IL10_autoimmuneDestructionOfBetaCells: no sound quote, no statement.

-- gene_PTPN2_interferonDrivenBetaCellResponse: no sound quote, no statement.

-- gene_TYK2_interferonDrivenBetaCellResponse: no sound quote, no statement.

end BioLean.Diseases.Type1Diabetes
