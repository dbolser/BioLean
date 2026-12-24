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

def st_neuronalDysfunctionAndLoss_microcephaly : Statement where
  id := "st_neuronalDysfunctionAndLoss_microcephaly"
  text := "neuronal dysfunction and loss raises microcephaly"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_microcephaly)
  evidence := [
    { pmid := 31788001, year := 2019, kind := .review, polarity := .supports, note := "Although not discussed by Kabeche and colleagues or in previous publications, the links between ATR and mitosis provide an explanation for how reduced ATR function and subsequent aneuploidy may underlie the neuronal cell loss during development that leads to microcephaly and cognitive dysfunction, the major clinical, pathological, and disabling features of Seckel syndrome: reduced ATR function results in aneuploidy that leads to neuronal apoptosis." },
    { pmid := 34335614, year := 2021, kind := .mechanistic, polarity := .supports, note := "However, fetal brain samples from infected mothers have shown that ZIKV is able to break through biological placental barriers to infect developing neural cells inducing neuroinflammation, neuronal death, and neurodegeneration, therefore, leading to microcephaly and congenital Zika syndrome, both of which eventually manifest as fetal brain abnormalities (7–11)." },
    { pmid := 38887492, year := 2024, kind := .review, polarity := .supports, note := "This induction facilitated infection and transmission of ZIKV through EVs, potentially leading to severe neuronal death. Such neuronal damage may result in neurological manifestations, such as microcephaly, in the developing embryonic brains (Zhou et al., 2019)." },
    { pmid := 39757643, year := 2025, kind := .review, polarity := .supports, note := "UFL1 and UFBP1 were confirmed to play a crucial role in the survival of mouse neurons, as the UFL1 and UFBP1 knockout in mice led to a significant decrease in brain protein levels, increased neuronal cell death in the cortex and hippocampus, ultimately resulting in microcephaly [50]." },
    { pmid := 41463427, year := 2025, kind := .review, polarity := .supports, note := "A mouse model study has demonstrated that microcephaly can form due to increased developmental neuron death [109], further supporting the theory that the condition is linked with excessive tissue removal." },
    { pmid := 41983441, year := 2026, kind := .mechanistic, polarity := .supports, note := "Increased neuronal apoptosis within developing brain tissue therefore represents a major cellular mechanism contributing to microcephaly observed in pnkp−/− zebrafish larvae." }
  ]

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

def st_neuronalDysfunctionAndLoss_supranuclearGazePalsy : Statement where
  id := "st_neuronalDysfunctionAndLoss_supranuclearGazePalsy"
  text := "neuronal dysfunction and loss raises supranuclear gaze palsy"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_supranuclearGazePalsy)
  evidence := [
    { pmid := 31579148, year := 2019, kind := .observational, polarity := .supports, note := "PSP causes degeneration of both the cerebral cortex and midbrain, which leads, for example, to dementia and supranuclear gaze palsy, respectively." },
    { pmid := 38390227, year := 2023, kind := .review, polarity := .supports, note := "Supranuclear gaze palsy, seldom reported in SPG7, may be due to extension of neurodegeneration to the brainstem nuclei and pathways as demonstrated by pathologic studies (Thal et al., 2015)." }
  ]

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
    { pmid := 30201003, year := 2018, kind := .other, polarity := .supports, note := "It is associated with debilitating visceral, haematological and skeletal manifestations characterized by liver and/or spleen enlargement, anaemia, fatigue, thrombocytopenia leading to easy bruising and bleeding episodes, and debilitating bone pain and bone fractures [5]." },
    { pmid := 37626429, year := 2023, kind := .review, polarity := .supports, note := "The most common symptoms of GD include fatigue, hepatosplenomegaly, anemia, reduced platelet count (leading to easy bruising and prolonged clotting time), bone pain, and bone infarctions that often damage the shoulder or hip joints [5]." }
  ]

def st_thrombocytopenia_purpura : Statement where
  id := "st_thrombocytopenia_purpura"
  text := "thrombocytopenia raises purpura"
  claim := .effect p_thrombocytopenia .pos (.phenotype p_purpura)
  evidence := [
    { pmid := 41404254, year := 2025, kind := .observational, polarity := .supports, note := "Patients often first present with bleeding symptoms caused by a severely reduced platelet count, most commonly petechiae, purpura, and mucosal bleeding." },
    { pmid := 42440567, year := 2026, kind := .observational, polarity := .supports, note := "Purpura is relatively common in SLE and is attributed to thrombocytopenia, vasculitis, and other mechanisms." },
    { pmid := 42603082, year := 2026, kind := .observational, polarity := .supports, note := "Purpura/bruising/petechiae due to thrombocytopenia was recorded for 2 events." },
    { pmid := 42725075, year := 2026, kind := .review, polarity := .supports, note := "The combined decrease in production and increase in destruction culminate in thrombocytopenia, clinically manifesting as petechiae/purpura and an elevated risk of bleeding." },
    { pmid := 42910352, year := 2026, kind := .review, polarity := .supports, note := "Physical findings may include petechiae, purpura, or ecchymoses related to thrombocytopenia, as well as pallor or jaundice, including scleral icterus, secondary to hemolysis [1,4]." },
    { pmid := 42928827, year := 2026, kind := .observational, polarity := .supports, note := "In the context of severe thrombocytopenia, the ear lesions may have represented purpura secondary to impaired platelet-mediated hemostasis, although no histological examination was performed to establish the specific etiology." },
    { pmid := 43175408, year := 2026, kind := .review, polarity := .supports, note := "For example, purpura is caused by internal bleeding from small blood vessels, typically driven by severe thrombocytopenia (low platelet counts) or platelet dysfunction." }
  ]

def st_neuronalDysfunctionAndLoss_spasticity_2 : Statement where
  id := "st_neuronalDysfunctionAndLoss_spasticity_2"
  text := "neuronal dysfunction and loss raises spasticity"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_spasticity_2)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." },
    { pmid := 39525762, year := 2024, kind := .review, polarity := .supports, note := "Muscle weakness, hypotonia, and spasticity are common features observed in many LSDs, resulting from the progressive degeneration of motor neurons and muscle fibers21." }
  ]

-- st_neuronalDysfunctionAndLoss_hypertonia: no sound quote, no statement.

def st_visceralReticuloendothelialInfiltration_hepatosplenomegaly : Statement where
  id := "st_visceralReticuloendothelialInfiltration_hepatosplenomegaly"
  text := "visceral reticuloendothelial infiltration raises hepatosplenomegaly"
  claim := .effect s_visceralReticuloendothelialInfiltration .pos (.phenotype p_hepatosplenomegaly)
  evidence := [
    { pmid := 34270405, year := 2021, kind := .review, polarity := .supports, note := "Gaucher disease (GD) is an autosomal recessive disease characterized by the buildup of glucocerebrosides in macrophages, resulting in the formation of 'Gaucher cells.' These cells predominantly infiltrate the liver, spleen, and bone marrow leading to hepatosplenomegaly, cytopenia, and bone pain." },
    { pmid := 36430458, year := 2022, kind := .observational, polarity := .supports, note := "Gaucher disease (GD), the most common lysosomal storage disease, is characterized by the accumulation of glucosylceramide-laden macrophages in various organs, most notably of the reticuloendothelial system leading to hepatosplenomegaly, anemia, thrombocytopenia and bone infarction [1]." },
    { pmid := 38313996, year := 2024, kind := .observational, polarity := .supports, note := "Gaucher cells, the affected leukocytes, tend to accumulate primarily in the bone marrow, liver, spleen, and lungs, resulting in hepatosplenomegaly and cytopenias." },
    { pmid := 38355710, year := 2024, kind := .review, polarity := .supports, note := "After the buildup of glucocerebrosides, the macrophages infiltrate the liver, the bone marrow, and the spleen, leading to hepatosplenomegaly, cytopenia, and bone pain." },
    { pmid := 39574135, year := 2024, kind := .observational, polarity := .supports, note := "The infiltration of Gaucher’s cells in different organs such as the liver, spleen, bone marrow, and lung causes significant clinical manifestations in this disease such as hepatosplenomegaly, pancytopenia, skin pigmentation, neurological symptoms, osteoporosis, severe bone pain, and respiratory symptoms [2, 3]." },
    { pmid := 41181118, year := 2025, kind := .observational, polarity := .supports, note := "Thus, macrophage infiltration is observed in the liver, spleen, and bone marrow, contributing to hepatosplenomegaly, cytopenia, and lytic bone lesions." },
    { pmid := 41659982, year := 2025, kind := .observational, polarity := .supports, note := "This build-up of so-called Gaucher cells in the spleen, liver and bone marrow results in hepatosplenomegaly (HSM), bone lesions and pancytopenia (2)." }
  ]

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

def st_visceralReticuloendothelialInfiltration_abnormalityOfCoagulation : Statement where
  id := "st_visceralReticuloendothelialInfiltration_abnormalityOfCoagulation"
  text := "visceral reticuloendothelial infiltration raises abnormality of coagulation"
  claim := .effect s_visceralReticuloendothelialInfiltration .pos (.phenotype p_abnormalityOfCoagulation)
  evidence := [
    { pmid := 25386355, year := 2014, kind := .review, polarity := .supports, note := "Hemorrhagic diathesis is common in Gaucher patients and is caused by various abnormalities of the coagulation pathways, including platelet number and function, coagulation factors, and fibrinolysis. The visceromegaly caused by Gaucher cell infiltration contributes to abnormal production activation and consumption of coagulation factors." },
    { pmid := 32300455, year := 2019, kind := .observational, polarity := .supports, note := "Coagulation abnormalities in GD1 patients could be related to impaired factor production. Production of clotting factors by the liver may be deficient, due to Gaucher cell infiltration into that organ." }
  ]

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

def st_neuronalDysfunctionAndLoss_cerebralAtrophy : Statement where
  id := "st_neuronalDysfunctionAndLoss_cerebralAtrophy"
  text := "neuronal dysfunction and loss raises cerebral atrophy"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_cerebralAtrophy)
  evidence := [
    { pmid := 38694926, year := 2024, kind := .observational, polarity := .supports, note := "Cerebral atrophy, likely a consequence of neuron loss, contributes to dementia (Chiara et al., 2023)." },
    { pmid := 38975443, year := 2024, kind := .observational, polarity := .supports, note := "Hence, neurologists should be aware of XP as a possible cause of neuropsychiatric manifestations and diffuse cerebral atrophy (due to neurodegeneration) among young adults with a history of skin photosensitivity early in life." },
    { pmid := 39726013, year := 2024, kind := .review, polarity := .supports, note := "Progressive ventricular enlargement with generalized cerebral atrophy can be observed in the AD brain as the result of massive neuronal loss [21]." },
    { pmid := 41597211, year := 2026, kind := .review, polarity := .supports, note := "Neurodegeneration is primarily driven by the gradual deterioration of neuronal function, ultimately leading to cerebral atrophy and widespread systemic impairment [1,2]." },
    { pmid := 42433961, year := 2026, kind := .review, polarity := .supports, note := "Progressively decreased NAA on days 3 and 9, on the other hand, suggests persistent neuronal damage, which may have contributed to the development of cerebral atrophy described at later stages." },
    { pmid := 42711740, year := 2026, kind := .mechanistic, polarity := .supports, note := "This aggregation occurs alongside a pronounced state of cerebral atrophy, resulting from the massive loss of neurons and synapses [7]." }
  ]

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

def st_lysolipidReactiveBCellStimulation_increasedCirculatingImmunoglobulinConcentration : Statement where
  id := "st_lysolipidReactiveBCellStimulation_increasedCirculatingImmunoglobulinConcentration"
  text := "lysolipid-reactive b-cell stimulation raises increased circulating immunoglobulin concentration"
  claim := .effect s_lysolipidReactiveBCellStimulation .pos (.phenotype p_increasedCirculatingImmunoglobulinConcentration)
  evidence := [
    { pmid := 27441734, year := 2016, kind := .observational, polarity := .supports, note := "Lyso-GL1 specific NK T cells induce B cell proliferation resulting in hypergammaglobulinemia and anti-lipid antibodies (3–5)." },
    { pmid := 38474117, year := 2024, kind := .observational, polarity := .supports, note := "Our findings allow us to further hypothesize that hypergammaglobulinemia is observed in GD, not only due to the chronic inflammatory state of these patients, but also due to the chronic antigenic stimulation of the B lymphocytes caused by lyso-Gb1." }
  ]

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
    { pmid := 36499173, year := 2022, kind := .other, polarity := .supports, note := "It has been demonstrated that PD is characterized by an abnormal intraneuronal accumulation of α-synuclein (α-Syn) aggregates called Lewy bodies, which are considered to be responsible for the progression to tremors, rigidity, posture instability, akinesia, and cognitive impairment [1]." }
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

def st_spasticity_flexionContracture : Statement where
  id := "st_spasticity_flexionContracture"
  text := "progressive spasticity raises flexion contracture"
  claim := .effect p_spasticity .pos (.phenotype p_flexionContracture)
  evidence := [
    { pmid := 35248096, year := 2022, kind := .observational, polarity := .supports, note := "Neurological examination showed a spasticity in lower limbs in all patients leading to a progressive flexion contracture in six patients, associated with ataxia and tremor in three cases (CS1EA1, CS7, CS11), and neurological signs in one case (CS11, age 4)." },
    { pmid := 41562107, year := 2026, kind := .observational, polarity := .supports, note := "Patient 2 demonstrated a postoperative flexion contracture of 60°, identified as an outlier value, which was attributed to his upper motor neuron injury spasticity." }
  ]

def st_anemia_cardiomegaly : Statement where
  id := "st_anemia_cardiomegaly"
  text := "anemia raises cardiomegaly"
  claim := .effect p_anemia .pos (.phenotype p_cardiomegaly)
  evidence := [
    { pmid := 19672293, year := 2009, kind := .mechanistic, polarity := .supports, note := "The chronic anemia imposes biomechanical stress to the heart and results in cardiomegaly." },
    { pmid := 34095129, year := 2021, kind := .review, polarity := .supports, note := "Chronic anemia leads to cardiomegaly resulting from both hypertrophy and hyperplasia in adult zebrafish (Sun et al., 2009)." },
    { pmid := 37781491, year := 2023, kind := .observational, polarity := .supports, note := "Increased left ventricular performance results due to increased preload (Frank-Starling mechanism) and increased inotropic state associated with sympathetic activity.3 Chronic anemia leads to progressive cardiac enlargement and left ventricular hypertrophy due to volume overload which can be seen on thoracic x-ray or echocardiography (3-6)." },
    { pmid := 37781491, year := 2023, kind := .observational, polarity := .refutes, note := "In this study, there was no association between anemia and cardiomegaly based on either chest radiograph or echocardiography." },
    { pmid := 40760196, year := 2026, kind := .observational, polarity := .supports, note := "Hemolytic anemia can manifest as pallor and lead to cardiomegaly and fetal hydrops as seen in case 2." }
  ]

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

def st_decreasedTotalLeukocyteCount_recurrentRespiratoryInfections : Statement where
  id := "st_decreasedTotalLeukocyteCount_recurrentRespiratoryInfections"
  text := "decreased total leukocyte count raises recurrent respiratory infections"
  claim := .effect p_decreasedTotalLeukocyteCount .pos (.phenotype p_recurrentRespiratoryInfections)
  evidence := [
    { pmid := 41006981, year := 2025, kind := .observational, polarity := .supports, note := "Neutropenic children (absolute neutrophil count < 1500/µL) were included because even mild to moderate neutropenia, in the absence of oncologic disease, may impair innate immune defenses and predispose to recurrent respiratory tract infections." },
    { pmid := 41473619, year := 2025, kind := .observational, polarity := .supports, note := "Following this, he developed a persistent, unexplained neutropenia, leading to recurrent chest infections and oesophageal candidiasis." },
    { pmid := 41560002, year := 2026, kind := .observational, polarity := .supports, note := "Chronic neutropenia predisposes patients to an increased risk of recurrent respiratory infections, which may lead to meningitis and ulcers.[13] Akdogan et al reported that severe osteomyelitis has been documented in PN patients, leading to digit loss.[4] This condition has the potential to result in mortality due to complications from infection.[7] These complications emphasize the critical need for close monitoring, early intervention, and multidisciplinary care in PN patients." },
    { pmid := 41583705, year := 2026, kind := .observational, polarity := .supports, note := "1 Chronic neutropenia leads to recurrent sinopulmonary infections, often resulting in bronchiectasis." }
  ]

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

-- st_decreasedFetalMovement_micrognathia: no sound quote, no statement.

-- st_hydropsFetalis_fetalGrowthRestriction: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_decreasedFetalMovement : Statement where
  id := "st_neuronalDysfunctionAndLoss_decreasedFetalMovement"
  text := "neuronal dysfunction and loss raises decreased fetal movement"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_decreasedFetalMovement)
  evidence := [
    { pmid := 27364156, year := 2016, kind := .mechanistic, polarity := .supports, note := "Reduced fetal movement in utero due to myopathic processes, motor neuron degeneration, vascular compromise, and abnormal skeletal or connective tissue development, limited space in the uterus, maternal illness, or toxin exposure can lead to multiple congenital contractures [10]." }
  ]

-- st_hydropsFetalis_decreasedFetalMovement: no sound quote, no statement.

def st_hydropsFetalis_prematureBirth : Statement where
  id := "st_hydropsFetalis_prematureBirth"
  text := "hydrops fetalis raises premature birth"
  claim := .effect p_hydropsFetalis .pos (.phenotype p_prematureBirth)
  evidence := [
    { pmid := 40926891, year := 2025, kind := .observational, polarity := .supports, note := "In collaboration with the neonatal intensive care team, the patient, and her partner, we reviewed the options for continued treatment with repeat fetal intervention versus planned preterm delivery. Ultimately, a plan was made for delivery at 34 weeks' gestation due to progressive fetal hydrops despite fetal interventions, risk for in-utero fetal demise, and concern for potential development of maternal complications." }
  ]

def st_polyhydramnios_prematureBirth : Statement where
  id := "st_polyhydramnios_prematureBirth"
  text := "polyhydramnios raises premature birth"
  claim := .effect p_polyhydramnios .pos (.phenotype p_prematureBirth)
  evidence := [
    { pmid := 40002616, year := 2025, kind := .review, polarity := .supports, note := "Secondary involvement of extra-fetal fluids (e.g., polyhydramnios) can result in preterm birth, which occurs in 2/3 of cases [2,6,7]." },
    { pmid := 42430281, year := 2026, kind := .observational, polarity := .supports, note := "Severe polyhydramnios, defined by an Amniotic Fluid Index (AFI) ≥35 cm, may result in maternal intolerance due to abdominal distension and dyspnea or precipitate regular uterine contractions, thereby increasing the risk of preterm birth, preterm premature rupture of membranes (PPROM), and even spontaneous placental abruption – complications that are associated with increased perinatal mortality [4, 6–9, 12]." }
  ]

def st_hydropsFetalis_pulmonaryHypoplasia : Statement where
  id := "st_hydropsFetalis_pulmonaryHypoplasia"
  text := "hydrops fetalis raises pulmonary hypoplasia"
  claim := .effect p_hydropsFetalis .pos (.phenotype p_pulmonaryHypoplasia)
  evidence := [
    { pmid := 30819764, year := 2019, kind := .observational, polarity := .supports, note := "Severe fetal hydrops with pleural effusions or extreme cardiomegaly also may result in secondary pulmonary hypoplasia (Delgado-Peña et al. 2016), and, as noted above, previous authors have suggested that the pulmonary hypoplasia seen in some patients with early-onset disease from variants in AARS2 is secondary to cardiomegaly." },
    { pmid := 36225415, year := 2022, kind := .observational, polarity := .supports, note := "The aim of the treatment is to prevent or attenuate fetal lung hypoplasia and/or circulatory impairment due to hydrothorax or hydrops." }
  ]

def st_decreasedFetalMovement_pulmonaryHypoplasia : Statement where
  id := "st_decreasedFetalMovement_pulmonaryHypoplasia"
  text := "decreased fetal movement raises pulmonary hypoplasia"
  claim := .effect p_decreasedFetalMovement .pos (.phenotype p_pulmonaryHypoplasia)
  evidence := [
    { pmid := 20691848, year := 2010, kind := .review, polarity := .supports, note := "Hence, failure of FBM in CDH may also contribute to lung hypoplasia. Experimental FBM abolition by phrenic nerve section is associated with lung hypoplasia (Miller et al., 1993)." },
    { pmid := 40144631, year := 2025, kind := .observational, polarity := .supports, note := "Pulmonary hypoplasia, a hallmark feature of PSS, is typically attributed to fetal akinesia and oligohydramnios, both of which are central to its pathophysiology." },
    { pmid := 42353834, year := 2026, kind := .review, polarity := .supports, note := "Reduced fetal motion leads to relatively uniform clinical manifestations, known as the fetal akinesia deformation sequence (FADS), which is characterized by craniofacial anomalies, pulmonary hypoplasia, growth restriction, and contractures." }
  ]

def st_decreasedFetalMovement_arthrogryposisMultiplexCongenita : Statement where
  id := "st_decreasedFetalMovement_arthrogryposisMultiplexCongenita"
  text := "decreased fetal movement raises arthrogryposis multiplex congenita"
  claim := .effect p_decreasedFetalMovement .pos (.phenotype p_arthrogryposisMultiplexCongenita)
  evidence := [
    { pmid := 42353834, year := 2026, kind := .review, polarity := .supports, note := "Arthrogryposis multiplex congenita (AMC) is a diverse group of conditions characterized by multiple joint contractures. Although individually rare, these disorders are estimated to affect 1 in 3000-5000 live births. Their common pathophysiological mechanism is fetal akinesia, a sustained reduction of fetal movement that may arise from intrinsic disturbances-such as central nervous system malformations, motor neuronopathies, neuropathies, neuromuscular junction defects, congenital myopathies, muscular dystrophies, or metabolic diseases-or from extrinsic factors including uterine constraint, maternal illness, infections, or toxic exposures." },
    { pmid := 42614726, year := 2026, kind := .observational, polarity := .supports, note := "Arthrogryposis multiplex congenita (AMC) refers to a heterogeneous group of conditions characterized by multiple, congenital, nonprogressive joint contractures [1]. Reduced fetal movement is the common pathogenic pathway and may lead to contractures accompanied by secondary abnormalities of the muscles and periarticular tissues." },
    { pmid := 43035101, year := 2026, kind := .observational, polarity := .supports, note := "AMC is thought to be an end result of decreased fetal movement in-utero that can be secondary to extrinsic (e.g. maternal teratogen exposure, infections, uterine constraint, maternal myasthenia gravis) or intrinsic (e.g. abnormality in the fetal central or peripheral nervous system, neuromuscular junction, muscle, bones, connective tissue or tendons) causes." },
    { pmid := 43144224, year := 2026, kind := .review, polarity := .supports, note := "Fowler first established the link between AMC and nervous system pathology, demonstrating that impaired fetal movement is the central pathogenic mechanism driving contractures, muscle hypoplasia, and skeletal deformity [1]." }
  ]

def st_mitralValveCalcification_mitralRegurgitation : Statement where
  id := "st_mitralValveCalcification_mitralRegurgitation"
  text := "mitral valve calcification raises mitral regurgitation"
  claim := .effect p_mitralValveCalcification .pos (.phenotype p_mitralRegurgitation)
  evidence := [
    { pmid := 43003702, year := 2026, kind := .review, polarity := .supports, note := "Mitral annular calcification (MAC) is a chronic, progressive, and degenerative process characterized by calcium deposition along the mitral annulus. This leads to stiffening and distortion of normal mitral annular architecture and ultimately MAC-related valvular dysfunction, which can manifest as mitral stenosis, mitral regurgitation, or mixed valvular disease." }
  ]

def st_gba1Mutation_aorticValveCalcification : Statement where
  id := "st_gba1Mutation_aorticValveCalcification"
  text := "gba1 mutation raises aortic valve calcification"
  claim := .effect s_gba1Mutation .pos (.phenotype p_aorticValveCalcification)
  evidence := [
    { pmid := 30410382, year := 2018, kind := .observational, polarity := .supports, note := "The main distinguishing feature of D409H mutation is that it leads to calcification of the aorta and mitral and aortic valves, as illustrated above." }
  ]

def st_gba1Mutation_mitralValveCalcification : Statement where
  id := "st_gba1Mutation_mitralValveCalcification"
  text := "gba1 mutation raises mitral valve calcification"
  claim := .effect s_gba1Mutation .pos (.phenotype p_mitralValveCalcification)
  evidence := [
    { pmid := 30410382, year := 2018, kind := .observational, polarity := .supports, note := "The main distinguishing feature of D409H mutation is that it leads to calcification of the aorta and mitral and aortic valves, as illustrated above." }
  ]

-- st_gba1Mutation_vascularCalcification: no sound quote, no statement.

def st_gba1Mutation_calcificationOfTheAorta : Statement where
  id := "st_gba1Mutation_calcificationOfTheAorta"
  text := "gba1 mutation raises calcification of the aorta"
  claim := .effect s_gba1Mutation .pos (.phenotype p_calcificationOfTheAorta)
  evidence := [
    { pmid := 30410382, year := 2018, kind := .observational, polarity := .supports, note := "The main distinguishing feature of D409H mutation is that it leads to calcification of the aorta and mitral and aortic valves, as illustrated above." },
    { pmid := 41527340, year := 2026, kind := .review, polarity := .supports, note := "Of note, the most consistent genotype/phenotype correlation is type 3c GD due to homozygosity of D409H (p.Asp448His) mutation with a distinctive course of relatively mild neurological symptoms, hydrocephalus, mild to moderate organomegaly but striking cardiac phenotype involving progressive calcification of valves and aorta associated with non‐atheromatous coronary artery disease that can lead to sudden death despite otherwise adequate systemic ERT." }
  ]

def st_decreasedFetalMovement_highPalate : Statement where
  id := "st_decreasedFetalMovement_highPalate"
  text := "decreased fetal movement raises high palate"
  claim := .effect p_decreasedFetalMovement .pos (.phenotype p_highPalate)
  evidence := [
    { pmid := 42383519, year := 2026, kind := .review, polarity := .supports, note := "The facial malformation, high‐arched palate, and joint contractures observed in patients with RAPSN mutations are all thought to result from lack of fetal movement, presumably due to failed neuromuscular transmission at critical stages in fetal development." }
  ]

-- st_decreasedFetalMovement_retrognathia: no sound quote, no statement.

def st_decreasedFetalMovement_thoracicHypoplasia : Statement where
  id := "st_decreasedFetalMovement_thoracicHypoplasia"
  text := "decreased fetal movement raises thoracic hypoplasia"
  claim := .effect p_decreasedFetalMovement .pos (.phenotype p_thoracicHypoplasia)
  evidence := [
    { pmid := 31662930, year := 2019, kind := .observational, polarity := .supports, note := "Prenatal sonographic findings of fetal akinesia include lack of extremity motions, persistent abnormal posture of the extremities, polyhydramnios due to decreased fetal swallowing, thorax hypoplasia due to absent fetal breathing, and fetal hydrops [1]." }
  ]

def st_feedingDifficulties_decreasedBodyWeight : Statement where
  id := "st_feedingDifficulties_decreasedBodyWeight"
  text := "feeding difficulties raises decreased body weight"
  claim := .effect p_feedingDifficulties .pos (.phenotype p_decreasedBodyWeight)
  evidence := [
    { pmid := 34075211, year := 2021, kind := .observational, polarity := .supports, note := "Other medical problems were severe progressive neuromuscular scoliosis (Fig. 2A), bilateral hip dysplasia with luxation, drooling with excessive tenacious stringy mucus, and severe feeding difficulties requiring gastric tube feeding and resulting in low body weight (age 18: length 165 cm, −2.6 SD; weight 39.5 kg, weight-for-length −3.1 SD; head circumference 54 cm, −1.9 SD)." },
    { pmid := 36339399, year := 2022, kind := .review, polarity := .supports, note := "In infancy, persistent hypotonia is accompanied by feeding problems, lethargy, and poor suck, often resulting in low body weight (33, 35)." },
    { pmid := 37415604, year := 2023, kind := .observational, polarity := .supports, note := "Our patient underwent a gastrostomy because CMD1A cases tend to develop feeding difficulties due to difficulty mastication and dysphagia, which can contribute to low weight and recurrent chest infections as a consequence of bronchial aspirations (Philpot et al., 1999)." },
    { pmid := 41577671, year := 2026, kind := .observational, polarity := .supports, note := "Eight patients suffered from feeding difficulties, with the need for a gastrointestinal tube during infancy for six of them, resulting in growth delay or low weight." }
  ]

def st_cerebralAtrophy_dementia : Statement where
  id := "st_cerebralAtrophy_dementia"
  text := "cerebral atrophy raises dementia"
  claim := .effect p_cerebralAtrophy .pos (.phenotype p_dementia)
  evidence := [
    { pmid := 21816039, year := 2011, kind := .review, polarity := .supports, note := "As in AD, mixed forms of dementia due to cortical atrophy and vascular lesions frequently occur in neurospirochetoses [29,63], further strengthening the coherence of the association." },
    { pmid := 31074810, year := 2019, kind := .observational, polarity := .supports, note := "Brain atrophy and vascular lesions contribute to dementia and mild cognitive impairment (MCI) in clinical referral populations." },
    { pmid := 38694926, year := 2024, kind := .observational, polarity := .supports, note := "Cerebral atrophy, likely a consequence of neuron loss, contributes to dementia (Chiara et al., 2023)." }
  ]

def st_dysphagia_anorexia : Statement where
  id := "st_dysphagia_anorexia"
  text := "dysphagia raises anorexia"
  claim := .effect p_dysphagia .pos (.phenotype p_anorexia)
  evidence := [
    { pmid := 27681828, year := 1996, kind := .review, polarity := .supports, note := "Dysphagia may result in anorexia, weight loss, protein-energy malnutrition, and vitamin and mineral deficiencies." },
    { pmid := 39082045, year := 2024, kind := .observational, polarity := .supports, note := "His mother was subsequently found to have ptosis, dry eyes, and anorexia due to dysphagia, thus suggesting a probable family history." }
  ]

def st_seizures_apnea : Statement where
  id := "st_seizures_apnea"
  text := "seizure raises apnea"
  claim := .effect p_seizures .pos (.phenotype p_apnea)
  evidence := [
    { pmid := 37535709, year := 2023, kind := .mechanistic, polarity := .supports, note := "Initial severe seizures led to ictal and postictal apneas and transient decreases in breathing frequency, ventilatory drive, breath-to-breath variability, and brief hypoventilation." },
    { pmid := 37788112, year := 2023, kind := .observational, polarity := .supports, note := "Our results indicate that amygdala seizures can cause postictal apnea." }
  ]

def st_dysphagia_cough : Statement where
  id := "st_dysphagia_cough"
  text := "dysphagia raises cough"
  claim := .effect p_dysphagia .pos (.phenotype p_cough)
  evidence := [
    { pmid := 16967713, year := 2006, kind := .review, polarity := .supports, note := "A slowed ability to eat a meal, loss of salivary control with drooling, episodic coughing, and choking and nasal regurgitation occurred due to the dysphagia." }
  ]

def st_feedingDifficulties_growthDelay : Statement where
  id := "st_feedingDifficulties_growthDelay"
  text := "feeding difficulties raises growth delay"
  claim := .effect p_feedingDifficulties .pos (.phenotype p_growthDelay)
  evidence := [
    { pmid := 7324572, year := 1981, kind := .observational, polarity := .supports, note := "Feeding problems due to recurrent fistulae have led to growth retardation in another patient, while a third patient has regurgitation symptoms." },
    { pmid := 19812589, year := 2010, kind := .observational, polarity := .supports, note := "Advances in neonatal intensive care have increased survival along with the consequences of airway and digestive morbidities as well as increased resource usage to improve quality of life.1, 2, 3 Inadequate feeding capabilities in premature infants often lead to poor nutritional status and growth failure with their consequences on the subsequent stages of growth and neurodevelopmental milestones.4 Although the prevalence of feeding difficulties in premature infants is well recognized, the nature of feeding milestones including the timeline for acquisition of independent swallowing abilities as well as the impact of co-morbidity factors influencing these skills among premature neonates has not been well described." },
    { pmid := 24942262, year := 2014, kind := .observational, polarity := .supports, note := "Similarly, gastrointestinal issues such as constipation, reflux, and feeding difficulties remained prevalent [7,8] and may contribute to poor growth [11]." },
    { pmid := 26512256, year := 2015, kind := .review, polarity := .supports, note := "KS patients are typically born with normal growth parameters, but fail to thrive during infancy and show postnatal growth retardation because of feeding problems caused by poorly coordinated sucking and swallowing, as well as gastroesophageal reflux in some patients5)." },
    { pmid := 32674427, year := 2020, kind := .review, polarity := .supports, note := "Children with non-IgE-GI-FA can experience poor growth, which may be attributed to increased losses due to intestinal malabsorption and/or to limited food intake due to feeding difficulties, which are found in up to 30% of these patients [64,168]." },
    { pmid := 33805950, year := 2021, kind := .review, polarity := .supports, note := "Kabuki syndrome patients frequently present with poor feeding and nutrition, which leads to poor growth." },
    { pmid := 40452674, year := 2025, kind := .review, polarity := .supports, note := "Other clinical features reported in A-T include oral feeding problems, hypothyroidism, and gonadal failure, which cause low body weight with myopenia, altered body composition, and general growth failure [5]." },
    { pmid := 41577671, year := 2026, kind := .observational, polarity := .supports, note := "Eight patients suffered from feeding difficulties, with the need for a gastrointestinal tube during infancy for six of them, resulting in growth delay or low weight." }
  ]

def st_anemia_growthDelay : Statement where
  id := "st_anemia_growthDelay"
  text := "anemia raises growth delay"
  claim := .effect p_anemia .pos (.phenotype p_growthDelay)
  evidence := [
    { pmid := 10025873, year := 1998, kind := .mechanistic, polarity := .supports, note := "In addition, body growth suppression, presumed to be due to anemia and/or intussusception as a consequence of numerous polyps in the intestine, was alleviated." },
    { pmid := 24275591, year := 2013, kind := .mechanistic, polarity := .supports, note := "A major clinical feature of patients with thalassemia is growth retardation due to anemia, therefore, the hematological parameters, weanling weight and post-weanling weight of pups obtained from vitrified warmed embryo transfers were studied for the first time in this report." },
    { pmid := 27478602, year := 2016, kind := .review, polarity := .supports, note := "In children with CKD the risk factors that contribute to impaired growth include: malnutrition, metabolic acidosis, mineral and bone disorders, anaemia, and fluid and electrolyte abnormalities [48–51]." },
    { pmid := 35928543, year := 2022, kind := .review, polarity := .supports, note := "The pathogenesis of growth failure is multifactorial. Key contributing factors to stunted growth in patients with TM include chronic anemia, transfusion-related iron overload, and chelation toxicity." }
  ]

end BioLean.Diseases.GaucherDisease
