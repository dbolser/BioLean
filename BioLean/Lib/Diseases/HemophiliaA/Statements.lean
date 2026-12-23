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
    { pmid := 42405179, year := 2026, kind := .other, polarity := .supports, note := "Hemophilia is a congenital bleeding disorder characterized by deficiencies in specific coagulation factors—factor (F)VIII in hemophilia A (HA) and FIX in hemophilia B (HB) [1,2]. These deficiencies disrupt the intrinsic tenase complex (FVIIIa/FIXa), resulting in impaired thrombin generation and a failure to maintain adequate hemostasis." }
  ]

def st_factorVIIIDeficiency_prolongedAPTT : Statement where
  id := "st_factorVIIIDeficiency_prolongedAPTT"
  text := "factor viii deficiency raises prolonged partial thromboplastin time"
  claim := .effect s_factorVIIIDeficiency .pos (.phenotype p_prolongedAPTT)
  evidence := [
    { pmid := 42964831, year := 2026, kind := .other, polarity := .supports, note := "In the unspiked FVIII‐deficient plasma, the PT was not significantly affected, as all results were within the normal ranges (Figure S2). The APTT was prolonged in parallel with the severity of the deficiency." }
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
    { pmid := 29713693, year := 2017, kind := .observational, polarity := .supports, note := "added FVIII converted the open and porous fibrin meshwork and low stiffness of HemA clots to a highly branched and dense meshwork with higher stiffness." }
  ]

def st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis : Statement where
  id := "st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis"
  text := "blood coagulation lowers defective tafi activation and premature fibrinolysis"
  claim := .effect s_impairedThrombinGeneration .neg (.phenotype s_defectiveTAFIActivationAndPrematureFibrinolysis)
  evidence := [
    { pmid := 42257489, year := 2026, kind := .review, polarity := .supports, note := "The activation of thrombin-activatable fibrinolysis inhibitor (TAFI), a transglutaminase, is diminished when thrombin generation is impaired. This may occur in conditions such as hemophilia [6], or with the use of anticoagulants like warfarin or low molecular weight heparin [7], potentially leading to enhanced fibrinolytic activity." },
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
    { pmid := 35873216, year := 2022, kind := .observational, polarity := .supports, note := "Since these plasma glycoproteins have an essential role in coagulation, their defects will cause defects in clot formation, resulting in hemorrhagic diathesis, affecting mucosa, soft tissue, vital organs, joints, and muscles and even fatal intracranial hemorrhage." },
    { pmid := 40203231, year := 2025, kind := .other, polarity := .supports, note := "Decreased FVIII expression or activity results in reduced thrombin generation and fibrin clot formation leading to bleeding episodes, most commonly into the joints (hemarthrosis), which in turn leads to chronic pain, joint deformity, reduced mobility, and increased mortality." }
  ]

def st_unstableFibrinClotFormation_prolongedBleeding : Statement where
  id := "st_unstableFibrinClotFormation_prolongedBleeding"
  text := "blood coagulation, fibrin clot formation lowers abnormal bleeding"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_prolongedBleeding)
  evidence := [
    { pmid := 39990738, year := 2025, kind := .mechanistic, polarity := .supports, note := "A key difficulty in treating hemophilic wounds is the inability to form effective clots, which leads to prolonged bleeding." },
    { pmid := 40368339, year := 2025, kind := .review, polarity := .supports, note := "10 In hemophilia patients, insufficient thrombin production due to FVIII or FIX deficiency results in inadequate clot formation, which leads to excessive bleeding." },
    { pmid := 41080604, year := 2025, kind := .inVitro, polarity := .supports, note := "The deficiency or dysfunction of FVIII impairs the formation of a stable fibrin clot, leading to prolonged bleeding episodes." }
  ]

def st_unstableFibrinClotFormation_easyBruising : Statement where
  id := "st_unstableFibrinClotFormation_easyBruising"
  text := "blood coagulation, fibrin clot formation lowers bruising susceptibility"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_easyBruising)
  evidence := [
    { pmid := 39171054, year := 2024, kind := .observational, polarity := .supports, note := "Clotting factor deficiency impairs this cascade leading to excessive bleeding or bruising due to insufficient clot formation." }
  ]

def st_unstableFibrinClotFormation_muscleHematomas : Statement where
  id := "st_unstableFibrinClotFormation_muscleHematomas"
  text := "blood coagulation, fibrin clot formation lowers intramuscular hematoma"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_muscleHematomas)
  evidence := [
    { pmid := 35873216, year := 2022, kind := .observational, polarity := .supports, note := "Since these plasma glycoproteins have an essential role in coagulation, their defects will cause defects in clot formation, resulting in hemorrhagic diathesis, affecting mucosa, soft tissue, vital organs, joints, and muscles and even fatal intracranial hemorrhage." }
  ]

-- st_unstableFibrinClotFormation_prolongedBleedingAfterDentalExtraction: no sound quote, no statement.

-- st_unstableFibrinClotFormation_prolongedBleedingAfterSurgery: no sound quote, no statement.

def st_unstableFibrinClotFormation_intracranialHemorrhage : Statement where
  id := "st_unstableFibrinClotFormation_intracranialHemorrhage"
  text := "blood coagulation, fibrin clot formation lowers intracranial hemorrhage"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_intracranialHemorrhage)
  evidence := [
    { pmid := 35873216, year := 2022, kind := .observational, polarity := .supports, note := "Since these plasma glycoproteins have an essential role in coagulation, their defects will cause defects in clot formation, resulting in hemorrhagic diathesis, affecting mucosa, soft tissue, vital organs, joints, and muscles and even fatal intracranial hemorrhage." }
  ]

-- st_unstableFibrinClotFormation_oralCavityBleeding: no sound quote, no statement.

-- st_unstableFibrinClotFormation_menorrhagia: no sound quote, no statement.

-- st_unstableFibrinClotFormation_postPartumHemorrhage: no sound quote, no statement.

-- st_unstableFibrinClotFormation_epistaxis: no sound quote, no statement.

-- st_unstableFibrinClotFormation_gastrointestinalHemorrhage: no sound quote, no statement.

end BioLean.Diseases.HemophiliaA
