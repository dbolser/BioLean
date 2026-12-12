import BioLean
import BioLean.Lib.Diseases.AtypicalHemolyticUremicSyndrome

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/atypical_hemolytic_uremic_syndrome/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AtypicalHemolyticUremicSyndrome

-- st_lossOfSurfaceComplementRegulation_alternativeComplementPathwayDysregulation: no sound quote, no statement.

def st_gainOfFunctionC3ConvertaseActivity_alternativeComplementPathwayDysregulation : Statement where
  id := "st_gainOfFunctionC3ConvertaseActivity_alternativeComplementPathwayDysregulation"
  text := "gain-of-function c3 convertase activity raises alternative complement pathway dysregulation"
  claim := .effect s_gainOfFunctionC3ConvertaseActivity .pos (.phenotype s_alternativeComplementPathwayDysregulation)
  evidence := [
    { pmid := 17182750, year := 2007, kind := .review, polarity := .supports, note := "Functional analyses demonstrated that F286L and K323E aHUS-associated BF mutations are gain-of-function mutations that result in enhanced formation of the C3bBb convertase or increased resistance to inactivation by complement regulators." }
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

-- st_plateletAggregationAndMicrothrombusFormation_renalMicrovascularThrombosis: no sound quote, no statement.

-- st_plateletAggregationAndMicrothrombusFormation_systemicTMAAndExtrarenalOrganInvolvement: no sound quote, no statement.

-- st_plateletAggregationAndMicrothrombusFormation_thrombocytopenia: no sound quote, no statement.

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

-- st_renalMicrovascularThrombosis_proteinuria: no sound quote, no statement.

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

end BioLean.Diseases.AtypicalHemolyticUremicSyndrome
