import BioLean
import BioLean.Lib.Diseases.Copd

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/copd/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Copd

-- st_airflowLimitation_progressiveRespiratoryImpairment: no sound quote, no statement.

-- st_oxidativeStressAndMitochondrialDysfunction_proteaseAntiproteaseImbalanceMMP2TIMP2Axis: no sound quote, no statement.

-- st_pulmonaryCopperDyshomeostasis_cuproptosisOfAlveolarStructuralCells: no sound quote, no statement.

def st_cuproptosisOfAlveolarStructuralCells_cuproptoticDAMPRelease : Statement where
  id := "st_cuproptosisOfAlveolarStructuralCells_cuproptoticDAMPRelease"
  text := "cuproptosis of alveolar structural cells raises cuproptotic damp release"
  claim := .effect s_cuproptosisOfAlveolarStructuralCells .pos (.phenotype s_cuproptoticDAMPRelease)
  evidence := [
    { pmid := 42604614, year := 2026, kind := .review, polarity := .supports, note := "Central to our model is a vicious cycle wherein cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }
  ]

def st_cuproptoticDAMPRelease_proInflammatoryMacrophagePolarization : Statement where
  id := "st_cuproptoticDAMPRelease_proInflammatoryMacrophagePolarization"
  text := "cuproptotic damp release raises pro-inflammatory macrophage polarization"
  claim := .effect s_cuproptoticDAMPRelease .pos (.process s_proInflammatoryMacrophagePolarization)
  evidence := [
    { pmid := 42604614, year := 2026, kind := .review, polarity := .supports, note := "Central to our model is a vicious cycle wherein cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }
  ]

def st_cuproptoticDAMPRelease_chronicInflammation : Statement where
  id := "st_cuproptoticDAMPRelease_chronicInflammation"
  text := "cuproptotic damp release raises chronic inflammation"
  claim := .effect s_cuproptoticDAMPRelease .pos (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 42604614, year := 2026, kind := .review, polarity := .supports, note := "Central to our model is a vicious cycle wherein cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }
  ]

-- st_proInflammatoryMacrophagePolarization_pulmonaryCopperDyshomeostasis: no sound quote, no statement.

-- st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_chronicInflammation: no sound quote, no statement.

-- st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_cellularSenescence: no sound quote, no statement.

-- st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_alveolarDestruction: no sound quote, no statement.

-- st_sirt1MediatedNADSignalingAndProtectiveDeacetylation_oxidativeStressAndMitochondrialDysfunction: no sound quote, no statement.

-- st_proteaseAntiproteaseImbalanceMMP2TIMP2Axis_alveolarDestruction: no sound quote, no statement.

def st_chronicInflammation_airflowLimitation : Statement where
  id := "st_chronicInflammation_airflowLimitation"
  text := "chronic inflammation raises airflow limitation"
  claim := .effect s_chronicInflammation .pos (.phenotype s_airflowLimitation)
  evidence := [
    { pmid := 42261002, year := 2026, kind := .observational, polarity := .supports, note := "The underlying cause of this airflow limitation is chronic airway inflammation." },
    { pmid := 42377152, year := 2026, kind := .observational, polarity := .supports, note := "COPD is characterized by chronic inflammation leading to progressive and irreversible airflow limitation." },
    { pmid := 43086850, year := 2026, kind := .observational, polarity := .supports, note := "(1) In patients with stable COPD, persistent and partially irreversible expiratory airflow limitation mainly results from recurrent airway inflammation." }
  ]

def st_airwayRemodeling_airflowLimitation : Statement where
  id := "st_airwayRemodeling_airflowLimitation"
  text := "airway remodeling raises airflow limitation"
  claim := .effect s_airwayRemodeling .pos (.phenotype s_airflowLimitation)
  evidence := [
    { pmid := 41634360, year := 2026, kind := .observational, polarity := .supports, note := "The mechanism of COPD-related small-airway remodeling, driven by epithelial/stromal hyperplasia and nonspecific hyperresponsiveness, results in airway wall thickening that disrupts airflow dynamics and ultimately leads to a decrease in FEV125." },
    { pmid := 42430226, year := 2026, kind := .review, polarity := .supports, note := "Chronic obstructive pulmonary disease (COPD) is a chronic heterogeneous disease characterized by persistent airflow limitation, mainly caused by airway remodeling and alveolar structural abnormalities, and manifested as chronic cough, sputum production, and progressive dyspnea." },
    { pmid := 42559356, year := 2026, kind := .review, polarity := .supports, note := "Airway remodeling is the primary cause of irreversible airflow limitation in COPD, with airway wall thickening representing the most direct morphological manifestation and a core pathological feature of the disease (34)." }
  ]

def st_mucusHypersecretion_airflowLimitation : Statement where
  id := "st_mucusHypersecretion_airflowLimitation"
  text := "mucus hypersecretion raises airflow limitation"
  claim := .effect s_mucusHypersecretion .pos (.phenotype s_airflowLimitation)
  evidence := [
    { pmid := 42517050, year := 2026, kind := .review, polarity := .supports, note := "The effect of these processes may lead to mucus plug formation, further causing airway narrowing, airflow limitation, worsening dyspnea, and in severe cases, respiratory failure (32)." },
    { pmid := 42654179, year := 2026, kind := .review, polarity := .supports, note := "Another characteristic feature of chronic respiratory diseases is mucus hypersecretion, which contributes directly to airflow obstruction, recurrent infection, impaired mucociliary clearance, and disease progression [13,14,15,16]." }
  ]

def st_alveolarDestruction_airflowLimitation : Statement where
  id := "st_alveolarDestruction_airflowLimitation"
  text := "alveolar destruction raises airflow limitation"
  claim := .effect s_alveolarDestruction .pos (.phenotype s_airflowLimitation)
  evidence := [
    { pmid := 41642653, year := 2026, kind := .review, polarity := .supports, note := "In emphysema, destruction of alveolar walls leads to a loss of elastic recoil pressure and will further diminish the driving pressure for expiratory airflow, exacerbating EFL." },
    { pmid := 41924249, year := 2026, kind := .observational, polarity := .supports, note := "In COPD, airflow obstruction results from a combination of small airway disease, which raises airway resistance, and parenchymal destruction (emphysema), which diminishes the lung’s normal elastic recoil." },
    { pmid := 42840012, year := 2026, kind := .observational, polarity := .supports, note := "In COPD, emphysema reduces lung elastic recoil, diminishing expiratory driving pressure and promoting airflow limitation through narrowed, poorly supported airways (11)." }
  ]

def st_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors_airflowLimitation : Statement where
  id := "st_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors_airflowLimitation"
  text := "beta-2 adrenergic receptor activity lowers airflow limitation"
  claim := .effect s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors .neg (.phenotype s_airflowLimitation)
  evidence := [
    { pmid := 34069899, year := 2021, kind := .inVitro, polarity := .supports, note := "The two most commonly used classes of bronchodilators are β2-adrenoceptor agonists (β2-agonists) and muscarinic M3 acetylcholine receptor antagonists (anticholinergics) [6]. β2-Agonists activate Gs-protein coupled β2-adrenoceptors resulting in the production of the second messenger cAMP, which induces airway smooth muscle relaxation [7,8]." },
    { pmid := 39926399, year := 2025, kind := .review, polarity := .supports, note := "The primary action of β2-agonists is to induce relaxation of airway smooth muscle by stimulating β2-adrenergic receptors and increasing the production of cyclic adenosine monophosphate (cAMP)." },
    { pmid := 40746413, year := 2025, kind := .review, polarity := .supports, note := "Primarily, these drugs exert a direct bronchodilatory effect by relaxing airway smooth muscle—LABAs through β2-receptor activation and LAMAs through inhibition of muscarinic M3 receptors—thereby improving airflow and alleviating bronchoconstriction." }
  ]

def st_muscarinicAntagonistOccupancyOfAirwayM3Receptors_airflowLimitation : Statement where
  id := "st_muscarinicAntagonistOccupancyOfAirwayM3Receptors_airflowLimitation"
  text := "muscarinic M3 receptor activity raises airflow limitation"
  claim := .effect s_muscarinicAntagonistOccupancyOfAirwayM3Receptors .pos (.phenotype s_airflowLimitation)
  evidence := [
    { pmid := 34069899, year := 2021, kind := .inVitro, polarity := .supports, note := "Anticholinergics induce bronchodilation by antagonizing Gq-protein coupled muscarinic M3-receptors on airway smooth muscle, thereby attenuating the contractile response towards the increased cholinergic tone observed in COPD [9,10]." },
    { pmid := 42572038, year := 2026, kind := .review, polarity := .supports, note := "On the efferent side, parasympathetic or cholinergic nerves release acetylcholine (ACh), which acts on muscarinic M3 receptors of the airway smooth muscle and causes the airways to narrow." },
    { pmid := 43151787, year := 2026, kind := .review, polarity := .supports, note := "Airway Smooth Muscle (ASM): M3 receptors (and to a lesser extent, M2 receptors) mediate bronchoconstriction via Gq-Ca2+ signaling." }
  ]

def st_chronicInflammation_mucusHypersecretion : Statement where
  id := "st_chronicInflammation_mucusHypersecretion"
  text := "chronic inflammation raises mucus hypersecretion"
  claim := .effect s_chronicInflammation .pos (.phenotype s_mucusHypersecretion)
  evidence := [
    { pmid := 42517050, year := 2026, kind := .review, polarity := .supports, note := "Stimulated by factors such as infection and smoke, airway epithelial cells and macrophages produce inflammatory factors, inducing secondary goblet cell hyperplasia and increased mucus synthesis and secretion (30), In addition, airway inflammation impairs mucociliary clearance and alters the biophysical properties of mucus, further exacerbating airway infection and creating a vicious cycle (31)." },
    { pmid := 42683305, year := 2026, kind := .review, polarity := .supports, note := "Persistent inflammation contributes to mucus hypersecretion, airway wall thickening, small-airway remodeling, and alveolar destruction, all of which underlie progressive airflow limitation (12)." },
    { pmid := 42996603, year := 2026, kind := .review, polarity := .supports, note := "Type 2 inflammation in COPD is sustained by partially overlapping inflammatory pathways involving IL-5, IL-4, IL-13, and upstream epithelial alarmins such as IL-33, which contribute to eosinophil biology, mucus hypersecretion and airway remodeling (David et al., 2021)." }
  ]

def st_chronicInflammation_alveolarDestruction : Statement where
  id := "st_chronicInflammation_alveolarDestruction"
  text := "chronic inflammation raises alveolar destruction"
  claim := .effect s_chronicInflammation .pos (.phenotype s_alveolarDestruction)
  evidence := [
    { pmid := 41684519, year := 2025, kind := .review, polarity := .supports, note := "Prolonged exposure to cigarette smoke activates inflammatory cells such as macrophages and neutrophils, which secrete ROS, Th1 cytokines, and proteolytic enzymes, thereby causing alveolar destruction and extracellular matrix degradation (Hakansson et al., 2012; Ma et al., 2022; Wu et al., 2022)." },
    { pmid := 42683305, year := 2026, kind := .review, polarity := .supports, note := "Persistent inflammation contributes to mucus hypersecretion, airway wall thickening, small-airway remodeling, and alveolar destruction, all of which underlie progressive airflow limitation (12)." },
    { pmid := 43031494, year := 2026, kind := .review, polarity := .supports, note := "Consequently, various immune cell types are recruited, such as elastase‐releasing neutrophils, further contributing to the destruction of alveolar walls, progressive airway narrowing, and excessive mucus production [8, 9, 10]." },
    { pmid := 43169050, year := 2026, kind := .review, polarity := .supports, note := "This chronic inflammatory state, which is often resistant to glucocorticoid therapy, drives airway remodeling, alveolar destruction, and progressive lung function decline." }
  ]

def st_chronicInflammation_airwayRemodeling : Statement where
  id := "st_chronicInflammation_airwayRemodeling"
  text := "chronic inflammation raises airway remodeling"
  claim := .effect s_chronicInflammation .pos (.phenotype s_airwayRemodeling)
  evidence := [
    { pmid := 40688081, year := 2025, kind := .review, polarity := .supports, note := "Persistent inflammation drives irreversible airway remodeling through smooth muscle proliferation and extracellular matrix reorganization." },
    { pmid := 42292489, year := 2026, kind := .review, polarity := .supports, note := "In COPD, chronic airway inflammation progressively leads to irreversible structural remodeling." },
    { pmid := 43036457, year := 2026, kind := .review, polarity := .supports, note := "This persistent inflammatory milieu further inhibits epithelial regeneration and promotes abnormal remodeling, contributing to airway wall thickening and progressive loss of functional airway surface (Raby et al., 2023; Barnes, 2016)." }
  ]

def st_oxidativeStressAndMitochondrialDysfunction_chronicInflammation : Statement where
  id := "st_oxidativeStressAndMitochondrialDysfunction_chronicInflammation"
  text := "oxidative stress and mitochondrial dysfunction raises chronic inflammation"
  claim := .effect s_oxidativeStressAndMitochondrialDysfunction .pos (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 42952251, year := 2026, kind := .review, polarity := .supports, note := "Mitochondrial dysfunction not only amplifies oxidative stress but also promotes inflammatory signaling and apoptosis, thereby exacerbating lung injury and accelerating disease progression [5]." },
    { pmid := 43088507, year := 2026, kind := .review, polarity := .supports, note := "Cigarette smoke-induced oxidative stress promotes inflammation by activating redox-sensitive transcription factors such as nuclear factor kappa-B (NF-κB) and activator protein 1 (AP-1), as well as the extracellular signal-regulated kinase (ERK), c-Jun N-terminal kinase (JNK), and p38 mitogen-activated protein kinase (p38 MAPK) pathways [43]." }
  ]

def st_nlrp3InflammasomeActivation_chronicInflammation : Statement where
  id := "st_nlrp3InflammasomeActivation_chronicInflammation"
  text := "nlrp3 inflammasome activation raises chronic inflammation"
  claim := .effect s_nlrp3InflammasomeActivation .pos (.phenotype s_chronicInflammation)
  evidence := [
    { pmid := 43026941, year := 2026, kind := .review, polarity := .supports, note := "These findings indicate substantial activation of the NLRP3 inflammasome, which further triggers inflammatory responses and pyroptosis [106,107,108]." },
    { pmid := 43081092, year := 2026, kind := .observational, polarity := .supports, note := "As a core innate immunity sensor, NLRP3 activates caspase-1 and promotes IL-1β/IL-18 maturation, driving airway inflammation and tissue damage in COPD (Yu et al., 2024)." }
  ]

end BioLean.Diseases.Copd
