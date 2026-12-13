import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/adrenoleukodystrophy/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

def drug_elivaldogeneAutotemcel_abcd1MediatedPeroxisomalFattyAcidTransportDefect : Statement where
  id := "drug_elivaldogeneAutotemcel_abcd1MediatedPeroxisomalFattyAcidTransportDefect"
  text := "elivaldogene autotemcel lowers the ABCD1-mediated peroxisomal fatty acid transport defect"
  claim := .effect elivaldogeneAutotemcel .neg (.phenotype s_abcd1MediatedPeroxisomalFattyAcidTransportDefect)
  evidence := [
    { pmid := 43088193, year := 2026, kind := .review, polarity := .supports, note := "Gene therapy for CALD involves ex vivo lentiviral transduction of autologous HSCs with a functional ABCD1 gene [94,95,96]. This approach—commercialized as elivaldogene autotemcel (Skysona)—has demonstrated substantial efficacy in halting neurological decline [94]." }
  ]

def gene_ABCD1_abcd1MediatedPeroxisomalFattyAcidTransportDefect : Statement where
  id := "gene_ABCD1_abcd1MediatedPeroxisomalFattyAcidTransportDefect"
  text := "ABCD1 lowers ABCD1-mediated peroxisomal fatty acid transport defect"
  claim := .effect g_abcd1 .neg (.phenotype s_abcd1MediatedPeroxisomalFattyAcidTransportDefect)
  evidence := [
    { pmid := 9425230, year := 1998, kind := .inVitro, polarity := .supports, note := "Expression of either ALDP or PMP70 restores VLCFA beta-oxidation in X-ALD fibroblasts, indicating overlapping functions." },
    { pmid := 23671276, year := 2013, kind := .inVitro, polarity := .supports, note := "In conclusion, our findings in human cells suggest that, in contrast to yeast cells, very long-chain acyl-CoA esters are transported into peroxisomes by ABCD1 independently of additional synthetase activity." }
  ]

end BioLean.Diseases.Adrenoleukodystrophy
