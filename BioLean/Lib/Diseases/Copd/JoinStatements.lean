import BioLean
import BioLean.Lib.Diseases.Copd.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/copd/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Copd

def drug_albuterol_beta2Receptor : Statement where
  id := "drug_albuterol_beta2Receptor"
  text := "albuterol raises beta-2 adrenergic receptor activity in airway smooth muscle"
  claim := .effect albuterol .pos (.activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors)
  evidence := [
    { pmid := 29489143, year := 2026, kind := .review, polarity := .supports, note := "Albuterol, also known as salbutamol, is a short-acting β2-adrenergic agonist used to treat and prevent bronchospasm in patients with reversible obstructive airway disease, including asthma and exercise-induced bronchospasm." },
    { pmid := 42274909, year := 2026, kind := .observational, polarity := .supports, note := "Salbutamol is a commonly prescribed selective short‐acting beta2‐agonist, which reaches peak systemic concentrations 1–3 h following oral ingestion [24]." }
  ]

def drug_arformoterol_beta2Receptor : Statement where
  id := "drug_arformoterol_beta2Receptor"
  text := "arformoterol raises beta-2 adrenergic receptor activity in airway smooth muscle"
  claim := .effect arformoterol .pos (.activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors)
  evidence := [
    { pmid := 42110779, year := 2026, kind := .review, polarity := .supports, note := "Arformoterol tartrate, the (R,R)-enantiomer of formoterol, is a potent long-acting β2-adrenergic agonist used in the management of moderate to severe COPD." }
  ]

def drug_formoterol_beta2Receptor : Statement where
  id := "drug_formoterol_beta2Receptor"
  text := "formoterol raises beta-2 adrenergic receptor activity in airway smooth muscle"
  claim := .effect formoterol .pos (.activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors)
  evidence := [
    { pmid := 42450874, year := 2026, kind := .review, polarity := .supports, note := "Formoterol has been shown to be a near–full β2-agonist whereas salmeterol shows the lowest intrinsic efficacy among LABAs, consistent with its partial agonism [38]." }
  ]

def drug_indacaterol_beta2Receptor : Statement where
  id := "drug_indacaterol_beta2Receptor"
  text := "indacaterol raises beta-2 adrenergic receptor activity in airway smooth muscle"
  claim := .effect indacaterol .pos (.activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors)
  evidence := [
    { pmid := 34069899, year := 2021, kind := .inVitro, polarity := .supports, note := "The aim of this study was to compare the bronchoprotective effect of the long-acting β2-agonist indacaterol and the long-acting muscarinic M3-antagonist glycopyrrolate (also known as glycopyrronium) on large and small guinea pig intrapulmonary airways as well as in small intrapulmonary airways of COPD patients." },
    { pmid := 42569213, year := 2026, kind := .review, polarity := .supports, note := "Indacaterol maleate (IND) is a long-acting beta-2 agonist (LABA) that takes effect rapidly within minutes of administration and provides 24-h bronchodilation for patients." }
  ]

def drug_salmeterol_beta2Receptor : Statement where
  id := "drug_salmeterol_beta2Receptor"
  text := "salmeterol raises beta-2 adrenergic receptor activity in airway smooth muscle"
  claim := .effect salmeterol .pos (.activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors)
  evidence := [
    { pmid := 32491385, year := 2026, kind := .review, polarity := .supports, note := "Salmeterol is a long-acting beta-2 adrenergic agonist used in the long-term management of asthma and chronic obstructive pulmonary disease (COPD)." },
    { pmid := 41543451, year := 2026, kind := .observational, polarity := .supports, note := "Salmeterol is a long‐acting β2‐agonist [6, 7] used in the treatment of unstable asthma, typically in combination with an inhaled glucocorticoid [8]." }
  ]

def drug_vilanterol_beta2Receptor : Statement where
  id := "drug_vilanterol_beta2Receptor"
  text := "vilanterol raises beta-2 adrenergic receptor activity in airway smooth muscle"
  claim := .effect vilanterol .pos (.activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors)
  evidence := [
    { pmid := 39696097, year := 2024, kind := .review, polarity := .supports, note := "While, vilanterol (LABA) involves binding to beta2-adrenergic receptors in the airways, leading to bronchodilation and relaxation of airway smooth muscle." }
  ]

def drug_aclidinium_m3Receptor : Statement where
  id := "drug_aclidinium_m3Receptor"
  text := "aclidinium lowers muscarinic M3 receptor activity in airway smooth muscle"
  claim := .effect aclidinium .neg (.activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors)
  evidence := [
    { pmid := 41764516, year := 2026, kind := .observational, polarity := .supports, note := "Aclidinium bromide is a long-acting muscarinic antagonist approved as a maintenance bronchodilator to relieve symptoms in adults with COPD." },
    { pmid := 41868726, year := 2026, kind := .observational, polarity := .supports, note := "Purpose A post-authorization safety study program examined the cardiovascular safety of the long-acting muscarinic antagonist (LAMA) aclidinium bromide monotherapy and the LAMA/long-acting β 2 -agonist (LABA) aclidinium bromide/formoterol fumarate." }
  ]

def drug_glycopyrronium_m3Receptor : Statement where
  id := "drug_glycopyrronium_m3Receptor"
  text := "glycopyrronium lowers muscarinic M3 receptor activity in airway smooth muscle"
  claim := .effect glycopyrronium .neg (.activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors)
  evidence := [
    { pmid := 34069899, year := 2021, kind := .inVitro, polarity := .supports, note := "The aim of this study was to compare the bronchoprotective effect of the long-acting β2-agonist indacaterol and the long-acting muscarinic M3-antagonist glycopyrrolate (also known as glycopyrronium) on large and small guinea pig intrapulmonary airways as well as in small intrapulmonary airways of COPD patients." },
    { pmid := 41960011, year := 2026, kind := .observational, polarity := .supports, note := "However, glycopyrronium, a long-acting muscarinic antagonist (LAMA), has a rapid onset (showing statistically significant bronchodilation within five and 15 minutes post-dose), resulting in better early bronchodilation during the first four hours post-dose, with an acceptable safety and tolerability profile [4]." }
  ]

def drug_ipratropium_m3Receptor : Statement where
  id := "drug_ipratropium_m3Receptor"
  text := "ipratropium lowers muscarinic M3 receptor activity in airway smooth muscle"
  claim := .effect ipratropium .neg (.activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors)
  evidence := [
    { pmid := 40069469, year := 2025, kind := .observational, polarity := .supports, note := "Ipratropium bromide is an antagonist of the muscarinic receptors." },
    { pmid := 42572038, year := 2026, kind := .review, polarity := .supports, note := "Anticholinergic bronchodilators, such as ipratropium and tiotropium, act by blocking M3 muscarinic receptors on airway smooth muscle, thereby reducing vagally mediated bronchoconstriction." }
  ]

def drug_revefenacin_m3Receptor : Statement where
  id := "drug_revefenacin_m3Receptor"
  text := "revefenacin lowers muscarinic M3 receptor activity in airway smooth muscle"
  claim := .effect revefenacin .neg (.activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors)
  evidence := [
    { pmid := 30560478, year := 2019, kind := .review, polarity := .supports, note := "Revefenacin is a potent, lung-selective LAMA that prevents bronchoconstriction by inhibiting muscarinic M3 receptors in airway smooth muscle." }
  ]

def drug_tiotropium_m3Receptor : Statement where
  id := "drug_tiotropium_m3Receptor"
  text := "tiotropium lowers muscarinic M3 receptor activity in airway smooth muscle"
  claim := .effect tiotropium .neg (.activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors)
  evidence := [
    { pmid := 40949724, year := 2025, kind := .observational, polarity := .supports, note := "Introduction Tiotropium, a long-acting muscarinic antagonist, is commonly employed for the maintenance treatment of chronic obstructive pulmonary disease (COPD) and asthma." },
    { pmid := 41088610, year := 2025, kind := .observational, polarity := .supports, note := "Tiotropium is a muscarinic antagonist that binds to M3 receptors, thus inhibiting acetylcholine-induced bronchoconstriction mediated by the vagal nerve.[13] The role of inhaled anticholinergics in asthma treatment has gradually expanded." },
    { pmid := 42572038, year := 2026, kind := .review, polarity := .supports, note := "Anticholinergic bronchodilators, such as ipratropium and tiotropium, act by blocking M3 muscarinic receptors on airway smooth muscle, thereby reducing vagally mediated bronchoconstriction." }
  ]

def drug_umeclidinium_m3Receptor : Statement where
  id := "drug_umeclidinium_m3Receptor"
  text := "umeclidinium lowers muscarinic M3 receptor activity in airway smooth muscle"
  claim := .effect umeclidinium .neg (.activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors)
  evidence := [
    { pmid := 39696097, year := 2024, kind := .review, polarity := .supports, note := "Umeclidinium/Vilanterol (UMEC/VI) is a combination of Umeclidinium bromide (UMEC), a long-acting muscarinic antagonist (LAMA), and Vilanterol tridentate (VI), a long-acting beta2-adrenergic agonist (LABA), approved for COPD treatment including chronic bronchitis and emphysema [4–6]." },
    { pmid := 41233376, year := 2025, kind := .observational, polarity := .supports, note := "Umeclidinium functions as a long-acting muscarinic antagonist (LAMA) with reversible action, whereas vilanterol acts as a long-acting beta-agonist (LABA)." }
  ]

-- drug_budesonide_chronicInflammation: no sound quote, no statement.

-- drug_fluticasoneFuroate_chronicInflammation: no sound quote, no statement.

-- drug_fluticasonePropionate_chronicInflammation: no sound quote, no statement.

-- drug_prednisolone_chronicInflammation: no sound quote, no statement.

def drug_roflumilast_chronicInflammation : Statement where
  id := "drug_roflumilast_chronicInflammation"
  text := "roflumilast lowers chronic airway inflammation"
  claim := .effect roflumilast .neg (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 41822510, year := 2026, kind := .review, polarity := .supports, note := "Additionally, roflumilast, a selective PDE4 inhibitor, reduces systemic and pulmonary inflammation in patients with severe COPD and improves disease symptoms." },
    { pmid := 42388963, year := 2026, kind := .observational, polarity := .supports, note := "Roflumilast selectively inhibits PDE-4, increasing intracellular cAMP levels and thereby reducing airway inflammation in COPD." },
    { pmid := 43093267, year := 2026, kind := .review, polarity := .supports, note := "Roflumilast (PDE4 inhibitor) reduces airway inflammation via the cAMP pathway, improving lung function and reducing exacerbation frequency in severe COPD with chronic bronchitis and FEV1 < 50% predicted [35]." }
  ]

def drug_ensifentrine_chronicInflammation : Statement where
  id := "drug_ensifentrine_chronicInflammation"
  text := "ensifentrine lowers chronic airway inflammation"
  claim := .effect ensifentrine .neg (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 40358183, year := 2025, kind := .review, polarity := .supports, note := "The recent FDA approval of Ensifentrine, a dual PDE3/4 inhibitor, can significantly advance COPD management by improving bronchodilation, reducing inflammation, and lowering exacerbation rates with favorable safety outcomes." }
  ]

def drug_azithromycin_chronicInflammation : Statement where
  id := "drug_azithromycin_chronicInflammation"
  text := "azithromycin lowers chronic airway inflammation"
  claim := .effect azithromycin .neg (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 41878298, year := 2026, kind := .review, polarity := .supports, note := "Jain et al18 demonstrated that azithromycin alone or in combination with dexamethasone significantly inhibits the expression of interstitial protein markers, β-catenin, proinflammatory cytokines (TNF-α, IL-1β, IL-6), and pNF-κB in mice exposed to cigarette smoke (CS)." }
  ]

def gene_SERPINA1_alveolarDestruction : Statement where
  id := "gene_SERPINA1_alveolarDestruction"
  text := "SERPINA1 lowers alveolar destruction (alpha-1 antitrypsin inhibits neutrophil elastase)"
  claim := .effect g_serpina1 .neg (.phenotype s_alveolarDestruction)
  evidence := [
    { pmid := 42122032, year := 2026, kind := .observational, polarity := .supports, note := "AAT is the principal endogenous inhibitor of neutrophil elastase; its deficiency impairs the protease–antiprotease balance, resulting in progressive destruction of alveolar structures and chronic airway inflammation [1,2]." },
    { pmid := 42534701, year := 2026, kind := .observational, polarity := .supports, note := "On the other hand, pulmonary disease is due to “toxic loss of function” abnormality, to which AAT deficiency disrupts the protease‐antiprotease balance in the lungs, leading to destruction of elastin by elastase and other proteases in the lung." },
    { pmid := 42741722, year := 2026, kind := .observational, polarity := .supports, note := "A1AT deficiency (A1ATD) leads to a protease-antiprotease imbalance, predisposes the lungs to tissue damage, and the development of emphysema at a younger age, especially among cigarette smokers.1,2" }
  ]

def gene_SCNN1B_mucusHypersecretion : Statement where
  id := "gene_SCNN1B_mucusHypersecretion"
  text := "SCNN1B raises mucus hypersecretion (beta-ENaC dehydrates the airway surface)"
  claim := .effect g_scnn1b .pos (.phenotype s_mucusHypersecretion)
  evidence := [
    { pmid := 36362203, year := 2022, kind := .mechanistic, polarity := .supports, note := "These studies showed that goblet cell numbers and mRNA expression of Gob5, Muc5ac and Muc5b were significantly elevated in βENaC-Tg mice compared to WT and Mmp9-/- mice." },
    { pmid := 39950136, year := 2024, kind := .mechanistic, polarity := .supports, note := "In βENaC transgenic (βENaC) mice, hyperactivity of the lung epithelium sodium channel (ENaC), through airway targeted overexpression of its beta subunit (βENaC, encoded by the Scnn1b gene), results in spontaneous disease characterized by mucus hypersecretion and chronic airway inflammation (21)." },
    { pmid := 42771482, year := 2026, kind := .mechanistic, polarity := .supports, note := "As previously documented (30), ENaC mice exhibit mucus overproduction, as do the CFTR/ENaC mice, while the CFTR mutation alone does not increase mucus production (Figure 1, A and B) but has other pronounced deficiencies (discussed later)." }
  ]

end BioLean.Diseases.Copd
