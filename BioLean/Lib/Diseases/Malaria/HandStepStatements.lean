import BioLean
import BioLean.Lib.Diseases.Malaria

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/hand-steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

def st_cerebrovascularCD8PositiveTCellEngagement_bloodBrainBarrierDysfunctionInCerebralMalaria : Statement where
  id := "st_cerebrovascularCD8PositiveTCellEngagement_bloodBrainBarrierDysfunctionInCerebralMalaria"
  text := "cerebrovascular cd8-positive t-cell engagement raises blood-brain barrier dysfunction in cerebral malaria"
  claim := .effect s_cerebrovascularCD8PositiveTCellEngagement .pos (.phenotype s_bloodBrainBarrierDysfunctionInCerebralMalaria)
  evidence := [
    { pmid := 34456927, year := 2021, kind := .mechanistic, polarity := .supports, note := "Overexpressed chemokines and adhesion molecules in the brain recruit CD8+T cells which through the cytotoxic effector molecule granzyme B, causes injury to the brain’s blood-brain barrier as well as ECM symptoms (53, 54)." },
    { pmid := 36395123, year := 2022, kind := .review, polarity := .supports, note := "This triggers the CD8+ T cell–mediated cell death of endothelial cells mediated by granzyme B. These molecular events in tandem disrupt the BBB integrity and contribute to CM pathogenesis." },
    { pmid := 37253744, year := 2023, kind := .mechanistic, polarity := .supports, note := "Our observations are in accordance with previous studies showing that brain endothelial cell cross-presentation of parasite Ags during experimental cerebral malaria (CM) induces CD8+ T cell mediated BBB dysfunction36." },
    { pmid := 37697956, year := 2024, kind := .mechanistic, polarity := .supports, note := "Parasite‐specific CD8+ T cells mediate the destruction of brain microvascular endothelial cells (BMECs), which is directly responsible for the loss of BBB integrity observed in the ECM." },
    { pmid := 40607809, year := 2025, kind := .review, polarity := .supports, note := "Cross-presentation of parasite antigens by the brain endothelial cells to cytotoxic CD8+ T cells and the secretion of perforins and granzymes by the CD8+ T cells induce BBB disruption and subsequent death of mice during ECM (12)." },
    { pmid := 40801595, year := 2025, kind := .review, polarity := .supports, note := "While animal models show large accumulations of CD8+ T cells as key drivers of pathology, post-mortem analyses of human CM have detected CD8+ T cells in contact with cerebral endothelial cells, where they may contribute to BBB disruption and inflammation." }
  ]

end BioLean.Diseases.Malaria
