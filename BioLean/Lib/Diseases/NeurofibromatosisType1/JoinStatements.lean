import BioLean
import BioLean.Lib.Diseases.NeurofibromatosisType1.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/neurofibromatosis_type_1/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.NeurofibromatosisType1

def gene_NF1_rasMAPKHyperactivation : Statement where
  id := "gene_NF1_rasMAPKHyperactivation"
  text := "NF1 lowers RAS-MAPK pathway hyperactivation (neurofibromin is a Ras GAP)"
  claim := .effect g_nf1 .neg (.phenotype s_rasMAPKPathwayHyperactivation)
  evidence := [
    { pmid := 41036607, year := 2026, kind := .inVitro, polarity := .supports, note := "NF1-deficient clones also show increased basal RAS–GTP levels, as expected, when compared with the isogenic-matched NF1-proficient sister clones (Supplementary Fig. S2)." },
    { pmid := 42201959, year := 2026, kind := .inVitro, polarity := .supports, note := "Hence, the loss of neurofibromin results in increased RAS-GTP levels (17–20)." },
    { pmid := 42677329, year := 2026, kind := .observational, polarity := .supports, note := "Loss of neurofibromin function leads to increased Ras-GTP levels, which promote downstream signaling events that drive cellular proliferation and survival." }
  ]

def drug_selumetinib_rasMAPKHyperactivation : Statement where
  id := "drug_selumetinib_rasMAPKHyperactivation"
  text := "selumetinib lowers RAS-MAPK pathway hyperactivation (it inhibits MEK1 and MEK2)"
  claim := .effect selumetinib .neg (.phenotype s_rasMAPKPathwayHyperactivation)
  evidence := [
    { pmid := 17332304, year := 2007, kind := .mechanistic, polarity := .supports, note := "When dosed orally, ARRY-142886 was capable of inhibiting both ERK1/2 phosphorylation and growth of HT-29 xenograft tumors in nude mice." },
    { pmid := 17699718, year := 2007, kind := .mechanistic, polarity := .supports, note := "AZD6244 (ARRY-142886) is a potent, selective, and ATP-uncompetitive inhibitor of MAPK/ERK kinase 1/2." },
    { pmid := 40725763, year := 2025, kind := .review, polarity := .supports, note := "Selumetinib’s oral administration has been shown to inhibit ERK phosphorylation, resulting in decreased numbers, volume, and proliferation of neurofibromas in animal models." },
    { pmid := 41163739, year := 2025, kind := .observational, polarity := .supports, note := "In patients with NF1, NF1 mutations cause RAS-mediated overactivation of the MAPK pathway, which selumetinib effectively suppresses by selectively inhibiting MEK 1/2." },
    { pmid := 41691709, year := 2026, kind := .inVitro, polarity := .supports, note := "Treatment with trametinib or selumetinib at 1 μM concentration resulted in a significant reduction in ERK phosphorylation, as expected." }
  ]

end BioLean.Diseases.NeurofibromatosisType1
