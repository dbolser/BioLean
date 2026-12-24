import BioLean
import BioLean.Lib.Diseases.ChronicGranulomatousDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/chronic_granulomatous_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.ChronicGranulomatousDisease

-- st_dysregulatedInflammationAndGranulomaFormation_splenomegaly: no sound quote, no statement.

-- st_rosIndependentInflammasomeActivationAndIL1BetaRelease_inflammationOfTheLargeIntestine: no sound quote, no statement.

-- st_dysregulatedInflammationAndGranulomaFormation_inflammationOfTheLargeIntestine: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_recurrentRespiratoryInfections: no sound quote, no statement.

-- st_dysregulatedInflammationAndGranulomaFormation_hepatomegaly: no sound quote, no statement.

def st_impairedMicrobialKillingAndRecurrentInfection_lymphadenopathy : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_lymphadenopathy"
  text := "impaired microbial killing and recurrent infection raises lymphadenopathy"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_lymphadenopathy)
  evidence := [
    { pmid := 41939915, year := 2026, kind := .observational, polarity := .supports, note := "Disseminated BCG disease arises from impaired NADPH oxidase activity, which compromises the ability of phagocytes to eliminate BCG bacteria, leading to systemic spread characterized by recurrent fever, lymphadenopathy, pulmonary consolidation, and subsequent granulomatous inflammation (13)." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentAspergillusInfection : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentAspergillusInfection"
  text := "impaired microbial killing and recurrent infection raises recurrent aspergillus infection"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentAspergillusInfection)
  evidence := [
    { pmid := 30984725, year := 2019, kind := .observational, polarity := .supports, note := "Due to the defective oxidative burst, patients with CGD are susceptible to infections with catalase positive organisms such as Aspergillus, S. aureus, Burkholderia cepacia, Serratia, Nocardia (2)." },
    { pmid := 34264265, year := 2021, kind := .observational, polarity := .supports, note := "Nevertheless, patients with classic CGD typically suffer from invasive, life-threatening, recurrent infections with specific bacteria and fungi, such as Burkholderia cepacia, Staphylococcus spp., and Aspergillus spp., due to defective ROS production in all phagocytic cells (de Oliveira-Junior et al., 2015; Marciano et al., 2015; Winkelstein et al., 2000)." },
    { pmid := 36875143, year := 2023, kind := .observational, polarity := .supports, note := "Malfunctional NADPH oxidase predisposes patients to infections with catalase positive bacteria such as Staphylococcus aureus, Burkholderia cepatia, Serratia marcescens, and fungi such as Aspergillus spp. and other molds (3)." },
    { pmid := 37823656, year := 2023, kind := .review, polarity := .supports, note := "The IPA predisposition of individuals with CGD (and the susceptibility of CGD mice to Aspergillus challenge) indicate that products of host NADPH oxidase are required for A. fumigatus clearance from the lung (7, 8)." },
    { pmid := 41528247, year := 2026, kind := .observational, polarity := .supports, note := "NADPH oxidase deficiency in CGD compromises neutrophil function, rendering patients vulnerable to uncommon Aspergillus species not typically seen in other immunodeficiencies (4)." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentStaphylococcusAureusInfection : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentStaphylococcusAureusInfection"
  text := "impaired microbial killing and recurrent infection raises recurrent staphylococcus aureus infection"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentStaphylococcusAureusInfection)
  evidence := [
    { pmid := 30984725, year := 2019, kind := .observational, polarity := .supports, note := "Due to the defective oxidative burst, patients with CGD are susceptible to infections with catalase positive organisms such as Aspergillus, S. aureus, Burkholderia cepacia, Serratia, Nocardia (2)." },
    { pmid := 36756129, year := 2023, kind := .mechanistic, polarity := .supports, note := "Since S. aureus killing is dependent on NADPH oxidase activity, hosts with CGD are disproportionately susceptible to S. aureus infections (7)." },
    { pmid := 36875143, year := 2023, kind := .observational, polarity := .supports, note := "Malfunctional NADPH oxidase predisposes patients to infections with catalase positive bacteria such as Staphylococcus aureus, Burkholderia cepatia, Serratia marcescens, and fungi such as Aspergillus spp. and other molds (3)." },
    { pmid := 43107483, year := 2026, kind := .review, polarity := .supports, note := "CGD patients lack the ability to generate a robust respiratory burst in phagocytes, rendering them highly susceptible to recurrent infections with catalase‐positive bacteria and fungi, with S. aureus being a predominant pathogen [6]." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentEscherichiaColiInfection : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentEscherichiaColiInfection"
  text := "impaired microbial killing and recurrent infection raises recurrent escherichia coli infection"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentEscherichiaColiInfection)
  evidence := [
    { pmid := 22383943, year := 2012, kind := .observational, polarity := .supports, note := "In CGD, however, since the NADPH oxidase complex is defective or dysfunctional, it is not possible to kill microorganisms, although the leukocyte phagocytoses the microorganisms, and this leads to repeated infections by fungi and catalase-positive bacteria, such as Staphylococcus, Pseudomonas aeruginosa, Escherichia coli, and Klebsiella pneumoniae, and frequently causes fatal granulomatous inflammation." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentSerratiaInfection : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentSerratiaInfection"
  text := "impaired microbial killing and recurrent infection raises recurrent serratia infection"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentSerratiaInfection)
  evidence := [
    { pmid := 30984725, year := 2019, kind := .observational, polarity := .supports, note := "Due to the defective oxidative burst, patients with CGD are susceptible to infections with catalase positive organisms such as Aspergillus, S. aureus, Burkholderia cepacia, Serratia, Nocardia (2)." },
    { pmid := 36875143, year := 2023, kind := .observational, polarity := .supports, note := "Malfunctional NADPH oxidase predisposes patients to infections with catalase positive bacteria such as Staphylococcus aureus, Burkholderia cepatia, Serratia marcescens, and fungi such as Aspergillus spp. and other molds (3)." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentKlebsiellaInfection : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentKlebsiellaInfection"
  text := "impaired microbial killing and recurrent infection raises recurrent klebsiella infection"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentKlebsiellaInfection)
  evidence := [
    { pmid := 22383943, year := 2012, kind := .observational, polarity := .supports, note := "In CGD, however, since the NADPH oxidase complex is defective or dysfunctional, it is not possible to kill microorganisms, although the leukocyte phagocytoses the microorganisms, and this leads to repeated infections by fungi and catalase-positive bacteria, such as Staphylococcus, Pseudomonas aeruginosa, Escherichia coli, and Klebsiella pneumoniae, and frequently causes fatal granulomatous inflammation." }
  ]

def st_impairedMicrobialKillingAndRecurrentInfection_recurrentBurkholderiaCepaciaInfection : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_recurrentBurkholderiaCepaciaInfection"
  text := "impaired microbial killing and recurrent infection raises recurrent burkholderia cepacia infection"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_recurrentBurkholderiaCepaciaInfection)
  evidence := [
    { pmid := 30984725, year := 2019, kind := .observational, polarity := .supports, note := "Due to the defective oxidative burst, patients with CGD are susceptible to infections with catalase positive organisms such as Aspergillus, S. aureus, Burkholderia cepacia, Serratia, Nocardia (2)." },
    { pmid := 34264265, year := 2021, kind := .observational, polarity := .supports, note := "Nevertheless, patients with classic CGD typically suffer from invasive, life-threatening, recurrent infections with specific bacteria and fungi, such as Burkholderia cepacia, Staphylococcus spp., and Aspergillus spp., due to defective ROS production in all phagocytic cells (de Oliveira-Junior et al., 2015; Marciano et al., 2015; Winkelstein et al., 2000)." },
    { pmid := 36875143, year := 2023, kind := .observational, polarity := .supports, note := "Malfunctional NADPH oxidase predisposes patients to infections with catalase positive bacteria such as Staphylococcus aureus, Burkholderia cepatia, Serratia marcescens, and fungi such as Aspergillus spp. and other molds (3)." }
  ]

-- st_impairedMicrobialKillingAndRecurrentInfection_recurrentPneumonia: no sound quote, no statement.

def st_impairedMicrobialKillingAndRecurrentInfection_abscess : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_abscess"
  text := "impaired microbial killing and recurrent infection raises abscess"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_abscess)
  evidence := [
    { pmid := 30255005, year := 2018, kind := .observational, polarity := .supports, note := "CGD is a rare, primary genetic immunodeficiency resulting from a defect in phagocytic cells that leads to increased susceptibility to bacterial and fungal infections, such as abscess, pneumonia, skin ulcers, sepsis, and osteomyelitis (1–3, 7)." }
  ]

-- st_dysregulatedInflammationAndGranulomaFormation_crohnSDisease: no sound quote, no statement.

def st_impairedMicrobialKillingAndRecurrentInfection_cellulitis : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_cellulitis"
  text := "impaired microbial killing and recurrent infection raises cellulitis"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_cellulitis)
  evidence := [
    { pmid := 38817488, year := 2024, kind := .observational, polarity := .supports, note := "Due to impaired neutrophil function, classic infectious presentation involves abscess formation of the skin, liver, and spleen, with the predisposition to develop osteomyelitis, cellulitis, pneumonia, and stomatitis." }
  ]

def st_dysregulatedInflammationAndGranulomaFormation_alteredHaematopoiesis : Statement where
  id := "st_dysregulatedInflammationAndGranulomaFormation_alteredHaematopoiesis"
  text := "dysregulated inflammation and granuloma formation raises altered haematopoiesis"
  claim := .effect s_dysregulatedInflammationAndGranulomaFormation .pos (.phenotype p_alteredHaematopoiesis)
  evidence := [
    { pmid := 30943405, year := 2019, kind := .mechanistic, polarity := .supports, note := "In light of the hyper-inflammatory state of NOX2 KO mice, the enhanced myelopoiesis is thus in part a reflection of the lineage instructive effect of inflammation." },
    { pmid := 34445407, year := 2021, kind := .mechanistic, polarity := .supports, note := "Collectively, our results show that granuloma inflammatory lesions dramatically change haematopoiesis homeostasis." },
    { pmid := 36706754, year := 2023, kind := .mechanistic, polarity := .supports, note := "This emergency granulopoiesis is initiated by the key transcription factor CEBPβ.34 Signaling through G-CSF and STAT3 can induce a switch from CEBPα-dependent steady-state granulopoiesis to CEBPβ-dependent emergency granulopoiesis.35 The impact of persistent inflammation has also been reported in a mouse model of X-CGD, with greater HSC proliferation and differentiation toward myeloid lineages.20 P2 displayed an expansion of both MonoDC progenitors and B cell progenitors, which share a number of markers." }
  ]

def st_alteredHaematopoiesis_splenomegaly : Statement where
  id := "st_alteredHaematopoiesis_splenomegaly"
  text := "altered haematopoiesis raises splenomegaly"
  claim := .effect p_alteredHaematopoiesis .pos (.phenotype p_splenomegaly)
  evidence := [
    { pmid := 34445407, year := 2021, kind := .mechanistic, polarity := .supports, note := "Moreover, our results show that granuloma formation is accompanied by the alteration of haematopoiesis homeostasis, leading to splenomegaly, anaemia, myeloid hyperproliferation, the reduction of haematopoietic progenitors and the exhaustion of B-cell lineage." }
  ]

-- st_impairedMicrobialKillingAndRecurrentInfection_sinusitis: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_otitisMedia: no sound quote, no statement.

def st_impairedMicrobialKillingAndRecurrentInfection_fever : Statement where
  id := "st_impairedMicrobialKillingAndRecurrentInfection_fever"
  text := "impaired microbial killing and recurrent infection raises fever"
  claim := .effect s_impairedMicrobialKillingAndRecurrentInfection .pos (.phenotype p_fever)
  evidence := [
    { pmid := 32281309, year := 2020, kind := .observational, polarity := .supports, note := "CGD is characterized by recurrent bacterial, including mycobacterial, and fungal infections, resulting in granulomas, episodes of fever, rash, and other symptoms, such as colitis (Roos et al., 2010)." },
    { pmid := 41939915, year := 2026, kind := .observational, polarity := .supports, note := "Disseminated BCG disease arises from impaired NADPH oxidase activity, which compromises the ability of phagocytes to eliminate BCG bacteria, leading to systemic spread characterized by recurrent fever, lymphadenopathy, pulmonary consolidation, and subsequent granulomatous inflammation (13)." }
  ]

def st_colitis_diarrhea : Statement where
  id := "st_colitis_diarrhea"
  text := "colitis raises diarrhea"
  claim := .effect p_colitis .pos (.phenotype p_diarrhea)
  evidence := [
    { pmid := 24873968, year := 2014, kind := .mechanistic, polarity := .supports, note := "In wild-type mice from several strains, diarrhea and blood in stools are the consequence of crypt loss and mucosal erosions followed by inflammation in acute DSS-induced colitis, whereas repeated cycles of DSS administration intercalated by H2O result in chronic colitis, with areas of disease activity (inflammation) and inactivity, dysplasia, and epithelial hyperplasia [22], [23]." }
  ]

def st_colitis_abdominalPain : Statement where
  id := "st_colitis_abdominalPain"
  text := "colitis raises abdominal pain"
  claim := .effect p_colitis .pos (.phenotype p_abdominalPain)
  evidence := [
    { pmid := 38152406, year := 2023, kind := .observational, polarity := .supports, note := "A typical inflammatory complication of the gastrointestinal (GI) tract is CGD-associated colitis, which causes abdominal pain, abdominal distention, diarrhoea, bloody stool, and tenesmus." }
  ]

-- st_impairedMicrobialKillingAndRecurrentInfection_pleuralEffusion: no sound quote, no statement.

def st_dysregulatedInflammationAndGranulomaFormation_elevatedErythrocyteSedimentationRate : Statement where
  id := "st_dysregulatedInflammationAndGranulomaFormation_elevatedErythrocyteSedimentationRate"
  text := "dysregulated inflammation and granuloma formation raises elevated erythrocyte sedimentation rate"
  claim := .effect s_dysregulatedInflammationAndGranulomaFormation .pos (.phenotype p_elevatedErythrocyteSedimentationRate)
  evidence := [
    { pmid := 29376932, year := 2016, kind := .review, polarity := .supports, note := "Erythrocyte sedimentation rate (ESR) is frequently elevated in CGD patients due to other inflammatory pathology and is not particularly helpful in distinguishing infection [31]." }
  ]

-- st_colitis_anoperinealFistula: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_rectalAbscess: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_recurrentAphthousStomatitis: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_recurrentSinusitis: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_recurrentTonsillitis: no sound quote, no statement.

def st_dysregulatedInflammationAndGranulomaFormation_elevatedCirculatingCReactiveProteinConcentration : Statement where
  id := "st_dysregulatedInflammationAndGranulomaFormation_elevatedCirculatingCReactiveProteinConcentration"
  text := "dysregulated inflammation and granuloma formation raises elevated circulating c-reactive protein concentration"
  claim := .effect s_dysregulatedInflammationAndGranulomaFormation .pos (.phenotype p_elevatedCirculatingCReactiveProteinConcentration)
  evidence := [
    { pmid := 38152406, year := 2023, kind := .observational, polarity := .supports, note := "Moreover, chronic inflammation causes anaemia, thrombocytosis, elevated C-reactive protein, faecal calprotectin (FCP), hypoalbuminaemia, and failure to thrive." }
  ]

-- st_impairedMicrobialKillingAndRecurrentInfection_cervicalLymphadenopathy: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_pulmonaryNodule: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_axillaryLymphadenopathy: no sound quote, no statement.

-- st_impairedMicrobialKillingAndRecurrentInfection_mediastinalLymphadenopathy: no sound quote, no statement.

-- st_colitis_shortStature: no sound quote, no statement.

def st_lymphadenopathy_atelectasis : Statement where
  id := "st_lymphadenopathy_atelectasis"
  text := "lymphadenopathy raises atelectasis"
  claim := .effect p_lymphadenopathy .pos (.phenotype p_atelectasis)
  evidence := [
    { pmid := 16500210, year := 2006, kind := .review, polarity := .supports, note := "Occasionally, adenopathy may be the only finding which may cause atelectasis by compression of adjacent bronchi." },
    { pmid := 23117365, year := 2012, kind := .observational, polarity := .supports, note := "The compressed middle lobe bronchus by enlarged lymph nodes was consider to be the cause of the middle lobe atelectasis." },
    { pmid := 26288514, year := 2015, kind := .review, polarity := .supports, note := "Complications of gangliopulmonary TB include perforation of an enlarged LN into a bronchus, bronchial compression due to adenopathy leading to retro-obstructive pneumonia, and/or atelectasis." },
    { pmid := 28702302, year := 2016, kind := .review, polarity := .supports, note := "Enlarged lymph nodes compressing the airway, causing either complete obstruction with lobar collapse (right middle and lower lobes), or partial obstruction with a ball-valve effect leading to hyperinflation (left upper and lower lobes)." },
    { pmid := 29052771, year := 2017, kind := .review, polarity := .supports, note := "Diagram of lymphobronchial tuberculosis with complete obstruction by enlarged lymph nodes (green) of the right main bronchus, resulting in right lung atelectasis" },
    { pmid := 35001143, year := 2022, kind := .review, polarity := .supports, note := "TB lymphadenopathy may be complicated by obstructive consolidation, obstructive atelectasis or hyperinflation secondary to compression of a bronchus by an adjacent enlarged node, perforation of a lymph node into a bronchus, typically at the level of a right lobar bronchus or bronchus intermedius [7, 24], (Fig. 6).Fig. 6A 34-year-old male with Crohn’s disease presented with recurrent pyrexia and raised inflammatory markers." }
  ]

def st_abscess_ascites : Statement where
  id := "st_abscess_ascites"
  text := "abscess raises ascites"
  claim := .effect p_abscess .pos (.phenotype p_ascites)
  evidence := [
    { pmid := 33145424, year := 2020, kind := .review, polarity := .supports, note := "The most common complications of liver abscesses include intraabdominal or intrathoracic rupture, thrombosis of the portal vein or inferior vena cava (IVC), hepatopulmonary fistula, and refractory ascites secondary to venous thrombosis [26]." },
    { pmid := 35855566, year := 2022, kind := .observational, polarity := .supports, note := "However, one patient experienced an ascites due to a splenic abscess." }
  ]

end BioLean.Diseases.ChronicGranulomatousDisease
