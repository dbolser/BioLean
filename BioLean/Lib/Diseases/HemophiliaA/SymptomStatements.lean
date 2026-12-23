import BioLean
import BioLean.Lib.Diseases.HemophiliaA.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/hemophilia_a/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HemophiliaA

def st_hemarthrosis_jointSwelling : Statement where
  id := "st_hemarthrosis_jointSwelling"
  text := "joint hemorrhage raises joint swelling"
  claim := .effect p_hemarthrosis .pos (.phenotype p_jointSwelling)
  evidence := [
    { pmid := 25378964, year := 2014, kind := .review, polarity := .supports, note := "If replacement therapy is not initiated quickly after the onset of joint bleeding, hemarthrosis will progress rapidly within a few hours, and the related transient functional impairment will evolve into a painful, hot, and swollen joint (Figure 1)." }
  ]

def st_hemarthrosis_osteoarthritis : Statement where
  id := "st_hemarthrosis_osteoarthritis"
  text := "joint hemorrhage raises osteoarthritis"
  claim := .effect p_hemarthrosis .pos (.phenotype p_osteoarthritis)
  evidence := [
    { pmid := 29090136, year := 2011, kind := .review, polarity := .supports, note := "If joint bleeding is not treated adequately, it tends to recur, resulting in a vicious cycle that must be broken to prevent the development of chronic synovitis and degenerative arthritis." }
  ]

def st_hemarthrosis_arthralgia : Statement where
  id := "st_hemarthrosis_arthralgia"
  text := "joint hemorrhage raises arthralgia"
  claim := .effect p_hemarthrosis .pos (.phenotype p_arthralgia)
  evidence := [
    { pmid := 42657118, year := 2026, kind := .review, polarity := .supports, note := "Joint pain, whether acute (caused by hemarthrosis) or chronic (caused by hemophilic arthropathy), is a major problem faced by hemophilia patients." }
  ]

-- st_unstableFibrinClotFormation_gingivalBleeding: no sound quote, no statement.

-- st_unstableFibrinClotFormation_subcutaneousHemorrhage: no sound quote, no statement.

-- st_unstableFibrinClotFormation_persistentBleedingAfterTrauma: no sound quote, no statement.

-- st_unstableFibrinClotFormation_spontaneousHematomas: no sound quote, no statement.

def st_unstableFibrinClotFormation_bleedingWithMinorOrNoTrauma : Statement where
  id := "st_unstableFibrinClotFormation_bleedingWithMinorOrNoTrauma"
  text := "blood coagulation, fibrin clot formation lowers bleeding with minor or no trauma"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_bleedingWithMinorOrNoTrauma)
  evidence := [
    { pmid := 41153417, year := 2025, kind := .review, polarity := .supports, note := "The defective or insufficient clotting factors in hemophilia disrupt the normal formation of thrombin and stable fibrin clots, leading to prolonged or spontaneous bleeding episodes." }
  ]

-- st_unstableFibrinClotFormation_prolongedBleedingFollowingProcedure: no sound quote, no statement.

def st_unstableFibrinClotFormation_muscleHemorrhage : Statement where
  id := "st_unstableFibrinClotFormation_muscleHemorrhage"
  text := "blood coagulation, fibrin clot formation lowers muscle hemorrhage"
  claim := .effect s_unstableFibrinClotFormation .neg (.phenotype p_muscleHemorrhage)
  evidence := [
    { pmid := 35873216, year := 2022, kind := .observational, polarity := .supports, note := "Since these plasma glycoproteins have an essential role in coagulation, their defects will cause defects in clot formation, resulting in hemorrhagic diathesis, affecting mucosa, soft tissue, vital organs, joints, and muscles and even fatal intracranial hemorrhage." }
  ]

end BioLean.Diseases.HemophiliaA
