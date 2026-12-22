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

def drug_budesonide_chronicInflammation : Statement where
  id := "drug_budesonide_chronicInflammation"
  text := "budesonide lowers chronic airway inflammation"
  claim := .effect budesonide .neg (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 37852657, year := 2023, kind := .review, polarity := .supports, note := "In COPD lung macrophages both fluticasone propionate and budesonide alter expression of markers involved in bacterial recognition [144] and reduce S. pneumoniae- or H. influenzae-induced cytokine release [148]." },
    { pmid := 40344364, year := 2025, kind := .inVitro, polarity := .supports, note := "In LMs, budesonide significantly inhibited the basal and LPS‐stimulated production of TNF‐α, CCL2, CCL4, and CXCL8 in a concentration‐dependent manner, with a higher inhibitory effect at 10−8 M for TNF‐α and CCL2 than for CCL4 and CXCL8 (Figure 3 and Table 2)." },
    { pmid := 40958221, year := 2025, kind := .review, polarity := .supports, note := "Previous studies have reported that sputum eosinophilia can predict clinical benefit from steroid treatment in patients with COPD.[19] In a 3-center, single-blind, crossover trial, a 4-week treatment with inhaled budesonide, sputum eosinophilia presented in about one-third of patients with smoking-related moderate to severe COPD.[19] These patients showed significant improvement in dyspnea, lung function, and quality of life, along with a marked reduction in eosinophil counts.[19] The study highlights sputum eosinophilia as a key marker for identifying COPD patients who may benefit from corticosteroid therapy.[19]" },
    { pmid := 41376931, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Budesonide failed to inhibit inflammation or upregulate GR and HDAC2." }
  ]

def drug_fluticasoneFuroate_chronicInflammation : Statement where
  id := "drug_fluticasoneFuroate_chronicInflammation"
  text := "fluticasoneFuroate lowers chronic airway inflammation"
  claim := .effect fluticasoneFuroate .neg (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 39696097, year := 2024, kind := .review, polarity := .supports, note := "The addition of FF, an inhaled corticosteroid, to UMEC/VI dual therapy provides anti-inflammatory effects, reducing airway inflammation and improving lung function [58, 59]." }
  ]

def drug_fluticasonePropionate_chronicInflammation : Statement where
  id := "drug_fluticasonePropionate_chronicInflammation"
  text := "fluticasonePropionate lowers chronic airway inflammation"
  claim := .effect fluticasonePropionate .neg (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 35332239, year := 2022, kind := .inVitro, polarity := .refutes, note := "In this work, inflammatory LPS or an oxidative CSE stimulus activated human neutrophils to release IL-8 and MMP9 that was effectively inhibited by the corticosteroid fluticasone propionate in neutrophils from healthy subjects but not in neutrophils from severe asthma and COPD, showing insensitivity to the anti-inflammatory effects of corticosteroid." },
    { pmid := 35887686, year := 2022, kind := .inVitro, polarity := .supports, note := "Fluticasone propionate suppresses pro-inflammatory cytokines, such as interleukin-6 (IL-6), IL-8, and tumor necrosis factor-α, in alveolar macrophages and epithelial cells stimulated with dust or lipopolysaccharide in vitro [26]." },
    { pmid := 37852657, year := 2023, kind := .review, polarity := .supports, note := "In COPD lung macrophages both fluticasone propionate and budesonide alter expression of markers involved in bacterial recognition [144] and reduce S. pneumoniae- or H. influenzae-induced cytokine release [148]." }
  ]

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

def gene_HHIP_alveolarDestruction : Statement where
  id := "gene_HHIP_alveolarDestruction"
  text := "HHIP lowers alveolar destruction (Hhip-deficient mice develop emphysema)"
  claim := .effect g_hhip .neg (.phenotype s_alveolarDestruction)
  evidence := [
    { pmid := 38417378, year := 2024, kind := .mechanistic, polarity := .supports, note := "As we reported previously, Hhip haploinsufficient (Hhip+/−) mice showed increased susceptibility to smoke-induced or age-related emphysema,7,8 associated with increased oxidative stress after cigarette smoke exposure and/or increased lymphocyte activation in murine lungs during ageing,7, 8, 9 recapitulating human COPD development in subjects carrying risk alleles." },
    { pmid := 40333979, year := 2025, kind := .mechanistic, polarity := .supports, note := "Histological analysis of adult Gli1HHIPCKO mice, in which Hhip was deleted at the neonatal stage, demonstrated increased airspace and MLI, indicative of an emphysema phenotype (fig. S6, A and B)." },
    { pmid := 42190016, year := 2026, kind := .mechanistic, polarity := .supports, note := "The Hhip+/- mice had a significantly higher rate of emphysema development with aging compared to the WT mice." },
    { pmid := 42562589, year := 2026, kind := .review, polarity := .supports, note := "Among these, hedgehog interacting protein (Hhip)+/− mice develop spontaneous age-dependent emphysema and increased lung compliance [89], likely due to the exuberant activation of CD8 effector T-cells [90], also detected in early human COPD [91]." }
  ]

def gene_FAM13A_alveolarDestruction : Statement where
  id := "gene_FAM13A_alveolarDestruction"
  text := "FAM13A raises alveolar destruction (Fam13a-deficient mice resist smoke-induced emphysema)"
  claim := .effect g_fam13a .pos (.phenotype s_alveolarDestruction)
  evidence := [
    { pmid := 34224973, year := 2021, kind := .mechanistic, polarity := .supports, note := "Fam13a -/- mice were resistant to cigarette smoke (CS)-induced emphysema through promoting β-catenin/Wnt activation." },
    { pmid := 41729077, year := 2026, kind := .review, polarity := .supports, note := "CS-exposed, Fam13a-deficient mice are protected against emphysema compared with WT controls, providing direct functional validation of this GWAS-identified risk locus (149)." },
    { pmid := 42266412, year := 2026, kind := .review, polarity := .supports, note := "In murine models of smoke-induced airway injury, FAM13A deficiency enhances the repair and regenerative capacity of alveolar type II cells, thereby mitigating alveolar destruction (Lin et al. 2021)." },
    { pmid := 42343340, year := 2026, kind := .observational, polarity := .supports, note := "FAM13A-/- mice were resistant to chronic cigarette smoke-induced emphysema compared with FAM13A +/+ mice, as complete loss of FAM13A activates compensatory Wnt/β-catenin mediated alveolar repair pathways [3], thereby providing protection against emphysema." }
  ]

def gene_CHRNA5_alveolarDestruction : Statement where
  id := "gene_CHRNA5_alveolarDestruction"
  text := "CHRNA5 lowers alveolar destruction (alpha5SNP mice develop emphysema)"
  claim := .effect g_chrna5 .neg (.phenotype s_alveolarDestruction)
  evidence := [
    { pmid := 34737286, year := 2021, kind := .mechanistic, polarity := .supports, note := "Importantly, emphysema naturally occurred at 54 weeks in α5SNP HO mice, whereas a significant increase in inflammatory cells, especially macrophages, was already present at 24 weeks (Fig. 2c and d, Fig. S4)." },
    { pmid := 36230899, year := 2022, kind := .mechanistic, polarity := .supports, note := "We previously demonstrated using in vivo, ex vivo, and in vitro approaches the contribution of α5SNP in airway epithelial remodeling and the development of emphysema in murine models, by inducing molecular and cellular changes and promoting the inflammatory response [22,23]." }
  ]

def gene_APOE_alveolarDestruction : Statement where
  id := "gene_APOE_alveolarDestruction"
  text := "APOE lowers alveolar destruction (Apoe-deficient mice develop emphysema)"
  claim := .effect g_apoe .neg (.phenotype s_alveolarDestruction)
  evidence := [
    { pmid := 33285739, year := 2020, kind := .observational, polarity := .supports, note := "Apolipoprotein E-deficient (ApoE−/−) mice is considered to be the best suitable animal model to study the CVD with emphysema.[31,32] Previous study observed enlarged airspace, increased macrophages and lymphocytes, elevated matrix metalloproteinase-9 (MMP-9) activity and MMP-12 expression in the lungs of Apoe−/-mice on a Western-type diet.[11] The authors considered that abnormal cholesterol efflux resulted in emphysema development by the TLR pathway activation in the Apoe−/-mice fed with an atherogenic diet, even in the absence of smoking.[11]" },
    { pmid := 40559469, year := 2025, kind := .review, polarity := .supports, note := "In an experiment, Apoe−/− mice fed a Western diet exhibited severe systemic hypercholesterolemia, which corresponded to lung inflammation and emphysema development via the TLR4/inflammation/MMP cascade [54]." }
  ]

def gene_CFTR_mucusHypersecretion : Statement where
  id := "gene_CFTR_mucusHypersecretion"
  text := "CFTR lowers mucus hypersecretion (CFTR loss raises airway mucin production)"
  claim := .effect g_cftr .neg (.phenotype s_mucusHypersecretion)
  evidence := [
    { pmid := 42180765, year := 2026, kind := .review, polarity := .supports, note := "This imbalance was further validated in animal models of CFTR defects: CFTR knockout rats exhibited significantly elevated MUC5B levels by 3 months of age, while MUC5AC levels only markedly increased by 6 months." },
    { pmid := 42274626, year := 2026, kind := .review, polarity := .supports, note := "Experimental airway epithelial studies indicate that CFTR dysfunction promotes oxidative stress and airway dehydration, which activate EGFR and NF-κB signaling and, in turn, induce MUC5AC overexpression, thereby contributing to mucus accumulation, impaired mucociliary clearance, and progressive airway obstruction (Figure 3) [60,61,62]." }
  ]

def gene_HSPA1A_oxidativeStress : Statement where
  id := "gene_HSPA1A_oxidativeStress"
  text := "HSPA1A lowers oxidative stress and mitochondrial dysfunction (HSP70 knockdown raises ROS)"
  claim := .effect g_hspa1a .neg (.phenotype s_oxidativeStressAndMitochondrialDysfunction)
  evidence := [
    { pmid := 40066224, year := 2025, kind := .inVitro, polarity := .supports, note := "Parallelly, the protein levels of ROS‐resistance genes, including superoxide dismutase 2 (SOD2), catalase (CAT), and nuclear factor erythroid 2‐related factor 2 (Nrf2), were all reduced by over half (Figure 4J–L), suggesting that HSPA1A deficiency substantially promoted ROS overproduction." },
    { pmid := 42553218, year := 2026, kind := .inVitro, polarity := .supports, note := "Moreover, hyperthermia-induced oxidative stress and mitochondrial dysfunction were strikingly suppressed by overexpression of HSP70 but were driven by knockdown of HSP70 (all P < 0.05; Figures 5A–H)." },
    { pmid := 43113631, year := 2026, kind := .inVitro, polarity := .supports, note := "Furthermore, HSP70 knockdown markedly elevated mtROS levels, as assessed by MitoSox staining and flow cytometry, and impaired mitochondrial respiratory capacity, as indicated by a mitochondrial stress assay, while also disrupting MMP, as shown by JC‑1 staining and flow cytometry." }
  ]

def gene_NPNT_cellularSenescence : Statement where
  id := "gene_NPNT_cellularSenescence"
  text := "NPNT lowers cellular senescence (nephronectin loss promotes alveolar epithelial senescence)"
  claim := .effect g_npnt .neg (.phenotype s_cellularSenescence)
  evidence := [
    { pmid := 40444575, year := 2025, kind := .mechanistic, polarity := .supports, note := "Collectively, these results demonstrate that NPNT levels are inversely correlated with cellular senescence, and the lack of NPNT promotes cell senescence, whereas NPNT overexpression in AT2 cells aids in the recovery and regeneration of damaged alveolar epithelial cells." }
  ]

def gene_CHRNA4_chronicInflammation : Statement where
  id := "gene_CHRNA4_chronicInflammation"
  text := "CHRNA4 raises lung inflammation (alpha4 nAChR knockout mice make less lung pro-inflammatory cytokine after LPS)"
  claim := .effect g_chrna4 .pos (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 39457087, year := 2024, kind := .mechanistic, polarity := .supports, note := "Our observations suggest that LPS promotes lung injury by stimulating redox stress, which activates α4 nAChR signaling and drives proinflammatory cytokine expression." },
    { pmid := 39457087, year := 2024, kind := .mechanistic, polarity := .refutes, note := "One intriguing observation was that α4 nAChR expression was not necessary for the influx of immune cells into the lungs of LPS-treated animals, as a similar number of immune cells were counted in the lungs of LPS-treated WT and knockout animals (Figure 2)." }
  ]

end BioLean.Diseases.Copd
