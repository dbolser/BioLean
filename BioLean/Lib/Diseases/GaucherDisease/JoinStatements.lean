import BioLean
import BioLean.Lib.Diseases.GaucherDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/gaucher_disease/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.GaucherDisease

-- drug_imiglucerase_glucosylceramidaseActivity: no sound quote, no statement.

-- drug_velaglucerase_glucosylceramidaseActivity: no sound quote, no statement.

-- drug_taliglucerase_glucosylceramidaseActivity: no sound quote, no statement.

def drug_eliglustat_increasedGlucosylceramideSynthesis : Statement where
  id := "drug_eliglustat_increasedGlucosylceramideSynthesis"
  text := "eliglustat lowers increased glucosylceramide synthesis"
  claim := .effect eliglustat .neg (.phenotype s_increasedGlucosylceramideSynthesis)
  evidence := [
    { pmid := 20439622, year := 2010, kind := .observational, polarity := .supports, note := "Eliglustat tartrate (Genz-112638), a specific inhibitor of glucosylceramide synthase, is under development as an oral substrate reduction therapy for Gaucher disease type 1 (GD1)." },
    { pmid := 27522145, year := 2017, kind := .review, polarity := .supports, note := "Eliglustat is a selective, potent inhibitor of glucosylceramide synthase, the enzyme responsible for biosynthesis of glucosylceramides which accumulate in Gaucher disease." },
    { pmid := 40710527, year := 2025, kind := .observational, polarity := .supports, note := "Eliglustat is a potent, specific inhibitor of the enzyme glucosylceramide synthase (GCS) and serves as a substrate reduction therapy (SRT) for adult patients with Gaucher disease type 1 (GD1)." },
    { pmid := 41812503, year := 2026, kind := .observational, polarity := .supports, note := "An alternative therapeutic strategy involves reducing the endogenous production of glucosylceramide, the accumulated substrate, by inhibiting glucosylceramide synthase [16]. This mechanism of action is shared by miglustat and eliglustat, both approved for clinical use in GD." },
    { pmid := 41899245, year := 2026, kind := .observational, polarity := .supports, note := "Eliglustat is a next-generation SRT that selectively inhibits glucosylceramide synthase (GCS), a key enzyme in GluCer biosynthesis [15]." }
  ]

def drug_miglustat_increasedGlucosylceramideSynthesis : Statement where
  id := "drug_miglustat_increasedGlucosylceramideSynthesis"
  text := "miglustat lowers increased glucosylceramide synthesis"
  claim := .effect miglustat .neg (.phenotype s_increasedGlucosylceramideSynthesis)
  evidence := [
    { pmid := 18728838, year := 2008, kind := .review, polarity := .supports, note := "An alternative therapeutic approach is substrate reduction therapy with N-butyldeoxynojirimycin (NB-DNJ) (miglustat; Zavesca((R))), an imino sugar that reversibly inhibits glucosylceremide synthase and reduces intracellular storage of glucosylceramide." },
    { pmid := 20525256, year := 2010, kind := .review, polarity := .supports, note := "Since glycolipid storage appears to contribute to at least some of the neuropathologic features, an iminosugar inhibitor of glucosylceramide synthase (miglustat, also known as N-butyl-deoxynojirimycin, NB-DNJ and OGT 918, later approved for substrate reduction therapy of mild to moderate type 1 Gaucher disease), was administered to npc1 mutant mice and cats." },
    { pmid := 31477883, year := 2019, kind := .review, polarity := .supports, note := "Miglustat was the first such drug to be approved in the early 2000s by the US Food and Drug Administration and the European Medicines Agency for Gaucher disease and in 2009 for Niemann–Pick disease type C in Europe. This iminosugar inhibits glucosylceramide synthase (GCS), which catalyses the initial step in formation of many glycosphingolipids." },
    { pmid := 40924969, year := 2025, kind := .observational, polarity := .supports, note := "Miglustat (Zavesca), a substrate reduction therapy (SLT) approved for other lysosomal storage disorders,4 inhibits glucosylceramide synthase, reducing lysosomal glycosphingolipid (GSL) accumulation." },
    { pmid := 42794762, year := 2026, kind := .review, polarity := .supports, note := "Miglustat (1,5-(butylimino)-1,5-dideoxy-D-glucitol; N-butyl-deoxynojirimycin) is an orally administered iminosugar that crosses the blood-brain barrier and reduces glycosphingolipid synthesis through inhibition of glucosylceramide synthase." }
  ]

def gene_GBA1_impairedSphingolipidCatabolism : Statement where
  id := "gene_GBA1_impairedSphingolipidCatabolism"
  text := "GBA1 raises sphingolipid catabolic process"
  claim := .effect g_gba .pos (.process s_impairedSphingolipidCatabolism)
  evidence := [
    { pmid := 19279011, year := 2009, kind := .inVitro, polarity := .supports, note := "Silencing GBA1 blocked PMA-induced degradation of glucosylceramide and generation of sphingosine, the source for ceramide biosynthesis." }
  ]

end BioLean.Diseases.GaucherDisease
