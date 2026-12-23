import BioLean
import BioLean.Lib.Diseases.ChronicGranulomatousDisease

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/chronic_granulomatous_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.ChronicGranulomatousDisease

def st_nadphOxidaseNOX2ComplexAssemblyFailure_failedRespiratoryBurstAndROSDeficiency : Statement where
  id := "st_nadphOxidaseNOX2ComplexAssemblyFailure_failedRespiratoryBurstAndROSDeficiency"
  text := "nadph oxidase (nox2) complex assembly failure raises failed respiratory burst and ros deficiency"
  claim := .effect s_nadphOxidaseNOX2ComplexAssemblyFailure .pos (.phenotype s_failedRespiratoryBurstAndROSDeficiency)
  evidence := [
    { pmid := 42758005, year := 2026, kind := .review, polarity := .supports, note := "An expanding spectrum of inborn errors of immunity (IEIs) has been identified that affect molecules that trigger (IFN-γ, TNF, and their signaling pathways) or control NADPH oxidase assembly and activation (EROS, p40phox, PKCδ, RAC2, and DOCK2), thereby impairing ROS production." },
    { pmid := 43089081, year := 2026, kind := .review, polarity := .supports, note := "Genetic deletion of Nox2 (gp91phox) prevents, essentially, the entire vascular phenotype, including endothelial dysfunction, hypertension, hyperglycaemia, aortic ROS formation, plasma malondialdehyde and 3-nitrotyrosine, interleukin-6, leukocyte oxidative burst, and the dysregulation of the NO/cGMP, endothelin-1 and heme oxygenase-1 axes." },
    { pmid := 43094592, year := 2026, kind := .observational, polarity := .supports, note := "Chronic granulomatous disease (CGD) is an inborn error of immunity caused by impaired phagocyte NADPH oxidase activity, resulting in defective reactive oxygen species production and susceptibility to recurrent bacterial and fungal infections and inflammatory complications (1)." }
  ]

def st_failedRespiratoryBurstAndROSDeficiency_impairedMicrobialKillingAndRecurrentInfection : Statement where
  id := "st_failedRespiratoryBurstAndROSDeficiency_impairedMicrobialKillingAndRecurrentInfection"
  text := "failed respiratory burst and ros deficiency raises impaired microbial killing and recurrent infection"
  claim := .effect s_failedRespiratoryBurstAndROSDeficiency .pos (.phenotype s_impairedMicrobialKillingAndRecurrentInfection)
  evidence := [
    { pmid := 41596113, year := 2025, kind := .review, polarity := .supports, note := "Indeed, NOX2 is indispensable for host defense: loss-of-function in any component of the NOX2 system (due to genetic defects) causes chronic granulomatous disease (CGD), characterized by recurrent, severe infections due to an impaired oxidative burst [19]." },
    { pmid := 41664758, year := 2026, kind := .review, polarity := .supports, note := "In CGD patients, impaired ROS production leads to two major consequences: first, the formation of characteristic systemic granulomas; second, a significantly increased susceptibility to bacterial and fungal infections, which can trigger uncontrolled inflammation and autoimmune responses [5]." },
    { pmid := 43107483, year := 2026, kind := .review, polarity := .supports, note := "CGD patients lack the ability to generate a robust respiratory burst in phagocytes, rendering them highly susceptible to recurrent infections with catalase‐positive bacteria and fungi, with S. aureus being a predominant pathogen [6]." }
  ]

def st_failedRespiratoryBurstAndROSDeficiency_dysregulatedInflammationAndGranulomaFormation : Statement where
  id := "st_failedRespiratoryBurstAndROSDeficiency_dysregulatedInflammationAndGranulomaFormation"
  text := "failed respiratory burst and ros deficiency raises dysregulated inflammation and granuloma formation"
  claim := .effect s_failedRespiratoryBurstAndROSDeficiency .pos (.phenotype s_dysregulatedInflammationAndGranulomaFormation)
  evidence := [
    { pmid := 42534626, year := 2026, kind := .review, polarity := .supports, note := "Deficiency of functional NOX2 not only causes CGD but also predisposes affected individuals to systemic hyperinflammation and autoimmunity. Mechanistically, NOX2 deficiency promotes excessive IL-1β production through both inflammasome-dependent and inflammasome-independent pathways, linking impaired ROS production to tissue inflammation and facilitating the transition to autoimmunity (40, 41)." }
  ]

def st_failedRespiratoryBurstAndROSDeficiency_lossOfOxidaseDependentMitochondrialROSSignaling : Statement where
  id := "st_failedRespiratoryBurstAndROSDeficiency_lossOfOxidaseDependentMitochondrialROSSignaling"
  text := "failed respiratory burst and ros deficiency raises loss of oxidase-dependent mitochondrial ros signaling"
  claim := .effect s_failedRespiratoryBurstAndROSDeficiency .pos (.phenotype s_lossOfOxidaseDependentMitochondrialROSSignaling)
  evidence := [
    { pmid := 25498313, year := 2015, kind := .mechanistic, polarity := .supports, note := "Conclusions Together, the data support the hypothesis that signaling from the NADPH oxidase under normal circumstances governs phagocyte mtROS production and that such signaling is lacking in the absence of a functioning phagocyte oxidase." }
  ]

def st_failedRespiratoryBurstAndROSDeficiency_defectivePhagosomalAutophagy : Statement where
  id := "st_failedRespiratoryBurstAndROSDeficiency_defectivePhagosomalAutophagy"
  text := "failed respiratory burst and ros deficiency lowers macroautophagy"
  claim := .effect s_failedRespiratoryBurstAndROSDeficiency .neg (.process s_defectivePhagosomalAutophagy)
  evidence := [
    { pmid := 27702670, year := 2017, kind := .observational, polarity := .supports, note := "Previous studies have shown that phagocytes from patients with CGD display a defect in autophagy and a reactive oxygen species-independent activation of the inflammasome." },
    { pmid := 40987772, year := 2025, kind := .mechanistic, polarity := .supports, note := "We have recently shown that once ROS production is blocked, the LAP response to various bacterial pathogens is greatly reduced [24,25]." },
    { pmid := 42534626, year := 2026, kind := .review, polarity := .supports, note := "Loss of NOX2-derived ROS disrupts proteolytic conditions, impairing pathogen clearance, autophagy, and antigen processing, thereby skewing epitope presentation toward autoreactivity and promoting autoimmune inflammation (27, 46–51)." }
  ]

-- st_lossOfOxidaseDependentMitochondrialROSSignaling_impairedEfferocytosisOfApoptoticCells: no sound quote, no statement.

def st_lossOfOxidaseDependentMitochondrialROSSignaling_impairedMicrobialKillingAndRecurrentInfection : Statement where
  id := "st_lossOfOxidaseDependentMitochondrialROSSignaling_impairedMicrobialKillingAndRecurrentInfection"
  text := "loss of oxidase-dependent mitochondrial ros signaling raises impaired microbial killing and recurrent infection"
  claim := .effect s_lossOfOxidaseDependentMitochondrialROSSignaling .pos (.phenotype s_impairedMicrobialKillingAndRecurrentInfection)
  evidence := [
    { pmid := 42929808, year := 2026, kind := .review, polarity := .supports, note := "In human neutrophils exposed to Staphylococcus aureus, inhibition of mitochondrial complex III reduces mtROS production, NET formation, and bacterial killing, while selective scavenging of mtROS similarly impairs bactericidal activity, demonstrating that mitochondrial ROS can make a functional contribution to microbial clearance [120]." }
  ]

def st_impairedEfferocytosisOfApoptoticCells_dysregulatedInflammationAndGranulomaFormation : Statement where
  id := "st_impairedEfferocytosisOfApoptoticCells_dysregulatedInflammationAndGranulomaFormation"
  text := "apoptotic cell clearance lowers dysregulated inflammation and granuloma formation"
  claim := .effect s_impairedEfferocytosisOfApoptoticCells .neg (.phenotype s_dysregulatedInflammationAndGranulomaFormation)
  evidence := [
    { pmid := 42534626, year := 2026, kind := .review, polarity := .supports, note := "Defects in phagocytic clearance through endocytic pathways, NOX2 deficiency has been shown to impair macropinocytosis of antigens and lipids, as well as efferocytosis of cellular debris, leading to chronic tissue inflammation and prolonged autoantigen exposure thereby promoting autoimmune responses." },
    { pmid := 42758005, year := 2026, kind := .review, polarity := .supports, note := "Defective NADPH oxidase activity may also impair neutrophil apoptosis and efferocytosis, contributing to the excessive inflammation and tissue injury observed in CGD (68)." },
    { pmid := 43075023, year := 2026, kind := .review, polarity := .supports, note := "When efferocytosis is impaired, apoptotic cells undergo secondary necrosis, releasing damage-associated signals that sustain inflammation." }
  ]

def st_defectivePhagosomalAutophagy_rosIndependentInflammasomeActivationAndIL1BetaRelease : Statement where
  id := "st_defectivePhagosomalAutophagy_rosIndependentInflammasomeActivationAndIL1BetaRelease"
  text := "macroautophagy lowers ros-independent inflammasome activation and il-1 beta release"
  claim := .effect s_defectivePhagosomalAutophagy .neg (.process s_rosIndependentInflammasomeActivationAndIL1BetaRelease)
  evidence := [
    { pmid := 24550444, year := 2014, kind := .observational, polarity := .supports, note := "Here, we demonstrate that macrophages from CGD mice and blood monocytes from CGD patients display minimal recruitment of microtubule-associated protein 1 light chain 3 (LC3) to phagosomes. This defect in autophagy results in increased IL-1β release." }
  ]

def st_rosIndependentInflammasomeActivationAndIL1BetaRelease_dysregulatedInflammationAndGranulomaFormation : Statement where
  id := "st_rosIndependentInflammasomeActivationAndIL1BetaRelease_dysregulatedInflammationAndGranulomaFormation"
  text := "ros-independent inflammasome activation and il-1 beta release raises dysregulated inflammation and granuloma formation"
  claim := .effect s_rosIndependentInflammasomeActivationAndIL1BetaRelease .pos (.phenotype s_dysregulatedInflammationAndGranulomaFormation)
  evidence := [
    { pmid := 42534626, year := 2026, kind := .review, polarity := .supports, note := "Overexpression of IL-1β following NLRP3 inflammasome-dependent or -independent activation aggravates Th17 hyperinflammation in CGD patients, who are prone to develop comorbidities including pulmonary fibrosis, arthritis, lupus-like nephritis and increased risk of cardiovascular diseases." }
  ]

def st_rosIndependentInflammasomeActivationAndIL1BetaRelease_colitis : Statement where
  id := "st_rosIndependentInflammasomeActivationAndIL1BetaRelease_colitis"
  text := "ros-independent inflammasome activation and il-1 beta release raises colitis"
  claim := .effect s_rosIndependentInflammasomeActivationAndIL1BetaRelease .pos (.phenotype p_colitis)
  evidence := [
    { pmid := 24550444, year := 2014, kind := .mechanistic, polarity := .supports, note := "Blocking IL-1 with the receptor antagonist (anakinra) decreases neutrophil recruitment and T helper 17 responses and protects CGD mice from colitis and also from invasive aspergillosis." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentBacterialInfections : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentBacterialInfections"
  text := "impaired microbial killing and recurrent infection raises recurrent bacterial infections"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentBacterialInfections)
  evidence := [
    { pmid := 43150534, year := 2026, kind := .observational, polarity := .supports, note := "Patients with CGD frequently battle recurrent infections due to their compromised phagocytic abilities. The defective NADPH oxidase not only curtails their capacity to produce the reactive oxygen species needed for pathogen destruction but also leaves them vulnerable to bacterial and fungal attacks, underscoring the vital role these cells play in the body’s first line of defense." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentFungalInfections : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentFungalInfections"
  text := "impaired microbial killing and recurrent infection raises recurrent fungal infections"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentFungalInfections)
  evidence := [
    { pmid := 43094592, year := 2026, kind := .observational, polarity := .supports, note := "Chronic granulomatous disease (CGD) is an inborn error of immunity caused by impaired phagocyte NADPH oxidase activity, resulting in defective reactive oxygen species production and susceptibility to recurrent bacterial and fungal infections and inflammatory complications (1)." },
    { pmid := 43150534, year := 2026, kind := .observational, polarity := .supports, note := "Patients with CGD frequently battle recurrent infections due to their compromised phagocytic abilities. The defective NADPH oxidase not only curtails their capacity to produce the reactive oxygen species needed for pathogen destruction but also leaves them vulnerable to bacterial and fungal attacks, underscoring the vital role these cells play in the body’s first line of defense." }
  ]

-- st_impairedMicrobialKillingAndRecurrentInfection_pneumonia: no sound quote, no statement.

def st_impairedMicrobialKillingAndRecurrentInfection_lymphadenitis : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_lymphadenitis"
  text := "impaired microbial killing and recurrent infection raises lymphadenitis"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_lymphadenitis)
  evidence := [
    { pmid := 28573071, year := 2017, kind := .observational, polarity := .supports, note := "As a result of the failure to activate the respiratory burst, patients with CGD present with severe recurrent intracellular bacterial and fungal infections such as pneumonia, lymphadenitis, cutaneous and hepatic abscesses, osteomyelitis and septicemia[3]." },
    { pmid := 37764077, year := 2023, kind := .review, polarity := .supports, note := "Individuals with autosomal recessive forms of CGD have a lower probability of suppurative lymphadenitis than those with the X-linked form, suggesting that residual oxidase, which is more frequent in patients with the autosomal recessive disease, might enhance protection against this complication [38]." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentSkinAbscesses : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentSkinAbscesses"
  text := "impaired microbial killing and recurrent infection raises recurrent abscess formation"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentSkinAbscesses)
  evidence := [
    { pmid := 28573071, year := 2017, kind := .observational, polarity := .supports, note := "As a result of the failure to activate the respiratory burst, patients with CGD present with severe recurrent intracellular bacterial and fungal infections such as pneumonia, lymphadenitis, cutaneous and hepatic abscesses, osteomyelitis and septicemia[3]." },
    { pmid := 38817488, year := 2024, kind := .observational, polarity := .supports, note := "Due to impaired neutrophil function, classic infectious presentation involves abscess formation of the skin, liver, and spleen, with the predisposition to develop osteomyelitis, cellulitis, pneumonia, and stomatitis." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_liverAbscess : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_liverAbscess"
  text := "impaired microbial killing and recurrent infection raises liver abscess"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_liverAbscess)
  evidence := [
    { pmid := 28573071, year := 2017, kind := .observational, polarity := .supports, note := "As a result of the failure to activate the respiratory burst, patients with CGD present with severe recurrent intracellular bacterial and fungal infections such as pneumonia, lymphadenitis, cutaneous and hepatic abscesses, osteomyelitis and septicemia[3]." },
    { pmid := 38817488, year := 2024, kind := .observational, polarity := .supports, note := "Due to impaired neutrophil function, classic infectious presentation involves abscess formation of the skin, liver, and spleen, with the predisposition to develop osteomyelitis, cellulitis, pneumonia, and stomatitis." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_osteomyelitis : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_osteomyelitis"
  text := "impaired microbial killing and recurrent infection raises osteomyelitis"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_osteomyelitis)
  evidence := [
    { pmid := 28573071, year := 2017, kind := .observational, polarity := .supports, note := "As a result of the failure to activate the respiratory burst, patients with CGD present with severe recurrent intracellular bacterial and fungal infections such as pneumonia, lymphadenitis, cutaneous and hepatic abscesses, osteomyelitis and septicemia[3]." },
    { pmid := 30255005, year := 2018, kind := .observational, polarity := .supports, note := "CGD is a rare, primary genetic immunodeficiency resulting from a defect in phagocytic cells that leads to increased susceptibility to bacterial and fungal infections, such as abscess, pneumonia, skin ulcers, sepsis, and osteomyelitis (1–3, 7)." },
    { pmid := 38817488, year := 2024, kind := .observational, polarity := .supports, note := "Due to impaired neutrophil function, classic infectious presentation involves abscess formation of the skin, liver, and spleen, with the predisposition to develop osteomyelitis, cellulitis, pneumonia, and stomatitis." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_sepsis : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_sepsis"
  text := "impaired microbial killing and recurrent infection raises sepsis"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_sepsis)
  evidence := [
    { pmid := 28573071, year := 2017, kind := .observational, polarity := .supports, note := "As a result of the failure to activate the respiratory burst, patients with CGD present with severe recurrent intracellular bacterial and fungal infections such as pneumonia, lymphadenitis, cutaneous and hepatic abscesses, osteomyelitis and septicemia[3]." },
    { pmid := 30255005, year := 2018, kind := .observational, polarity := .supports, note := "CGD is a rare, primary genetic immunodeficiency resulting from a defect in phagocytic cells that leads to increased susceptibility to bacterial and fungal infections, such as abscess, pneumonia, skin ulcers, sepsis, and osteomyelitis (1–3, 7)." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_brainAbscess : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_brainAbscess"
  text := "impaired microbial killing and recurrent infection raises brain abscess"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_brainAbscess)
  evidence := [
    { pmid := 42232443, year := 2026, kind := .observational, polarity := .supports, note := "As diabetes mellitus is known to impair immune function, particularly cellular immunity and neutrophil activity, which predisposes affected individuals to pyogenic infections, including brain abscess." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_septicArthritis : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_septicArthritis"
  text := "impaired microbial killing and recurrent infection raises septic arthritis"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_septicArthritis)
  evidence := [
    { pmid := 38410388, year := 2024, kind := .review, polarity := .supports, note := "Interestingly, mice treated with NOS inhibitors displayed increased susceptibility to septic arthritis and this is possibly due to impairment of the intracellular bacteria killing capacity of macrophages (Sakiniene et al., 1997)." },
    { pmid := 40067374, year := 2025, kind := .mechanistic, polarity := .supports, note := "Neutrophil depletion (24) or a deficiency in complement factor 3 (25) has been observed to increase the occurrence of septic arthritis in mice. This finding is attributed to reduced bacterial clearance in the bloodstream, giving the bacteria a greater opportunity to reach the joint cavity and induce the disease (26)." }
  ]

-- st_impairedMicrobialKillingAndRecurrentInfection_perianalAbscess: no sound quote, no statement.

def st_dysregulatedInflammationAndGranulomaFormation_granulomatousInflammation : Statement where
  id := "st_dysregulatedInflammationAndGranulomaFormation_granulomatousInflammation"
  text := "dysregulated inflammation and granuloma formation raises granulomatosis"
  claim := .effect s_dysregulatedInflammationAndGranulomaFormation .pos (.phenotype p_granulomatousInflammation)
  evidence := [
    { pmid := 23618831, year := 2013, kind := .review, polarity := .supports, note := "Therefore, it might seem paradoxical that CGD was named for the tendency to form excessive granulomas; however, this might reflect an impaired oxidative inactivation of chemotactic factors, such as C5a, formylated peptides and LTB4 (REFS 69,70). This indicates that ROS might help not only to initiate but also to terminate inflammation." },
    { pmid := 43107483, year := 2026, kind := .review, polarity := .supports, note := "The combination of persistent bacterial stimulation and altered miRNA regulation of inflammatory responses could create a feed‐forward loop of granulomatous inflammation." }
  ]

def st_dysregulatedInflammationAndGranulomaFormation_gastricOutletObstruction : Statement where
  id := "st_dysregulatedInflammationAndGranulomaFormation_gastricOutletObstruction"
  text := "dysregulated inflammation and granuloma formation raises pyloric stenosis"
  claim := .effect s_dysregulatedInflammationAndGranulomaFormation .pos (.phenotype p_gastricOutletObstruction)
  evidence := [
    { pmid := 19381301, year := 2009, kind := .observational, polarity := .supports, note := "Granulomatous disease was frequently found in the gastrointestinal tract, ranging from esophageal and pyloric obstruction caused by granulomas to granulomatous disease of the colon mimicking the clinical presentation of Crohńs colitis." }
  ]

def st_dysregulatedInflammationAndGranulomaFormation_colitis : Statement where
  id := "st_dysregulatedInflammationAndGranulomaFormation_colitis"
  text := "dysregulated inflammation and granuloma formation raises colitis"
  claim := .effect s_dysregulatedInflammationAndGranulomaFormation .pos (.phenotype p_colitis)
  evidence := [
    { pmid := 21384251, year := 2011, kind := .observational, polarity := .supports, note := "Persistent inflammatory reaction to infection may lead to colitis with subsequent growth failure, gastric outlet obstruction, lung disease and granuloma formation [2, 3]." },
    { pmid := 22083605, year := 2012, kind := .review, polarity := .supports, note := "The granulomatous lesions can manifest themselves as obstruction in the gut, urinary tract, or pulmonary tree, but also result in a bleeding colitis with a clear failure to thrive." },
    { pmid := 24873968, year := 2014, kind := .mechanistic, polarity := .supports, note := "Overall, our data present evidence that a normal production of ROS by a functional NOX2 is essential for the prevention of chronic inflammation leading to severe chronic colitis." },
    { pmid := 24989247, year := 2014, kind := .observational, polarity := .supports, note := "Clinically, dysregulated inflammation by excessive cytokine production due to loss of reactive oxygen species production is suggested as a cause of noninfectious inflammatory problems such as CGD colitis [1,2]." },
    { pmid := 25296353, year := 2014, kind := .review, polarity := .supports, note := "Symptomatic disease can include colitis or enteritis, usually caused by microscopic granulomas, or mechanical obstruction of either the digestive or urinary tract, especially by macroscopic granulomas (29)." }
  ]

end BioLean.Diseases.ChronicGranulomatousDisease
