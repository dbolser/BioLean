import BioLean
import BioLean.Lib.Diseases.AlphaMannosidosis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alpha_mannosidosis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AlphaMannosidosis

def drug_velmanase_man2b1LysosomalAlphaMannosidaseDeficiency : Statement where
  id := "drug_velmanase_man2b1LysosomalAlphaMannosidaseDeficiency"
  text := "velmanase alfa lowers MAN2B1 lysosomal alpha-mannosidase deficiency"
  claim := .effect velmanase .neg (.phenotype s_man2b1LysosomalAlphaMannosidaseDeficiency)
  evidence := [
    { pmid := 18713755, year := 2008, kind := .mechanistic, polarity := .supports, note := "After intravenous administration of different doses (25-500 U/kg), rhLAMAN was widely distributed among tissues, and immunohistochemistry revealed lysosomal delivery of the injected enzyme." },
    { pmid := 42482083, year := 2026, kind := .review, polarity := .supports, note := "A newer treatment is enzyme replacement therapy (ERT) with recombinant human velmanase alfa (VA), which is a recombinant enzyme that reaches lysosomes through mannose-6-phosphate receptors and breaks down accumulated mannose-rich oligosaccharides [19]." },
    { pmid := 42553539, year := 2026, kind := .observational, polarity := .supports, note := "Enzyme replacement therapy (ERT, human recombinant alpha-mannosidase) has replaced allogeneic stem cell transplant as the mainstay of therapy, thus improving disease-related outcomes with, for example, reduced serum oligosaccharide levels, greater functional capacity, and improved quality of life, all with a good safety profile." }
  ]

def gene_MAN2B1_mannoseRichOligosaccharideLysosomalStorage : Statement where
  id := "gene_MAN2B1_mannoseRichOligosaccharideLysosomalStorage"
  text := "MAN2B1 raises glycoprotein catabolic process (the breakdown whose failure stores mannose-rich oligosaccharides)"
  claim := .effect g_man2b1 .pos (.process s_mannoseRichOligosaccharideLysosomalStorage)
  evidence := [
    { pmid := 8910458, year := 1996, kind := .review, polarity := .supports, note := "We have cloned and expressed two cDNAs encoding the human lysosomal alpha-mannosidase (EC 3.2.1.24) by RT-PCR of human spleen mRNA. This enzyme is required for the degradation of N-linked carbohydrates during glycoprotein catabolism in eucaryotic cells." },
    { pmid := 16115860, year := 2005, kind := .review, polarity := .supports, note := "In contrast, LysMan cleaved all of the alpha-linked mannose residues from high mannose oligosaccharides except the core alpha1-6mannose residue." }
  ]

end BioLean.Diseases.AlphaMannosidosis
