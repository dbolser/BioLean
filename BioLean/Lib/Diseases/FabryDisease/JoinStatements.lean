import BioLean
import BioLean.Lib.Diseases.FabryDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/fabry_disease/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.FabryDisease

def drug_agalsidaseAlfa_alphaGalactosidaseADeficiency : Statement where
  id := "drug_agalsidaseAlfa_alphaGalactosidaseADeficiency"
  text := "agalsidase alfa lowers alpha-galactosidase A deficiency"
  claim := .effect agalsidaseAlfa .neg (.phenotype s_alphaGalactosidaseADeficiency)
  evidence := [
    { pmid := 21092187, year := 2010, kind := .review, polarity := .supports, note := "In two pediatric clinical trials of ERT with agalsidase alfa, including 37 children [342,343], boys demonstrated reductions in plasma Gb3 levels, and both boys and girls reported reductions in neuropathic pain and in the use of neuropathic pain medications." },
    { pmid := 42983075, year := 2026, kind := .observational, polarity := .supports, note := "While patients receiving agalsidase beta presented with a comparable lyso-Gb3 reduction independent of their ADA-status (p = 0.4140), ADA-positive patients showed significantly less lyso-Gb3 reduction under agalsidase alfa, compared to ADA-negative patients (median reduction by 48% vs 76%, p = 0.0485; Fig. 5E)." }
  ]

def drug_agalsidaseBeta_alphaGalactosidaseADeficiency : Statement where
  id := "drug_agalsidaseBeta_alphaGalactosidaseADeficiency"
  text := "agalsidase beta lowers alpha-galactosidase A deficiency"
  claim := .effect agalsidaseBeta .neg (.phenotype s_alphaGalactosidaseADeficiency)
  evidence := [
    { pmid := 17409312, year := 2007, kind := .observational, polarity := .supports, note := "Long-term agalsidase beta therapy stabilizes renal function in patients without renal involvement at baseline, maintains reduction of plasma GL-3, and sustains GL-3 clearance in capillary endothelial cells and multiple renal cell types." },
    { pmid := 42403387, year := 2026, kind := .observational, polarity := .supports, note := "Studies demonstrate that treatment with agalsidase beta at the approved dose of 1 mg/kg body weight every other week significantly reduces plasma globotriaosylceramide (Gb3) levels (6), decreases Gb3 deposition in critical organs (e.g., heart and kidneys), mitigates organ-related symptoms, lowers mortality risk, and improves patients’ quality of life." }
  ]

def drug_pegunigalsidaseAlfa_alphaGalactosidaseADeficiency : Statement where
  id := "drug_pegunigalsidaseAlfa_alphaGalactosidaseADeficiency"
  text := "pegunigalsidase alfa lowers alpha-galactosidase A deficiency"
  claim := .effect pegunigalsidaseAlfa .neg (.phenotype s_alphaGalactosidaseADeficiency)
  evidence := [
    { pmid := 42631801, year := 2026, kind := .review, polarity := .supports, note := "the BRIDGE study looking at the switch from agalsidase alpha to pegunigalsidase alfa found mean plasma lyso-GL-3 levels reduced by 31% and increased development of IgG antibodies (5/20 patients in addition to the 2/20 who began the study with IgG antibodies) after 12 months of ERT pegunigalsidase alfa [53]." }
  ]

def drug_migalastat_alphaGalactosidaseADeficiency : Statement where
  id := "drug_migalastat_alphaGalactosidaseADeficiency"
  text := "migalastat lowers alpha-galactosidase A deficiency"
  claim := .effect migalastat .neg (.phenotype s_alphaGalactosidaseADeficiency)
  evidence := [
    { pmid := 27834756, year := 2017, kind := .observational, polarity := .supports, note := "Migalastat, a small-molecule pharmacological chaperone, reversibly binds to the active site of α-Gal. In patients with Fabry disease, migalastat stabilises specific mutant forms of the enzyme and promotes trafficking to lysosomes where α-Gal catabolises accumulated disease substrates.3–8" },
    { pmid := 30875019, year := 2019, kind := .inVitro, polarity := .supports, note := "In preclinical studies, migalastat increased α-galactosidase A activity in cultured lymphoblasts and fibroblasts derived from patients with Fabry disease [15, 16]." },
    { pmid := 31477883, year := 2019, kind := .review, polarity := .supports, note := "The pioneering example of this approach is migalastat, described above, that binds to the active site of α-galactosidase A, which is mutated in FD, and stabilizes the mutant enzyme." },
    { pmid := 33721270, year := 2021, kind := .inVitro, polarity := .supports, note := "For numerous AGAL protein mutants, the addition of migalastat under cell culture conditions (HEK293T cells) leads to a significantly increased enzymatic activity [41]." },
    { pmid := 42608886, year := 2026, kind := .observational, polarity := .supports, note := "Migalastat (Galafold) is an oral pharmacological chaperone that stabilizes amenable mutant α-galactosidase A." },
    { pmid := 42631801, year := 2026, kind := .review, polarity := .supports, note := "Clinical trials in treatment-naïve individuals with amenable variants showed that migalastat resulted in a significant reduction in left ventricular mass and plasma lyso-GL-3 levels over 18–24 months, like the effects of ERT [61, 62]." },
    { pmid := 42933686, year := 2026, kind := .observational, polarity := .supports, note := "GLA activity increased significantly after migalastat initiation (P = 0.03), with female patients showing a significantly greater increase (P = 0.02)." },
    { pmid := 43141066, year := 2026, kind := .observational, polarity := .supports, note := "In the 6-month randomised phase 3 study, migalastat significantly lowered plasma lyso-Gb3 in patients with amenable variants (P = 0.003), while the reduction in renal interstitial capillary Gb3 was numerically greater than placebo but did not reach the prespecified primary-endpoint significance (41% vs. 28%, P = 0.30; median change −40.8% vs. −5.6%) (42)." }
  ]

def gene_GLA_alphaGalactosidaseADeficiency : Statement where
  id := "gene_GLA_alphaGalactosidaseADeficiency"
  text := "GLA lowers alpha-galactosidase A deficiency"
  claim := .effect g_gla .neg (.phenotype s_alphaGalactosidaseADeficiency)
  evidence := [
    { pmid := 8804427, year := 1996, kind := .review, polarity := .supports, note := "The degradation of GbOse3Cer was dependent on the presence of both alpha-galactosidase and sphingolipid activator protein B (SAP-B or saposin B)." },
    { pmid := 42824490, year := 2026, kind := .review, polarity := .supports, note := "Fabry disease (FD) is an X-linked lysosomal storage disorder caused by pathogenic mutations in the GLA gene, which leads to deficient α-galactosidase A (α-Gal A) activity and progressive globotriaosylceramide (Gb3) deposition." },
    { pmid := 43005614, year := 2026, kind := .mechanistic, polarity := .supports, note := "Experimental GLA knockout mouse models have demonstrated widespread accumulation of Gb3 and lyso‐Gb3 across multiple visceral organs, particularly in highly vascularised tissues, together with progressive vascular dysfunction characterised by impaired endothelial relaxation and altered cellular signalling secondary to endothelial glycosphingolipid storage [29, 30, 31]." },
    { pmid := 43061294, year := 2026, kind := .inVitro, polarity := .supports, note := "Additionally, CMs derived from hiPSCs corrected by prime editing exhibited GLA protein levels and enzyme activity comparable to those of the isogenic control, with a decrease in Gb3 accumulation." },
    { pmid := 43089385, year := 2026, kind := .observational, polarity := .supports, note := "These variants may disrupt the catalytic center or impair protein folding and stability, leading to reduced α-Gal A activity." }
  ]

end BioLean.Diseases.FabryDisease
