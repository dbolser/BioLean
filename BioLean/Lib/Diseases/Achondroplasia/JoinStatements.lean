import BioLean
import BioLean.Lib.Diseases.Achondroplasia.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/achondroplasia/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Achondroplasia

def drug_vosoritide_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling : Statement where
  id := "drug_vosoritide_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling"
  text := "vosoritide raises CNP-NPR2 counter-regulation of FGFR3-MAPK signaling"
  claim := .effect vosoritide .pos (.phenotype s_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling)
  evidence := [
    { pmid := 34694597, year := 2021, kind := .review, polarity := .supports, note := "Vosoritide acts to restore chondrogenesis through its binding to natriuretic peptide receptor B (NPR-B), resulting in the inhibition of downstream signalling pathways of the overactive FGFR3 gene." },
    { pmid := 41967490, year := 2026, kind := .observational, polarity := .supports, note := "Vosoritide promotes growth through inhibition of the Ras-MAPK (mitogen-activated protein kinase) pathway. This pathway is downstream of FGFR3, the protein in which activating variants lead to achondroplasia and hypochondroplasia." },
    { pmid := 42877102, year := 2026, kind := .review, polarity := .supports, note := "Vosoritide is a 39-amino-acid recombinant human CNP analog made from the 37 C-terminal amino acids of human CNP-53 and an N-terminal Pro-Gly extension that enhances resistance to NEP degradation (D. M. Galetaki and Dauber, 2024; Lorget et al., 2012). It remains a direct NPR-B agonist and functionally antagonizes hyperactive FGFR3-driven downstream MAPK signaling, thereby promoting chondrocyte proliferation, differentiation, and linear bone growth (Chan et al., 2022; Lorget et al., 2012)." },
    { pmid := 42883818, year := 2026, kind := .review, polarity := .supports, note := "By stimulating NPR2 and increasing cGMP signaling, vosoritide counterbalances FGFR3-mediated MAPK activation in growth-plate chondrocytes [7]." }
  ]

def gene_FGFR3_prolongedFGFR3SignalingInGrowthPlateChondrocytes : Statement where
  id := "gene_FGFR3_prolongedFGFR3SignalingInGrowthPlateChondrocytes"
  text := "FGFR3 raises FGFR3 signaling (MAPK, ERK, STAT) in growth-plate chondrocytes"
  claim := .effect g_fgfr3 .pos (.phenotype s_prolongedFGFR3SignalingInGrowthPlateChondrocytes)
  evidence := [
    { pmid := 11294897, year := 2001, kind := .inVitro, polarity := .supports, note := "A derivative containing all conserved tyrosine residues stimulates cellular transformation and activation of several FGFR3 signaling pathways. Substitution of all nonactivation loop tyrosine residues with phenylalanine rendered this FGFR3 construct inactive, despite the presence of the activating K650E mutation. Addition of a single tyrosine residue, Y724, restored its ability to stimulate cellular transformation, phosphatidylinositol 3-kinase activation, and phosphorylation of Shp2, MAPK, Stat1, and Stat3." }
  ]

end BioLean.Diseases.Achondroplasia
