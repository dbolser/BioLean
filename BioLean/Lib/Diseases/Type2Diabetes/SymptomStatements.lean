import BioLean
import BioLean.Lib.Diseases.Type2Diabetes.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_2_diabetes/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type2Diabetes

def insulinSignalling_insulinResistance : Statement where
  id := "insulinSignalling_insulinResistance"
  text := "insulin receptor signaling pathway lowers insulin resistance"
  claim := .effect s_insulinResistance .neg (.phenotype p_insulinResistance)
  evidence := [
    { pmid := 42903377, year := 2026, kind := .review, polarity := .supports, note := "IR refers to a metabolic condition in which cells fail to respond adequately to insulin, resulting from defects in insulin signaling and other cellular processes that impair insulin action (17, 18)." },
    { pmid := 43054313, year := 2026, kind := .review, polarity := .supports, note := "Resistance can also occur at the receptor level due to reduced insulin receptor numbers, mutations that affect ligand binding, or autoimmune antibodies that blunt the cellular response to normal insulin levels (24)." }
  ]

def insulinSecretion_type2Diabetes : Statement where
  id := "insulinSecretion_type2Diabetes"
  text := "insulin secretion lowers type II diabetes mellitus"
  claim := .effect s_betaCellDysfunction .neg (.phenotype p_type2DiabetesMellitus)
  evidence := [
    { pmid := 21921296, year := 2011, kind := .mechanistic, polarity := .supports, note := "The mechanism subserving early-onset diabetes was due to accelerated loss of beta-cell function and loss of beta-cell mass attributed to increases in beta-cell apoptosis. Disruption of circadian rhythms may increase the risk of T2DM by accelerating the loss of beta-cell function and mass characteristic in T2DM." },
    { pmid := 40087321, year := 2025, kind := .mechanistic, polarity := .supports, note := "Over time, the increased demand for insulin culminates in pancreatic beta cell failure resulting in insufficient insulin production and subsequent hyperglycaemia characteristic of established T2D5." },
    { pmid := 41665665, year := 2026, kind := .review, polarity := .supports, note := "Development of type 2 diabetes in predisposed individuals is dependent on at least the relative failure of pancreatic insulin secretion." }
  ]

def insulinSignalling_type2Diabetes : Statement where
  id := "insulinSignalling_type2Diabetes"
  text := "insulin receptor signaling pathway lowers type II diabetes mellitus"
  claim := .effect s_insulinResistance .neg (.phenotype p_type2DiabetesMellitus)
  evidence := [
    { pmid := 42529040, year := 2026, kind := .observational, polarity := .supports, note := "Insulin resistance (IR) is a metabolic condition in which cells become less responsive to insulin, leading to impaired glucose uptake and hyperinsulinemia (6). Over time, IR contributes to the development of type 2 diabetes mellitus, cardiovascular disease, and other metabolic disorders (7)." },
    { pmid := 42946879, year := 2026, kind := .review, polarity := .supports, note := "Multi-organ-system insulin resistance is the key pathogenic driver of obesity-related metabolic complications and diseases, such as atherogenic dyslipidemia, metabolic dysfunction-associated steatotic liver disease and type 2 diabetes." }
  ]

-- hepaticGlucose_type2Diabetes: no sound quote, no statement.

end BioLean.Diseases.Type2Diabetes
