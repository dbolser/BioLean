import BioLean
import BioLean.Lib.Diseases.Asthma.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/asthma/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Asthma

def drug_albuterol_bronchoconstriction : Statement where
  id := "drug_albuterol_bronchoconstriction"
  text := "albuterol lowers bronchoconstriction"
  claim := .effect albuterol .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 29489143, year := 2026, kind := .review, polarity := .supports, note := "Albuterol, also known as salbutamol, is a short-acting β2-adrenergic agonist used to treat and prevent bronchospasm in patients with reversible obstructive airway disease, including asthma and exercise-induced bronchospasm." },
    { pmid := 43140936, year := 2026, kind := .review, polarity := .supports, note := "Levosalbutamol (LEV) is the pharmacologically active (R)-enantiomer of salbutamol and is used as a bronchodilator for the management of reversible airway obstruction." }
  ]

-- drug_pirbuterol_bronchoconstriction: no sound quote, no statement.

def drug_formoterol_bronchoconstriction : Statement where
  id := "drug_formoterol_bronchoconstriction"
  text := "formoterol lowers bronchoconstriction"
  claim := .effect formoterol .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 40286598, year := 2025, kind := .mechanistic, polarity := .supports, note := "In clinic, long acting B2AR agonists (LABAs) such as formoterol are used in the treatment of asthma as potent bronchodilators but with adverse side effects including the development of tolerance and airway hyperresponsiveness upon chronic administration." },
    { pmid := 42665812, year := 2026, kind := .observational, polarity := .supports, note := "IL-33, but not TSLP, enhances carbachol (Cch)-induced contraction and attenuates formoterol (Form)-induced relaxation of airways in human precision cut lung slices (hPCLS)." },
    { pmid := 42773542, year := 2026, kind := .review, polarity := .supports, note := "Short‐acting beta‐2 agonists (SABAs) provide rapid symptom relief, while long‐acting beta‐2 agonists (LABAs), including formoterol, salmeterol, and indacaterol, provide prolonged bronchodilation and are a key component of maintenance therapy [41]." }
  ]

def drug_salmeterol_bronchoconstriction : Statement where
  id := "drug_salmeterol_bronchoconstriction"
  text := "salmeterol lowers bronchoconstriction"
  claim := .effect salmeterol .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 11316640, year := 2001, kind := .observational, polarity := .supports, note := "Salmeterol provided similar maximal bronchodilatation to ipratropium but had a longer duration of action and a more constant bronchodilatory effect with no evidence of bronchodilator tolerance." },
    { pmid := 42252113, year := 2026, kind := .mechanistic, polarity := .supports, note := "PAM37 significantly enhanced bronchodilation mediated by isoproterenol, formoterol, albuterol and salmeterol (Figure 5c–f)." },
    { pmid := 42773542, year := 2026, kind := .review, polarity := .supports, note := "Short‐acting beta‐2 agonists (SABAs) provide rapid symptom relief, while long‐acting beta‐2 agonists (LABAs), including formoterol, salmeterol, and indacaterol, provide prolonged bronchodilation and are a key component of maintenance therapy [41]." }
  ]

def drug_vilanterol_bronchoconstriction : Statement where
  id := "drug_vilanterol_bronchoconstriction"
  text := "vilanterol lowers bronchoconstriction"
  claim := .effect vilanterol .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 41340126, year := 2025, kind := .inVitro, polarity := .supports, note := "These data also show that umeclidinium and vilanterol are bronchoprotective, blocking E-C coupling induced by the contractile agonist CCh." }
  ]

def drug_epinephrine_bronchoconstriction : Statement where
  id := "drug_epinephrine_bronchoconstriction"
  text := "epinephrine lowers bronchoconstriction"
  claim := .effect epinephrine .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 42051662, year := 2026, kind := .review, polarity := .supports, note := "Delivered at 0.01 mg/kg (maximum 0.5 mg) into the mid-anterolateral thigh, epinephrine simultaneously reverses bronchoconstriction, restores vascular tone, and suppresses further mediator release [12]." },
    { pmid := 42423946, year := 2026, kind := .review, polarity := .supports, note := "The first great pharmacologic advance in asthma care was the emergence of adrenergic bronchodilation. Epinephrine and ephedrine, followed by nebulized and inhaled preparations, offered clinicians a therapy capable of rapidly reversing airway obstruction [3, 4]." },
    { pmid := 43133774, year := 2026, kind := .observational, polarity := .supports, note := "Epinephrine exerts potent β-adrenergic effects leading to airway smooth muscle relaxation and bronchodilation." }
  ]

def drug_tiotropium_bronchoconstriction : Statement where
  id := "drug_tiotropium_bronchoconstriction"
  text := "tiotropium lowers bronchoconstriction"
  claim := .effect tiotropium .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 41597277, year := 2026, kind := .review, polarity := .supports, note := "Anticholinergic agents such as ipratropium and tiotropium act as muscarinic receptor antagonists that preferentially inhibit M3 receptors to prevent bronchoconstriction while preserving M2-mediated inhibitory feedback [69,73]." },
    { pmid := 41859385, year := 2026, kind := .review, polarity := .supports, note := "Recommendations support adding a long-acting muscarinic antagonist (LAMA) (i.e., tiotropium, glycopyrronium, umeclidinium) as part of triple therapy for these patients. Robust clinical evidence from randomized controlled trials and meta-analyses indicates that open and fixed-dose triple combinations improve lung function and reduce exacerbation risk vs. ICS/LABA, although effects on moderate exacerbations are inconsistent. The established mechanism of action of LAMA is bronchodilation through antagonism of M 3 muscarinic acetylcholine (ACh) receptors (mAChR) on airway smooth muscle." }
  ]

def drug_theophylline_bronchoconstriction : Statement where
  id := "drug_theophylline_bronchoconstriction"
  text := "theophylline anhydrous lowers bronchoconstriction"
  claim := .effect theophylline .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 41699261, year := 2026, kind := .review, polarity := .supports, note := "Theophylline inhibits phosphodiesterases (PDEs), thereby reducing the hydrolysis of cyclic AMP (cAMP) to 5′-AMP and cyclic GMP (cGMP) to 5′-GMP. Increased intracellular cAMP levels contribute to airway smooth muscle relaxation and bronchodilation, while modulation of cyclic nucleotide signaling in inflammatory cells reduces inflammatory responses." },
    { pmid := 42597501, year := 2026, kind := .review, polarity := .supports, note := "Similarly, the flavonoids apigenin and luteolin, components of Dracocephalum kotschyi, produced concentration-dependent relaxation of both acetylcholine- and KCl-induced contraction in isolated rabbit tracheal rings, with effects comparable to the standard bronchodilator aminophylline (82)." }
  ]

def drug_montelukast_bronchoconstriction : Statement where
  id := "drug_montelukast_bronchoconstriction"
  text := "montelukast lowers bronchoconstriction"
  claim := .effect montelukast .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 31767622, year := 2020, kind := .review, polarity := .supports, note := "Several comparative studies suggested that montelukast could improve asthma control, reduce the rate of asthma exacerbation, and protect against bronchoconstriction (Leff et al., 1998; Reiss et al., 1998; Malmstrom et al., 1999)." },
    { pmid := 42666772, year := 2026, kind := .review, polarity := .supports, note := "In a crossover study involving 12 asthmatic patients undergoing antigen challenge, montelukast inhibited both early- and late-phase bronchoconstriction." },
    { pmid := 42859811, year := 2026, kind := .review, polarity := .supports, note := "Montelukast selectively blocks the CysLT1 receptor, reducing LTD4-mediated airway smooth muscle contraction, inflammation, vascular permeability, and mucus production.18,19" }
  ]

-- drug_zileuton_bronchoconstriction: no sound quote, no statement.

-- drug_cromolyn_bronchoconstriction: no sound quote, no statement.

def drug_methacholine_bronchoconstriction : Statement where
  id := "drug_methacholine_bronchoconstriction"
  text := "methacholine raises bronchoconstriction"
  claim := .effect methacholine .pos (.process s_bronchoconstriction)
  evidence := [
    { pmid := 42089294, year := 2026, kind := .mechanistic, polarity := .supports, note := "In the airways, activation of these pathways by contractile agonists such as serotonin and methacholine results in reflex bronchoconstriction." },
    { pmid := 42109510, year := 2026, kind := .review, polarity := .supports, note := "One popular test to evaluate the degree of responsiveness involves the inhalation of methacholine (Figure 1), a molecule that is directly activating the contraction of the airway smooth muscle." },
    { pmid := 42998305, year := 2026, kind := .review, polarity := .supports, note := "Methacholine is the most widely used provoking agent for assessing direct AHR in clinical practice and human studies. It induces airway contraction primarily by activating muscarinic cholinergic receptors on airway smooth muscle, particularly the M3 receptor, and enables a quantifiable dose–response relationship to be established using progressively increasing inhaled doses [2]." }
  ]

def drug_omalizumab_type2Response : Statement where
  id := "drug_omalizumab_type2Response"
  text := "omalizumab lowers the type 2 immune response"
  claim := .effect omalizumab .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 42829647, year := 2026, kind := .review, polarity := .supports, note := "By reducing free IgE levels and downregulating FcεRI expression, omalizumab restores interferon-α production and enhances antiviral immunity, as demonstrated in translational studies.23" },
    { pmid := 42841090, year := 2026, kind := .observational, polarity := .supports, note := "Omalizumab, a monoclonal anti-IgE antibody, reduces free IgE levels and downregulates FcεRI expression on effector cells, thereby suppressing IgE-mediated inflammatory responses.15" }
  ]

def drug_mepolizumab_type2Response : Statement where
  id := "drug_mepolizumab_type2Response"
  text := "mepolizumab lowers the type 2 immune response"
  claim := .effect mepolizumab .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 19264687, year := 2009, kind := .observational, polarity := .supports, note := "Mepolizumab reduced the number of blood and sputum eosinophils and allowed prednisone sparing in patients who had asthma with sputum eosinophilia despite prednisone treatment." },
    { pmid := 22901886, year := 2012, kind := .observational, polarity := .supports, note := "Early studies suggest that inhibition of eosinophilic airway inflammation with mepolizumab-a monoclonal antibody against interleukin 5-is associated with a reduced risk of exacerbations." },
    { pmid := 42419852, year := 2026, kind := .observational, polarity := .supports, note := "Mepolizumab therapy reduced blood eosinophils to 50 cells/μL with no exacerbations for 10 months." },
    { pmid := 43012778, year := 2026, kind := .review, polarity := .supports, note := "Anti-IL-5/IL-5R antibodies (e.g., mepolizumab and benralizumab) can target and deplete eosinophils, thereby treating asthma." }
  ]

def drug_reslizumab_type2Response : Statement where
  id := "drug_reslizumab_type2Response"
  text := "reslizumab lowers the type 2 immune response"
  claim := .effect reslizumab .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 21852542, year := 2011, kind := .observational, polarity := .supports, note := "Patients receiving reslizumab showed significantly greater reductions in sputum eosinophils, improvements in airway function, and a trend toward greater asthma control than those receiving placebo." },
    { pmid := 43012778, year := 2026, kind := .review, polarity := .supports, note := "Among these, mepolizumab, reslizumab, and benralizumab work by either directly binding to the IL-5 cytokine or its receptor, thereby blocking IL-5 signaling, preventing eosinophil activation, and effectively reducing eosinophil levels in the blood and tissues.[16]" }
  ]

def drug_benralizumab_type2Response : Statement where
  id := "drug_benralizumab_type2Response"
  text := "benralizumab lowers the type 2 immune response"
  claim := .effect benralizumab .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 23866823, year := 2013, kind := .observational, polarity := .supports, note := "Benralizumab targets eosinophils by binding IL-5 receptor α, inducing apoptosis through antibody-dependent cell-mediated cytotoxicity." },
    { pmid := 27609408, year := 2016, kind := .observational, polarity := .supports, note := "We assessed the safety and efficacy of benralizumab, a monoclonal antibody against interleukin-5 receptor α that depletes eosinophils by antibody-dependent cell-mediated cytotoxicity, for patients with severe, uncontrolled asthma with eosinophilia." },
    { pmid := 42741441, year := 2026, kind := .review, polarity := .supports, note := "By binding to IL-5Rα — the alpha subunit of the interleukin-5 receptor, which forms a heterodimer with the common beta chain (βc) — benralizumab additionally blocks IL-5-mediated pro-survival and maturation signalling. These combined mechanisms result in profound eosinophil depletion across three anatomical compartments: (i) reduced eosinophil precursor maturation in the bone marrow, (ii) rapid elimination of circulating eosinophils in peripheral blood, and (iii) sustained depletion of tissue eosinophils in the airways." },
    { pmid := 42829647, year := 2026, kind := .review, polarity := .supports, note := "Benralizumab is a humanized IgG1κ monoclonal antibody directed against the α-subunit of the interleukin-5 receptor (IL-5Rα) expressed on eosinophils and basophils. By binding to IL-5Rα, benralizumab induces antibody-dependent cell-mediated cytotoxicity (ADCC), resulting in rapid and near-complete depletion of eosinophils." },
    { pmid := 42889372, year := 2026, kind := .review, polarity := .supports, note := "The functional relevance of the IL-5 axis is supported by the ability of benralizumab to deplete blood and sputum eosinophils in MAHALE (17), yet the absence of corresponding clinical efficacy shows that pharmacological suppression of eosinophils does not by itself identify a disease-driving pathway." },
    { pmid := 42941570, year := 2026, kind := .observational, polarity := .supports, note := "Benralizumab works differently: it binds IL-5Rα on the eosinophil itself. Its Fc region lacks a fucose sugar, which greatly increases its binding to FcγRIIIa on natural killer cells. The natural killer cells then destroy the eosinophil through antibody-dependent cell-mediated cytotoxicity (ADCC)." },
    { pmid := 43090958, year := 2026, kind := .review, polarity := .supports, note := "Unlike antibodies that neutralize circulating IL-5, benralizumab binds to IL-5Rα on eosinophils and basophils. Its afucosylated Fc region binds to FcγRIIIa receptors on natural killer cells, promoting antibody-dependent cell-mediated cytotoxicity and near-complete eosinophil depletion." },
    { pmid := 43121902, year := 2026, kind := .review, polarity := .supports, note := "Dupilumab inhibits IL-4 and IL-13 signalling, whereas benralizumab induces eosinophil depletion." }
  ]

def drug_dupilumab_type2Response : Statement where
  id := "drug_dupilumab_type2Response"
  text := "dupilumab lowers the type 2 immune response"
  claim := .effect dupilumab .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 39962262, year := 2025, kind := .review, polarity := .supports, note := "Dupilumab interacts with the α subunit of the interleukin-4 receptor, inhibiting signaling pathways for the type 2 cytokines IL-4 and IL-13." },
    { pmid := 42903800, year := 2026, kind := .review, polarity := .supports, note := "Upstream type 2 cytokines, particularly IL-4 and IL-13, promote IgE production and amplify mast-cell responsiveness; dupilumab inhibits this pathway through blockade of IL-4Rα and consequently IL-4/IL-13 signaling." },
    { pmid := 42935510, year := 2026, kind := .review, polarity := .supports, note := "Dupilumab also reduced type 2 biomarkers including total IgE (−22.5%), FeNO (−28.6%), eotaxin-3 (−8.8%), and PARC (−14.4%) at week 52, providing direct evidence of pathway modulation (Christenson et al., 2025a)." },
    { pmid := 42936336, year := 2026, kind := .observational, polarity := .supports, note := "The dual inhibition of IL-4 and IL-13 signaling by dupilumab results in broader suppression of type-2 inflammation, which may account for its effectiveness across both eosinophilic and FeNO-high phenotypes." },
    { pmid := 42973553, year := 2026, kind := .review, polarity := .supports, note := "In the LIBERTY ABPA AIRED trial, dupilumab reduced serum total IgE, AfIgE, FeNO, TARC, and eotaxin-3." },
    { pmid := 43121902, year := 2026, kind := .review, polarity := .supports, note := "Dupilumab is a human IgG4 monoclonal antibody that binds IL-4Rα and inhibits signalling through both the IL-4 and IL-13 pathways. This dual blockade is mechanistically attractive in ABPA because it targets allergic sensitization, mucus hypersecretion and type 2 airway inflammation." },
    { pmid := 43148742, year := 2026, kind := .observational, polarity := .supports, note := "At week 12, dupilumab resulted in a statistically significant reduction in pre-exercise FeNO compared with placebo, and a similar trend in post-exercise FeNO." }
  ]

def drug_tezepelumab_type2Response : Statement where
  id := "drug_tezepelumab_type2Response"
  text := "tezepelumab lowers the type 2 immune response"
  claim := .effect tezepelumab .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 42643717, year := 2026, kind := .review, polarity := .supports, note := "Similarly, the smaller phase 2 CASCADE trial (to evaluate tezepelumab on airway inflammation in adults with uncontrolled asthma) assessed TSLP and showed a similar reduction in mucus plugs corresponding to improved lung function and reduced eosinophil derived neurotoxin, a marker of eosinophilic degranulation.38" },
    { pmid := 43090958, year := 2026, kind := .review, polarity := .supports, note := "The PATHWAY and NAVIGATOR studies also showed that tezepelumab reduces T2 inflammatory biomarkers [53,54]." }
  ]

-- drug_beclomethasoneDipropionate_airwayInflammation: no sound quote, no statement.

def drug_budesonide_airwayInflammation : Statement where
  id := "drug_budesonide_airwayInflammation"
  text := "budesonide lowers airway inflammation"
  claim := .effect budesonide .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 42491180, year := 2026, kind := .observational, polarity := .supports, note := "FeNO decreased more in the budesonide group from baseline to day 28 (22.6 ± 6.4 to 9.8 ± 3.2 ppb) than in controls (22.4 ± 6.7 to 14.5 ± 4.6 ppb; P < 0.001 for change)." },
    { pmid := 42948065, year := 2026, kind := .mechanistic, polarity := .supports, note := "In the present study, the budesonide-treated group showed alleviated asthma symptoms, diminished inflammatory infiltration, milder structural changes and significantly lower levels of remodeling-associated indicators compared with the asthma model group, corroborating the role of ICSs in controlling asthma and mitigating airway remodeling." }
  ]

-- drug_ciclesonide_airwayInflammation: no sound quote, no statement.

def drug_dexamethasone_airwayInflammation : Statement where
  id := "drug_dexamethasone_airwayInflammation"
  text := "dexamethasone lowers airway inflammation"
  claim := .effect dexamethasone .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 41501017, year := 2026, kind := .mechanistic, polarity := .supports, note := "EGPA-like mice were treated with dexamethasone (dexa), anti-IGF1, or their combination (Supplementary Fig. 12e). All treatments significantly ameliorated pulmonary inflammation scores (Supplementary Fig. 12f, g)." },
    { pmid := 42389502, year := 2026, kind := .review, polarity := .refutes, note := "Studies have found that in certain cases, glucocorticoids fail to adequately reduce airway inflammation and lower pro‐inflammatory cytokine levels or suppress inflammatory cell infiltration. For example, dexamethasone treatment sometimes fails to normalize the levels of IL‐1β, IL‐5, and IL‐17 in the asthmatic airway and was even reported to upregulate these proinflammatory cytokines in cellular studies [52, 53, 54, 55]." }
  ]

def drug_dexamethasonePhosphate_airwayInflammation : Statement where
  id := "drug_dexamethasonePhosphate_airwayInflammation"
  text := "dexamethasone phosphoric acid lowers airway inflammation"
  claim := .effect dexamethasonePhosphate .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 18768865, year := 2008, kind := .mechanistic, polarity := .supports, note := "Transfer of T(H)2 cells to mice challenged with OVA protein resulted in lymphocyte and eosinophil emigration into the lung that was markedly reduced by DEX treatment, whereas T(H)17 transfer resulted in increased CXC chemokine secretion and neutrophil influx that was not attenuated by DEX." },
    { pmid := 42702362, year := 2026, kind := .mechanistic, polarity := .supports, note := "The use of BALF leukocytes as a coarse marker of inflammation could have failed to capture the full spectrum of androgen-mediated immunomodulatory effects, as is the case with dexamethasone, which does not normalize airway neutrophilia but reduces neutrophil activation46 and several inflammatory cytokines in pulmonary tissues.47" },
    { pmid := 42948214, year := 2026, kind := .mechanistic, polarity := .refutes, note := "NTHi/OVA challenge triggered a massive influx of neutrophils (p < 0.001). DEX alone was ineffective, whereas the Rk2-H group provided a significant reduction (p < 0.05)." },
    { pmid := 42983124, year := 2026, kind := .mechanistic, polarity := .supports, note := "Both FucCS and dexamethasone significantly reduced the peribronchial inflammation index (p < 0.0001 vs. OVA/SAL)." },
    { pmid := 43099405, year := 2026, kind := .mechanistic, polarity := .supports, note := "Dexamethasone intervention not only effectively inhibited airway and systemic Th cell-related inflammation, but also significantly reversed the imbalance of neurotransmitters and improved abnormal locomotor behavior." }
  ]

-- drug_flunisolide_airwayInflammation: no sound quote, no statement.

-- drug_fluticasoneFuroate_airwayInflammation: no sound quote, no statement.

def drug_fluticasonePropionate_airwayInflammation : Statement where
  id := "drug_fluticasonePropionate_airwayInflammation"
  text := "fluticasone propionate lowers airway inflammation"
  claim := .effect fluticasonePropionate .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 9196087, year := 1997, kind := .observational, polarity := .supports, note := "Additionally, the number of eosinophils and mast cells in the lamina propria in bronchial biopsies specimens was significantly smaller in the FP group than in the placebo group (p < 0.02 and p < 0.01, respectively)." },
    { pmid := 42219086, year := 2026, kind := .mechanistic, polarity := .supports, note := "Notably, higher doses of FP (2 and 5 μg) reduced total airway inflammatory cells including eosinophils (Fig. 2C) and all FP doses reduced IL-5 and IL-13-producing T helper cells, but had no significant impact on T1 or T17 responses (Fig. 2D)." }
  ]

-- drug_hydrocortisone_airwayInflammation: no sound quote, no statement.

-- drug_hydrocortisoneHemisuccinate_airwayInflammation: no sound quote, no statement.

def drug_methylprednisolone_airwayInflammation : Statement where
  id := "drug_methylprednisolone_airwayInflammation"
  text := "methylprednisolone lowers airway inflammation"
  claim := .effect methylprednisolone .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 42793127, year := 2026, kind := .mechanistic, polarity := .supports, note := "(C) Methylprednisolone (MP) and (D) Curcumin (CN) markedly reduced inflammatory infiltrates and preserved alveolar morphology." }
  ]

-- drug_methylprednisoloneHemisuccinate_airwayInflammation: no sound quote, no statement.

-- drug_mometasoneFuroate_airwayInflammation: no sound quote, no statement.

-- drug_prednisolone_airwayInflammation: no sound quote, no statement.

-- drug_prednisolonePhosphate_airwayInflammation: no sound quote, no statement.

-- drug_prednisone_airwayInflammation: no sound quote, no statement.

-- drug_triamcinoloneAcetonide_airwayInflammation: no sound quote, no statement.

def gene_IL4_type2Response : Statement where
  id := "gene_IL4_type2Response"
  text := "IL4 raises the type 2 immune response"
  claim := .effect g_il4 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 41917787, year := 2026, kind := .review, polarity := .supports, note := "In murine Th2 cells, STAT6 and GATA3 are central drivers of Il4 expression, operating through a positive feedback loop in which IL‐4–mediated STAT6 activation induces GATA3, which in turn promotes transcription at the type 2 cytokine locus [144]." },
    { pmid := 42764892, year := 2026, kind := .observational, polarity := .supports, note := "Dupilumab, a fully human monoclonal antibody, blocks the shared receptor component for IL-4 and IL-13, key and central drivers of type 2 inflammation in multiple diseases, including asthma.15,16" },
    { pmid := 43061328, year := 2026, kind := .review, polarity := .supports, note := "STAT6 is a transcription factor acting downstream of IL-4 and IL-13 receptors (22). Upon cytokine-receptor binding, Janus kinases (JAKs) are activated and phosphorylate STAT6, promoting its dimerization, nuclear translocation, and transcription of genes involved in Th2 differentiation and IgE class switching (23)." },
    { pmid := 43090958, year := 2026, kind := .review, polarity := .supports, note := "Stapokibart (CM310) is a humanised IgG1 monoclonal antibody directed against the α subunit of the interleukin-4 receptor (IL-4Rα), the shared component of the type I and type II receptor complexes. As with dupilumab, blockade of IL-4Rα simultaneously abrogates IL-4- and IL-13-mediated signalling, suppressing IgE class switching, eosinophil recruitment, goblet-cell metaplasia and epithelial barrier dysfunction." },
    { pmid := 43163812, year := 2026, kind := .review, polarity := .supports, note := "In turn, IL-4 polarizes Th2 differentiation through the activation of STAT6 and induction of Gata3 expression (88)." }
  ]

def gene_IL13_type2Response : Statement where
  id := "gene_IL13_type2Response"
  text := "IL13 raises the type 2 immune response"
  claim := .effect g_il13 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 31838750, year := 2020, kind := .mechanistic, polarity := .supports, note := "Conclusions Overall, these data support IL-4 and IL-13 as key drivers of type 2 inflammation and help provide insight into the therapeutic mechanism of dupilumab, a dual IL-4/IL-13 blocker, in multiple type 2 diseases." },
    { pmid := 43026555, year := 2026, kind := .observational, polarity := .supports, note := "IL-4 and IL-13 are major drivers of human type 2 inflammatory disease, such as atopic dermatitis, asthma, and CRSwNP. Blocking the IL-4/IL-13 pathway with dupilumab in patients decreases many of the mediators of type 2 inflammation [2, 4, 5]." }
  ]

def gene_IL4R_type2Response : Statement where
  id := "gene_IL4R_type2Response"
  text := "IL4R raises the type 2 immune response"
  claim := .effect g_il4r .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 16990616, year := 2007, kind := .mechanistic, polarity := .supports, note := "Inhalation of IL-4Ralpha ASO attenuated allergen-induced AHR, suppressed airway eosinophilia and neutrophilia, and inhibited production of airway Th2 cytokines and chemokines in previously allergen-primed and -challenged mice." },
    { pmid := 31838750, year := 2020, kind := .inVitro, polarity := .supports, note := "Strikingly, IL‐4Rα blockade, but not IL‐4 or IL‐13 blockade, fully blocked CD23 upregulation on B cells (Figure 2E) and IL‐12p70 secretion from moDC (Figure 2F), demonstrating that blocking both IL‐4 and IL‐13 signaling via the shared receptor subunit IL‐4Rα efficiently blocks Th2 cell‐mediated APC activation, where both cytokines are locally secreted." },
    { pmid := 42572038, year := 2026, kind := .review, polarity := .supports, note := "IL-4 and IL-13 engage the type I or type II IL-4 receptor, activating JAK1, JAK3, and Tyk2, which subsequently phosphorylate STAT6.212 Phosphorylated STAT6 forms dimers that translocate to the nucleus and drive the transcription of key Th2-associated genes, including IL-4, IL-13, the chemokine CCL26 (eotaxin-3), and the IgE heavy-chain gene in B cells.213" }
  ]

def gene_STAT6_type2Response : Statement where
  id := "gene_STAT6_type2Response"
  text := "STAT6 raises the type 2 immune response"
  claim := .effect g_stat6 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 41409600, year := 2025, kind := .review, polarity := .supports, note := "STAT6 is classically known to regulate immune cell biology by transmitting signals from interleukin (IL)-4 and IL-13 into transcriptional activation of genes driving type 2 immunity." },
    { pmid := 42801147, year := 2026, kind := .review, polarity := .supports, note := "The evidence is unequivocal: the IL-4 and IL-13 signaling cascade, culminating in the activation of STAT6, is not merely involved in allergic pathogenesis—it is a central orchestrator.85 This pathway functions as the critical molecular switch that polarizes the immune response towards a profoundly dysregulated type 2 phenotype, impacting both innate and adaptive immunity." },
    { pmid := 43042122, year := 2026, kind := .review, polarity := .supports, note := "STAT6 integrates interleukin-4 and interleukin-13 signaling into transcriptional programs that drive type 2 inflammation." },
    { pmid := 43133378, year := 2026, kind := .mechanistic, polarity := .supports, note := "Under the control of GATA binding protein 3 (GATA3) and signal transducer and activator of transcription 6 (STAT6), Th2 cells produce interleukin-4 (IL-4), IL-5, and IL-13, which promote eosinophil recruitment, goblet cell hyperplasia, and airway dysfunction [8, 9]." },
    { pmid := 43163812, year := 2026, kind := .review, polarity := .supports, note := "In turn, IL-4 polarizes Th2 differentiation through the activation of STAT6 and induction of Gata3 expression (88)." }
  ]

def gene_IL5_type2Response : Statement where
  id := "gene_IL5_type2Response"
  text := "IL5 raises the type 2 immune response"
  claim := .effect g_il5 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 42058205, year := 2026, kind := .review, polarity := .supports, note := "IL-5 contributes to the amplification of type 2 inflammation through its diverse actions on eosinophils." },
    { pmid := 42899165, year := 2026, kind := .review, polarity := .supports, note := "IL-5 is the dominant regulator of eosinophil differentiation, survival and tissue recruitment; blockade of this cytokine or its receptor produces near-complete depletion of circulating eosinophils but leaves other T2 effector functions intact.39" }
  ]

def gene_GATA3_type2Response : Statement where
  id := "gene_GATA3_type2Response"
  text := "GATA3 raises the type 2 immune response"
  claim := .effect g_gata3 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 14769923, year := 2004, kind := .mechanistic, polarity := .supports, note := "GATA-3 is a Th2-specific transcription factor that appears in overexpression studies and transgenic systems to function as a Th2 lineage determinant." },
    { pmid := 20484083, year := 2010, kind := .inVitro, polarity := .supports, note := "GATA-3 and c-Myb are core elements of a transcriptionally active complex essential for human Th2 cell development and maintenance." },
    { pmid := 42627824, year := 2026, kind := .mechanistic, polarity := .supports, note := "While GATA3 is well-established as a master regulator of Th2 cell differentiation [34,35], emerging evidence suggests its involvement in macrophage polarization." },
    { pmid := 42687110, year := 2026, kind := .mechanistic, polarity := .supports, note := "Given that the transcription factors T‐bet and GATA3 play critical roles in driving the differentiation of naïve T cells into IFN‐γ‐producing Th1 and IL‐4‐secreting Th2 cells, respectively [24], the effect of CPA3 on their protein expression was subsequently evaluated." },
    { pmid := 43054465, year := 2026, kind := .review, polarity := .supports, note := "GATA-3 is required not only for ILC2 identity and cytokine production but also for sustained responsiveness to IL-33 and γ c cytokines." },
    { pmid := 43163812, year := 2026, kind := .review, polarity := .supports, note := "As TGF-β suppresses Th2 differentiation by inhibiting gene expression of Gata3 encoding a transcription factor GATA3 (95), a master regulator of Th2 differentiation, CD109-mediated antagonism of TGF-β receptors might be required for efficient Th2 differentiation." }
  ]

def gene_IRF4_type2Response : Statement where
  id := "gene_IRF4_type2Response"
  text := "IRF4 raises the type 2 immune response"
  claim := .effect g_irf4 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 42835510, year := 2026, kind := .review, polarity := .supports, note := "Across immune compartments, IRF4 supports pathogenic T helper 17 and type 2 programmes but also maintains regulatory T cells, humoral immunity, antitumour CD8 T-cell activity, intestinal group 3 innate lymphoid cells, and skin repair." },
    { pmid := 43163812, year := 2026, kind := .review, polarity := .supports, note := "As the IRF4-independent lung cDC2s are impaired in Th2 induction after allergic sensitization (27), IRF4 must regulate cDC2 functions as well as development." }
  ]

def gene_TNFSF4_type2Response : Statement where
  id := "gene_TNFSF4_type2Response"
  text := "TNFSF4 raises the type 2 immune response"
  claim := .effect g_tnfsf4 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 16275760, year := 2005, kind := .inVitro, polarity := .supports, note := "TSLP-induced OX40L on DCs was required for triggering naive CD4(+) T cells to produce IL-4, -5, and -13." },
    { pmid := 41793700, year := 2026, kind := .observational, polarity := .supports, note := "RNA-seq, RT-qPCR, and ELISA revealed that the OX40/OX40L axis maintained the Th2 phenotype of effector CD4+ T cells and decreased IL-10 produced by Tregs." },
    { pmid := 42079570, year := 2026, kind := .observational, polarity := .supports, note := "We found that fibroblast-rich niches are significantly expanded in AR, frequently colocalize with CD4+ T cells, and express TSLP, OX40 ligand (OX40L), and inducible T cell costimulator ligand (ICOSL)—mediators that drive Th2 cytokine production and GATA3-dependent transcriptional programming in adjacent T cells." },
    { pmid := 42409961, year := 2026, kind := .mechanistic, polarity := .refutes, note := "Our findings extend this paradigm to metabolic disease, demonstrating that treatment with an OX40L-blocking antibody reduces Th1/Th17 dominance and increases Th2 and Treg populations in eWAT and improves insulin sensitivity in obese mice (Fig. 7)." },
    { pmid := 42498909, year := 2026, kind := .review, polarity := .supports, note := "In barrier tissues, epithelial-derived alarmins such as TSLP and IL-33 induce OX40L expression on antigen-presenting cells, reinforcing type 2-polarized immune responses." },
    { pmid := 42718826, year := 2026, kind := .mechanistic, polarity := .supports, note := "Binding of OX40L to OX40 stimulates T-cell expansion, differentiation, and survival of Teff subsets including T helper 1 (Th1), T helper 2 (Th2), T follicular helper (Tfh), and T helper 17 (Th17) cells (9, 21, 22)." },
    { pmid := 42823603, year := 2026, kind := .review, polarity := .supports, note := "Following activation of the OX40L/OX40 signaling axis, T cell activation, proliferation, and survival are enhanced, promoting the expansion of multiple effector T cell subsets, including Th2, Th1, Th17, and Th22 T cells [2, 40]." }
  ]

def gene_IL33_type2Response : Statement where
  id := "gene_IL33_type2Response"
  text := "IL33 raises the type 2 immune response"
  claim := .effect g_il33 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 16286016, year := 2005, kind := .mechanistic, polarity := .supports, note := "We report a member of the IL-1 family, IL-33, which mediates its biological effects via IL-1 receptor ST 2, activates NF-kappaB and MAP kinases, and drives production of T(H)2-associated cytokines from in vitro polarized T(H)2 cells. In vivo, IL-33 induces the expression of IL-4, IL-5, and IL-13 and leads to severe pathological changes in mucosal organs." },
    { pmid := 42539630, year := 2026, kind := .review, polarity := .supports, note := "Upon stimulation by allergens, viral infections, or air pollutants, damaged airway epithelial cells release cytokines such as interleukin-33 (IL-33), interleukin-25 (IL-25), and thymic stromal lymphopoietin (TSLP). These epithelial-derived signals rapidly activate ILC2s and induce the production of large amounts of type 2 cytokines, including IL-5 and IL-13, thereby promoting eosinophil recruitment, increased mucus secretion, and the development of airway hyperresponsiveness (14)." },
    { pmid := 42571912, year := 2026, kind := .review, polarity := .supports, note := "In inflammatory responses, IL-33/ST2 mediates the activation and recruitment of immune cells, including Th2 cells, mast cells, and eosinophils." },
    { pmid := 42887392, year := 2026, kind := .mechanistic, polarity := .supports, note := "Asthma involves type 2 airway inflammation driven by epithelial-derived interleukin-33 (IL-33), a key mediator of allergic responses." },
    { pmid := 42914697, year := 2026, kind := .mechanistic, polarity := .supports, note := "Pathogenic Th2 cells (Tpath2), which produce IL-5 and IL-13 in response to both antigen and IL-33 stimulation, play a central role in the pathogenesis of chronic type 2 inflammation." },
    { pmid := 42935742, year := 2026, kind := .review, polarity := .supports, note := "Keratinocyte-specific IL-33 deletion (K14-Cre^Tg/0 Il33^flox/flox mice) abolished the serum IL-33 rise, intestinal ILC2 expansion, and subsequent food-induced anaphylaxis after percutaneous sensitization, directly attributing the effector consequence to skin-derived, rather than systemically circulating, IL-33 (11, 14)." }
  ]

def gene_CD28_type2Response : Statement where
  id := "gene_CD28_type2Response"
  text := "CD28 raises the type 2 immune response"
  claim := .effect g_cd28 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 8808683, year := 1996, kind := .mechanistic, polarity := .supports, note := "Functional analyses of T cells isolated from CD28-deficient mice demonstrated that the GAD-specific T cells produced enhanced Th1-type cytokines (IL-2 and IFN gamma) and diminished Th2-type cytokine, IL-4." },
    { pmid := 8898959, year := 1996, kind := .mechanistic, polarity := .supports, note := "These studies indicate that CD28 activation contributes to T cell priming required for generation of a Th2 response to an intravascular dwelling helminth parasite." },
    { pmid := 11342617, year := 2001, kind := .mechanistic, polarity := .supports, note := "In contrast, alpha-GalCer-induced Th2-type responses, represented by serum IgE and IgG1 elevation, were impaired in the absence of the CD28 costimulatory pathway but not in the absence of the CD40 costimulatory pathway." },
    { pmid := 11350825, year := 2001, kind := .mechanistic, polarity := .supports, note := "Analysis of cytokine gene expression revealed that T cells from CD28-deficient mice failed to differentiate into Th2 cells in either the presence or absence of B7-dependent signals, and therefore did not recruit eosinophils to the airway." }
  ]

def gene_FCER1G_type2Response : Statement where
  id := "gene_FCER1G_type2Response"
  text := "FCER1G raises the type 2 immune response"
  claim := .effect g_fcer1g .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 19098920, year := 2009, kind := .mechanistic, polarity := .supports, note := "We show here that basophils lacking FcRgamma developed normally and proliferated efficiently in response to interleukin 3 (IL-3) but were very impaired in IL-3-induced production of IL-4 and in supporting T helper type 2 differentiation." },
    { pmid := 25088053, year := 2014, kind := .mechanistic, polarity := .supports, note := "Finally, adoptive transfer of allergen-pulsed FcRγ(+/-) bone-marrow derived DCs restores the development of TH2-type inflammation in FcRγ-deficient mice, demonstrating the necessity of this signaling pathway in DCs for allergen-induced inflammation." }
  ]

def gene_PRKCQ_type2Response : Statement where
  id := "gene_PRKCQ_type2Response"
  text := "PRKCQ raises the type 2 immune response"
  claim := .effect g_prkcq .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 20620941, year := 2010, kind := .inVitro, polarity := .supports, note := "Complementation with active Akt restored only T-bet transcription factor expression and Th1 cell differentiation, whereas activated PKC-theta reverted only GATA3 transcription factor and the Th2 cell defect of mTORC2 mutant cells." },
    { pmid := 22364281, year := 2012, kind := .review, polarity := .supports, note := "This suggests that TORC2-dependent phosphorylation of PKCθ is required for signals leading to the Th2 program." },
    { pmid := 22517423, year := 2012, kind := .review, polarity := .supports, note := "Lee et al. attributed the inability of Rictor−/− T cells for TH2 cell differentiation to decreased protein kinase C-theta (PKCθ) activity and nuclear factor-κB (NF-κB)-mediated transcription, as complementation with activated PKCθ restored the TH2 defects77." },
    { pmid := 25592035, year := 2015, kind := .review, polarity := .supports, note := "Transduction of RICTOR-deficient T cells with constitutively activated AKT plasmid rescues T-bet expression and generation of Th1 cells, whereas transduction of RICTOR-deficient T cells with constitutively active PKC-θ plasmid restores GATA-3 expression and differentiation of Th2 cells [41]." },
    { pmid := 26090489, year := 2015, kind := .review, polarity := .supports, note := "Moreover, PKCθ is crucial for in vivo development and harmful immune responses of Th2 cells including pulmonary hyperresponsiveness and allergic reactions to inhaled allergen in a model of asthma [124, 125]." },
    { pmid := 35999454, year := 2022, kind := .mechanistic, polarity := .supports, note := "A previous study on LckCreRictorfl/fl mice showed the regulation of Th2 via PKC-θ activity, and the transduction of a constitutively active PKC-θ mutant restored the Th2 cell defect in Rictor-deficient CD4+ T cells independent of STAT6 activity60." },
    { pmid := 35999454, year := 2022, kind := .mechanistic, polarity := .refutes, note := "Furthermore, PKC-θ-deficient T cells exhibit normal STAT6 activity and Th2 differentiation61." }
  ]

def gene_RORA_type2Response : Statement where
  id := "gene_RORA_type2Response"
  text := "RORA raises the type 2 immune response"
  claim := .effect g_rora .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 24323357, year := 2013, kind := .observational, polarity := .supports, note := "Type 2 innate lymphoid cells (ILC2s, nuocytes, NHC) require RORA and GATA3 for their development. We show that human ILC2s express skin homing receptors and infiltrate the skin after allergen challenge, where they produce the type 2 cytokines IL-5 and IL-13." },
    { pmid := 24613091, year := 2014, kind := .mechanistic, polarity := .supports, note := "We also found that retinoic acid receptor related orphan receptor alpha (RORα) is critical for ILC2 development, and RORα-deficient Staggerer (Rorasg/sg) bone marrow (BM)-transplanted (BMT) mice are specifically deficient for ILC2s (Halim et al., 2012b, Wong et al., 2012). These mice fail to develop acute type 2 lung inflammation after sensitization with papain." },
    { pmid := 37387671, year := 2023, kind := .mechanistic, polarity := .supports, note := "Using staggerer mice, which have a ubiquitous deletion of functional RORα, we generated bone marrow chimera mice, and we observed a delayed worm expulsion and reduced frequency in the expansion of Th2 cells and innate lymphoid type 2 cells (ILC2s) in the lungs after N. brasiliensis infection." }
  ]

def gene_NOD2_type2Response : Statement where
  id := "gene_NOD2_type2Response"
  text := "NOD2 raises the type 2 immune response"
  claim := .effect g_nod2 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 21172192, year := 2007, kind := .inVitro, polarity := .supports, note := "In wild-type DC, MDP acted synergistically with LPS to amplify inflammatory cytokine production, enhance co-stimulatory molecule expression, and produce DC that promoted the proliferation of naïve, allogeneic, CD4(+) T lymphocytes with a Th2-like cytokine profile. By contrast, DC carrying homozygous NOD2 mutations were unable to react to MDP, responded to LPS only, and promoted the development of Th1 cells." },
    { pmid := 19017983, year := 2008, kind := .mechanistic, polarity := .supports, note := "Nod2 was also found to be critical for the induction of both Th1- and Th2-type responses following costimulation with TLR agonists." },
    { pmid := 21051079, year := 2010, kind := .mechanistic, polarity := .supports, note := "These data show that Nod2 activation results in engagement of the OX40L-OX40 pathway to initiate the Th2 response in the lung and antagonize induction of tolerance." },
    { pmid := 27064448, year := 2016, kind := .mechanistic, polarity := .supports, note := "Furthermore, the production of IFN-γ and IL-5 induced by restimulation of splenocytes with antigen was impaired in Nod2−/− mice (Fig. 2f)." },
    { pmid := 41834851, year := 2026, kind := .review, polarity := .supports, note := "Without TLR ligands, both NOD1 and NOD2 stimulate Th2 responses, indicating that systemic probiotic peptidoglycan release can induce homeostatic Th2 responses (Fritz et al., 2007)." }
  ]

def gene_IL6_type2Response : Statement where
  id := "gene_IL6_type2Response"
  text := "IL6 raises the type 2 immune response"
  claim := .effect g_il6 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 9053446, year := 1997, kind := .inVitro, polarity := .supports, note := "Here, we show that IL-6, probably secreted by antigen-presenting cells, is able to polarize naive CD4+ T cells to effector Th2 cells by inducing the initial production of IL-4 in CD4+ T cells." },
    { pmid := 11034416, year := 2000, kind := .mechanistic, polarity := .refutes, note := "These studies demonstrate that endogenous and exogenous IL-6 inhibit aeroallergen-induced Th2 inflammation and that this inhibition is not mediated by regulatory effects of IFN-gamma." },
    { pmid := 12431386, year := 2002, kind := .review, polarity := .supports, note := "IL-6 promotes Th2 differentiation and simultaneously inhibits Th1 polarization through two independent molecular mechanisms." },
    { pmid := 24185641, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Thus, in vivo, IL-6 limits the Th2 response, modifies the Treg-cell phenotype, and promotes host susceptibility following helminth infection." },
    { pmid := 42876459, year := 2026, kind := .review, polarity := .supports, note := "At the same time, elderly individuals often have chronic low-grade inflammation (such as atherosclerosis, type 2 diabetes), and their macrophages and dendritic cells continuously secrete pro-inflammatory factors such as IL-6 and TNF-α, which indirectly promote Th2 differentiation by activating STAT6 and GATA3 (25)." }
  ]

def gene_TBX21_type2Response : Statement where
  id := "gene_TBX21_type2Response"
  text := "TBX21 lowers the type 2 immune response"
  claim := .effect g_tbx21 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 16614350, year := 2006, kind := .mechanistic, polarity := .supports, note := "Cytokine analysis revealed that the Th1/Th2 cytokine balance shifted to Th2 in lung homogenates and lung T cells of mice overexpressing GATA-3, whereas this balance shifted to Th1 in those of mice overexpressing T-bet after allergen exposure." },
    { pmid := 17336616, year := 2007, kind := .mechanistic, polarity := .supports, note := "Results We found that antigen-induced eosinophil recruitment, goblet cell hyperplasia, and T(H)2 cytokine production in the airways were enhanced in T-bet(-/-) mice." },
    { pmid := 23041064, year := 2012, kind := .mechanistic, polarity := .supports, note := "Loss of T-bet resulted in activation of an endogenous program driving Th2 cell differentiation in cells expressing T-bet-ZsGreen." },
    { pmid := 23232398, year := 2012, kind := .review, polarity := .supports, note := "T-bet overexpression causes differentiation into the Th1 lineage whereas loss of T-bet induces default commitment to Th2 and Th17 lineages, resulting in impaired Th1 immunity and spontaneous asthma2345." },
    { pmid := 34160550, year := 2021, kind := .observational, polarity := .supports, note := "T-bet deficiency thus underlies the excessive production of Th2 cytokines, particularly IL-5 and IL-13, by CD4+ αβ T cells, causing blood eosinophilia and UAI." }
  ]

def gene_PTPRC_type2Response : Statement where
  id := "gene_PTPRC_type2Response"
  text := "PTPRC lowers the type 2 immune response"
  claim := .effect g_ptprc .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 12574355, year := 2003, kind := .inVitro, polarity := .supports, note := "Moreover, triggering of CD45 with anti-CD45 Abs can inhibit IL-4-induced AID expression, and this CD45-mediated AID inhibition correlated with the ability of anti-CD45 to suppress IL-4-activated JAK1, JAK3, and STAT6 phosphorylations." },
    { pmid := 37639581, year := 2023, kind := .mechanistic, polarity := .supports, note := "Furthermore, CD45 signaling suppressed the type 2 inflammatory response by lung ILC2s and alleviated airway inflammation and pulmonary fibrosis." }
  ]

def gene_ADORA1_bronchoconstriction : Statement where
  id := "gene_ADORA1_bronchoconstriction"
  text := "ADORA1 raises bronchoconstriction"
  claim := .effect g_adora1 .pos (.process s_bronchoconstriction)
  evidence := [
    { pmid := 16020631, year := 2005, kind := .mechanistic, polarity := .supports, note := "Adenosine produces bronchoconstriction in allergic rabbits, primates, and humans by activating A1 adenosine receptors (ARs)." },
    { pmid := 17027749, year := 2006, kind := .mechanistic, polarity := .supports, note := "Adenosine produces bronchoconstriction in allergic rabbits, primates, and humans by activating adenosine A(1) receptors." },
    { pmid := 17468137, year := 2007, kind := .mechanistic, polarity := .supports, note := "We show, using direct measures of airway mechanics, that adenosine can increase airway resistance and that this increase in resistance is mediated by binding the A(1) receptor." }
  ]

-- gene_TPCN2_bronchoconstriction: no sound quote, no statement.

-- gene_IL2RA_airwayInflammation: no sound quote, no statement.

-- gene_IL18R1_airwayInflammation: no sound quote, no statement.

def gene_APOE_airwayInflammation : Statement where
  id := "gene_APOE_airwayInflammation"
  text := "APOE lowers airway inflammation"
  claim := .effect g_apoe .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 20622028, year := 2010, kind := .mechanistic, polarity := .supports, note := "Administration of the apo E(130-149) mimetic peptide to house dust mite-challenged apo E⁻(/)⁻ mice also inhibited eosinophilic airway inflammation, IgE production, and the expression of Th2 and Th17 cytokines." },
    { pmid := 32062073, year := 2020, kind := .mechanistic, polarity := .supports, note := "And ApoE deficiency aggravated airway inflammation including leukocytes infiltration, goblet cell hyperplasia and IgE production as compared to those of WT mice after OVA- challenged, suggesting ApoE servers as an endogenous negative regulator of airway inflammation." },
    { pmid := 36731155, year := 2023, kind := .mechanistic, polarity := .supports, note := "Compared with WT mice, the results demonstrated that ApoE deficiency exacerbated OVA-induced airway inflammation, including elevated numbers of inflammatory cells in the blood and bronchoalveolar lavage fluid (BALF), as well as increased T helper type 2 (Th2) cells in lung tissue, Th2 cytokines in BALF, and total IgE levels in plasma." },
    { pmid := 41042267, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Apolipoprotein E (ApoE) promoted neutrophilic airway inflammation in mice with allergic asthma." },
    { pmid := 42545892, year := 2026, kind := .review, polarity := .supports, note := "Since macrophages are a major source of Apolipoprotein E (ApoE), which protects against airway inflammation, its deficiency may promote chronic type 2 inflammation." }
  ]

def gene_SHARPIN_airwayInflammation : Statement where
  id := "gene_SHARPIN_airwayInflammation"
  text := "SHARPIN lowers airway inflammation"
  claim := .effect g_sharpin .neg (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 42664346, year := 2026, kind := .mechanistic, polarity := .supports, note := "Although systemic inflammation in SHARPIN-deficient mice is largely driven by T and B lymphocytes, SHARPIN-deficient mice on the Rag1−/− background—which lack adaptive immunity—still develop eosinophilic dermatitis and pulmonary inflammation, highlighting a crucial role for SHARPIN in regulating the innate immune system (10)." }
  ]

-- gene_SLC39A8_airwayInflammation: no sound quote, no statement.

def gene_SMAD3_airwayRemodeling : Statement where
  id := "gene_SMAD3_airwayRemodeling"
  text := "SMAD3 raises airway remodelling"
  claim := .effect g_smad3 .pos (.process s_airwayRemodeling)
  evidence := [
    { pmid := 17513781, year := 2007, kind := .mechanistic, polarity := .supports, note := "These results suggest that Smad 3 signaling is required for allergen-induced airway remodeling, as well as allergen-induced accumulation of myofibroblasts in the airway." },
    { pmid := 18071588, year := 2007, kind := .mechanistic, polarity := .refutes, note := "In addition to increased bronchial hyperreactitivity, OVA sensitized Smad3-/- mice exhibited increased numbers of PAS -positive mucin producing cells compared to OVA sensitized WT mice (Fig. 2b)." },
    { pmid := 34175710, year := 2021, kind := .mechanistic, polarity := .supports, note := "However, pretreating asthmatic rats with SB432542, the inhibitor of TGF-β1, and SIS3 HCl, the antagonist of Smad3, both reversed the activation of airway fibrosis induced by water-soluble extracts." },
    { pmid := 43073289, year := 2026, kind := .mechanistic, polarity := .supports, note := "It is well established that the TGF-β signaling cascade, primarily through Smad3 activation, is a crucial mediator of airway remodeling in asthma and progressive fibrosis." }
  ]

def gene_PPARG_airwayRemodeling : Statement where
  id := "gene_PPARG_airwayRemodeling"
  text := "PPARG lowers airway remodelling"
  claim := .effect g_pparg .neg (.process s_airwayRemodeling)
  evidence := [
    { pmid := 25619395, year := 2015, kind := .mechanistic, polarity := .supports, note := "Conclusion Rosiglitazone effectively attenuates airway inflammation and remodeling in OVA-induced asthma of mice by activating PPARγ/HO-1 signaling pathway." },
    { pmid := 30061200, year := 2018, kind := .mechanistic, polarity := .supports, note := "AEC-PPARγ deficiency exaggerated airway hyperresponsiveness, inflammation, cytokine expression, and tissue remodeling." },
    { pmid := 42080429, year := 2026, kind := .mechanistic, polarity := .supports, note := "Activation of PPARG by PG alleviates BIF, decreasing collagen deposition, Col1a1 and Col3a1 mRNA expression, remodeling of lung tissue (decreasing Mmp2, Edn1, and Fn1 mRNA), and M2-specific profibrotic macrophage Mrc1 mRNA." }
  ]

-- gene_IL2_airwayRemodeling: no sound quote, no statement.

-- gene_HDAC7_deacetylation: no sound quote, no statement.

def gene_CDHR3_rhinovirusWheeze : Statement where
  id := "gene_CDHR3_rhinovirusWheeze"
  text := "CDHR3 raises rhinovirus wheezing illness"
  claim := .effect g_cdhr3 .pos (.phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception)
  evidence := [
    { pmid := 41754512, year := 2026, kind := .inVitro, polarity := .supports, note := "Cadherin-related family member 3 (CDHR3) is a transmembrane protein expressed by ciliated airway epithelial cells that mediates RV-C binding to cells and enables virus entry and replication [9]." },
    { pmid := 42572839, year := 2026, kind := .observational, polarity := .supports, note := "The SNP regulates CDHR3 surface protein expression on the epithelial cells of the airways, which acts as a RV‐C receptor and increases the binding and replication of RV‐C in epithelial cells [16]." },
    { pmid := 42671201, year := 2026, kind := .inVitro, polarity := .supports, note := "However, given that differential surface expression of CDHR3 is known to mediate increased RV-C susceptibility, we hypothesized that young children may have more surface CDHR3 in their airways that decreases with age." },
    { pmid := 42683249, year := 2026, kind := .review, polarity := .supports, note := "While in vitro cell experiments have demonstrated that the absence of the CDHR3 protein reduces HRV-C15 infection of primary airway epithelial cells (60), therapeutic translation remains highly speculative." }
  ]

def gene_IRF1_rhinovirusWheeze : Statement where
  id := "gene_IRF1_rhinovirusWheeze"
  text := "IRF1 lowers rhinovirus wheezing illness"
  claim := .effect g_irf1 .neg (.phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception)
  evidence := [
    { pmid := 24675692, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Interestingly, intranasal infection of mice infected with Influenza A virus PR8/A/34 virus had little impact on the survival of IRF-1−/− mice (Figure S1), indicating a specific role of IRF-1 in neurotropic VSV infections." },
    { pmid := 28581456, year := 2017, kind := .inVitro, polarity := .supports, note := "RV infection in IRF1-deficient hSAECs showed that CRISPR/Cas 9-mediated IRF1 knockout decreased the induction of IFNB1 (Fig. 3d) and IFNL1 (Fig. 3e) and increased RV virus replication (Fig. 3f)." },
    { pmid := 29321274, year := 2018, kind := .mechanistic, polarity := .refutes, note := "Lung viral titers were also comparable between WT and Irf1−/− mice (Fig. 5B)." },
    { pmid := 29411775, year := 2018, kind := .inVitro, polarity := .supports, note := "The addition of IRF1 siRNA abrogated EGFR inhibitor-induced RSV viral suppression (Figure 4C)." },
    { pmid := 31156620, year := 2019, kind := .inVitro, polarity := .supports, note := "IRF1 is necessary for restriction of VSV and influenza virus in BEAS-2B respiratory epithelial cells." }
  ]

def gene_TRAF3_rhinovirusWheeze : Statement where
  id := "gene_TRAF3_rhinovirusWheeze"
  text := "TRAF3 lowers rhinovirus wheezing illness"
  claim := .effect g_traf3 .neg (.phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception)
  evidence := [
    { pmid := 35573779, year := 2022, kind := .inVitro, polarity := .supports, note := "Based on the results above, we demonstrated that overexpression of TRAF3 could impair IAV replication, while knockdown of TRAF3 has the opposite effect." },
    { pmid := 36845015, year := 2023, kind := .review, polarity := .supports, note := "Overexpression of TRAF3 significantly enhanced virus-induced IRF3 activation, IFN-β production, and antiviral response, while TRAF3 knockdown promoted influenza A virus replication." },
    { pmid := 37681145, year := 2023, kind := .inVitro, polarity := .supports, note := "In the present study, TRAF3 knockout in MDCK cells improved their sensitivity to the influenza virus." }
  ]

-- gene_RUNX1_airwayRemodeling: no sound quote, no statement.

def gene_IL2_type2Response : Statement where
  id := "gene_IL2_type2Response"
  text := "IL2 raises the type 2 immune response"
  claim := .effect g_il2 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 2143207, year := 1990, kind := .inVitro, polarity := .supports, note := "The capacity of these cells to produce IL-4 in response to plate-bound anti-CD3 was substantially enhanced by the addition of IL-2 to the culture and was strikingly inhibited by monoclonal anti-IL-2 antibody. Thus, IL-2 appears to be essential for IL-4 production by anti-CD3 antibody-stimulated T cells from naive mice." },
    { pmid := 15004274, year := 2004, kind := .mechanistic, polarity := .supports, note := "In vivo IL-2 neutralization inhibits IL-4 production in two models." },
    { pmid := 16172258, year := 2005, kind := .inVitro, polarity := .supports, note := "Neutralization of IL-2 abolished early IL-4 production without affecting early GATA-3 expression." },
    { pmid := 18820682, year := 2008, kind := .inVitro, polarity := .supports, note := "In the absence of IL-2, TH2 differentiation does not progress, but notably can be rescued by retroviral expression of IL-4Rα, underscoring that IL-4Rα induction is a critical IL-2— and STAT5-dependent control step in priming cells for TH2 differentiation." },
    { pmid := 18981114, year := 2008, kind := .mechanistic, polarity := .refutes, note := "Unlike rIL-2 or anti-IL-2 mAb treatment alone, IL-2:anti-IL-2 complexes dampened airway inflammation and eosinophilia while suppressing IL-5 and eotaxin-1 production." }
  ]

def gene_RUNX1_type2Response : Statement where
  id := "gene_RUNX1_type2Response"
  text := "RUNX1 lowers the type 2 immune response"
  claim := .effect g_runx1 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 12835475, year := 2003, kind := .mechanistic, polarity := .supports, note := "Naive T cells from transgenic mice expressing a dominant interfering form of Runx1 exhibited enhanced interleukin 4 production and efficient Th2 differentiation." },
    { pmid := 34421907, year := 2021, kind := .review, polarity := .supports, note := "RUNX1 plays an important inhibitory role in the differentiation of naïve CD4 T cells towards the Th2 lineage, with RUNX1 overexpression repressing the production of the Th2-specific cytokines IL-4 and IL-5 (140)." },
    { pmid := 34421907, year := 2021, kind := .review, polarity := .refutes, note := "Interestingly, in the group 2 innate lymphoid cells (also known as Th2-like ILC2s), deletion of RUNX1 and RUNX3 causes the opposite effect on IL-13—it compromises the production of the Th2 cytokines IL-5 and IL-13 and enhances the production of IL-10, inducing an exhaustion-like phenotype (142)." }
  ]

def gene_TNFRSF11A_airwayRemodeling : Statement where
  id := "gene_TNFRSF11A_airwayRemodeling"
  text := "TNFRSF11A raises tissue remodeling"
  claim := .effect g_tnfrsf11a .pos (.process s_airwayRemodeling)
  evidence := [
    { pmid := 39155739, year := 2024, kind := .mechanistic, polarity := .supports, note := "The TNFSF11/TNFRSF11A axis deficiency in Tnfsf11 +/- or Tnfrsf11a +/- mice remarkably attenuated the house dust mite (HDM)-induced signal transducer and activator of transcription 3 (STAT3) action and remodeling protein expression." },
    { pmid := 41942589, year := 2026, kind := .review, polarity := .supports, note := "In particular, TNF ligand superfamily member 11 (TNFSF11) and its receptor TNF receptor superfamily 11 A (TNFRSF11A) modulate transforming growth factor-β1 (TGF-β1) signaling and contribute to airway remodeling, suggesting that suppression of the TNFSF11/TNFRSF11A axis may represent a potential therapeutic strategy (D. Zhang, Zhang, Qi, et al., 2024)." }
  ]

def gene_NDFIP1_type2Response : Statement where
  id := "gene_NDFIP1_type2Response"
  text := "NDFIP1 lowers the type 2 immune response"
  claim := .effect g_ndfip1 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 17137798, year := 2006, kind := .mechanistic, polarity := .supports, note := "Ndfip1(-/-) T cells were activated, and they proliferated and adopted a T helper 2 (Th2) phenotype more readily than did their Ndfip1(+/+) counterparts." },
    { pmid := 20962770, year := 2011, kind := .mechanistic, polarity := .supports, note := "Mice lacking Ndfip1 or Itch develop T helper type 2 (T(H)2)-mediated inflammation in the skin and lungs and die prematurely." },
    { pmid := 22080920, year := 2011, kind := .mechanistic, polarity := .supports, note := "Ndfip1-deficient mice develop a severe atopic inflammatory disease, characterized by hyperproliferative T cells that produce TH2 cytokines and eosinophilia25,29." },
    { pmid := 22403444, year := 2012, kind := .mechanistic, polarity := .supports, note := "Both Ndfip1- and Itch-deficient T cells are biased toward Th2 cytokine production." },
    { pmid := 27786273, year := 2016, kind := .mechanistic, polarity := .supports, note := "Mice that lack Ndfip1 naturally develop severe TH2-mediated inflammation in the skin, gut and lungs, exhibit high levels of circulating IgE and die prematurely4647." }
  ]

def gene_TSLP_type2Response : Statement where
  id := "gene_TSLP_type2Response"
  text := "TSLP raises the type 2 immune response"
  claim := .effect g_tslp .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 16142237, year := 2005, kind := .mechanistic, polarity := .supports, note := "Lung-specific expression of a Tslp transgene induced airway inflammation and hyperreactivity characterized by T helper type 2 cytokines and increased immunoglobulin E. The lungs of Tslp-transgenic mice showed massive infiltration of leukocytes, goblet cell hyperplasia and subepithelial fibrosis." },
    { pmid := 22633328, year := 2012, kind := .inVitro, polarity := .supports, note := "We found that IL-4 + dsRNA-stimulated NHBE supernatant-dependent IL-5 production was significantly attenuated by anti-TSLP but not by mouse control IgG1 in mast cells (Fig 2, C, p< 0.05, n=4)." },
    { pmid := 23300949, year := 2013, kind := .mechanistic, polarity := .supports, note := "We further demonstrated, using the chronic HDM-induced asthma model, that the inhibition of Th2 responses via neutralization of TSLP with an anti-TSLP mAb reversed airway inflammation, prevented structural alterations, and decreased AHR to methacholine and TGF-β1 level." }
  ]

def gene_IL33R_type2Response : Statement where
  id := "gene_IL33R_type2Response"
  text := "IL33R raises the type 2 immune response"
  claim := .effect g_il33r .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 10510079, year := 1999, kind := .inVitro, polarity := .supports, note := "In vitro blockade of T1/ST2 signaling with an immunoglobulin (Ig) fusion protein suppresses both differentiation to and activation of Th2, but not Th1 effector populations." },
    { pmid := 22634619, year := 2012, kind := .mechanistic, polarity := .supports, note := "Germline deficiency of the cell surface receptor chain ST2 abrogated the mm IL-33-induced Th2-associated effects (pulmonary eosinophilia, goblet cell hyperplasia, and increased IL-4 and IL-5), yet the lymphocytic infiltration induced by full-length mouse IL-33 or mm IL-33 was not fully abrogated by the absence of ST2." }
  ]

def gene_BACH2_type2Response : Statement where
  id := "gene_BACH2_type2Response"
  text := "BACH2 lowers the type 2 immune response"
  claim := .effect g_bach2 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 24367030, year := 2014, kind := .mechanistic, polarity := .supports, note := "Thus, Bach2-deficient T cells have an increased propensity to differentiate into TH2 effector cells, which is likely linked to the loss of Bach2-dependent repression of Gata3 expression; when this manuscript was in preparation, it was reported that Bach2 might directly repress the induction of Gata3, at least in iTreg T cells (39)." },
    { pmid := 27581382, year := 2016, kind := .mechanistic, polarity := .supports, note := "An increased production of Th2 cytokines (IL-4, IL-5 and IL-13) was also detected in lung CD4 T cells in the Bach2-deficient mice (Fig. 1e)." }
  ]

def gene_RUNX3_type2Response : Statement where
  id := "gene_RUNX3_type2Response"
  text := "RUNX3 lowers the type 2 immune response"
  claim := .effect g_runx3 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 19917773, year := 2009, kind := .mechanistic, polarity := .supports, note := "The Runx3-deficient mice develop spontaneous Th2-dominated autoimmune colitis and asthma (Brenner et al., 2004; Fainaru et al., 2005)." },
    { pmid := 20399120, year := 2010, kind := .inVitro, polarity := .supports, note := "Unlike enforced Eomes expression, Runx3 expression in Th2 cells dramatically reduced the frequency of IL-4-producing cells, from 26% to 3.5% in WT and from 21% to 3.8% in Tbx21−/− Th2 cells." }
  ]

def gene_GSDMB_airwayRemodeling : Statement where
  id := "gene_GSDMB_airwayRemodeling"
  text := "GSDMB raises airway remodelling"
  claim := .effect g_gsdmb .pos (.process s_airwayRemodeling)
  evidence := [
    { pmid := 27799535, year := 2016, kind := .mechanistic, polarity := .supports, note := "Interestingly, hGSDMB Zp3-Cre mice expressing increased levels of the human GSDMB transgene showed a significant spontaneous increase in AHR and a significant spontaneous increase in airway remodeling, with increased smooth muscle mass and increased fibrosis in the absence of airway inflammation." },
    { pmid := 34022140, year := 2021, kind := .review, polarity := .supports, note := "Consistent with this in vitro observation, mice expressing a human GSDMB transgene develop an asthma-like phenotype characterized by airway responsiveness and remodeling in the absence of lung inflammation (Das et al., 2016)." },
    { pmid := 35021065, year := 2022, kind := .review, polarity := .supports, note := "An exception is the study by Das et al., in which bronchoprovocation of mice genetically-engineered to overexpress the human GSDMB-FL transgene (i.e., hGSDMBZp3-Cre strain) showed airway hyperresponsiveness and remodeling after methacholine exposure (in the absence of inflammation), which could be exacerbated upon challenge with house dust mite allergens that also induced potent Th2 immune responses and asthma-like symptoms(Das et al., 2016)." },
    { pmid := 35821185, year := 2023, kind := .review, polarity := .supports, note := "Specifically, transgenic mice expressing human GSDMB do not display overt signs of tissue injury and inflammation, but instead, demonstrate an enhanced development of peri-bronchial smooth muscles and increased deposition of extracellular matrix[31]." }
  ]

def gene_ALOX15_mucusOverproduction : Statement where
  id := "gene_ALOX15_mucusOverproduction"
  text := "ALOX15 raises mucus overproduction"
  claim := .effect g_alox15 .pos (.process s_mucusOverproduction)
  evidence := [
    { pmid := 18511709, year := 2008, kind := .mechanistic, polarity := .supports, note := "However, 12/15-LO-/- mice had significantly reduced luminal mucus secretions compared with Wt controls." },
    { pmid := 19218191, year := 2009, kind := .inVitro, polarity := .supports, note := "Inhibition of 15LO1 suppressed 15-HETE-PE and decreased MUC5AC expression in the presence of IL-13 stimulation." }
  ]

end BioLean.Diseases.Asthma
