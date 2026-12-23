import BioLean
import BioLean.Lib.Diseases.AtypicalHemolyticUremicSyndrome.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/atypical_hemolytic_uremic_syndrome/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AtypicalHemolyticUremicSyndrome

def st_lossOfSurfaceComplementRegulation_alternativeComplementPathwayDysregulation : Statement where
  id := "st_lossOfSurfaceComplementRegulation_alternativeComplementPathwayDysregulation"
  text := "negative regulation of complement activation, alternative pathway lowers alternative complement pathway dysregulation"
  claim := .effect s_lossOfSurfaceComplementRegulation .neg (.phenotype s_alternativeComplementPathwayDysregulation)
  evidence := [
    { pmid := 42433350, year := 2026, kind := .review, polarity := .supports, note := "Recent studies have highlighted that impaired CFH-mediated regulation of the alternative pathway promotes excessive complement activation and endothelial injury, providing a mechanistic basis for complement dysregulation in pregnancy complications including preeclampsia (16)." }
  ]

def st_gainOfFunctionC3ConvertaseActivity_alternativeComplementPathwayDysregulation : Statement where
  id := "st_gainOfFunctionC3ConvertaseActivity_alternativeComplementPathwayDysregulation"
  text := "gain-of-function c3 convertase activity raises alternative complement pathway dysregulation"
  claim := .effect s_gainOfFunctionC3ConvertaseActivity .pos (.phenotype s_alternativeComplementPathwayDysregulation)
  evidence := [
    { pmid := 17182750, year := 2007, kind := .other, polarity := .supports, note := "Functional analyses demonstrated that F286L and K323E aHUS-associated BF mutations are gain-of-function mutations that result in enhanced formation of the C3bBb convertase or increased resistance to inactivation by complement regulators." }
  ]

def st_dgkeLossAndProthromboticEndothelialSignaling_plateletAggregationAndMicrothrombusFormation : Statement where
  id := "st_dgkeLossAndProthromboticEndothelialSignaling_plateletAggregationAndMicrothrombusFormation"
  text := "ATP-dependent diacylglycerol kinase activity lowers platelet aggregation and microthrombus formation"
  claim := .effect s_dgkeLossAndProthromboticEndothelialSignaling .neg (.process s_plateletAggregationAndMicrothrombusFormation)
  evidence := [
    { pmid := 23542698, year := 2013, kind := .observational, polarity := .supports, note := "Arachidonic acid-containing diacylglycerols (DAG) activate protein kinase C (PKC), which promotes thrombosis, and DGKE normally inactivates DAG signaling. We infer that loss of DGKE function results in a prothrombotic state." }
  ]

def st_alternativeComplementPathwayDysregulation_macMediatedEndothelialActivation : Statement where
  id := "st_alternativeComplementPathwayDysregulation_macMediatedEndothelialActivation"
  text := "alternative complement pathway dysregulation raises mac-mediated endothelial activation"
  claim := .effect s_alternativeComplementPathwayDysregulation .pos (.process s_macMediatedEndothelialActivation)
  evidence := [
    { pmid := 42609724, year := 2026, kind := .review, polarity := .supports, note := "Deposited C3b sustains factor B/D-dependent alternative pathway amplification, generating C5a and C5b-9 that drive leukocyte recruitment, mesangial/endothelial activation, and downstream injury culminating in proteinuria and tubulointerstitial fibrosis." },
    { pmid := 42953245, year := 2026, kind := .observational, polarity := .supports, note := "CFH normally regulates the alternative complement pathway by limiting complement activation on host cell surfaces; loss or dysfunction of CFH-mediated regulation can result in uncontrolled complement activation, endothelial injury, and subsequent TMA." },
    { pmid := 42973488, year := 2026, kind := .observational, polarity := .supports, note := "Excessive generation of C3b in the setting of inadequate regulation promotes formation of C3 and C5 convertases, culminating in membrane attack complex deposition on endothelial surfaces (4, 9)." }
  ]

def st_macMediatedEndothelialActivation_plateletAggregationAndMicrothrombusFormation : Statement where
  id := "st_macMediatedEndothelialActivation_plateletAggregationAndMicrothrombusFormation"
  text := "mac-mediated endothelial activation raises platelet aggregation and microthrombus formation"
  claim := .effect s_macMediatedEndothelialActivation .pos (.process s_plateletAggregationAndMicrothrombusFormation)
  evidence := [
    { pmid := 42292849, year := 2026, kind := .review, polarity := .supports, note := "Unregulated complement activation leads to excessive generation of C5 convertase and formation of the membrane attack complex (MAC), resulting in endothelial damage and microvascular thrombosis (Fakhouri et al., 2017b; Raina et al., 2019)." },
    { pmid := 42973488, year := 2026, kind := .observational, polarity := .supports, note := "Excessive generation of C3b in the setting of inadequate regulation promotes formation of C3 and C5 convertases, culminating in membrane attack complex deposition on endothelial surfaces (4, 9). This leads to endothelial swelling, loss of antithrombotic integrity, platelet activation, and microvascular thrombosis (2, 4)." }
  ]

def st_plateletAggregationAndMicrothrombusFormation_renalMicrovascularThrombosis : Statement where
  id := "st_plateletAggregationAndMicrothrombusFormation_renalMicrovascularThrombosis"
  text := "platelet aggregation and microthrombus formation raises renal microvascular thrombosis"
  claim := .effect s_plateletAggregationAndMicrothrombusFormation .pos (.process s_renalMicrovascularThrombosis)
  evidence := [
    { pmid := 26074922, year := 2015, kind := .review, polarity := .supports, note := "Atypical hemolytic uremic syndrome is a renal thrombotic microangiopathy disease, characterized by glomerular microvascular endothelial cells activation and damage, leading to microthrombi formation and mechanical hemolysis (206)." },
    { pmid := 41064627, year := 2025, kind := .observational, polarity := .supports, note := "Atypical hemolytic uremic syndrome (aHUS) is a condition characterized by hemolytic anemia, thrombocytopenia, and renal failure resulting from the formation of platelet thrombi in the microcirculation of the kidneys and other organs [1]." },
    { pmid := 41089390, year := 2025, kind := .observational, polarity := .supports, note := "This process damages endothelial cells and promotes a procoagulant state, inducing platelet deposition and resulting in microthrombi within the renal microvasculature that determines disease severity (10)." }
  ]

def st_plateletAggregationAndMicrothrombusFormation_systemicTMAAndExtrarenalOrganInvolvement : Statement where
  id := "st_plateletAggregationAndMicrothrombusFormation_systemicTMAAndExtrarenalOrganInvolvement"
  text := "platelet aggregation and microthrombus formation raises systemic tma and extrarenal organ involvement"
  claim := .effect s_plateletAggregationAndMicrothrombusFormation .pos (.phenotype s_systemicTMAAndExtrarenalOrganInvolvement)
  evidence := [
    { pmid := 32204691, year := 2020, kind := .observational, polarity := .supports, note := "Fig. 1a Ultrasound of the small intestine showing dilated intestinal loop and wall thickening (yellow arrow) as well as signs of intussusception (red arrow). b Contrast-enhanced computer tomography of the abdomen showing extensive wall thickening of the small intestine (yellow arrows) and short-segment invaginations. c Esophagogastroduodenoscopy showing fresh blood in the small intestine with no clear source of bleeding. d Biopsy was taken from the small intestine. e,f HE staining of the duodenal biopsy showing thrombotic microangiopathy with fibrin insudation in the vascular wall, endothelial swelling and fresh microthrombi leading to lumen obliteration (f shows magnification of marked area in e). g,h HE staining of the kidney transplant showing severe granulocytic-purulent and lymphoplasmatic interstitial nephritis. h In addition, signs of preglomerular arterial thrombotic microangiopathy in an artery with “onion-skin” lesion and entrapped erythrocytes and fragmentocytes" },
    { pmid := 32461141, year := 2020, kind := .review, polarity := .supports, note := "Studies done by our group on atypical hemolytic uremic syndrome (aHUS) and thrombotic thrombocytopenic purpura (TTP)—rare thrombotic microangiopathies characterized by extensive formation of thrombi in the microcirculation of the kidney, brain, and other organs—contributed to highlighting the role of C5 activation products in microvascular thrombosis." },
    { pmid := 32944483, year := 2020, kind := .observational, polarity := .supports, note := "The increased production of end products of the alternative complement pathway, like C5b-9, leads to endothelial damage and subsequent microvascular thrombosis in organs such as the kidneys, heart, and brain, leading to complications such as renal failure, seizures, encephalopathy, and cardiomyopathy [2, 5, 9]." },
    { pmid := 34317581, year := 2021, kind := .observational, polarity := .supports, note := "A skin biopsy was performed and showed microthrombi within the small vessels in the papillary dermis (Figure 3)." },
    { pmid := 35733482, year := 2022, kind := .observational, polarity := .supports, note := "The proposed mechanism is the overactivation of the complement pathway, which results in endothelial damage leading to the formation of the platelets and fibrin microthrombi in the vessels, which subsequently leads to hemolytic anemia, thrombocytopenia, and ischemia, causing multiorgan damage, including acute renal injury [9]." },
    { pmid := 37147581, year := 2023, kind := .observational, polarity := .supports, note := "Cystoscopy of bladder reveals haemorrhagic cystitis and petechiae from microthrombi" },
    { pmid := 38115241, year := 2023, kind := .observational, polarity := .supports, note := "Moreover, a previously unknown role for complement, particularly C5a in ANCA-induced neutrophil activation has been recently suggested.[16,67–70] Interestingly, abnormal cAP activation is also a cardinal feature of TMA, and the hallmark of the aHUS.[13] These defects are either inherited, acquired, or a combination of the two, and they result in chronic, uncontrolled activation of the complement system.[60,71–73] This leads to platelet, leukocyte, and endothelial-cell activation and ultimately to systemic thrombotic microangiopathy.[60,62,63,74–76]" },
    { pmid := 40722309, year := 2025, kind := .review, polarity := .supports, note := "Neurological complications such as posterior reversible encephalopathy syndrome (PRES) and seizures, cardiac involvement from microvascular thrombosis, and intestinal ischemia have all been documented in aHUS [17]." },
    { pmid := 42180719, year := 2026, kind := .observational, polarity := .supports, note := "However, histopathology of both renal and pancreatic tissues demonstrated microvascular thrombosis and endothelial injury, pointing to a systemic TMA process." },
    { pmid := 42973488, year := 2026, kind := .observational, polarity := .supports, note := "Histopathology showed microvascular thrombosis, confirming cutaneous TMA rather than nonspecific inflammatory blistering or infection-related necrosis." }
  ]

def st_plateletAggregationAndMicrothrombusFormation_thrombocytopenia : Statement where
  id := "st_plateletAggregationAndMicrothrombusFormation_thrombocytopenia"
  text := "platelet aggregation and microthrombus formation raises thrombocytopenia"
  claim := .effect s_plateletAggregationAndMicrothrombusFormation .pos (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 33214651, year := 2021, kind := .review, polarity := .supports, note := "With platelet hyperactivation, apoptosis and increased thrombus formation, platelet clearance and consumption are higher, leading to thrombocytopenia." },
    { pmid := 34824200, year := 2021, kind := .review, polarity := .supports, note := "Subsequent induction of calcium influx promote activation of αIIbβ3 on platelets, together with specific binding to a platelet receptor or fibrinogen facilitated by histone, were responsible for the formation of large platelet aggregates that cause profound thrombocytopenia." },
    { pmid := 42942177, year := 2026, kind := .review, polarity := .supports, note := "The massive consumption of platelets within these microthrombi generates severe thrombocytopenia, often with a platelet count < 20,000/µL." }
  ]

-- st_systemicTMAAndExtrarenalOrganInvolvement_diarrhea: no sound quote, no statement.

def st_systemicTMAAndExtrarenalOrganInvolvement_seizures : Statement where
  id := "st_systemicTMAAndExtrarenalOrganInvolvement_seizures"
  text := "systemic tma and extrarenal organ involvement raises seizure"
  claim := .effect s_systemicTMAAndExtrarenalOrganInvolvement .pos (.phenotype p_seizures)
  evidence := [
    { pmid := 21902819, year := 2011, kind := .review, polarity := .supports, note := "Extra renal manifestations are observed in 20% of patients [17,18]. The most frequent is CNS involvement (10% of patients) manifested by irritability, drowsiness, seizures, diplopia, cortical blindness, hemiparesis or hemiplegia, stupor, coma." }
  ]

-- st_systemicTMAAndExtrarenalOrganInvolvement_stroke: no sound quote, no statement.

def st_renalMicrovascularThrombosis_acuteKidneyInjury : Statement where
  id := "st_renalMicrovascularThrombosis_acuteKidneyInjury"
  text := "renal microvascular thrombosis raises acute kidney injury"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_acuteKidneyInjury)
  evidence := [
    { pmid := 42871604, year := 2026, kind := .observational, polarity := .supports, note := "It is characterized by thrombocytopenia, microangiopathic hemolytic anemia (MAHA), and end‐organ damage, with acute kidney injury (AKI) being a prominent feature due to the pronounced susceptibility of glomerular circulation to endothelial damage and occlusion [1]." }
  ]

def st_renalMicrovascularThrombosis_endStageRenalDisease : Statement where
  id := "st_renalMicrovascularThrombosis_endStageRenalDisease"
  text := "renal microvascular thrombosis raises stage 5 chronic kidney disease"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_endStageRenalDisease)
  evidence := [
    { pmid := 26082779, year := 2015, kind := .review, polarity := .supports, note := "The aHUS is a rare thrombotic microangiopathy that predominates in the kidney. Without appropriate treatment, it leads to end stage renal disease in approximately 60% of patients (313, 314)." }
  ]

def st_renalMicrovascularThrombosis_proteinuria : Statement where
  id := "st_renalMicrovascularThrombosis_proteinuria"
  text := "renal microvascular thrombosis raises proteinuria"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_proteinuria)
  evidence := [
    { pmid := 43018434, year := 2026, kind := .observational, polarity := .supports, note := "Significant proteinuria in GMA is associated with concurrent podocyte and glomerular endothelial cell injury. Ultrastructural findings, subendothelial lipoprotein accumulation, and reduced GBM proteoglycan staining indicate that endothelial barrier dysfunction, alongside podocyte injury, contributes critically to nephrotic-range proteinuria in GMA." }
  ]

-- st_renalMicrovascularThrombosis_hematuria: no sound quote, no statement.

def st_renalMicrovascularThrombosis_hypertension : Statement where
  id := "st_renalMicrovascularThrombosis_hypertension"
  text := "renal microvascular thrombosis raises hypertension"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_hypertension)
  evidence := [
    { pmid := 21902819, year := 2011, kind := .review, polarity := .supports, note := "Arterial hypertension is frequent and often severe, due both to volume overload in case of oliguria/anuria and to hyperreninemia secondary to renal TMA." }
  ]

def st_renalMicrovascularThrombosis_microangiopathicHemolyticAnemia : Statement where
  id := "st_renalMicrovascularThrombosis_microangiopathicHemolyticAnemia"
  text := "renal microvascular thrombosis raises microangiopathic hemolytic anemia"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_microangiopathicHemolyticAnemia)
  evidence := [
    { pmid := 41988548, year := 2026, kind := .observational, polarity := .supports, note := "Microangiopathic haemolytic anaemia (MAHA) is a condition defined by the fragmentation of red blood cells due to their passage through constricted or obstructed small blood vessels. This phenomenon occurs secondary to intravascular platelet-fibrin thromboses within the microvasculature, which shear circulating erythrocytes and produce characteristic schistocytes on blood smear[1]." }
  ]

def st_renalMicrovascularThrombosis_schistocytosis : Statement where
  id := "st_renalMicrovascularThrombosis_schistocytosis"
  text := "renal microvascular thrombosis raises schistocytosis"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_schistocytosis)
  evidence := [
    { pmid := 42529101, year := 2026, kind := .observational, polarity := .supports, note := "Excessive complement activation damages endothelial cells, resulting in vascular swelling, detachment, and microvascular thrombosis. Passage of erythrocytes through these injured vessels causes mechanical fragmentation, producing schistocytes and Coombs-negative hemolytic anemia." }
  ]

-- st_renalMicrovascularThrombosis_reducedHaptoglobin: no sound quote, no statement.

-- st_systemicTMA_bloodAbnormality: no sound quote, no statement.

def st_systemicTMA_maha : Statement where
  id := "st_systemicTMA_maha"
  text := "systemic thrombotic microangiopathy raises microangiopathic hemolytic anemia"
  claim := .effect s_systemicTMAAndExtrarenalOrganInvolvement .pos (.phenotype p_microangiopathicHemolyticAnemia)
  evidence := [
    { pmid := 41988548, year := 2026, kind := .observational, polarity := .supports, note := "Microangiopathic haemolytic anaemia (MAHA) is a condition defined by the fragmentation of red blood cells due to their passage through constricted or obstructed small blood vessels. This phenomenon occurs secondary to intravascular platelet-fibrin thromboses within the microvasculature, which shear circulating erythrocytes and produce characteristic schistocytes on blood smear[1]." }
  ]

def st_systemicTMA_thrombocytopenia : Statement where
  id := "st_systemicTMA_thrombocytopenia"
  text := "systemic thrombotic microangiopathy raises thrombocytopenia"
  claim := .effect s_systemicTMAAndExtrarenalOrganInvolvement .pos (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 42942177, year := 2026, kind := .review, polarity := .supports, note := "From a laboratory perspective, at the time of initial presentation to medical care, the laboratory findings reveal the direct consequences of systemic microthrombosis: platelet consumption, mechanical intravascular hemolysis, and, variably, ischemic organ involvement [46]. Modern criteria define this hematological syndrome by the following characteristic abnormalities:•Consumptive thrombocytopenia: It is usually profound, with the literature considering a platelet count < 30 × 109/L to be typical [46]; in severe cases, values may be even lower, with a platelet count of 9 × 109/L reported at presentation in a recent case of iTTP [3]." }
  ]

def st_aki_metabolismAbnormality : Statement where
  id := "st_aki_metabolismAbnormality"
  text := "acute kidney injury raises abnormality of metabolism or homeostasis"
  claim := .effect p_acuteKidneyInjury .pos (.phenotype p_metabolismAbnormality)
  evidence := [
    { pmid := 43026548, year := 2026, kind := .review, polarity := .supports, note := "Acute kidney injury (AKI) affects up to 50% of critically ill patients and is frequently complicated by severe metabolic derangements, requiring the initiation of replacement therapy (RRT) in 10-15% of cases." }
  ]

def st_renalTMA_anemia : Statement where
  id := "st_renalTMA_anemia"
  text := "renal microvascular thrombosis raises anemia"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_anemia)
  evidence := [
    { pmid := 42694968, year := 2026, kind := .observational, polarity := .supports, note := "Anemia in RL‑TMA differs from the acute microangiopathic hemolysis seen in systemic thrombotic microangiopathy and is more likely to be a multifactorial, chronic condition driven by the following mechanisms: (1) Chronic inflammation upregulates hepcidin, leading to functional iron deficiency and directly inhibiting erythropoietin (EPO) production and response;25,26 (2) TMA-associated microvascular endothelial damage may impair the peritubular microcirculation and interstitial fibroblasts early in the disease course, resulting in erythropoietin production failure and contributing to anemia that occurs earlier or is more severe than the decline in kidney function; and (3) Anemia is also associated with malnutrition and potential complement abnormalities." }
  ]

def st_aki_increasedBUN : Statement where
  id := "st_aki_increasedBUN"
  text := "acute kidney injury raises blood urea nitrogen"
  claim := .effect p_acuteKidneyInjury .pos (.phenotype p_increasedBUN)
  evidence := [
    { pmid := 42632888, year := 2026, kind := .review, polarity := .supports, note := "Many symptoms can be explained by an acute loss of glomerular filtration capability, which leads to azotemia and accumulation of protons, electrolytes, toxins, and drugs." }
  ]

def st_renalTMA_elevatedCreatinine : Statement where
  id := "st_renalTMA_elevatedCreatinine"
  text := "renal microvascular thrombosis raises circulating creatinine"
  claim := .effect s_renalMicrovascularThrombosis .pos (.phenotype p_elevatedCreatinine)
  evidence := [
    { pmid := 21902819, year := 2011, kind := .review, polarity := .supports, note := "Some patients have no anemia or thrombocytopenia and the only manifestations of renal TMA are arterial hypertension, proteinuria and a progressive increase of serum creatinine." },
    { pmid := 43047983, year := 2026, kind := .review, polarity := .supports, note := "Characteristic laboratory features of TMA include thrombocytopenia and microangiopathic hemolytic anemia, demonstrated by the presence of schistocytes on peripheral smear, and elevated serum creatinine due to its renal involvement." }
  ]

def st_aki_anuria : Statement where
  id := "st_aki_anuria"
  text := "acute kidney injury raises anuria"
  claim := .effect p_acuteKidneyInjury .pos (.phenotype p_anuria)
  evidence := [
    { pmid := 28101838, year := 2017, kind := .review, polarity := .supports, note := "Newborns with pre-renal insults or hypoxic-ischemic renal failure are more likely to respond with oliguria/anuria due to the cortical necrosis, infants with nephrotoxic renal insults due to medications are more likely to maintain normal urine output, thus leaving the clinician with limited clinical signs [44]." },
    { pmid := 37904359, year := 2023, kind := .observational, polarity := .supports, note := "However, we report a unique case of a patient who presented with dengue fever and anuria, which was found to be secondary to renal cortical necrosis (RCN)." }
  ]

def st_maha_abnormalLDH : Statement where
  id := "st_maha_abnormalLDH"
  text := "microangiopathic hemolytic anemia raises abnormal lactate dehydrogenase"
  claim := .effect p_microangiopathicHemolyticAnemia .pos (.phenotype p_abnormalLDH)
  evidence := [
    { pmid := 26606144, year := 2015, kind := .observational, polarity := .supports, note := "As a result of red blood cell [RBC] destruction, the levels of free plasma hemoglobin [fHb] and lactate dehydrogenase [LDH] can rise significantly during ECMO therapy [15,16]." },
    { pmid := 43036371, year := 2026, kind := .review, polarity := .supports, note := "Erythrocyte destruction releases lactate dehydrogenase (LDH), toxic free hemoglobin, and arginase into the circulation, driving nitric oxide depletion and a cascade of hemolytic events." }
  ]

def st_complementDysregulation_hus : Statement where
  id := "st_complementDysregulation_hus"
  text := "alternative complement pathway dysregulation raises hemolytic-uremic syndrome"
  claim := .effect s_alternativeComplementPathwayDysregulation .pos (.phenotype p_hemolyticUremicSyndrome)
  evidence := [
    { pmid := 24172683, year := 2013, kind := .review, polarity := .supports, note := "C3 glomerulopathy is distinct from atypical hemolytic uremic syndrome although both diseases are due to abnormal control of the alternative pathway. In atypical hemolytic uremic syndrome, activation of complement occurs on glomerular or microvascular endothelium causing a thrombotic microangiopathy; in most cases, no electron-dense deposits are seen on EM and glomerular C3 is not detected on IHC/IF." },
    { pmid := 26074922, year := 2015, kind := .review, polarity := .supports, note := "Within the last decade, complement AP dysregulation has emerged as the cause of aHUS (207, 210). In this disease, complement induces glomerular endothelium damage, secondary to unrestricted complement activation with C5b–9 deposits on the endothelial cells surface." },
    { pmid := 38408703, year := 2024, kind := .review, polarity := .supports, note := "Atypical hemolytic uremic syndrome is a complement-mediated thrombotic microangiopathy caused by uncontrolled activation of the alternative complement pathway in the setting of autoantibodies to or rare pathogenic genetic variants in complement proteins." },
    { pmid := 42226822, year := 2026, kind := .observational, polarity := .supports, note := "Atypical hemolytic uremic syndrome (aHUS) is a rare, life-threatening thrombotic microangiopathy (TMA) driven by dysregulation of the alternative complement pathway." },
    { pmid := 42742155, year := 2026, kind := .review, polarity := .supports, note := "aHUS is driven by uncontrolled activation of the alternative complement pathway, leading to endothelial injury and microvascular thrombosis." },
    { pmid := 43169744, year := 2026, kind := .observational, polarity := .supports, note := "TTP is driven by severe deficiency of ADAMTS13, the enzyme that cleaves von Willebrand factor multimers, whereas HUS includes Shiga toxin-associated HUS and complement-mediated HUS (CM-HUS), the latter driven by dysregulation of the alternative complement pathway [4]." }
  ]

def st_complementDysregulation_reducedComplement : Statement where
  id := "st_complementDysregulation_reducedComplement"
  text := "alternative complement pathway dysregulation raises reduced circulating complement"
  claim := .effect s_alternativeComplementPathwayDysregulation .pos (.phenotype p_reducedComplement)
  evidence := [
    { pmid := 16138437, year := 2005, kind := .observational, polarity := .supports, note := "Analysis of haemolytic activity revealed absence of alternative pathway activity and subsequent analysis showed no detectable factor I (<2%) together with a low level of factor B and a moderately low level of factor H, indicating consumption secondary to the factor I deficiency." },
    { pmid := 36217774, year := 2023, kind := .review, polarity := .refutes, note := "Most of these mutations and autoantibodies lead to reduced binding of factor H to cell surfaces, thereby limiting local complement regulation, while in many of these patients, there are no detectable systemic signs of complement consumption." }
  ]

def st_complementDysregulation_decreasedC3 : Statement where
  id := "st_complementDysregulation_decreasedC3"
  text := "alternative complement pathway dysregulation raises decreased circulating C3"
  claim := .effect s_alternativeComplementPathwayDysregulation .pos (.phenotype p_decreasedC3)
  evidence := [
    { pmid := 12091909, year := 2002, kind := .mechanistic, polarity := .supports, note := "Factor H deficiency, described in 29 individuals from 12 families and in pigs, allows unhindered activation of fluid-phase C3 and severe depletion of plasma C3 (ref. 11)." }
  ]

def st_complementDysregulation_decreasedFactorB : Statement where
  id := "st_complementDysregulation_decreasedFactorB"
  text := "alternative complement pathway dysregulation raises decreased circulating factor B"
  claim := .effect s_alternativeComplementPathwayDysregulation .pos (.phenotype p_decreasedFactorB)
  evidence := [
    { pmid := 42325578, year := 2026, kind := .mechanistic, polarity := .supports, note := "The main inhibitor of this spontaneous self-amplifying activation of the AP is FH, the loss of which in deficient patients or rodent models leads to uncontrolled complement AP activation, complete consumption of C3 and FB from serum, and severe inflammatory pathology as a consequence, which especially targets kidney glomeruli and is thought to be due to a relative absence of other complement inhibitors at this anatomical site." }
  ]

def st_lossOfRegulation_complementAbnormality : Statement where
  id := "st_lossOfRegulation_complementAbnormality"
  text := "negative regulation of complement activation lowers abnormality of complement system"
  claim := .effect s_lossOfSurfaceComplementRegulation .neg (.phenotype p_complementAbnormality)
  evidence := [
    { pmid := 21902819, year := 2011, kind := .review, polarity := .supports, note := "It has been proposed that the mutations identified in aHUS patients in the genes CFH, MCP, CFI and THBD induce a defect of the protection of endothelial cells towards complement activation [46,49-51]. Altogether, all identified genetic defects end up in an amplified generation of C3 convertase and secondarily the generation of C5 convertase and thus the cleavage of C5." },
    { pmid := 42433350, year := 2026, kind := .review, polarity := .supports, note := "Recent studies have highlighted that impaired CFH-mediated regulation of the alternative pathway promotes excessive complement activation and endothelial injury, providing a mechanistic basis for complement dysregulation in pregnancy complications including preeclampsia (16)." },
    { pmid := 42953245, year := 2026, kind := .observational, polarity := .supports, note := "CFH normally regulates the alternative complement pathway by limiting complement activation on host cell surfaces; loss or dysfunction of CFH-mediated regulation can result in uncontrolled complement activation, endothelial injury, and subsequent TMA." },
    { pmid := 43065411, year := 2026, kind := .observational, polarity := .supports, note := "These findings suggest that the aberrant splicing in the patient resulted in reduced CD46 protein synthesis and decreased cell-surface expression, leading to dysregulated complement activation and the development of aHUS." }
  ]

def st_cfi_decreasedFactorI : Statement where
  id := "st_cfi_decreasedFactorI"
  text := "CFI lowers decreased circulating factor I"
  claim := .effect g_cfi .neg (.phenotype p_decreasedFactorI)
  evidence := [
    { pmid := 38852887, year := 2024, kind := .observational, polarity := .supports, note := "Importantly, 2015, 2020, and 2022 studies in distinct European and US cohorts revealed that rare CFI variants that resulted in haploinsufficiency (low antigenic levels in serum, referred to as “type I” variants) were strongly associated with advanced AMD with odd ratios (ORs) >10 (36, 37) and ORs 3.1 to 7.8 (38)." },
    { pmid := 40602690, year := 2025, kind := .observational, polarity := .supports, note := "Biallelic loss-of-function (LOF) CFI gene variants cause CFI deficiency, an ultrarare disorder affecting less than 1 of every 1 million live births." },
    { pmid := 42239491, year := 2026, kind := .observational, polarity := .supports, note := "The CFI c.328+42G>A variant causes aberrant splicing and nearly complete loss of FI protein production. Besides causing FI deficiency in compound heterozygous form, this variant may contribute to the development of aHUS in heterozygotes." }
  ]

def st_thbd_decreasedThrombomodulin : Statement where
  id := "st_thbd_decreasedThrombomodulin"
  text := "THBD lowers decreased level of thrombomodulin"
  claim := .effect g_thbd .neg (.phenotype p_decreasedThrombomodulin)
  evidence := [
    { pmid := 41607355, year := 2026, kind := .inVitro, polarity := .supports, note := "We confirm that the density of membrane‐bound TM is reduced on ECFC surfaces carrying the THBD variant and that TM is released in excess from these cells (Figure 2)." },
    { pmid := 42569427, year := 2026, kind := .inVitro, polarity := .supports, note := "In patient-derived endothelial cells, THBD-C256S exhibited impaired glycosylation, increased intracellular retention, and reduced cell surface levels of THBD." }
  ]

end BioLean.Diseases.AtypicalHemolyticUremicSyndrome
