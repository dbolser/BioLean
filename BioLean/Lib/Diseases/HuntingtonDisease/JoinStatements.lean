import BioLean
import BioLean.Lib.Diseases.HuntingtonDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/huntington_disease/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HuntingtonDisease

def drug_tetrabenazine_chorea : Statement where
  id := "drug_tetrabenazine_chorea"
  text := "tetrabenazine lowers chorea (depletes striatal dopamine by VMAT2 inhibition)"
  claim := .effect tetrabenazine .neg (.phenotype p_chorea)
  evidence := [
    { pmid := 16476934, year := 2006, kind := .observational, polarity := .supports, note := "TBZ treatment resulted in a reduction of 5.0 units in chorea severity compared with a reduction of 1.5 units on placebo treatment (adjusted mean effect size = -3.5 +/- 0.8 UHDRS units [mean +/- SE]; 95% CI: -5.2, -1.9; p < 0.0001)." },
    { pmid := 21171977, year := 2010, kind := .review, polarity := .supports, note := "However, only tetrabenazine, a dopamine depleting drug, has been shown in a controlled trial to significantly reduce chorea [31]." },
    { pmid := 42830967, year := 2026, kind := .observational, polarity := .supports, note := "However, a small comparative study in Huntington disease reported improvement in chorea with both aripiprazole and tetrabenazine, with better tolerability in the aripiprazole group [16]." },
    { pmid := 42865828, year := 2026, kind := .observational, polarity := .supports, note := "Dopamine‐depleting agents, including tetrabenazine and deutetrabenazine, are established therapies for the treatment of chorea, although their use may be limited by availability, cost, and monitoring requirements in resource‐constrained settings." },
    { pmid := 42912861, year := 2026, kind := .observational, polarity := .supports, note := "A 12-week placebo-controlled randomized trial demonstrated that tetrabenazine improved chorea but worsened function and cognition vs placebo.25" }
  ]

def gene_HTT_mutantHuntingtinProteinAggregation : Statement where
  id := "gene_HTT_mutantHuntingtinProteinAggregation"
  text := "HTT raises mutant huntingtin protein aggregation (its polyglutamine-expanded product assembles into inclusions)"
  claim := .effect g_htt .pos (.process s_mutantHuntingtinProteinAggregation)
  evidence := [
    { pmid := 9267033, year := 1997, kind := .mechanistic, polarity := .supports, note := "We have observed that mice transgenic for exon 1 of the human HD gene carrying (CAG)115 to (CAG)156 repeat expansions develop pronounced neuronal intranuclear inclusions, containing the proteins huntingtin and ubiquitin, prior to developing a neurological phenotype." },
    { pmid := 9302293, year := 1997, kind := .observational, polarity := .supports, note := "An NH2-terminal fragment of mutant huntingtin was localized to neuronal intranuclear inclusions (NIIs) and dystrophic neurites (DNs) in the HD cortex and striatum, which are affected in HD, and polyglutamine length influenced the extent of huntingtin accumulation in these structures." },
    { pmid := 16286508, year := 2005, kind := .inVitro, polarity := .supports, note := "Expression of Flag-tagged N-HttQ68 caused the formation of cytoplasmic aggregates in ∼30% of the expressing cells, with a strong colocalization of p62 and N-HttQ68 in these aggregated structures (Fig. 7 A)." },
    { pmid := 41820831, year := 2026, kind := .inVitro, polarity := .supports, note := "After four days, GFP puncta appeared in cells expressing GFPmHttQ103 but not GFPHttQ25 or GFP alone, suggesting that a long polyglutamine tract is sufficient to induce puncta formation in Dictyostelium cells at high cell density (Fig. 4A)." },
    { pmid := 42786547, year := 2026, kind := .review, polarity := .supports, note := "Neuropathology in HD is marked by a progressive loss of neurons in the caudate putamen and the deposition of mutant HTT aggregates as cytoplasmic and nuclear inclusions." },
    { pmid := 42817626, year := 2026, kind := .review, polarity := .supports, note := "Huntington's disease is caused by the trinucleotide repeat CAG expansion in the huntingtin gene, resulting in an N-terminal polyglutamine (polyQ) tract that renders the huntingtin protein (HTT) prone to misfolding and aggregation." },
    { pmid := 42836480, year := 2026, kind := .review, polarity := .supports, note := "Huntington's disease is characterized by the progressive misfolding and aggregation of mutant huntingtin, a dynamic process generating a heterogeneous spectrum of soluble oligomers, fibrillar assemblies and inclusion bodies." },
    { pmid := 42852943, year := 2026, kind := .review, polarity := .supports, note := "Huntington's Disease (HD) is a progressive neurodegenerative disease that is caused by a CAG-repeat expansion in the exon 1 of the huntingtin ( HTT ) gene, which results in the formation of toxic mutant HTT (mHTT) exon 1 fragments with expanded polyglutamine (polyQ) stretch. These mHTT fragments are prone to misfolding and aggregation, causing cytotoxicity, particularly in the striatal neurons." },
    { pmid := 42950817, year := 2026, kind := .observational, polarity := .supports, note := "Cortical and striatal neurons also shared a key pathological feature: nuclear inclusions of aggregated HTT protein in those nuclei with expansions well beyond 150 CAGs." }
  ]

def gene_HTT_mitochondrialDysfunction : Statement where
  id := "gene_HTT_mitochondrialDysfunction"
  text := "HTT lowers mitochondrial dysfunction (its normal product keeps mitochondria normal)"
  claim := .effect g_htt .neg (.phenotype s_mitochondrialDysfunction)
  evidence := [
    { pmid := 11092755, year := 2000, kind := .inVitro, polarity := .supports, note := "Although the majority did not differ, dramatic changes in six classes revealed that huntingtin's function is essential for the normal nuclear (nucleoli, transcription factor-speckles) and perinuclear membrane (mitochondria, endoplasmic reticulum, Golgi and recycling endosomes) organelles and for proper regulation of the iron pathway." }
  ]

end BioLean.Diseases.HuntingtonDisease
