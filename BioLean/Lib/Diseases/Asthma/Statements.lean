import BioLean
import BioLean.Lib.Diseases.Asthma

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/asthma/skeleton/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Asthma

def st_airwayInflammation_bronchoconstriction : Statement where
  id := "st_airwayInflammation_bronchoconstriction"
  text := "airway inflammation raises bronchoconstriction"
  claim := .effect s_airwayInflammation .pos (.process s_bronchoconstriction)
  evidence := [
    { pmid := 38395082, year := 2024, kind := .review, polarity := .supports, note := "Research in in vivo human models has shown that the disrupted airway epithelium plays an important role in driving inflammation that mediates indirect AHR in asthma through the release of cytokines such as thymic stromal lymphopoietin and IL-33." },
    { pmid := 42903727, year := 2026, kind := .review, polarity := .supports, note := "Also, eosinophils were recruited to the airways by allergen exposure, which increased release of substance P from sensory neurons, resulting in further bronchoconstriction (31)." }
  ]

def st_type2ImmuneResponseTh2Signaling_airwayInflammation : Statement where
  id := "st_type2ImmuneResponseTh2Signaling_airwayInflammation"
  text := "type 2 immune response / th2 signaling raises airway inflammation"
  claim := .effect s_type2ImmuneResponseTh2Signaling .pos (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 42226044, year := 2026, kind := .mechanistic, polarity := .supports, note := "Upon activation, ILC2 cells not only proliferate rapidly but also secrete higher levels of Th2 cytokines, including IL-13 and IL-5, which are essential for progression of allergic airway inflammation and asthma pathogenesis" },
    { pmid := 42539630, year := 2026, kind := .review, polarity := .supports, note := "Pathogenic Th2 (pTh2) cells play a pivotal role in the initiation and persistence of airway inflammation, with their pathogenic effects largely mediated by the secretion of multiple type 2 cytokines." },
    { pmid := 42660929, year := 2026, kind := .mechanistic, polarity := .supports, note := "Th2 cells are crucial for eosinophilic airway inflammation and AHR via the release of type 2 cytokines, while Tfh2 cells activate B cells to produce antigen-specific IgE" },
    { pmid := 42845222, year := 2026, kind := .review, polarity := .supports, note := "In type 2 inflammation, activation of ILC2s and Th2 cells promotes IL-4, IL-5, and IL-13 production, leading to immunoglobulin E (IgE) production, eosinophil activation, mucus hypersecretion, and airway inflammation." }
  ]

def st_type2ImmuneResponseTh2Signaling_mucusOverproduction : Statement where
  id := "st_type2ImmuneResponseTh2Signaling_mucusOverproduction"
  text := "type 2 immune response / th2 signaling raises mucus overproduction"
  claim := .effect s_type2ImmuneResponseTh2Signaling .pos (.process s_mucusOverproduction)
  evidence := [
    { pmid := 30069044, year := 2018, kind := .inVitro, polarity := .supports, note := "Indeed, Il-13-induced mucous metaplasia in cultured epithelia resulted in greater goblet cell differentiation in distal epithelium (Fig. 2a and Extended Data Fig. 4b)." },
    { pmid := 41868652, year := 2026, kind := .review, polarity := .supports, note := "Growing evidence indicates that Th2 cytokines upregulate mucin gene expression in goblet cells, playing an important role in airway goblet cell metaplasia and hyperplasia (12)." },
    { pmid := 41989656, year := 2026, kind := .review, polarity := .supports, note := "IL-4 and IL-13 induce goblet cell metaplasia and mucus hypersecretion, while IL-13 further impairs mucociliary clearance and epithelial barrier integrity [26–28]." },
    { pmid := 42718812, year := 2026, kind := .mechanistic, polarity := .supports, note := "Other Th2 cytokines, IL-5 and IL-9, also promote GCM and mucin expression (22)." },
    { pmid := 42963782, year := 2026, kind := .review, polarity := .supports, note := "Concurrently, IL-13 potently induces goblet cell metaplasia, promoting the overexpression of the mucin MUC5AC through activation of the NOTCH2-SPDEF signaling pathway, which leads to mucus plug formation and airway obstruction [25, 49, 73]." },
    { pmid := 43141638, year := 2026, kind := .observational, polarity := .supports, note := "Considering the central role of IL-4/IL-13 signalling in driving MUC5AC hypersecretion and goblet cell metaplasia, treatment was switched to dupilumab (dual IL-4/IL-13 blockade)." }
  ]

-- st_bronchoconstriction_wheezing: no sound quote, no statement.

def st_bronchoconstriction_chestTightness : Statement where
  id := "st_bronchoconstriction_chestTightness"
  text := "bronchoconstriction raises chest tightness"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_chestTightness)
  evidence := [
    { pmid := 15260457, year := 2004, kind := .review, polarity := .supports, note := "Bronchial hyperresponsiveness is a fundamental component of the asthmatic inflammatory process causing airway narrowing on exposure to a bronchoconstrictor stimulus. This in turn causes patients to experience symptoms of breathlessness, chest tightness, cough and wheeze." },
    { pmid := 25032820, year := 2014, kind := .review, polarity := .supports, note := "Asthma is a common condition characterised by airway inflammation and airway narrowing, which can result in intermittent symptoms of wheezing, coughing and chest tightness, possibly limiting activities of daily life." },
    { pmid := 27880056, year := 2017, kind := .observational, polarity := .supports, note := "We propose that the chest tightness relieved with bronchodilator use was attributed to airway constriction resulting from inflammation with lymphocytes and macrophages and/or that the chest tightness was directly attributed to airway inflammation." },
    { pmid := 32317829, year := 2020, kind := .observational, polarity := .supports, note := "Asthma is a chronic inflammatory airway disease characterized by episodes of airway narrowing leading to manifestations of symptoms such as wheeze, shortness of breath, chest tightness and cough, that may resolve spontaneously or following treatment (1, 2)." }
  ]

-- st_bronchoconstriction_rapidBreathing: no sound quote, no statement.

-- st_bronchoconstriction_respiratoryDistress: no sound quote, no statement.

-- st_bronchoconstriction_cyanosis: no sound quote, no statement.

-- st_bronchoconstriction_exerciseIntolerance: no sound quote, no statement.

def st_bronchoconstriction_reducedExerciseTolerance : Statement where
  id := "st_bronchoconstriction_reducedExerciseTolerance"
  text := "bronchoconstriction raises exercise intolerance"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_reducedExerciseTolerance)
  evidence := [
    { pmid := 29692994, year := 2018, kind := .observational, polarity := .supports, note := "Exercise-induced bronchoconstriction (EIB) is now recognised to be highly prevalent in some groups of elite athletes [1, 2] and can impair their health and exercise performance [3–6]." },
    { pmid := 41798507, year := 2026, kind := .observational, polarity := .supports, note := "Persistent airway inflammation, unpredictable airflow obstruction, and episodic bronchoconstriction contribute to ongoing symptoms and exercise limitation, particularly among children with moderate to severe asthma." },
    { pmid := 41878751, year := 2026, kind := .review, polarity := .supports, note := "Similarly, reduced exercise tolerance may reflect skeletal muscle deconditioning in COPD, bronchoconstriction in asthma, or impaired cardiac function in HF, further complicating clinical assessment." },
    { pmid := 42940748, year := 2026, kind := .review, polarity := .supports, note := "Coexisting asthma requires particular attention because exercise-induced bronchoconstriction (EIB) may reduce exercise tolerance and reinforce activity avoidance [3,29,30,31]." }
  ]

-- st_bronchoconstriction_fatigue: no sound quote, no statement.

-- st_bronchoconstriction_anxiety: no sound quote, no statement.

-- st_mucusOverproduction_coughing: no sound quote, no statement.

-- st_mucusOverproduction_sleepDisturbance: no sound quote, no statement.

def st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_type2ImmuneResponseTh2Signaling : Statement where
  id := "st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_type2ImmuneResponseTh2Signaling"
  text := "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation lowers type 2 immune response / th2 signaling"
  claim := .effect s_sirt1MediatedNADSignalingAndProtectiveDeacetylation .neg (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 38938285, year := 2024, kind := .mechanistic, polarity := .refutes, note := "Consequently, activation of SIRT1 can directly upregulate the expression of phosphorylated STAT6 and GATA3, which are Th2 cell specific transcription factor." },
    { pmid := 42181267, year := 2026, kind := .review, polarity := .supports, note := "In CD4+ T cells, SIRT1 functions as a critical suppressor of Th2 responses, as T cell-specific SIRT1 knockout mice exhibit exacerbated allergic inflammation with increased Th2 cell differentiation and cytokine production through the AMPK-mTORC2-SOCS5 axis, which normally restrains IL-4-STAT6-GATA3 signaling." }
  ]

-- st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_mucusOverproduction: no sound quote, no statement.

def st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_airwayRemodeling : Statement where
  id := "st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_airwayRemodeling"
  text := "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation lowers airway remodeling"
  claim := .effect s_sirt1MediatedNADSignalingAndProtectiveDeacetylation .neg (.process s_airwayRemodeling)
  evidence := [
    { pmid := 42078920, year := 2026, kind := .mechanistic, polarity := .supports, note := "In contrast, activation of Sirt1 by Resveratrol partially alleviated airway inflammation and remodeling even under MT1 receptor blockade by Luzindole (Figures 1, 2K–O, 4C)." },
    { pmid := 42181267, year := 2026, kind := .review, polarity := .supports, note := "Beyond its anti-inflammatory effects, SIRT1 directly impacts structural remodeling by downregulating TGF-β/Smad signaling, a key driver of ASMC hyperplasia and ECM deposition." }
  ]

def st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_bronchoconstriction : Statement where
  id := "st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_bronchoconstriction"
  text := "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation lowers bronchoconstriction"
  claim := .effect s_sirt1MediatedNADSignalingAndProtectiveDeacetylation .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 42181267, year := 2026, kind := .review, polarity := .supports, note := "By reducing such contractile responses and oxidative damage, SIRT1 offers a multifaceted approach to mitigating AR and AHR in these respiratory diseases.155,156 Hence, SIRT1 approaches could lead to better control of airway obstruction and progression in patients with severe or refractory asthma and COPD." }
  ]

def st_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection_type2ImmuneResponseTh2Signaling : Statement where
  id := "st_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection_type2ImmuneResponseTh2Signaling"
  text := "reduced club cell secretoglobin (cc16/scgb1a1) anti-inflammatory protection raises type 2 immune response / th2 signaling"
  claim := .effect s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 15356574, year := 2004, kind := .inVitro, polarity := .supports, note := "Results In vitro, a significant, dose-dependent suppressive effect of CC10 was found on T(H)2 cytokine expression, but not IFN-gamma, in splenocytes of antigen-sensitized mice." },
    { pmid := 41914302, year := 2026, kind := .mechanistic, polarity := .supports, note := "Notably, these protective effects were largely abrogated in CC10-deficient mice, which displayed heightened airway inflammation, mucus hypersecretion, and enhanced Th2 responses." }
  ]

def st_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection_airwayRemodeling : Statement where
  id := "st_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection_airwayRemodeling"
  text := "reduced club cell secretoglobin (cc16/scgb1a1) anti-inflammatory protection raises airway remodeling"
  claim := .effect s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection .pos (.process s_airwayRemodeling)
  evidence := [
    { pmid := 30543455, year := 2019, kind := .mechanistic, polarity := .supports, note := "As compared with wild-type mice, CC16 -/- mice had significantly elevated gene expression of procollagen type I, procollagen type III, and α-smooth muscle actin, areas of pronounced collagen deposition and significantly enhanced smooth muscle thickness." },
    { pmid := 42154955, year := 2026, kind := .inVitro, polarity := .supports, note := "Club cell secretory protein (CC16) is the most abundant protein found in the lung and exerts key anti-inflammatory and antioxidant functions contributing to protection against airway remodeling." },
    { pmid := 42440671, year := 2026, kind := .review, polarity := .supports, note := "Studies across these models demonstrate that CC16 deficiency disrupts airway physiology, promotes structural remodeling, and enhances inflammation." }
  ]

def st_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception_type2ImmuneResponseTh2Signaling : Statement where
  id := "st_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception_type2ImmuneResponseTh2Signaling"
  text := "early-life rhinovirus wheezing illness and asthma inception raises type 2 immune response / th2 signaling"
  claim := .effect s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception .pos (.phenotype s_type2ImmuneResponseTh2Signaling)
  evidence := [
    { pmid := 42292464, year := 2026, kind := .review, polarity := .supports, note := "Respiratory syncytial virus and rhinovirus are among the best-characterized triggers, capable of triggering asthma onset through dysregulation of antiviral immunity, particularly reduced interferon responses alongside activation of epithelial-derived cytokines and type-2 inflammatory pathways including IL-4, IL-5, and IL-13 (35)." },
    { pmid := 42781539, year := 2026, kind := .review, polarity := .supports, note := "Viral infections—particularly rhinovirus—exploit and amplify this bias by inducing airway epithelial cells to release TSLP and IL-33, which activate innate immune cells and Th2 cells, creating a self-reinforcing inflammatory loop." },
    { pmid := 42942383, year := 2026, kind := .observational, polarity := .supports, note := "Increased IL-25 expression has been demonstrated in bronchial epithelial cells following rhinovirus infection, leading to enhanced Th2 inflammation [33]." },
    { pmid := 42959674, year := 2026, kind := .review, polarity := .supports, note := "Rhinovirus infection may amplify epithelial cytokine signaling and type 2 inflammatory responses, particularly in children with established allergic sensitization, thereby contributing to recurrent wheezing and persistence of asthma-prone phenotypes [24]." }
  ]

def st_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling_airwayInflammation : Statement where
  id := "st_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling_airwayInflammation"
  text := "house dust mite allergen protease-induced epithelial oxidant signaling raises airway inflammation"
  claim := .effect s_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling .pos (.phenotype s_airwayInflammation)
  evidence := [
    { pmid := 42219575, year := 2026, kind := .mechanistic, polarity := .supports, note := "Chronic house dust mite (HDM) exposure induces airway inflammation, epithelial injury, leukocyte recruitment, and structural remodeling in both male and female lungs." },
    { pmid := 42478233, year := 2026, kind := .mechanistic, polarity := .supports, note := "Acute allergic airway inflammation was triggered by five consecutive i.n. challenges with 10 µg HDM extract (Greer Laboratories) in 40 µL PBS under sevoflurane anesthesia on days 8, 9, 10, 11, and 12." }
  ]

end BioLean.Diseases.Asthma
