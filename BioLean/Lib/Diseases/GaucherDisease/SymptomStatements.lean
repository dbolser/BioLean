import BioLean
import BioLean.Lib.Diseases.GaucherDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/gaucher_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.GaucherDisease

def st_boneInfarction_boneCrisis : Statement where
  id := "st_boneInfarction_boneCrisis"
  text := "bone infarction raises bone crisis"
  claim := .effect s_boneInfarction .pos (.phenotype p_boneCrisis)
  evidence := [
    { pmid := 20696071, year := 2010, kind := .observational, polarity := .supports, note := "Bone infarcts are manifested by acute painful bone crises, and avascular necroses lead to degenerative arthropathy that may require replacement by prosthesis [5]." },
    { pmid := 25995815, year := 2015, kind := .review, polarity := .supports, note := "Painful bone crises result from episodes of bone infarction, leading to osteosclerosis analogous to that occurring in sickle cell disease." },
    { pmid := 34527914, year := 2021, kind := .observational, polarity := .supports, note := "Bone crisis, characterized as severe bone pains, is the consequence of limited bone infarctions and can be a precursor of future osteonecrosis and consecutive fractures." },
    { pmid := 34649574, year := 2021, kind := .observational, polarity := .supports, note := "Osteonecrosis caused bone pain in 45 or classical acute bone crisis in 30 cases, while only one patient had skeletal symptoms that were not painful." },
    { pmid := 39525705, year := 2024, kind := .observational, polarity := .supports, note := "Skeletal involvement in Gaucher disease can manifest as an acute painful bone crisis (due to infarcts) and chronic pain due to avascular necrosis10,13." },
    { pmid := 41146229, year := 2025, kind := .review, polarity := .supports, note := "Painful bone crises (due to bone infarction or avascular osteonecrosis), osteopenia, and risk of pathological fractures." }
  ]

-- st_neuronalDysfunctionAndLoss_trismus: no sound quote, no statement.

def st_thrombocytopenia_gingivalBleeding : Statement where
  id := "st_thrombocytopenia_gingivalBleeding"
  text := "thrombocytopenia raises gingival bleeding"
  claim := .effect p_thrombocytopenia .pos (.phenotype p_gingivalBleeding)
  evidence := [
    { pmid := 27182231, year := 2016, kind := .observational, polarity := .supports, note := "Overactivity of the enlarged spleen may result in an increased tendancy for bleeding, epistaxis, mouth or gum bleeding due to decreased platelets, or fatigue related to anaemia." },
    { pmid := 41226098, year := 2025, kind := .review, polarity := .supports, note := "Nosebleeds, gingival bleeding, prolonged menstrual bleeding, and a tendency to bruise easily are a consequence of thrombocytopenia, which occurs in virtually all patients; anemia is less common (in 20–50% of patients); leukopenia is the least common [18]." }
  ]

-- st_neuronalGlycosphingolipidAccumulation_microcephaly: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_microcephaly: no sound quote, no statement.

-- st_gba1AssociatedAlphaSynucleinProteostasis_microcephaly: no sound quote, no statement.

def st_thrombocytopenia_epistaxis : Statement where
  id := "st_thrombocytopenia_epistaxis"
  text := "thrombocytopenia raises epistaxis"
  claim := .effect p_thrombocytopenia .pos (.phenotype p_epistaxis)
  evidence := [
    { pmid := 17655728, year := 2007, kind := .review, polarity := .supports, note := "Early clinically significant symptoms often reflect the haematological manifestations of disease such as, unexplained fatigue due to anaemia, frequent gum or nosebleeds as a result of thrombocytopenia, coagulopathy and platelet dysfunction, and abdominal distension and pain from splenomegaly." },
    { pmid := 29696051, year := 2018, kind := .observational, polarity := .supports, note := "Chief complaints expressed by GD1 patients at the time of presentation consisted as follows: Abdominal distention and discomfort due to hepatosplenomegaly were seen in 75% of patients, epistaxis due to thrombocytopenia in 25% of patients, anorexia and weight loss in 25%, also, limb pain with difficulty walking in one patient." },
    { pmid := 38274703, year := 2024, kind := .observational, polarity := .supports, note := "She also had epistaxis at presentation which is attributed to thrombocytopenia." },
    { pmid := 42195297, year := 2026, kind := .observational, polarity := .supports, note := "They were diagnosed with GD after having anemia, bleeding problems (epistaxis, long and abundant menstrual bleeding) due to thrombocytopenia, and having a distended abdomen due to hepatosplenomegaly confirmed with low levels of enzyme." }
  ]

-- st_neuronalDysfunctionAndLoss_abnormalityOfTheEye: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_esotropia: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_supranuclearGazePalsy: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_depression : Statement where
  id := "st_neuronalDysfunctionAndLoss_depression"
  text := "neuronal dysfunction and loss raises depression"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_depression)
  evidence := [
    { pmid := 41511326, year := 2025, kind := .review, polarity := .supports, note := "It has been hypothesized that depression in PD arises from degeneration of the mesocortical and mesolimbic dopaminergic neurons, disrupting serotonergic neurons in the midbrain and leading to dysfunction of the depression-related thalamic circuits [115]." },
    { pmid := 41958677, year := 2026, kind := .review, polarity := .supports, note := "In studies of Parkinson’s disease-associated depression (PDD), the ZBP1-PANoptosome was found to cause neuronal damage, thereby inducing depression-like behaviors (11)." },
    { pmid := 42227981, year := 2026, kind := .review, polarity := .supports, note := "Research indicates that the depressive‐like symptoms observed in patients with PD can be attributed to neurodegenerative changes, involving neurotransmitter imbalances in serotonergic, noradrenergic, and cholinergic nuclei [54]." }
  ]

-- st_gba1AssociatedAlphaSynucleinProteostasis_depression: no sound quote, no statement.

-- st_boneRemodelingImbalance_abnormalityOfTheSkeletalSystem: no sound quote, no statement.

def st_boneRemodelingImbalance_osteoporosis : Statement where
  id := "st_boneRemodelingImbalance_osteoporosis"
  text := "bone remodeling imbalance raises osteoporosis"
  claim := .effect s_boneRemodelingImbalance .pos (.phenotype p_osteoporosis)
  evidence := [
    { pmid := 31233632, year := 2019, kind := .review, polarity := .supports, note := "Changes include (1) BM infiltration and plasma cell dyscrasias; (2) modeling and remodeling abnormalities of bones, resulting in developmental changes and loss of bone mineral (osteopenia/osteoporosis), cortical thinning, lytic lesions, and fragility fractures; and (3) osteonecrosis and related phenomena (medullary infarctions, osteosclerosis, cortical infarcts, and joint destruction and deformities)." },
    { pmid := 40671914, year := 2025, kind := .observational, polarity := .supports, note := "Under normal conditions, bone remodeling maintains healthy bone density, but inflammation disrupts the delicate balance between bone resorption and formation, leading to the most common bone pathology in aging females – osteoporosis (52, 53)." },
    { pmid := 42458565, year := 2026, kind := .review, polarity := .supports, note := "Osteoporosis is a systemic skeletal disorder driven by disrupted bone metabolic homeostasis [36]. This condition features an imbalance between osteoblast and osteoclast activity resulting in progressive bone loss, deterioration of bone microarchitecture, reduced bone mineral density and elevated fracture risk." }
  ]

def st_thrombocytopenia_petechiae : Statement where
  id := "st_thrombocytopenia_petechiae"
  text := "thrombocytopenia raises petechiae"
  claim := .effect p_thrombocytopenia .pos (.phenotype p_petechiae)
  evidence := [
    { pmid := 30058864, year := 2018, kind := .review, polarity := .supports, note := "Other infants with GD2 may present in the neonatal period with petechiae [13], blueberry muffin lesions, oozing, or retinal bleeding, secondary to thrombocytopenia." },
    { pmid := 37628828, year := 2023, kind := .inVitro, polarity := .supports, note := "Hemograms of patients may show decreased platelets, hemoglobin, and leukocytes, many of them with thrombocytopenia, which causes bleeding episodes, petechiae, and ecchymosis [14]" }
  ]

def st_thrombocytopenia_bruisingSusceptibility : Statement where
  id := "st_thrombocytopenia_bruisingSusceptibility"
  text := "thrombocytopenia raises bruising susceptibility"
  claim := .effect p_thrombocytopenia .pos (.phenotype p_bruisingSusceptibility)
  evidence := [
    { pmid := 25345088, year := 2014, kind := .review, polarity := .supports, note := "Thrombocytopenia may present as childhood epistaxis, easy bruising or overt bleeding, particularly with trauma, surgery, or pregnancy; however, in addition, a thrombocytopathy, yet to be fully delineated, may also exist.(20)" },
    { pmid := 30201003, year := 2018, kind := .review, polarity := .supports, note := "It is associated with debilitating visceral, haematological and skeletal manifestations characterized by liver and/or spleen enlargement, anaemia, fatigue, thrombocytopenia leading to easy bruising and bleeding episodes, and debilitating bone pain and bone fractures [5]." },
    { pmid := 37626429, year := 2023, kind := .review, polarity := .supports, note := "The most common symptoms of GD include fatigue, hepatosplenomegaly, anemia, reduced platelet count (leading to easy bruising and prolonged clotting time), bone pain, and bone infarctions that often damage the shoulder or hip joints [5]." }
  ]

-- st_thrombocytopenia_purpura: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_spasticity_2 : Statement where
  id := "st_neuronalDysfunctionAndLoss_spasticity_2"
  text := "neuronal dysfunction and loss raises spasticity"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_spasticity_2)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." },
    { pmid := 39525762, year := 2024, kind := .review, polarity := .supports, note := "Muscle weakness, hypotonia, and spasticity are common features observed in many LSDs, resulting from the progressive degeneration of motor neurons and muscle fibers21." }
  ]

-- st_neuronalDysfunctionAndLoss_hypertonia: no sound quote, no statement.

-- st_visceralReticuloendothelialInfiltration_hepatosplenomegaly: no sound quote, no statement.

-- st_splenomegaly_protuberantAbdomen: no sound quote, no statement.

def st_hepatomegaly_protuberantAbdomen : Statement where
  id := "st_hepatomegaly_protuberantAbdomen"
  text := "hepatomegaly raises protuberant abdomen"
  claim := .effect p_hepatomegaly .pos (.phenotype p_protuberantAbdomen)
  evidence := [
    { pmid := 18038146, year := 2008, kind := .review, polarity := .supports, note := "A combination of hepatomegaly and lax abdominal muscles leads to abdominal prominence." }
  ]

-- st_visceralReticuloendothelialInfiltration_nonimmuneHydropsFetalis: no sound quote, no statement.

-- st_glucocerebrosidaseDeficiency_nonimmuneHydropsFetalis: no sound quote, no statement.

def st_boneMarrowInfiltration_pancytopenia : Statement where
  id := "st_boneMarrowInfiltration_pancytopenia"
  text := "hemopoiesis lowers pancytopenia"
  claim := .effect s_boneMarrowInfiltration .neg (.phenotype p_pancytopenia)
  evidence := [
    { pmid := 29396296, year := 2018, kind := .review, polarity := .supports, note := "The peripheral manifestations of GD include hepatosplenomegaly and pancytopenia, due to bone marrow infiltration and splenic sequestration." },
    { pmid := 39358794, year := 2024, kind := .inVitro, polarity := .supports, note := "This accumulation could transform macrophages into Gaucher cells that infiltrate various organs including bone marrow, liver, spleen, and bones, consequently causing pancytopenia, hepatomegaly, splenomegaly, and bone abnormalities [2, 3]." },
    { pmid := 39525705, year := 2024, kind := .observational, polarity := .supports, note := "Splenomegaly and hepatomegaly, in our case, could be attributed to the infiltration of Gaucher cells in the spleen and liver, while pancytopenia could be due to splenic sequestration or bone marrow infiltration by Gaucher cells, leading to bone marrow failure10." }
  ]

def st_splenicSequestration_pancytopenia : Statement where
  id := "st_splenicSequestration_pancytopenia"
  text := "splenic sequestration raises pancytopenia"
  claim := .effect s_splenicSequestration .pos (.phenotype p_pancytopenia)
  evidence := [
    { pmid := 29396296, year := 2018, kind := .mechanistic, polarity := .supports, note := "The peripheral manifestations of GD include hepatosplenomegaly and pancytopenia, due to bone marrow infiltration and splenic sequestration." },
    { pmid := 39525705, year := 2024, kind := .observational, polarity := .supports, note := "Splenomegaly and hepatomegaly, in our case, could be attributed to the infiltration of Gaucher cells in the spleen and liver, while pancytopenia could be due to splenic sequestration or bone marrow infiltration by Gaucher cells, leading to bone marrow failure10." },
    { pmid := 42290801, year := 2026, kind := .observational, polarity := .supports, note := "Hypersplenism in portal hypertension is a well‐recognized phenomenon whereby an enlarged spleen sequesters and destroys circulating blood elements, resulting in pancytopenia." }
  ]

def st_splenicSequestration_decreasedTotalLeukocyteCount : Statement where
  id := "st_splenicSequestration_decreasedTotalLeukocyteCount"
  text := "splenic sequestration raises decreased total leukocyte count"
  claim := .effect s_splenicSequestration .pos (.phenotype p_decreasedTotalLeukocyteCount)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Anemia is less common (56% of cases) and moderate, with hemoglobin levels rarely found to be less than 9 g/dL; leukopenia is rare. Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 32293205, year := 2020, kind := .review, polarity := .supports, note := "Hematologic abnormalities (i.e., leukopenia, lymphopenia, anemia, thrombocytopenia, and/or pancytopenia) are manifestations of sarcoidosis that raise the possibility of bone marrow involvement, although this is not the most common cause of such abnormalities. Splenomegaly with sequestration may be a more common cause of hematologic abnormalities." },
    { pmid := 42558364, year := 2026, kind := .review, polarity := .supports, note := "Hypersplenism represents an underrecognized but clinically significant contributor to cytopenias in WAS, driven by excessive splenic sequestration and destruction of blood cells. This process can exacerbate thrombocytopenia, anemia, and leukopenia independently of bone marrow function, thereby compounding the hematologic burden of the disease (97)." }
  ]

def st_boneMarrowInfiltration_decreasedTotalLeukocyteCount : Statement where
  id := "st_boneMarrowInfiltration_decreasedTotalLeukocyteCount"
  text := "hemopoiesis lowers decreased total leukocyte count"
  claim := .effect s_boneMarrowInfiltration .neg (.phenotype p_decreasedTotalLeukocyteCount)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Anemia is less common (56% of cases) and moderate, with hemoglobin levels rarely found to be less than 9 g/dL; leukopenia is rare. Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 42291732, year := 2026, kind := .review, polarity := .supports, note := "The infiltration of Gaucher cells in the bone marrow disrupts the normal hematopoietic microenvironment, leading to impaired hematopoiesis and clinically manifesting as anemia, thrombocytopenia, and leukopenia (Özdemir and Gündüz, 2022)." }
  ]

def st_macrophageInflammatoryMediatorRelease_decreasedTotalLeukocyteCount : Statement where
  id := "st_macrophageInflammatoryMediatorRelease_decreasedTotalLeukocyteCount"
  text := "macrophage inflammatory mediator release raises decreased total leukocyte count"
  claim := .effect s_macrophageInflammatoryMediatorRelease .pos (.phenotype p_decreasedTotalLeukocyteCount)
  evidence := [
    { pmid := 26345314, year := 2015, kind := .review, polarity := .supports, note := "Accumulation of Gaucher cells can also enhance production of inflammatory cytokines, which cause enlargement of the spleen and liver, destruction of bone, abnormalities of the lungs, and anemia, thrombocytopenia, and leukopenia.3–8" }
  ]

-- st_visceralReticuloendothelialInfiltration_abnormalityOfCoagulation: no sound quote, no statement.

-- st_boneInfarction_fever: no sound quote, no statement.

def st_boneCrisis_fever : Statement where
  id := "st_boneCrisis_fever"
  text := "bone crisis raises fever"
  claim := .effect p_boneCrisis .pos (.phenotype p_fever)
  evidence := [
    { pmid := 42119458, year := 2026, kind := .review, polarity := .supports, note := "Fever in patients with Gaucher disease is generally associated with bone manifestations, especially during so-called “bone crises”, which are characterized by severe pain, edema, and often fever, even in the absence of acute radiological changes.66 These crises are recurrent and represent one of the main causes of fever in type 1 Gaucher disease, which is the most prevalent form and does not present neurological involvement." }
  ]

-- st_visceralReticuloendothelialInfiltration_hypersplenism: no sound quote, no statement.

def st_splenomegaly_hypersplenism : Statement where
  id := "st_splenomegaly_hypersplenism"
  text := "splenomegaly raises hypersplenism"
  claim := .effect p_splenomegaly .pos (.phenotype p_hypersplenism)
  evidence := [
    { pmid := 40919116, year := 2025, kind := .observational, polarity := .supports, note := "Conventionally, GD patients develop secondary hypersplenism due to hepatosplenomegaly from glucocerebroside accumulation in the liver and spleen, which typically results in pancytopenia rather than thrombocytosis (6)." }
  ]

def st_splenomegaly_abdominalPain : Statement where
  id := "st_splenomegaly_abdominalPain"
  text := "splenomegaly raises abdominal pain"
  claim := .effect p_splenomegaly .pos (.phenotype p_abdominalPain)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Splenomegaly is observed in more than 90% of patients and is sometimes massive, with a spleen weighing up to several kilograms and causing abdominal pain or distension." }
  ]

-- st_neuronalGlycosphingolipidAccumulation_cerebralAtrophy: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_cerebralAtrophy: no sound quote, no statement.

-- st_gba1AssociatedAlphaSynucleinProteostasis_cerebralAtrophy: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_bilateralTonicClonicSeizure: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_generalizedMyoclonicSeizure: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_spasticParaparesis : Statement where
  id := "st_neuronalDysfunctionAndLoss_spasticParaparesis"
  text := "neuronal dysfunction and loss raises spastic paraparesis"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_spasticParaparesis)
  evidence := [
    { pmid := 24999486, year := 2014, kind := .mechanistic, polarity := .supports, note := "These mice develop late-onset spastic paraparesis associated with cerebellar ataxia, resulting from axonal degeneration and progressive loss of both cortical upper motor neurons and cerebellar Purkinje cells." }
  ]

def st_boneRemodelingImbalance_increasedSusceptibilityToFractures : Statement where
  id := "st_boneRemodelingImbalance_increasedSusceptibilityToFractures"
  text := "bone remodeling imbalance raises increased susceptibility to fractures"
  claim := .effect s_boneRemodelingImbalance .pos (.phenotype p_increasedSusceptibilityToFractures)
  evidence := [
    { pmid := 21935720, year := 2011, kind := .observational, polarity := .supports, note := "Skeletal manifestations of GD can include abnormal bone remodeling resulting in the characteristic Erlenmeyer flask deformities, painful bone crises, osteopenia, and an increased frequency of fractures." }
  ]

-- st_boneRemodelingImbalance_recurrentFractures: no sound quote, no statement.

def st_boneRemodelingImbalance_osteolysis : Statement where
  id := "st_boneRemodelingImbalance_osteolysis"
  text := "bone remodeling imbalance raises osteolysis"
  claim := .effect s_boneRemodelingImbalance .pos (.phenotype p_osteolysis)
  evidence := [
    { pmid := 42805952, year := 2026, kind := .review, polarity := .supports, note := "Chronic inflammation disrupts the balance between osteoclasts and osteoblasts, leading to increased bone resorption and pathological bone loss in diseases such as rheumatoid arthritis, periodontitis, osteoporosis, and osteomyelitis.1–3" }
  ]

def st_boneInfarction_arthralgia : Statement where
  id := "st_boneInfarction_arthralgia"
  text := "bone infarction raises arthralgia"
  claim := .effect s_boneInfarction .pos (.phenotype p_arthralgia)
  evidence := [
    { pmid := 22919470, year := 2012, kind := .review, polarity := .supports, note := "Osteonecrosis may be silent or may clinically present with a gradual onset characterized by mild or vague pain that may worsen after ambulation and subsequently progress to severe pain when bone collapse occurs; in other cases osteonecrosis may cause a sudden onset deep joint pain that initially is elicited by movement and later is present also at rest." },
    { pmid := 39911682, year := 2025, kind := .observational, polarity := .supports, note := "A less common symptom is avascular necrosis (AVN) of bone tissue [1, 2], which can present with pain or point tenderness of the hip or other joints as well as present subclinically [3]." }
  ]

def st_gaucherCellFormation_increasedCirculatingFerritinConcentration : Statement where
  id := "st_gaucherCellFormation_increasedCirculatingFerritinConcentration"
  text := "gaucher cell formation raises increased circulating ferritin concentration"
  claim := .effect s_gaucherCellFormation .pos (.phenotype p_increasedCirculatingFerritinConcentration)
  evidence := [
    { pmid := 29305416, year := 2018, kind := .observational, polarity := .supports, note := "These data reveal the involvement of Gaucher cells in abnormal iron sequestration, which may explain the mechanism of hyperferritinemia in GD patients." }
  ]

-- st_boneRemodelingImbalance_abnormalBoneStructure: no sound quote, no statement.

-- st_visceralReticuloendothelialInfiltration_decreasedBodyWeight: no sound quote, no statement.

def st_visceralReticuloendothelialInfiltration_abnormalPulmonaryInterstitialMorphology : Statement where
  id := "st_visceralReticuloendothelialInfiltration_abnormalPulmonaryInterstitialMorphology"
  text := "visceral reticuloendothelial infiltration raises abnormal pulmonary interstitial morphology"
  claim := .effect s_visceralReticuloendothelialInfiltration .pos (.phenotype p_abnormalPulmonaryInterstitialMorphology)
  evidence := [
    { pmid := 40567527, year := 2025, kind := .observational, polarity := .supports, note := "Infiltrative lung involvement, including interstitial lung diseases and rapidly progressive lung consolidation, is caused by Gaucher cells infiltrating the perivascular, peribronchial, septal regions, and alveolar air spaces." }
  ]

-- st_glucocerebrosidaseDeficiency_cornealOpacity: no sound quote, no statement.

def st_glucocerebrosidaseDeficiency_ichthyosis : Statement where
  id := "st_glucocerebrosidaseDeficiency_ichthyosis"
  text := "glucosylceramidase activity lowers ichthyosis"
  claim := .effect s_glucocerebrosidaseDeficiency .neg (.phenotype p_ichthyosis)
  evidence := [
    { pmid := 41399042, year := 2026, kind := .review, polarity := .supports, note := "In Gaucher disease type 2, for example, deficiency or severely diminished activity of glucocerebrosidase abolishes ceramide generation in the stratum corneum, leading to ichthyosiform skin changes and barrier dysfunction [16]." }
  ]

-- st_impairedSphingolipidCatabolism_ichthyosis: no sound quote, no statement.

-- st_lysolipidReactiveBCellStimulation_increasedCirculatingImmunoglobulinConcentration: no sound quote, no statement.

-- st_macrophageInflammatoryMediatorRelease_increasedCirculatingImmunoglobulinConcentration: no sound quote, no statement.

def st_boneInfarction_increasedBoneMineralDensity : Statement where
  id := "st_boneInfarction_increasedBoneMineralDensity"
  text := "bone infarction raises increased bone mineral density"
  claim := .effect s_boneInfarction .pos (.phenotype p_increasedBoneMineralDensity)
  evidence := [
    { pmid := 31233632, year := 2019, kind := .review, polarity := .supports, note := "The increased density at L4 and L5 is therefore a result of osteosclerosis, consequent upon osteonecrosis, although a contribution from endplate depression cannot be excluded" }
  ]

-- st_visceralReticuloendothelialInfiltration_elevatedCirculatingAspartateAminotransferaseConcentration: no sound quote, no statement.

def st_gaucherCellFormation_elevatedCirculatingCCL18Concentration : Statement where
  id := "st_gaucherCellFormation_elevatedCirculatingCCL18Concentration"
  text := "gaucher cell formation raises elevated circulating ccl18 concentration"
  claim := .effect s_gaucherCellFormation .pos (.phenotype p_elevatedCirculatingCCL18Concentration)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Gaucher cells produce CCL18 and it is found at high levels in plasma." },
    { pmid := 28427477, year := 2017, kind := .review, polarity := .supports, note := "Plasma CCL18 level is elevated 10- to 50-fold above normal values in patients with active GD. Plasma CCL18 originates from Gaucher cells disseminated in various body locations and reflects the overall body burden of Gaucher cells [17]." },
    { pmid := 30586924, year := 2018, kind := .review, polarity := .supports, note := "It was subsequently discovered that chemokine (C-C motif) ligand 18 (CCL18), also called pulmonary and activation- regulated chemokine (PARC) is also massively produced and secreted by Gaucher cells, resulting in twenty to forty-fold elevated plasma levels [84,85,86]." }
  ]

-- st_neuronalDysfunctionAndLoss_abnormalityOfMovement: no sound quote, no statement.

def st_gaucherCellFormation_elevatedCirculatingAngiotensinConvertingEnzymeConcentration : Statement where
  id := "st_gaucherCellFormation_elevatedCirculatingAngiotensinConvertingEnzymeConcentration"
  text := "gaucher cell formation raises elevated circulating angiotensin-converting enzyme concentration"
  claim := .effect s_gaucherCellFormation .pos (.phenotype p_elevatedCirculatingAngiotensinConvertingEnzymeConcentration)
  evidence := [
    { pmid := 6251722, year := 1980, kind := .observational, polarity := .supports, note := "These results and the demonstrated capability of mononuclear phagocytes for marked induction of this enzyme suggest the possibility that induction of active synthesis of ACE in Gaucher cells may be responsible for the elevated enzyme levels in the serum and spleen of patients with Gaucher's disease." },
    { pmid := 29478818, year := 2018, kind := .observational, polarity := .supports, note := "We show that in patients with Gaucher disease, the dramatically increased levels of ACE originate from activated splenic and/or hepatic macrophages (Gaucher cells), and that both its conformational fingerprint and kinetic characteristics (ZPHL/HHL ratio) differ from controls and from patients with sarcoid granulomas." }
  ]

def st_gba1AssociatedAlphaSynucleinProteostasis_rigidity : Statement where
  id := "st_gba1AssociatedAlphaSynucleinProteostasis_rigidity"
  text := "GBA1-Associated Alpha-Synuclein Proteostasis lowers rigidity"
  claim := .effect s_gba1AssociatedAlphaSynucleinProteostasis .neg (.phenotype p_rigidity)
  evidence := [
    { pmid := 41294873, year := 2025, kind := .review, polarity := .supports, note := "PD, the second-most common neurodegenerative disorder, is characterized by dopaminergic neuron loss and pathological α-synuclein aggregation, resulting in motor dysfunctions such as tremors, bradykinesia, rigidity, and gait disturbances [40,41,42,43,44,45,46]." },
    { pmid := 41957923, year := 2026, kind := .review, polarity := .supports, note := "PD is a progressive neurodegenerative disease characterized by dopaminergic neuronal loss in the substantia nigra and the accumulation of misfolded α‐synuclein (α‐syn) aggregates, leading to hallmark motor symptoms such as tremor, bradykinesia, and rigidity (Dugger and Dickson 2017; Balestri et al. 2024; Dorsey and Bloem 2024; Figure 2)." },
    { pmid := 42126660, year := 2026, kind := .review, polarity := .supports, note := "PD is defined by the progressive loss of dopaminergic neurons in the substantia nigra and by the accumulation of aggregated α-synuclein within Lewy bodies, which gives rise to the hallmark motor symptoms tremor, rigidity, bradykinesia and postural instability [3, 4]." },
    { pmid := 42552063, year := 2026, kind := .review, polarity := .supports, note := "α-synuclein aggregation disrupts cellular homeostasis, contributing to neurodegeneration and clinical manifestations such as bradykinesia, rigidity, and tremor [1,2]." },
    { pmid := 42877500, year := 2026, kind := .review, polarity := .supports, note := "Similarly, PD is characterised by degeneration of dopaminergic neurons in the substantia nigra (SN) and α-synuclein (α-syn) aggregation, which ultimately leads to motor impairments such as tremors, rigidity, and bradykinesia (Pitton Rissardo et al., 2025)." }
  ]

def st_gba1AssociatedAlphaSynucleinProteostasis_akinesia : Statement where
  id := "st_gba1AssociatedAlphaSynucleinProteostasis_akinesia"
  text := "GBA1-Associated Alpha-Synuclein Proteostasis lowers akinesia"
  claim := .effect s_gba1AssociatedAlphaSynucleinProteostasis .neg (.phenotype p_akinesia)
  evidence := [
    { pmid := 36499173, year := 2022, kind := .review, polarity := .supports, note := "It has been demonstrated that PD is characterized by an abnormal intraneuronal accumulation of α-synuclein (α-Syn) aggregates called Lewy bodies, which are considered to be responsible for the progression to tremors, rigidity, posture instability, akinesia, and cognitive impairment [1]." }
  ]

def st_gba1AssociatedAlphaSynucleinProteostasis_hypokinesia : Statement where
  id := "st_gba1AssociatedAlphaSynucleinProteostasis_hypokinesia"
  text := "GBA1-Associated Alpha-Synuclein Proteostasis lowers hypokinesia"
  claim := .effect s_gba1AssociatedAlphaSynucleinProteostasis .neg (.phenotype p_hypokinesia)
  evidence := [
    { pmid := 41820376, year := 2026, kind := .mechanistic, polarity := .supports, note := "As result of preventing upregulation of neurotoxic α-synuclein, rapamycin significantly alleviated (Q787X) Dnajc6-triggered demise of SNpc dopaminergic neurons and PD hypokinesia or bradykinesia symptom observed in Dnajc6Q787X/Q787X mice at age of 9 months (Fig. 7D, E)." }
  ]

def st_anemia_polyhydramnios : Statement where
  id := "st_anemia_polyhydramnios"
  text := "anemia raises polyhydramnios"
  claim := .effect p_anemia .pos (.phenotype p_polyhydramnios)
  evidence := [
    { pmid := 36437917, year := 2022, kind := .observational, polarity := .supports, note := "Bellini et al. (2009) studied different causes of polyhydramnios as part of NIHF and found that the main reasons for polyhydramnios in LSD were anemia or liver failure that lead to low plasma oncotic pressure results in polyhydramnios." }
  ]

def st_neuronalDysfunctionAndLoss_slowedHorizontalSaccades : Statement where
  id := "st_neuronalDysfunctionAndLoss_slowedHorizontalSaccades"
  text := "neuronal dysfunction and loss raises slowed horizontal saccades"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_slowedHorizontalSaccades)
  evidence := [
    { pmid := 40443281, year := 2025, kind := .observational, polarity := .supports, note := "This is often associated with slow horizontal saccades, which result from the degeneration of neurons in the paramedian pontine reticular formation [16]." }
  ]

def st_anemia_hydropsFetalis : Statement where
  id := "st_anemia_hydropsFetalis"
  text := "anemia raises hydrops fetalis"
  claim := .effect p_anemia .pos (.phenotype p_hydropsFetalis)
  evidence := [
    { pmid := 37989003, year := 2023, kind := .review, polarity := .supports, note := "Rarely IMDs can present with hydrops fetalis due to profound antenatal anemia and therefore it is important to consider metabolic disorders such as the lysosomal storage disorders (classically Sly disease) where nonimmune hydrops is present [54]." },
    { pmid := 42233396, year := 2026, kind := .review, polarity := .supports, note := "The etiologies of anemia leading to hydrops fetalis include both inherited conditions, such as hemoglobinopathies, and acquired conditions, such as hemolysis, fetomaternal hemorrhage, or red cell aplasia." }
  ]

-- st_visceralReticuloendothelialInfiltration_hydropsFetalis: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_hypometricHorizontalSaccades: no sound quote, no statement.

def st_spasticity_gaitDisturbance : Statement where
  id := "st_spasticity_gaitDisturbance"
  text := "progressive spasticity raises gait disturbance"
  claim := .effect p_spasticity .pos (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 42884024, year := 2026, kind := .review, polarity := .supports, note := "The neurological phenotype is variable and comprises a diverse range of clinical symptoms such as global developmental delay, walking impairment due to progressive spasticity and intellectual disability [63]." }
  ]

-- st_spasticity_flexionContracture: no sound quote, no statement.

-- st_anemia_cardiomegaly: no sound quote, no statement.

def st_anemia_dyspnea : Statement where
  id := "st_anemia_dyspnea"
  text := "anemia raises dyspnea"
  claim := .effect p_anemia .pos (.phenotype p_dyspnea)
  evidence := [
    { pmid := 32293205, year := 2020, kind := .review, polarity := .supports, note := "Anemia, however, was common and an important finding, because it can contribute to sarcoidosis symptoms and signs, such as fatigue and shortness of breath, which may impact a patient’s care." }
  ]

def st_dysphagia_recurrentAspirationPneumonia : Statement where
  id := "st_dysphagia_recurrentAspirationPneumonia"
  text := "dysphagia raises recurrent aspiration pneumonia"
  claim := .effect p_dysphagia .pos (.phenotype p_recurrentAspirationPneumonia)
  evidence := [
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "Dysphagia, i.e., impaired coordination of sucking/bolus preparation, swallowing, and breathing, reflects dysfunction of bulbar/brainstem and suprabulbar pathways and is a common, clinically consequential manifestation of GD2, with aspiration and feeding failure as major drivers of morbidity; it is also reported in GD3. Swallowing is classically conceptualized as oral, pharyngeal, and esophageal phases, and chronic impairment can lead to malnutrition, dehydration, and recurrent aspiration pneumonia." }
  ]

-- st_decreasedTotalLeukocyteCount_recurrentRespiratoryInfections: no sound quote, no statement.

def st_osteoporosis_recurrentFractures : Statement where
  id := "st_osteoporosis_recurrentFractures"
  text := "osteoporosis raises recurrent fractures"
  claim := .effect p_osteoporosis .pos (.phenotype p_recurrentFractures)
  evidence := [
    { pmid := 39363491, year := 2024, kind := .observational, polarity := .supports, note := "Low bone density remains a major factor for recurrent fractures, and timely antiosteoporosis treatment, especially drug injections, is still an effective measure to avoid recurrent fractures [4,20]." }
  ]

def st_dysphagia_feedingDifficulties : Statement where
  id := "st_dysphagia_feedingDifficulties"
  text := "dysphagia raises feeding difficulties"
  claim := .effect p_dysphagia .pos (.phenotype p_feedingDifficulties)
  evidence := [
    { pmid := 40814945, year := 2025, kind := .review, polarity := .supports, note := "As the disease progresses, swallowing challenges can become more pronounced, making it difficult for patients to consume food and liquids safely." },
    { pmid := 42809591, year := 2026, kind := .observational, polarity := .supports, note := "Abnormal swallowing is characterized as dysphagia, a condition that compromises feeding efficiency and safety [1]." }
  ]

end BioLean.Diseases.GaucherDisease
