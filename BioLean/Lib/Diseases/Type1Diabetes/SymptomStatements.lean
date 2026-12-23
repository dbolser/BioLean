import BioLean
import BioLean.Lib.Diseases.Type1Diabetes.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_1_diabetes/symptoms-opus/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type1Diabetes

def st_insulinDeficiency_polyphagia : Statement where
  id := "st_insulinDeficiency_polyphagia"
  text := "insulin deficiency raises polyphagia"
  claim := .effect s_insulinDeficiency .pos (.phenotype p_polyphagia)
  evidence := [
    { pmid := 21464443, year := 2011, kind := .mechanistic, polarity := .supports, note := "Insulin deficiency causes marked hyperphagia (31), and leptin replacement normalizes food intake in rats with STZ-induced diabetes (15,32)." },
    { pmid := 30423881, year := 2018, kind := .review, polarity := .supports, note := "Streptozotocin (STZ)-induced β cell loss and subsequent insulin deficiency lead to activation of AMPK and increase expression of NPY in the hypothalamus, resulting in hyperphagia in rats [53]." },
    { pmid := 36674935, year := 2023, kind := .review, polarity := .supports, note := "Leptin reduces hyperphagia and insulin resistance in liver and muscle in patients with lipodystrophy [185], and this fact together the data mentioned above increases the interest in possible treatment of T1DM patients with this cytokine, as these patients often present with weight loss and hyperphagia as a consequence of complete or partial insulin deficiency." },
    { pmid := 37396152, year := 2023, kind := .mechanistic, polarity := .supports, note := "Polyphagia and polydipsia are symptoms of diabetes mellitus that are caused by insulin deficiency or the lack of insulin utilization by target organs." },
    { pmid := 38356211, year := 2024, kind := .review, polarity := .supports, note := "Furthermore, insulin deficiency caused by streptozotocin leads to hyperphagia through the activation of AMPK and elevated NPY expression in the rat hypothalamus [12]." },
    { pmid := 42820016, year := 2026, kind := .mechanistic, polarity := .supports, note := "Under diabetic conditions, insulin deficiency impairs central NPY suppression, leading to hyperphagia and hyperglycemia [10, 32, 33]." }
  ]

def st_impairedGlucoseUtilization_polyphagia : Statement where
  id := "st_impairedGlucoseUtilization_polyphagia"
  text := "impaired glucose utilization raises polyphagia"
  claim := .effect s_impairedGlucoseUtilization .pos (.phenotype p_polyphagia)
  evidence := [
    { pmid := 34504898, year := 2021, kind := .mechanistic, polarity := .supports, note := "Lack of insulin-induced nutrient uptake promotes hyperphagia, while hyperglycemia induces polyuria and ensuing polydipsia." },
    { pmid := 34684509, year := 2021, kind := .review, polarity := .supports, note := "Likewise, inhibition of intracellular glucose utilization by 2-deoxy-d-glucose has been shown to stimulate hunger and food intake in humans [97]." },
    { pmid := 35888150, year := 2022, kind := .mechanistic, polarity := .supports, note := "In diabetes mellitus, blood glucose cannot enter cells, and if the energy supply in cells is insufficient, the brain’s hunger center is stimulated, resulting in a considerable increase in the number of eating times and food intake, leading to an increase in blood glucose level [46]." },
    { pmid := 40076938, year := 2025, kind := .review, polarity := .supports, note := "Polyphagia, excessive hunger, is a well-known phenomenon in diabetes, occurring despite hyperglycemia due to the inability of cells to effectively utilize glucose due to insulin deficiency or resistance [303]." },
    { pmid := 41767434, year := 2026, kind := .review, polarity := .supports, note := "Cell starvation also stimulates lipolysis and proteolysis, resulting in polyphagia." }
  ]

def st_hyperglycemia_decreasedCirculating15AnhydroglucitolConcentration : Statement where
  id := "st_hyperglycemia_decreasedCirculating15AnhydroglucitolConcentration"
  text := "hyperglycemia raises decreased circulating 1,5 anhydroglucitol concentration"
  claim := .effect s_hyperglycemia .pos (.phenotype p_decreasedCirculating15AnhydroglucitolConcentration)
  evidence := [
    { pmid := 9357814, year := 1997, kind := .other, polarity := .supports, note := "Reduction of plasma [AG] has been noted in diabetics and is due to accelerated excretion of AG during hyperglycemia." },
    { pmid := 28588231, year := 2017, kind := .observational, polarity := .supports, note := "When blood glucose concentrations exceed the renal glucose threshold of approximately 180 mg/dL, glucose is excreted in the urine and inhibits tubular re-absorption of 1,5-AG, resulting in lower blood 1,5-AG concentrations2." },
    { pmid := 32280712, year := 2020, kind := .observational, polarity := .supports, note := "The reabsorption process of 1,5-AG can be competitively inhibited by glucose, which leads to a decline in serum 1,5-AG level under conditions of hyperglycemia, making 1,5-AG a short-term (1–2 weeks) glucose monitoring indicator [17, 18]." },
    { pmid := 35218183, year := 2022, kind := .observational, polarity := .supports, note := "In the setting of hyperglycemia, 1,5-AG cannot be reabsorbed by the renal tubules owing to glucose and is excreted in the urine, which results in lower circulating concentrations of 1,5-AG (63)." },
    { pmid := 36900114, year := 2023, kind := .observational, polarity := .supports, note := "1,5-AG is a biomarker for acute hyperglycemia; in acute hyperglycemia, renal reabsorption is inhibited by glucose and 1,5-AG is excreted in the urine, whereas its serum level decreases rapidly." },
    { pmid := 39544236, year := 2024, kind := .review, polarity := .supports, note := "When blood glucose exceeds the renal threshold, glucose hinders the reabsorption of 1,5-AG, leading to increased excretion in urine and decreased serum levels (26)." },
    { pmid := 39911238, year := 2024, kind := .review, polarity := .supports, note := "Reabsorption is competitively inhibited by glucose therefore, in states of hyperglycaemia with glucosuria, 1,5-AG is rapidly excreted in the urine, resulting in a reduction of levels in the body (26)." },
    { pmid := 40452684, year := 2025, kind := .observational, polarity := .supports, note := "When blood glucose levels exceed the renal threshold (>10 mmol/L), glucose competes with 1,5-AG for reabsorption, resulting in an increased urinary excretion of 1,5-AG and a decreased circulating concentration [15]." },
    { pmid := 40572656, year := 2025, kind := .observational, polarity := .supports, note := "However, in the context of poor diabetes control and, in turn, hyperglycemia, when glucose levels rise above the renal threshold for glycosuria (≥10 mmol/L), the elevated amounts of glucose block tubular reabsorption of 1,5-AG, causing a decline in serum levels of 1,5-AG [43]." },
    { pmid := 40697594, year := 2025, kind := .review, polarity := .supports, note := "However, when blood glucose levels exceed the renal threshold of approximately 180 mg/dL, glucose competitively inhibits the renal reabsorption of 1,5-AG, leading to a decrease in its circulating concentration." },
    { pmid := 40732933, year := 2025, kind := .observational, polarity := .supports, note := "When postprandial hyperglycemia persists, glucose saturates renal tubular reabsorption, which, in turn, inhibits 1,5-AG reabsorption and reduces its blood concentration." },
    { pmid := 41752836, year := 2026, kind := .observational, polarity := .supports, note := "However, when blood glucose exceeds the renal glucose threshold, 1,5-AG reabsorption in the kidneys is competitively inhibited by glucose, leading to a decline in serum levels [31]." },
    { pmid := 42158844, year := 2026, kind := .review, polarity := .supports, note := "When patients’ blood glucose levels exceed the renal glucose threshold (8.9–10.0 mmol/L), reabsorption of 1,5-AG by the renal tubules decreases, resulting in a large amount of 1,5-AG being excreted out of the body with the urine, which ultimately causes a significant decrease in serum 1,5-AG concentrations.24 Changes in 1,5-AG levels mainly reflect hyperglycemic fluctuations when blood glucose exceeds the renal glucose threshold, rather than overall blood glucose variability." }
  ]

end BioLean.Diseases.Type1Diabetes
