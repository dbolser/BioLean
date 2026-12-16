import BioLean
import BioLean.Lib.Diseases.SickleCellDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/sickle_cell_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SickleCellDisease

def st_chronicOrganDamage_renalInsufficiency : Statement where
  id := "st_chronicOrganDamage_renalInsufficiency"
  text := "chronic organ damage raises renal insufficiency"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_renalInsufficiency)
  evidence := [
    { pmid := 41665679, year := 2026, kind := .review, polarity := .supports, note := "Sickle cell nephropathy may lead to progressive renal ischemia, cortical infarctions, and papillary necrosis, ultimately impairing renal function and increasing the risk of chronic kidney disease [2, 3]." }
  ]

def st_vasoOcclusion_hematuria : Statement where
  id := "st_vasoOcclusion_hematuria"
  text := "vaso-occlusion raises hematuria"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_hematuria)
  evidence := [
    { pmid := 41665679, year := 2026, kind := .review, polarity := .supports, note := "Papillary necrosis arises from vaso-occlusion and chronic ischemia. It may present clinically with painless hematuria, anemia, hydronephrosis or oliguria [33]." },
    { pmid := 42512120, year := 2026, kind := .review, polarity := .supports, note := "The renal microvasculature, with its hyperosmotic, hypoxic medullary environment, is particularly susceptible to sickling, producing hyposthenuria, hematuria, proteinuria, and, over time, chronic kidney disease with progressive loss of glomerular filtration [35]." },
    { pmid := 42795956, year := 2026, kind := .review, polarity := .supports, note := "Hematuria is another diagnostic puzzle in SCN. It may result from papillary necrosis, renal medullary ischemia, Nutcracker syndrome, renal vein thrombosis, glomerulonephritis, and renal medullary carcinoma [38]." }
  ]

def st_chronicHemolysis_hypertension : Statement where
  id := "st_chronicHemolysis_hypertension"
  text := "chronic hemolysis raises hypertension"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_hypertension)
  evidence := [
    { pmid := 41686614, year := 2026, kind := .review, polarity := .supports, note := "Chronic hemolysis, where red blood cells are destroyed at a higher rate than normal, contributes to endothelial dysfunction and decreased NO availability, leading to increased vascular resistance and potential elevation in BP." },
    { pmid := 42794599, year := 2026, kind := .review, polarity := .supports, note := "Hemolysis-induced systemic and pulmonary hypertension can contribute to vascular remodeling in response to a state of NO depletion [20]." }
  ]

def st_vasoOcclusion_stroke_2 : Statement where
  id := "st_vasoOcclusion_stroke_2"
  text := "vaso-occlusion raises stroke"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_stroke_2)
  evidence := [
    { pmid := 37331373, year := 2023, kind := .observational, polarity := .supports, note := "Sickle cell disease causes malformed, sickle-shaped red blood cells that occlude capillaries and prevent tissue oxygen delivery, leading to acute and chronic pain, severe anaemia, kidney dysfunction, acute chest syndrome, stroke and other cardiovascular diseases, increased susceptibility to infectious diseases (including malaria), pregnancy complications, and maternal mortality." }
  ]

def st_chronicHemolyticAnemia_cardiomegaly : Statement where
  id := "st_chronicHemolyticAnemia_cardiomegaly"
  text := "chronic hemolytic anemia raises cardiomegaly"
  claim := .effect p_chronicHemolyticAnemia .pos (.phenotype p_cardiomegaly)
  evidence := [
    { pmid := 25710019, year := 2015, kind := .review, polarity := .supports, note := "The clinical and hemodinamical changes due to acute, short-lasting anemia are reversible, but chronic anemia leads to progressive cardiac enlargement and left ventricular hypertrophy due to volume overload [6]." }
  ]

def st_chronicHemolysis_hemolyticAnemia : Statement where
  id := "st_chronicHemolysis_hemolyticAnemia"
  text := "chronic hemolysis raises hemolytic anemia"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_hemolyticAnemia)
  evidence := [
    { pmid := 20301551, year := 1993, kind := .review, polarity := .supports, note := "Chronic hemolysis can result in varying degrees of anemia, jaundice, cholelithiasis, and delayed growth and sexual maturation as well as activating pathways that contribute to the pathophysiology directly." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "For this reason, hemolysis in SCD should be considered not only a cause of chronic anaemia but also a primary initiator of innate inflammatory dysfunction." }
  ]

def st_chronicHemolysis_ironDeficiencyAnemia : Statement where
  id := "st_chronicHemolysis_ironDeficiencyAnemia"
  text := "chronic hemolysis raises iron deficiency anemia"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_ironDeficiencyAnemia)
  evidence := [
    { pmid := 40047486, year := 2025, kind := .review, polarity := .refutes, note := "These findings collectively suggest a protective effect against IDA in SCD patients, likely attributed to the chronic hemolysis characteristic of the disease and the availability of iron from lysed red cells." }
  ]

-- st_chronicHemolysis_increasedTotalLeukocyteCount: no sound quote, no statement.

def st_abnormalityOfTheSpleen_increasedTotalLeukocyteCount : Statement where
  id := "st_abnormalityOfTheSpleen_increasedTotalLeukocyteCount"
  text := "abnormality of the spleen raises increased total leukocyte count"
  claim := .effect p_abnormalityOfTheSpleen .pos (.phenotype p_increasedTotalLeukocyteCount)
  evidence := [
    { pmid := 39415287, year := 2024, kind := .observational, polarity := .supports, note := "However, post-splenectomy patients commonly exhibit the physiological responses of leukocytosis and thrombocytosis, raising concerns for complications like infection." }
  ]

def st_vasoOcclusion_abdominalPain : Statement where
  id := "st_vasoOcclusion_abdominalPain"
  text := "vaso-occlusion raises abdominal pain"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_abdominalPain)
  evidence := [
    { pmid := 15833695, year := 2005, kind := .review, polarity := .supports, note := "Abdominal pain is an important component of vaso-occlusive painful crises. It often represents a substantial diagnostic challenge in this population of patients. These episodes are often attributed to micro-vessel occlusion and infarcts of mesentery and abdominal viscera." },
    { pmid := 18390028, year := 2008, kind := .observational, polarity := .supports, note := "Abdominal pain, a common complaint in sickle cell disease, can be due to an uncommon etiology, ischemic duodenal ulceration. This is due to primary mucosal infarction caused by sickling, leading to poor healing of infarcted areas." },
    { pmid := 20215064, year := 2010, kind := .review, polarity := .supports, note := "Abdominal pain is very common in SCD and is usually due to sickling, which resolves with supportive care." },
    { pmid := 30843001, year := 2019, kind := .review, polarity := .supports, note := "Over the course of SCD, sickling process may cause acute and chronic abdominal pain due to vaso-occlusive crisis, bone pain often in long bones due to bone marrow infarction, chronic hemolytic anemia, splenic sequestration with rapid enlargement of the spleen, delayed sexual maturation and cholelithiasis, with important inter-indivuidual variability." },
    { pmid := 31949419, year := 2019, kind := .observational, polarity := .supports, note := "The common causes of abdominal pain include bone marrow hyperplasia, mesenteric and retroperitoneal lymphadenitis, ischemia and infarction of the abdominal organs such as the spleen, liver, small intestine, colon, and pancreas." }
  ]

def st_vasoOcclusion_hepatomegaly : Statement where
  id := "st_vasoOcclusion_hepatomegaly"
  text := "vaso-occlusion raises hepatomegaly"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_hepatomegaly)
  evidence := [
    { pmid := 42206270, year := 2026, kind := .observational, polarity := .supports, note := "Within the liver, these altered RBCs become trapped in the sinusoidal microcirculation, leading to impaired perfusion, hepatocellular ischemia, and subsequent inflammatory injury [4]. Clinically, this process manifests as right upper quadrant pain, hepatomegaly, jaundice, and marked elevations in aminotransferases and LDH, all of which were observed in this case [4]." }
  ]

def st_chronicOrganDamage_recurrentBacterialInfections : Statement where
  id := "st_chronicOrganDamage_recurrentBacterialInfections"
  text := "chronic organ damage raises recurrent bacterial infections"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_recurrentBacterialInfections)
  evidence := [
    { pmid := 33353987, year := 2021, kind := .review, polarity := .supports, note := "Pneumococcal disease is particularly common in individuals with reduced splenic function22 (which may be congenital, resulting from trauma or associated with conditions such as sickle cell disease); S. pneumoniae bacteria that have been opsonized with antibody and complement are normally removed from the blood by phagocytes in the spleen, which are no longer present in individuals with hyposplenism." },
    { pmid := 41952925, year := 2026, kind := .observational, polarity := .supports, note := "Functional asplenia, chronic hemolysis, immune dysregulation, and recurrent vascular access increase susceptibility to bacteremia, while microvascular injury and chronic ulceration provide potential portals of entry for pathogens [7]." },
    { pmid := 42411720, year := 2026, kind := .observational, polarity := .supports, note := "Children with sickle cell disease (SCD) remain at risk for invasive pneumococcal disease (IPD) because of impaired splenic function and increased susceptibility to encapsulated bacteria." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Also present are functional asplenia and defective humoral immunity, which predisposes to infection, particularly that caused by encapsulated bacteria." },
    { pmid := 42756920, year := 2026, kind := .observational, polarity := .supports, note := "The major cause of mortality among children with sickle cell disease is overwhelming sepsis from encapsulated organisms. This is due to immune defects from hyposplenism (loss of splenic function due to autosplenectomy), as the spleen is a major organ of the reticulo-endothelial system and failure to produce specific immunoglobulin G (IgG) to polysaccharide antigens." }
  ]

def st_hemoglobinPolymerization_increasedRedCellSicklingTendency : Statement where
  id := "st_hemoglobinPolymerization_increasedRedCellSicklingTendency"
  text := "hemoglobin polymerization raises increased red cell sickling tendency"
  claim := .effect s_hemoglobinPolymerization .pos (.phenotype p_increasedRedCellSicklingTendency)
  evidence := [
    { pmid := 38004527, year := 2023, kind := .review, polarity := .supports, note := "At low oxygen (O2) tensions, this mutation causes HbS to polymerize into rigid insoluble fibers, primarily by hydrophobic interaction between HbS molecules, resulting in sickling of erythrocytes or red blood cells (RBCs) [3,4,5,6,7,8,9,10]." },
    { pmid := 40324066, year := 2025, kind := .mechanistic, polarity := .supports, note := "HbS polymerizes upon deoxygenation, resulting in sickle-shaped red blood cells (RBCs)." },
    { pmid := 40934727, year := 2026, kind := .inVitro, polarity := .supports, note := "Polymerization of deoxygenated sickle hemoglobin (HbS) leads to rigid sickle shaped red blood cells (RBC), the primary cause of SCD pathobiology and multiple comorbidities including organ damage and pain." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "During deoxygenation, HbS polymerises, resulting in dehydration of the red cells, damage to the membrane, loss of cell deformability and the typical sickled appearance of the cells." },
    { pmid := 42652065, year := 2026, kind := .review, polarity := .supports, note := "Sickle cell disease (SCD) is a monogenic hemoglobinopathy in which hemoglobin S (HbS) polymerizes on deoxygenation, leading to sickling of red blood cells (RBCs) and driving the acute vaso-occlusive crisis (VOC)." }
  ]

def st_abnormalityOfTheSpleen_targetCells : Statement where
  id := "st_abnormalityOfTheSpleen_targetCells"
  text := "abnormality of the spleen raises target cells"
  claim := .effect p_abnormalityOfTheSpleen .pos (.phenotype p_targetCells)
  evidence := [
    { pmid := 31696780, year := 2020, kind := .mechanistic, polarity := .supports, note := "Explants were evaluated and blood smears were obtained to investigate the presence of target cells or Howell-Jolly bodies, which are erythrocyte sequelae of asplenia." }
  ]

end BioLean.Diseases.SickleCellDisease
