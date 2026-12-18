import BioLean
import BioLean.Lib.Diseases.MultipleSclerosis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/multiple_sclerosis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.MultipleSclerosis

def gene_CBLB_demyelination : Statement where
  id := "gene_CBLB_demyelination"
  text := "CBLB lowers autoreactive T cell activation that drives demyelination"
  claim := .effect g_cblb .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 36185364, year := 2022, kind := .mechanistic, polarity := .supports, note := "Cbl-b expression in macrophages, but not T cells or dendritic cells (DCs), restrains the generation of pathogenic Th17 cells and the development of EAE." }
  ]

-- gene_CD40_ebna1GlialCAMMolecularMimicry: no sound quote, no statement.

-- gene_CD5_demyelination: no sound quote, no statement.

-- gene_CD86_demyelination: no sound quote, no statement.

def gene_GATA3_demyelination : Statement where
  id := "gene_GATA3_demyelination"
  text := "GATA3 raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_gata3 .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 24463292, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Histologically, GATA3-tg mice had decreased levels of meningitis and demyelination in the spinal cord, and anti-inflammatory cytokine profiles immunologically, however both groups developed similar levels of MOG-specific lymphoproliferative responses." },
    { pmid := 37449212, year := 2023, kind := .mechanistic, polarity := .supports, note := "Early deletion of Gata3 in three complimentary conditional knockout models by Cre-ERT2, hCd2 Cre and Tbx21 Cre, respectively, limited the pathogenicity of Th17 cells during EAE, which was correlated with a defect in generating pathogenic T-bet-expressing Th17 cells." }
  ]

def gene_IL12A_demyelination : Statement where
  id := "gene_IL12A_demyelination"
  text := "IL12A raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_il12a .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 12471147, year := 2002, kind := .mechanistic, polarity := .refutes, note := "Typical spinal cord mononuclear cell infiltration and demyelination were observed in wild-type and IL-12p35(-/-) mice, whereas IL-12p40(-/-) mice had normal spinal cords." },
    { pmid := 29051763, year := 2017, kind := .mechanistic, polarity := .refutes, note := "We further show that IL-12p35 conferred protection from neuropathy by inhibiting the expansion of pathogenic Th17 and Th1 cells and inhibiting trafficking of inflammatory cells into the brain and spinal cord." }
  ]

-- gene_IL2RA_demyelination: no sound quote, no statement.

def gene_IL7R_demyelination : Statement where
  id := "gene_IL7R_demyelination"
  text := "IL7R raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_il7r .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 23530149, year := 2013, kind := .mechanistic, polarity := .supports, note := "Compared with wild-type (WT) mice, IL7RTg(IL7R-/-) mice exhibited reduced paralysis and myelin damage that correlated with dampened effector responses, namely decreased TNF production." },
    { pmid := 26223651, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Against our expectations, IL-7Rα expression on T cells from IL-23R−/− mice did not restore EAE susceptibility and did not promote the expansion of Th17 cells." },
    { pmid := 26319414, year := 2015, kind := .mechanistic, polarity := .supports, note := "Accordingly, short-term in vivo IL-7Rα blockade inhibited the activation and expansion of autoantigen-specific CD4(+) T cells and, when used to treat experimental autoimmune encephalomyelitis (EAE), prevented and ameliorated disease." }
  ]

def gene_TNFSF14_demyelination : Statement where
  id := "gene_TNFSF14_demyelination"
  text := "TNFSF14 raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_tnfsf14 .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 23720813, year := 2013, kind := .mechanistic, polarity := .supports, note := "However, myelin oligodendrocyte glycoprotein peptide-specific CD4(+) T cells from LIGHT-deficient mice showed reduced IFN-γ and IL-17 production and migration." }
  ]

end BioLean.Diseases.MultipleSclerosis
