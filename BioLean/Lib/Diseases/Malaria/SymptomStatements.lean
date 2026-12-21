import BioLean
import BioLean.Lib.Diseases.Malaria.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

-- st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_abnormalityOfBloodAndBloodFormingTissues: no sound quote, no statement.

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_thrombocytopenia : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_thrombocytopenia"
  text := "erythrocytic schizont rupture and malaria paroxysm raises thrombocytopenia"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Cytokines and membrane-derived products released during erythrocyte lysis contribute to systemic manifestations such as headache, myalgia, arthralgia, diarrhea, neurological disturbances, thrombocytopenia, coagulopathies, and immune dysregulation [7]." },
    { pmid := 42654766, year := 2026, kind := .review, polarity := .supports, note := "The blunted immunological response in SOT recipients facilitates uncontrolled intracellular replication of Plasmodium spp. within erythrocytes, resulting in increased parasite burden. This accelerated replication cycle contributes to enhanced intravascular hemolysis, leading to acute hemolytic anemia and thrombocytopenia, which are well-documented complications in transplant-associated malaria [5,18,19]." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_headache : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_headache"
  text := "erythrocytic schizont rupture and malaria paroxysm raises headache"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_headache)
  evidence := [
    { pmid := 37728713, year := 2023, kind := .review, polarity := .supports, note := "The pre-erythrocytic stage of the parasite life-cycle is clinically silent. It is the blood stage that is responsible for the signs and symptoms of malaria, which can include fever, chills, muscle aches, headache, altered consciousness, nausea, vomiting, diarrhea, fatigue, and respiratory distress." },
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Cytokines and membrane-derived products released during erythrocyte lysis contribute to systemic manifestations such as headache, myalgia, arthralgia, diarrhea, neurological disturbances, thrombocytopenia, coagulopathies, and immune dysregulation [7]." },
    { pmid := 41755957, year := 2026, kind := .observational, polarity := .supports, note := "This blood-stage infection causes the characteristic symptoms of malaria: fever, chills, headache, and body aches." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_myalgia : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_myalgia"
  text := "erythrocytic schizont rupture and malaria paroxysm raises myalgia"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_myalgia)
  evidence := [
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Cytokines and membrane-derived products released during erythrocyte lysis contribute to systemic manifestations such as headache, myalgia, arthralgia, diarrhea, neurological disturbances, thrombocytopenia, coagulopathies, and immune dysregulation [7]." }
  ]

-- st_bloodBrainBarrierDysfunctionInCerebralMalaria_reducedConsciousness: no sound quote, no statement.

def st_anemia_respiratoryDistress : Statement where
  id := "st_anemia_respiratoryDistress"
  text := "anemia raises respiratory distress"
  claim := .effect p_anemia .pos (.phenotype p_respiratoryDistress)
  evidence := [
    { pmid := 41361853, year := 2025, kind := .observational, polarity := .supports, note := "Other causes of respiratory distress may include congenital heart disease, congenital malformation, anemia, etc." },
    { pmid := 41647324, year := 2026, kind := .observational, polarity := .supports, note := "The G6PD deficiency further caused the methaemoglobinaemia resulting in his respiratory distress, although the sepsis in itself, renal failure and anaemia were contributing factors." }
  ]

def st_infectedErythrocyteSequestrationAndCytoadherence_acuteKidneyInjury : Statement where
  id := "st_infectedErythrocyteSequestrationAndCytoadherence_acuteKidneyInjury"
  text := "infected erythrocyte sequestration and cytoadherence raises acute kidney injury"
  claim := .effect s_infectedErythrocyteSequestrationAndCytoadherence .pos (.phenotype p_acuteKidneyInjury)
  evidence := [
    { pmid := 30976403, year := 2019, kind := .observational, polarity := .supports, note := "Acute kidney injury (AKI) and acute renal failure due to immune complex deposition or sequestration of red blood cells in renal vasculature are commonly reported in P. falciparum [1]." },
    { pmid := 33411818, year := 2021, kind := .review, polarity := .supports, note := "AKI pathogenesis in malaria is not completely understood; renal microcirculation blockade due to sequestration of iRBCs, and immune-mediated glomerular injury are possible mechanisms." },
    { pmid := 33968051, year := 2021, kind := .review, polarity := .supports, note := "Although the exact pathophysiology of AKI in severe malaria remains unknown, we propose that the sequestration of parasitized red blood cells, rosetting and accumulation of parasite products in the kidney, resulting in endothelial activation and microvascular obstruction, promote the already damaging effects of an exuberant inflammatory response and heme-mediated oxidative damage." },
    { pmid := 34477014, year := 2021, kind := .observational, polarity := .supports, note := "The mortality rate of malaria-associated AKI reached up to 51%, and worst prognosis was associated with delayed referral, severe jaundice, oliguria, and multi-organ involvement.12 The pathogenesis of AKI is believed to be caused by infected red blood cell (RBC) sequestration in the renal vasculature leading to hypoperfusion and tissue hypoxia, combined with immune complex deposition in renal tubules." },
    { pmid := 36004329, year := 2022, kind := .mechanistic, polarity := .refutes, note := "These data suggest that parasite sequestration and subsequent high parasite load are not required for the development of experimental AKI." },
    { pmid := 36977148, year := 2023, kind := .observational, polarity := .supports, note := "Hemodynamic derangement from parasitized red blood cells and platelets resulting in microvascular blockage (sequestration) is also a major mechanism in malarial AKI [38]." },
    { pmid := 37842390, year := 2023, kind := .observational, polarity := .supports, note := "AKI in severe malaria is attributed to a decrease in tissue perfusion related to hypovolemia, vascular dysfunction, and parasite sequestration in the microvasculature [21]." },
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Acute kidney injury (AKI), a frequent complication in severe falciparum malaria, affects up to 40% of adults in endemic areas and results from microvascular obstruction by parasitized erythrocytes, immune-mediated glomerular damage, and reduced effective intravascular volume [14,15]." },
    { pmid := 42582444, year := 2026, kind := .observational, polarity := .supports, note := "However, there are also other pathogenic mechanisms described in malaria‐associated AKI, such as microvascular sequestration of parasitized erythrocytes causing renal ischemia, intravascular hemolysis with release of nephrotoxic cell‐free hemoglobin and a dysregulated systemic inflammatory response [7]." },
    { pmid := 43188187, year := 2026, kind := .observational, polarity := .supports, note := "Malaria-associated acute kidney injury (MAKI) is a well-documented complication, primarily attributed to severe haemolysis, intravascular volume depletion, and microvascular sequestration [23]." }
  ]

def st_epcrAssociatedEndothelialPathology_acuteKidneyInjury : Statement where
  id := "st_epcrAssociatedEndothelialPathology_acuteKidneyInjury"
  text := "epcr-associated endothelial pathology raises acute kidney injury"
  claim := .effect s_epcrAssociatedEndothelialPathology .pos (.phenotype p_acuteKidneyInjury)
  evidence := [
    { pmid := 41626574, year := 2026, kind := .observational, polarity := .supports, note := "The pathogenesis of MAKI remains obscure. However, one of the proposed mechanisms involves blockage of renal microcirculation due to sequestration of Plasmodium falciparum–infected erythrocytes. This is mediated by Plasmodium falciparum–derived erythrocyte membrane protein 1 (pfEMP1), which binds to receptors such as CD‐36 and the endothelial protein C receptor (EPCR), as well as to uninfected erythrocytes in the renal vasculature and other organs [14]." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_nauseaAndVomiting : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_nauseaAndVomiting"
  text := "erythrocytic schizont rupture and malaria paroxysm raises nausea and vomiting"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_nauseaAndVomiting)
  evidence := [
    { pmid := 37728713, year := 2023, kind := .review, polarity := .supports, note := "It is the blood stage that is responsible for the signs and symptoms of malaria, which can include fever, chills, muscle aches, headache, altered consciousness, nausea, vomiting, diarrhea, fatigue, and respiratory distress." }
  ]

def st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_hyperbilirubinemia : Statement where
  id := "st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_hyperbilirubinemia"
  text := "bystander destruction of uninfected erythrocytes in severe malarial anemia raises hyperbilirubinemia"
  claim := .effect s_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia .pos (.phenotype p_hyperbilirubinemia)
  evidence := [
    { pmid := 39974222, year := 2025, kind := .observational, polarity := .supports, note := "Hyperbilirubinemia, mainly unconjugated, is a common feature of PF malaria and is attributed to the hemolysis of parasitized and non-parasitized erythrocytes and liver cell damage." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_elevatedCirculatingCReactiveProteinConcentration : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_elevatedCirculatingCReactiveProteinConcentration"
  text := "erythrocytic schizont rupture and malaria paroxysm raises elevated circulating c-reactive protein concentration"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_elevatedCirculatingCReactiveProteinConcentration)
  evidence := [
    { pmid := 41799261, year := 2026, kind := .observational, polarity := .supports, note := "A study from Ghana found elevated CRP levels specifically in otherwise asymptomatic adults with high parasitemia, suggesting that activation of immune processes responsible for triggering CRP production depends on parasite density [19, 31]." },
    { pmid := 41799261, year := 2026, kind := .observational, polarity := .refutes, note := "This suggests that, within the limitations of our study, low-grade parasitemia does not alter baseline CRP levels in otherwise asymptomatic adults." }
  ]

def st_bloodBrainBarrierDysfunctionInCerebralMalaria_cognitiveImpairment : Statement where
  id := "st_bloodBrainBarrierDysfunctionInCerebralMalaria_cognitiveImpairment"
  text := "blood-brain barrier dysfunction in cerebral malaria raises cognitive impairment"
  claim := .effect s_bloodBrainBarrierDysfunctionInCerebralMalaria .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 35800259, year := 2022, kind := .observational, polarity := .supports, note := "The study associations suggest a potential pathway for neuronal injury: activation of the IL-33/ST2 pathway by increased parasite biomass in children with CM; leading to release of sST2, release of pro-inflammatory cytokines, endothelial activation, and blood-brain barrier dysfunction; which in turn contribute to acute neuronal injury and long-term cognitive impairment." },
    { pmid := 36300890, year := 2022, kind := .review, polarity := .supports, note := "In CM, both parasite and the host immune response promote the release of proinflammatory molecules that can damage brain endothelial cells and impair the integrity of tight junction, leading to BBB leakiness and dysfunction. This would allow peripheral immune cells and circulating cytokines to enter the CNS causing neuroinflammation and resulting in cognitive deficits." },
    { pmid := 38671843, year := 2024, kind := .review, polarity := .supports, note := "Any structural or functional abnormalities in the BBB can result in brain injury and cognitive dysfunction." }
  ]

def st_infectedErythrocyteSequestrationAndCytoadherence_reducedConsciousness : Statement where
  id := "st_infectedErythrocyteSequestrationAndCytoadherence_reducedConsciousness"
  text := "infected erythrocyte sequestration and cytoadherence raises reduced consciousness"
  claim := .effect s_infectedErythrocyteSequestrationAndCytoadherence .pos (.phenotype p_reducedConsciousness)
  evidence := [
    { pmid := 23906771, year := 2013, kind := .review, polarity := .supports, note := "The cause of impaired consciousness is still unclear but it is likely to result from the in homogenous obstruction of the cerebral microcirculation by sequestered parasitized erythrocytes causing dysoxia and results in lactate production by the brain.53 Apart from NO mediated loss of consciousness various host and parasite derived factors may be involved in pathogenesis of coma." }
  ]

-- st_infectedErythrocyteSequestrationAndCytoadherence_abnormalityOfBloodAndBloodFormingTissues: no sound quote, no statement.

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_abnormalityOfBloodAndBloodFormingTissues : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_abnormalityOfBloodAndBloodFormingTissues"
  text := "erythrocytic schizont rupture and malaria paroxysm raises abnormality of blood and blood-forming tissues"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_abnormalityOfBloodAndBloodFormingTissues)
  evidence := [
    { pmid := 21144084, year := 2010, kind := .observational, polarity := .supports, note := "This study confirms that haematological abnormalities considered hallmark of malaria infection are common and more pronounced in P. falciparum malaria infection, probably due to the higher levels of parasitaemia found in these patients." },
    { pmid := 42220499, year := 2026, kind := .observational, polarity := .supports, note := "Malaria pathogenesis involves both parasite burden and host inflammatory and oxidative stress responses that contribute to haematological alterations." }
  ]

def st_bloodBrainBarrierDysfunctionInCerebralMalaria_morphologicalCentralNervousSystemAbnormality : Statement where
  id := "st_bloodBrainBarrierDysfunctionInCerebralMalaria_morphologicalCentralNervousSystemAbnormality"
  text := "blood-brain barrier dysfunction in cerebral malaria raises morphological central nervous system abnormality"
  claim := .effect s_bloodBrainBarrierDysfunctionInCerebralMalaria .pos (.phenotype p_morphologicalCentralNervousSystemAbnormality)
  evidence := [
    { pmid := 37200952, year := 2023, kind := .observational, polarity := .supports, note := "Increased BBB dysfunction associated with increased systemic endothelial activation is a likely mechanism by which uremic solutes and other host and parasite proteins cross the BBB leading to oxidative stress, inflammation, and brain injury." },
    { pmid := 37593329, year := 2023, kind := .observational, polarity := .supports, note := "The mechanisms of cerebral malaria include sequestration of parasitized red blood cells in brain capillaries, production of cytokines, immune cell/platelet accumulation, and release of microparticles, resulting in disruption of the blood-brain barrier, which caused brain injuries." },
    { pmid := 43066088, year := 2026, kind := .review, polarity := .supports, note := "CM can cause brain injury due to central nervous system (CNS) microvascular sequestration of parasitized erythrocytes, endothelial cell activation, neuroinflammation, blood-brain barrier disruption, and intracerebral microhemorrhage.1,2,3,4 These processes can culminate in brain hypoxia and cellular injury, contributing to 17% mortality and long-term disability in 11–32% of survivors.5,6,7 There are knowledge gaps in the mechanisms of coma and neuropathogenesis of CM.8,9 To investigate these questions, we analyzed brain tissue from the experimental cerebral malaria (ECM) model, which recapitulates key pathological features observed in human CM, including CNS microvascular obstruction, microhemorrhages, and both cytotoxic and vasogenic edema.10,11,12 ECM animals also exhibit a progressive decline in neurologic function that correlates with brain pipecolic acid levels, a neuromodulator derived from the lysine degradation pathway.13,14,15" }
  ]

def st_infectedErythrocyteSequestrationAndCytoadherence_morphologicalCentralNervousSystemAbnormality : Statement where
  id := "st_infectedErythrocyteSequestrationAndCytoadherence_morphologicalCentralNervousSystemAbnormality"
  text := "infected erythrocyte sequestration and cytoadherence raises morphological central nervous system abnormality"
  claim := .effect s_infectedErythrocyteSequestrationAndCytoadherence .pos (.phenotype p_morphologicalCentralNervousSystemAbnormality)
  evidence := [
    { pmid := 40457525, year := 2025, kind := .mechanistic, polarity := .supports, note := "Current studies suggest that the primary pathogenesis of CM is the sequestration of parasite‐infected red blood cells (pRBCs) and immune cells on brain endothelial cells, which synergistically leads to the disruption of the blood–brain barrier (BBB) and potentially neuropathology [4]." },
    { pmid := 43065649, year := 2026, kind := .mechanistic, polarity := .supports, note := "This sequestration initiates a cascade of events, including localized inflammation, endothelial activation, and metabolic and immunological disturbances, ultimately leading to the observed neuropathology [47, 48]." },
    { pmid := 43066088, year := 2026, kind := .observational, polarity := .supports, note := "CM can cause brain injury due to central nervous system (CNS) microvascular sequestration of parasitized erythrocytes, endothelial cell activation, neuroinflammation, blood-brain barrier disruption, and intracerebral microhemorrhage.1,2,3,4 These processes can culminate in brain hypoxia and cellular injury, contributing to 17% mortality and long-term disability in 11–32% of survivors.5,6,7 There are knowledge gaps in the mechanisms of coma and neuropathogenesis of CM.8,9 To investigate these questions, we analyzed brain tissue from the experimental cerebral malaria (ECM) model, which recapitulates key pathological features observed in human CM, including CNS microvascular obstruction, microhemorrhages, and both cytotoxic and vasogenic edema.10,11,12 ECM animals also exhibit a progressive decline in neurologic function that correlates with brain pipecolic acid levels, a neuromodulator derived from the lysine degradation pathway.13,14,15" }
  ]

-- st_bloodBrainBarrierDysfunctionInCerebralMalaria_gaitImbalance: no sound quote, no statement.

end BioLean.Diseases.Malaria
