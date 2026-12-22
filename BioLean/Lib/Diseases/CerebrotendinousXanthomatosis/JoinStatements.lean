import BioLean
import BioLean.Lib.Diseases.CerebrotendinousXanthomatosis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cerebrotendinous_xanthomatosis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CerebrotendinousXanthomatosis

def gene_CYP27A1_cyp27a1Sterol27HydroxylaseDeficiency : Statement where
  id := "gene_CYP27A1_cyp27a1Sterol27HydroxylaseDeficiency"
  text := "CYP27A1 lowers CYP27A1 sterol 27-hydroxylase deficiency (its normal product 27-hydroxylates sterols in bile acid synthesis)"
  claim := .effect g_cyp27a1 .neg (.phenotype s_cyp27a1Sterol27HydroxylaseDeficiency)
  evidence := [
    { pmid := 9660774, year := 1998, kind := .review, polarity := .supports, note := "However, recognition that in humans P450c27 is a widely or ubiquitously expressed mitochondrial P450, and that there are alternative pathways of bile acid synthesis which begin with 27-hydroxylation of cholesterol catalyzed by P450c27, suggests the need to reevaluate the role of this enzyme and its catalytic properties." },
    { pmid := 24529992, year := 2014, kind := .review, polarity := .supports, note := "CYP27A1 is the only mitochondrial 25-hydroxylase. It was initially identified as a sterol 27-hydroxylase involved in bile acid synthesis." },
    { pmid := 41618274, year := 2026, kind := .observational, polarity := .supports, note := "Cerebrotendinous xanthomatosis (CTX) is an inherited metabolic disorder caused by variants in CYP27A1 leading to loss of sterol-27-hydroxylase activity." },
    { pmid := 42310195, year := 2026, kind := .review, polarity := .supports, note := "Expression of each of these missense variants in cultured cells showed reduced CYP27A1 protein levels and significantly diminished enzyme activity for p.(Arg479Cys) and no enzyme activity for p.(Arg395Cys) [9]." },
    { pmid := 42941228, year := 2026, kind := .observational, polarity := .supports, note := "Sterol 27-hydroxylase is a mitochondrial enzyme encoded by CYP27A1 and participates in both the classical/neutral and alternative/acidic pathways of bile acid synthesis by catalyzing sterol 27-hydroxylation (Figure 1) [21]." }
  ]

def drug_chenodiol_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis : Statement where
  id := "drug_chenodiol_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis"
  text := "chenodiol lowers chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis (replaces CDCA and restores feedback on bile acid synthesis)"
  claim := .effect chenodiol .neg (.phenotype s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis)
  evidence := [
    { pmid := 39760285, year := 2025, kind := .observational, polarity := .supports, note := "CDCA treatment improved her biochemical profile, reducing serum cholestanol levels and normalizing urinary bile alcohol excretion." },
    { pmid := 41324091, year := 2025, kind := .review, polarity := .supports, note := "When chenodiol levels are increased in the enterohepatic bile acid pool, the CYP7A1 gene is downregulated, which leads to a reduction in the levels of cholestanol and urine 23S‐Pentol (a bile alcohol which accumulates abnormally in patients with CTX)." },
    { pmid := 41793373, year := 2026, kind := .observational, polarity := .supports, note := "Upon initiation of CDCA treatment, cholestanol and bile alcohol levels usually decrease within weeks, leading to normal or near normal levels." },
    { pmid := 42725135, year := 2026, kind := .observational, polarity := .supports, note := "Prior to its Food and Drug Administration (FDA) approval to treat adults with CTX in 2025, CDCA was considered a medical necessity for the treatment of CTX by the FDA and was used off‐label in CTX patients of all ages to repress CYP7A1 activation, decrease levels of cholestanol and bile alcohols 2 , 3 , 4 and improve clinical outcomes in patients with CTX." }
  ]

end BioLean.Diseases.CerebrotendinousXanthomatosis
