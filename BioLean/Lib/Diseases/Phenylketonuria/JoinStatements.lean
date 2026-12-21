import BioLean
import BioLean.Lib.Diseases.Phenylketonuria.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/phenylketonuria/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Phenylketonuria

def drug_sapropterin_hepaticPAHEnzymeDeficiency : Statement where
  id := "drug_sapropterin_hepaticPAHEnzymeDeficiency"
  text := "sapropterin lowers hepatic PAH enzyme deficiency (raises residual PAH activity)"
  claim := .effect sapropterin .neg (.phenotype s_hepaticPAHEnzymeDeficiency)
  evidence := [
    { pmid := 20971365, year := 2010, kind := .review, polarity := .supports, note := "Tetrahydrobiopterin stimulates phenylalanine hydroxylase activity in about 20% of patients, and in those patients serves as a useful adjunct to the phenylalanine-restricted diet because it increases phenylalanine tolerance and allows some dietary freedom." },
    { pmid := 23644052, year := 2013, kind := .review, polarity := .supports, note := "Sapropterin (Kuvan) is the first non-dietary, FDA-approved, synthetic form of BH4 for patients with phenylketonuria that is effective in lowering blood Phen levels by stabilizing and increasing PAH activity (Trefz et al., 2009, Burton et al., 2010, Utz et al., 2012)." },
    { pmid := 42324212, year := 2026, kind := .review, polarity := .supports, note := "Since 2007, supplementation of BH4 (as sapropterin dihydrochloride) has allowed individuals with attenuated forms of PAH deficiency, associated with certain PAH variants, to follow a less restricted dietary Phe intake by increasing and stabilizing PAH activity [8, 9, 10]." },
    { pmid := 43099690, year := 2026, kind := .review, polarity := .supports, note := "In recent years, Sapropterin (Kuvan®), a synthetic cofactor of PAH, has been launched as a treatment option for certain PKU patients. In responsive patients, residual PAH activity increases, enhancing blood Phe level management and potentially lowering dependence on a Phe-restricted diet." }
  ]

def drug_pegvaliase_hyperphenylalaninemia : Statement where
  id := "drug_pegvaliase_hyperphenylalaninemia"
  text := "pegvaliase lowers hyperphenylalaninemia (degrades phenylalanine)"
  claim := .effect pegvaliase .neg (.phenotype s_hyperphenylalaninemia)
  evidence := [
    { pmid := 29025426, year := 2017, kind := .review, polarity := .supports, note := "PEG-PAL clinical phase II trials have proven short-term reduction in the Phe blood concentrations in adult PKU patients, but further studies are required to observe long-term effectiveness and safety [475]." },
    { pmid := 41762598, year := 2026, kind := .review, polarity := .supports, note := "The approval of pegvaliase (PALYNZIQ®) represented a paradigm shift in the management of phenylketonuria (PKU) by enabling sustained reductions in blood phenylalanine levels and permitting an unrestricted diet." },
    { pmid := 41971647, year := 2026, kind := .observational, polarity := .supports, note := "Pegvaliase effectively lowered blood Phe in Japanese participants with PKU, with no new safety issues with long-term treatment, and many participants were able to liberalize their diet." },
    { pmid := 42435899, year := 2026, kind := .review, polarity := .supports, note := "Enzyme substitution therapy with pegvaliase provides substantial reductions in blood phenylalanine levels and improves dietary liberalization." }
  ]

def gene_PAH_hepaticPAHEnzymeDeficiency : Statement where
  id := "gene_PAH_hepaticPAHEnzymeDeficiency"
  text := "PAH lowers hepatic PAH enzyme deficiency (its normal product hydroxylates phenylalanine to tyrosine)"
  claim := .effect g_pah .neg (.phenotype s_hepaticPAHEnzymeDeficiency)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "PAH is a tetrameric, iron-containing monooxygenase enzyme that catalyses the hydroxylation of Phe to form Tyr18 (FIG. 1)." },
    { pmid := 40943640, year := 2025, kind := .review, polarity := .supports, note := "First described in 1934 by Dr. Ivar Følling [2], PKU is caused by a deficiency in phenylalanine hydroxylase (PAH), an enzyme primarily expressed in the liver that catalyzes the hydroxylation of phenylalanine (Phe) to tyrosine (Tyr)." },
    { pmid := 42324212, year := 2026, kind := .review, polarity := .supports, note := "PAH is a homotetramer that normally converts phenylalanine (Phe) to tyrosine (Tyr) with help of the cosubstrate tetrahydrobiopterin (BH4) [2]. Impaired PAH function causes elvation of blood Phe concentrations (hyperphenylalaninaemia, HPA) and reduced production of Tyr." },
    { pmid := 42580703, year := 2026, kind := .mechanistic, polarity := .supports, note := "PAH is essential for the metabolism of phenylalanine to tyrosine. A lack of functional PAH leads to chronic hyperphenylalaninemia, which can cause severe neurological damage, leading to intellectual disability, psychological disorders, and seizures [1, 2, 3, 4, 5, 6]." },
    { pmid := 42604036, year := 2026, kind := .observational, polarity := .supports, note := "These enzymes mediate critical hydroxylation reactions in phenylalanine (Phe) and monoamine metabolism: PAH converts Phe to tyrosine (Tyr), TH converts Tyr to L-DOPA, and TPH converts tryptophan to 5-hydroxytryptophan; L-DOPA and 5-hydroxytryptophan are then further converted to dopamine and serotonin, respectively [7]." },
    { pmid := 42616575, year := 2026, kind := .inVitro, polarity := .supports, note := "Phenylketonuria (PKU) is a rare metabolic disorder caused by pathogenic mutations in the phenylalanine hydroxylase (PAH) gene, which impair the conversion of phenylalanine to tyrosine, leading to subsequent neurotoxicity." },
    { pmid := 43188315, year := 2026, kind := .observational, polarity := .supports, note := "The molecular basis lies in the fact that the PAH enzyme functions in a tetrameric form.Severe variants (e.g., nonsense mutations) can lead to a complete loss of enzyme activity, resulting in significantly elevated Phe and the cPKU phenotype." },
    { pmid := 43207016, year := 2026, kind := .observational, polarity := .supports, note := "Phenylketonuria (PKU) and hyperphenylalaninemia (HPA) are inherited metabolic disorders resulting from mutations in the PAH gene, leading to dysfunction of the phenylalanine hydroxylase (PAH) enzyme. This enzyme deficiency prevents the conversion of the amino acid phenylalanine (Phe) to tyrosine (Tyr)." }
  ]

end BioLean.Diseases.Phenylketonuria
