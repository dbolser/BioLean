import BioLean
import BioLean.Lib.Diseases.HemophiliaA

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/hemophilia_a/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HemophiliaA

def st_factorVIIIDeficiency_intrinsicTenaseDysfunction : Statement where
  id := "st_factorVIIIDeficiency_intrinsicTenaseDysfunction"
  text := "factor viii deficiency raises intrinsic tenase dysfunction"
  claim := .effect s_factorVIIIDeficiency .pos (.phenotype s_intrinsicTenaseDysfunction)
  evidence := [
    { pmid := 42405179, year := 2026, kind := .review, polarity := .supports, note := "Hemophilia is a congenital bleeding disorder characterized by deficiencies in specific coagulation factors—factor (F)VIII in hemophilia A (HA) and FIX in hemophilia B (HB) [1,2]. These deficiencies disrupt the intrinsic tenase complex (FVIIIa/FIXa), resulting in impaired thrombin generation and a failure to maintain adequate hemostasis." }
  ]

def st_factorVIIIDeficiency_prolongedAPTT : Statement where
  id := "st_factorVIIIDeficiency_prolongedAPTT"
  text := "factor viii deficiency raises prolonged partial thromboplastin time"
  claim := .effect s_factorVIIIDeficiency .pos (.phenotype p_prolongedAPTT)
  evidence := [
    { pmid := 42964831, year := 2026, kind := .review, polarity := .supports, note := "In the unspiked FVIII‐deficient plasma, the PT was not significantly affected, as all results were within the normal ranges (Figure S2). The APTT was prolonged in parallel with the severity of the deficiency." }
  ]

def st_alloimmuneFVIIIInhibitorResponse_fviiiInhibitorDevelopment : Statement where
  id := "st_alloimmuneFVIIIInhibitorResponse_fviiiInhibitorDevelopment"
  text := "alloimmune fviii inhibitor response raises anti-factor viii antibody positivity"
  claim := .effect s_alloimmuneFVIIIInhibitorResponse .pos (.phenotype p_fviiiInhibitorDevelopment)
  evidence := [
    { pmid := 42681453, year := 2026, kind := .review, polarity := .supports, note := "These cells are uniquely positioned to capture and present FVIII to CD4 T cells, initiating a robust immune response that can lead to the formation of neutralizing antibodies." }
  ]

def st_impairedThrombinGeneration_unstableFibrinClotFormation : Statement where
  id := "st_impairedThrombinGeneration_unstableFibrinClotFormation"
  text := "blood coagulation raises blood coagulation, fibrin clot formation"
  claim := .effect s_impairedThrombinGeneration .pos (.process s_unstableFibrinClotFormation)
  evidence := [
    { pmid := 29713693, year := 2017, kind := .review, polarity := .supports, note := "added FVIII converted the open and porous fibrin meshwork and low stiffness of HemA clots to a highly branched and dense meshwork with higher stiffness." }
  ]

def st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis : Statement where
  id := "st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis"
  text := "blood coagulation lowers defective tafi activation and premature fibrinolysis"
  claim := .effect s_impairedThrombinGeneration .neg (.phenotype s_defectiveTAFIActivationAndPrematureFibrinolysis)
  evidence := [
    { pmid := 42257489, year := 2026, kind := .observational, polarity := .supports, note := "The activation of thrombin-activatable fibrinolysis inhibitor (TAFI), a transglutaminase, is diminished when thrombin generation is impaired. This may occur in conditions such as hemophilia [6], or with the use of anticoagulants like warfarin or low molecular weight heparin [7], potentially leading to enhanced fibrinolytic activity." },
    { pmid := 42780071, year := 2026, kind := .observational, polarity := .supports, note := "This may be explained by reduced thrombin generation in this group, leading to decreased activation of thrombin-activatable fibrinolysis inhibitor (TAFI) and consequently lower TAFI activity available to inhibit plasmin generation" }
  ]

def st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis : Statement where
  id := "st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis"
  text := "defective tafi activation and premature fibrinolysis raises joint hemorrhage"
  claim := .effect s_defectiveTAFIActivationAndPrematureFibrinolysis .pos (.phenotype p_hemarthrosis)
  evidence := [
    { pmid := 30026184, year := 2018, kind := .mechanistic, polarity := .supports, note := "Joint bleeding in TAFI -/- mice with anti-FVIII antibody was increased, compared with WT aHA mice, and became indistinguishable from joint bleeding in FVIII -/- mice." }
  ]

-- st_intrinsicTenaseDysfunction_impairedThrombinGeneration: no sound quote, no statement.

def st_unstableFibrinClotFormation_hemarthrosis : Statement where
  id := "st_unstableFibrinClotFormation_hemarthrosis"
  text := "blood coagulation, fibrin clot formation lowers joint hemorrhage"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_hemarthrosis)
  evidence := [
    { pmid := 34197690, year := 2021, kind := .review, polarity := .supports, note := "Recurrent joint bleeding (hemarthrosis) is the most frequent clinical manifestation of severe hemophilia." }
  ]

-- st_unstableFibrinClotFormation_prolongedBleeding: no sound quote, no statement.

-- st_unstableFibrinClotFormation_easyBruising: no sound quote, no statement.

-- st_unstableFibrinClotFormation_muscleHematomas: no sound quote, no statement.

-- st_unstableFibrinClotFormation_prolongedBleedingAfterDentalExtraction: no sound quote, no statement.

-- st_unstableFibrinClotFormation_prolongedBleedingAfterSurgery: no sound quote, no statement.

-- st_unstableFibrinClotFormation_intracranialHemorrhage: no sound quote, no statement.

def st_unstableFibrinClotFormation_oralCavityBleeding : Statement where
  id := "st_unstableFibrinClotFormation_oralCavityBleeding"
  text := "blood coagulation, fibrin clot formation lowers oral cavity bleeding"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_oralCavityBleeding)
  evidence := [
    { pmid := 43014365, year := 2026, kind := .observational, polarity := .supports, note := "We present a case of a 14-month-old male patient whose initial manifestation of hemophilia A was a bleeding superior labial frenulum tear, resulting in severe anemia from acute blood loss requiring transfusion and hospitalization." }
  ]

-- st_unstableFibrinClotFormation_menorrhagia: no sound quote, no statement.

def st_unstableFibrinClotFormation_postPartumHemorrhage : Statement where
  id := "st_unstableFibrinClotFormation_postPartumHemorrhage"
  text := "blood coagulation, fibrin clot formation lowers post-partum hemorrhage"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_postPartumHemorrhage)
  evidence := [
    { pmid := 41393866, year := 2025, kind := .observational, polarity := .refutes, note := "The outcomes of multivariable logistic regression analyses demonstrated that PPH occurrence was not higher in the haemophilia group (odds ratio, 0.74; 95% confidence interval, 0.46-1.17) than in the control group." }
  ]

-- st_unstableFibrinClotFormation_epistaxis: no sound quote, no statement.

-- st_unstableFibrinClotFormation_gastrointestinalHemorrhage: no sound quote, no statement.

end BioLean.Diseases.HemophiliaA
