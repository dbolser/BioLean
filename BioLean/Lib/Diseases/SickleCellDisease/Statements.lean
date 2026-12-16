import BioLean
import BioLean.Lib.Diseases.SickleCellDisease

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/sickle_cell_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SickleCellDisease

def st_hemoglobinPolymerization_redBloodCellSickling : Statement where
  id := "st_hemoglobinPolymerization_redBloodCellSickling"
  text := "hemoglobin polymerization raises red blood cell sickling"
  claim := .effect s_hemoglobinPolymerization .pos (.phenotype s_redBloodCellSickling)
  evidence := [
    { pmid := 38004527, year := 2023, kind := .inVitro, polarity := .supports, note := "At low oxygen (O2) tensions, this mutation causes HbS to polymerize into rigid insoluble fibers, primarily by hydrophobic interaction between HbS molecules, resulting in sickling of erythrocytes or red blood cells (RBCs) [3,4,5,6,7,8,9,10]." },
    { pmid := 40324066, year := 2025, kind := .mechanistic, polarity := .supports, note := "HbS polymerizes upon deoxygenation, resulting in sickle-shaped red blood cells (RBCs)." },
    { pmid := 40934727, year := 2026, kind := .inVitro, polarity := .supports, note := "Polymerization of deoxygenated sickle hemoglobin (HbS) leads to rigid sickle shaped red blood cells (RBC), the primary cause of SCD pathobiology and multiple comorbidities including organ damage and pain." },
    { pmid := 41628968, year := 2026, kind := .review, polarity := .supports, note := "A mutation in the β-globin chain forms a hydrophobic patch in HbS, promoting its polymerization. The resulting long polymers distort RBCs into a sickled shape [46]." },
    { pmid := 42582747, year := 2026, kind := .review, polarity := .supports, note := "The disorder arises from a single‐point mutation in the β‐globin gene, resulting in haemoglobin S (HbS), which polymerises under hypoxic conditions. This polymerisation triggers erythrocyte sickling, loss of deformability, repeated cycles of haemolysis, vaso‐occlusion, chronic inflammation, oxidative stress and progressive organ dysfunction [3]." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Polymerization of deoxygenated hemoglobin S results in red cell sickling, hemolysis, endothelial injury, ischemia-reperfusion damage, vaso-occlusion, and, in addition to being a hemolytic anaemia and vaso-occlusive condition, SCD is now considered a chronic inflammatory disease with significant immunological abnormalities." },
    { pmid := 42652065, year := 2026, kind := .review, polarity := .supports, note := "The resulting hemoglobin S (HbS) molecule is functionally competent in the oxygenated (R-state) conformation but undergoes concentration-dependent, oxygen-sensitive polymerization in the deoxygenated (T-state), forming the rigid, insoluble fibers that distort erythrocytes into the characteristic sickle morphology and initiate the pathophysiological cascade of SCD" },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "Under deoxygenated conditions, HbS polymerizes into rigid intracellular fibers that distort red blood cell (RBC) morphology, increase cellular rigidity, and reduce deformability" }
  ]

def st_redBloodCellSickling_vasoOcclusion : Statement where
  id := "st_redBloodCellSickling_vasoOcclusion"
  text := "red blood cell sickling raises vaso-occlusion"
  claim := .effect s_redBloodCellSickling .pos (.phenotype s_vasoOcclusion)
  evidence := [
    { pmid := 41779978, year := 2026, kind := .observational, polarity := .supports, note := "Vaso-occlusion, a hallmark SCD pathology, results from a combination of (1) the physical obstruction of capillaries by sickled RBCs, reticulocytes, white blood cells (WBCs), and platelets and (2) chronic vasculopathy and inflammation." },
    { pmid := 42206270, year := 2026, kind := .observational, polarity := .supports, note := "At the microvascular level, sickled erythrocytes obstruct hepatic sinusoids, resulting in ischemia, inflammation, and hepatocellular injury [4]." },
    { pmid := 42512120, year := 2026, kind := .review, polarity := .supports, note := "Sickled erythrocytes exhibit markedly increased adhesiveness to vascular endothelium, impaired rheology, and heightened susceptibility to intravascular hemolysis, producing vaso-occlusion, ischemia–reperfusion injury, and chronic inflammation [6,22]." },
    { pmid := 42795956, year := 2026, kind := .review, polarity := .supports, note := "The earliest pathogenic event in SCN is recurrent sickling within the vasa recta, driven by a combination of HbS deoxygenation, increased rigidity of sickled erythrocytes, and the inherently slow blood flow through these narrow vessels. Together, these factors promote vascular obstruction and local ischemia." }
  ]

def st_redBloodCellSickling_chronicHemolysis : Statement where
  id := "st_redBloodCellSickling_chronicHemolysis"
  text := "red blood cell sickling raises chronic hemolysis"
  claim := .effect s_redBloodCellSickling .pos (.phenotype s_chronicHemolysis)
  evidence := [
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Polymerisation of haemoglobin S is damaging the erythrocyte membrane, favours the exposure of phosphatidylserine, and shortens the life of the cell." }
  ]

def st_redBloodCellSickling_erythrocyteDehydration : Statement where
  id := "st_redBloodCellSickling_erythrocyteDehydration"
  text := "red blood cell sickling raises erythrocyte dehydration"
  claim := .effect s_redBloodCellSickling .pos (.phenotype s_erythrocyteDehydration)
  evidence := [
    { pmid := 8326017, year := 1993, kind := .inVitro, polarity := .supports, note := "When homozygous hemoglobin S cells were dehydrated by incubation in the presence of 100 microM CaCl2 and the ionophore A23187, or by exposure to cycles of oxygenation and deoxygenation, CLT effectively inhibited cell dehydration and K+ loss." },
    { pmid := 29910743, year := 2018, kind := .review, polarity := .supports, note := "In sickle cell disease, the K-Cl cotransporter is also activated at low oxygen tensions, causing efflux of K+ and subsequently loss of water by aquaporins (AQ1), while under normal conditions KCC is only active at normal pO2." },
    { pmid := 41486784, year := 2026, kind := .review, polarity := .supports, note := "Red cell distortion during sickling increases activity of PIEZO1, and Ca2+ entry through this mechanosensitive channel activates the Ca2+‐activated K+ channel or Gárdos channel, 56 causing a rapid loss of K+ and Cl− through separate ion channels." },
    { pmid := 41964222, year := 2026, kind := .review, polarity := .supports, note := "When sickle red blood cells traverse deoxygenated bloodstreams, HbS rapidly nucleates into polymers that keep the sickle cell Piezo1 channels open for the duration of deoxy transits. On transition to oxy streams, Piezo1 channels close immediately and remain closed. Downgradient ion fluxes ('leaks') through open deoxy-Piezo1 channels change the intracellular concentrations of Ca 2+ , K + , and Na + in sickle cells stimulating balancing counter-fluxes via the calcium (PMCA) and Na/K (ATP1) membrane pumps." }
  ]

def st_redBloodCellSickling_endothelialActivationAndLeukocyteRecruitment : Statement where
  id := "st_redBloodCellSickling_endothelialActivationAndLeukocyteRecruitment"
  text := "red blood cell sickling raises endothelial activation and leukocyte recruitment"
  claim := .effect s_redBloodCellSickling .pos (.phenotype s_endothelialActivationAndLeukocyteRecruitment)
  evidence := [
    { pmid := 42207175, year := 2026, kind := .review, polarity := .supports, note := "In SCD, repeated cycles of sickling and unsickling during deoxygenation and reoxygenation generate excessive ROS, which enhances the activation of endothelial cells and leucocytes, thereby increasing the expression of adhesion molecules." }
  ]

def st_erythrocyteDehydration_hemoglobinPolymerization : Statement where
  id := "st_erythrocyteDehydration_hemoglobinPolymerization"
  text := "erythrocyte dehydration raises hemoglobin polymerization"
  claim := .effect s_erythrocyteDehydration .pos (.phenotype s_hemoglobinPolymerization)
  evidence := [
    { pmid := 42652065, year := 2026, kind := .review, polarity := .supports, note := "De Franceschi [35] detailed how dehydration-driven increases in mean corpuscular hemoglobin concentration (MCHC) synergize with hypoxia to lower the nucleation threshold and accelerate polymer assembly: erythrocytes that lose water through sickling-associated membrane cation leak enter a vicious cycle in which increased MCHC further reduces the critical concentration for polymerization, promoting additional fiber formation and dehydration." },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "Repeated cycles of sickling and unsickling damage the membrane, while cellular dehydration increases intracellular HbS concentration and produces dense RBCs that are particularly susceptible to polymerization [8,14,15]." },
    { pmid := 43095377, year := 2026, kind := .inVitro, polarity := .supports, note := "Gardos has long been considered a therapeutic target because K+ and water loss increase intracellular hemoglobin concentration,62,64,66,82-85 thereby promoting hemoglobin S polymerization, sickling, and further dehydration of RBCs." }
  ]

def st_erythrocyteDehydration_chronicHemolysis : Statement where
  id := "st_erythrocyteDehydration_chronicHemolysis"
  text := "erythrocyte dehydration raises chronic hemolysis"
  claim := .effect s_erythrocyteDehydration .pos (.phenotype s_chronicHemolysis)
  evidence := [
    { pmid := 42145778, year := 2026, kind := .review, polarity := .supports, note := "Excessive activation, as seen in sickle cell disease, leads to pathological dehydration and increased membrane stiffness. This intensifies hemoglobin S polymerization, increases hemolysis, and precipitates 6 events (17)." }
  ]

def st_endothelialActivationAndLeukocyteRecruitment_vasoOcclusion : Statement where
  id := "st_endothelialActivationAndLeukocyteRecruitment_vasoOcclusion"
  text := "endothelial activation and leukocyte recruitment raises vaso-occlusion"
  claim := .effect s_endothelialActivationAndLeukocyteRecruitment .pos (.phenotype s_vasoOcclusion)
  evidence := [
    { pmid := 27558841, year := 2017, kind := .review, polarity := .supports, note := "One particularly promising therapeutic outcome is based on the finding that selectins interact with sickled red cells and leukocytes in the circulation to facilitate endothelial adhesion and other interactions (924–927) ultimately contributing to vascular occlusion and “sickle cell crisis” (928)." },
    { pmid := 27959701, year := 2017, kind := .observational, polarity := .supports, note := "The up-regulation of P-selectin in endothelial cells and platelets contributes to the cell-cell interactions that are involved in the pathogenesis of vaso-occlusion and sickle cell-related pain crises." },
    { pmid := 42121947, year := 2026, kind := .review, polarity := .supports, note := "Mac1 (CD11b/CD18) present on the neutrophil surface promotes neutrophil–EC-RBC adhesion and vaso-occlusion in SCD [21]." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Activated endothelial cells are thus both sensors and effectors of inflammation.41 They lead to a proadhesive vascular surface, encouraging neutrophils, monocytes, platelets, and sickled erythrocytes to be bound to one another and cause vaso-occlusion.42" },
    { pmid := 43072248, year := 2026, kind := .review, polarity := .supports, note := "Activation of the H1 receptor in the vascular endothelium may also increase expression of P-selectin,30 which has a critical role in recruiting platelet-neutrophil aggregates leading to vaso-occlusion, a hallmark feature in SCD.31" }
  ]

def st_vasoOcclusion_painCrises : Statement where
  id := "st_vasoOcclusion_painCrises"
  text := "vaso-occlusion raises pain"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_painCrises)
  evidence := [
    { pmid := 33072979, year := 2019, kind := .review, polarity := .supports, note := "Pain occurs due to stimulation of nociceptive nerve fibres caused by microvascular occlusion. The microcirculation is obstructed by sRBCs, thereby restricting the flow of blood to the organ and this results in (i) ischaemia, (ii) oedema, (iii) pain, (iv) necrosis, and (v) organ damage [10]." },
    { pmid := 40146367, year := 2025, kind := .observational, polarity := .supports, note := "Patients with sickle cell disease (SCD) experience recurrent, severe pain events due to vaso-occlusion." },
    { pmid := 42429950, year := 2026, kind := .review, polarity := .supports, note := "Recurrent vaso-occlusive events contribute to both acute pain crises and chronic pain syndromes through mechanisms involving peripheral sensitization, central sensitization, and ongoing inflammatory signaling [3, 4]." },
    { pmid := 43072248, year := 2026, kind := .review, polarity := .supports, note := "Vaso-occlusion in the microvasculature leads to pain, which is the leading cause of health care utilisation in people with SCD.3, 4" }
  ]

def st_vasoOcclusion_chronicOrganDamage : Statement where
  id := "st_vasoOcclusion_chronicOrganDamage"
  text := "vaso-occlusion raises chronic organ damage"
  claim := .effect s_vasoOcclusion .pos (.phenotype s_chronicOrganDamage)
  evidence := [
    { pmid := 41798613, year := 2026, kind := .review, polarity := .supports, note := "RBC sickling leads to not only anaemia but also chronic micro-vascular occlusion that results in end organ damage." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Ambiguous inflammatory and ischaemia – reperfusion episodes over time cause progressive renal, pulmonary, hepatic, neurological and cardiovascular damage.5,12" }
  ]

def st_vasoOcclusion_acuteChestSyndrome : Statement where
  id := "st_vasoOcclusion_acuteChestSyndrome"
  text := "vaso-occlusion raises respiratory distress"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_acuteChestSyndrome)
  evidence := [
    { pmid := 42194196, year := 2026, kind := .review, polarity := .supports, note := "Although certain aspects of its pathophysiology remain incompletely elucidated, ACS is widely understood to result from a self-perpetuating cycle of pulmonary vaso-occlusion, regional infarction, inflammation, and alveolar hypoventilation [8]." },
    { pmid := 42597301, year := 2026, kind := .observational, polarity := .supports, note := "During vaso-occlusive crises (VOC) the damaged marrow can release larger amounts of fat that may embolize to the lungs and contribute to acute chest syndrome (ACS).8" }
  ]

def st_vasoOcclusion_chestPain : Statement where
  id := "st_vasoOcclusion_chestPain"
  text := "vaso-occlusion raises chest pain"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_chestPain)
  evidence := [
    { pmid := 1869989, year := 1991, kind := .observational, polarity := .supports, note := "This article describes a 28-yr-old black man with sickle cell anemia who presented with severe chest pain secondary to acute infarction of the body of the sternum, hypoventilation, and hypoxemia with no evidence of acute chest syndrome." }
  ]

def st_vasoOcclusion_stroke : Statement where
  id := "st_vasoOcclusion_stroke"
  text := "vaso-occlusion raises ischemic stroke"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_stroke)
  evidence := [
    { pmid := 42116864, year := 2026, kind := .review, polarity := .supports, note := "Sickle cell disease is a recognized cause of intracranial vasculopathy and ischemic stroke, particularly in children. Progressive intracranial arterial stenosis, most commonly involving the internal carotid and middle cerebral arteries, contributes substantially to stroke risk in this population." },
    { pmid := 42164002, year := 2026, kind := .observational, polarity := .supports, note := "SCD results from a point mutation in the beta‐globin gene that causes haemoglobin polymerization under low oxygen tension, leading to red cell sickling, haemolysis and microvascular obstruction [1]. These processes contribute to end‐organ injury, including cerebrovascular disease and stroke, one of the most severe complications in children with sickle cell anaemia (SCA) [3, 4]." },
    { pmid := 42562797, year := 2026, kind := .observational, polarity := .supports, note := "Cerebral sickle cell vasculopathy is a very severe and frequent complication in patients with sickle cell anaemia (SCA), leading to ischaemic stroke." }
  ]

def st_vasoOcclusion_priapism : Statement where
  id := "st_vasoOcclusion_priapism"
  text := "vaso-occlusion raises priapism"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_priapism)
  evidence := [
    { pmid := 41665679, year := 2026, kind := .review, polarity := .supports, note := "Priapism is a low-flow vaso-occlusive complication of SCD, affecting approximately 30% to 40% of male patients over their lifetime [55]." },
    { pmid := 42512120, year := 2026, kind := .review, polarity := .supports, note := "Chronic anemia and elevated metabolic demands impair somatic growth and delay puberty, while priapism, arising from obstructed venous outflow during sickling, represents a significant reproductive health risk for male patients, with risk of erectile dysfunction and fibrosis if episodes go untreated [41,42,43]." }
  ]

def st_vasoOcclusion_legUlcers : Statement where
  id := "st_vasoOcclusion_legUlcers"
  text := "vaso-occlusion raises skin ulcer"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_legUlcers)
  evidence := [
    { pmid := 42756920, year := 2026, kind := .observational, polarity := .supports, note := "Microvascular occlusion with sickle cells, together with trauma, infection or warm climate, and hemolysis-induced nitric oxide deprivation with consequent vasoconstriction are the mechanisms through which ulcers develop." }
  ]

def st_vasoOcclusion_avascularNecrosis : Statement where
  id := "st_vasoOcclusion_avascularNecrosis"
  text := "vaso-occlusion raises avascular necrosis"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_avascularNecrosis)
  evidence := [
    { pmid := 42044072, year := 2026, kind := .observational, polarity := .supports, note := "Avascular necrosis (AVN) is a disabling musculoskeletal complication of sickle cell disease (SCD), resulting from recurrent vaso-occlusive episodes and chronic microvascular ischemia." }
  ]

def st_vasoOcclusion_osteomyelitis : Statement where
  id := "st_vasoOcclusion_osteomyelitis"
  text := "vaso-occlusion raises osteomyelitis"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_osteomyelitis)
  evidence := [
    { pmid := 42564257, year := 2026, kind := .observational, polarity := .supports, note := "These findings were consistent with osteomyelitis of the mandible, likely secondary to a VOC." },
    { pmid := 43174410, year := 2026, kind := .review, polarity := .supports, note := "Vaso-occlusive crises can lead to bone infarctions, osteomyelitis, and septic arthritis, which present unique diagnostic challenges." }
  ]

def st_vasoOcclusion_fingerDactylitis : Statement where
  id := "st_vasoOcclusion_fingerDactylitis"
  text := "vaso-occlusion raises finger dactylitis"
  claim := .effect s_vasoOcclusion .pos (.phenotype p_fingerDactylitis)
  evidence := [
    { pmid := 42498721, year := 2026, kind := .review, polarity := .supports, note := "Sickle cell dactylitis—also known as hand-foot syndrome—is a hallmark of homozygous sickle cell anemia. It results from localized infarction of the bone marrow of phalangeal bones." }
  ]

def st_chronicHemolysis_chronicOrganDamage : Statement where
  id := "st_chronicHemolysis_chronicOrganDamage"
  text := "chronic hemolysis raises chronic organ damage"
  claim := .effect s_chronicHemolysis .pos (.phenotype s_chronicOrganDamage)
  evidence := [
    { pmid := 28248201, year := 2017, kind := .review, polarity := .supports, note := "Decompartmentalized hemoglobin, arginase 1, asymmetric dimethylarginine, and adenine nucleotides are all products of hemolysis that promote vasomotor dysfunction, proliferative vasculopathy, and a multitude of clinical complications of pulmonary and systemic vasculopathy, including pulmonary hypertension, leg ulcers, priapism, chronic kidney disease, and large-artery ischemic stroke." },
    { pmid := 41744769, year := 2026, kind := .review, polarity := .supports, note := "Previous studies focusing on endothelial dysfunction in SCD have explained how NO scavenging by cell-free plasma hemoglobin results in decreased bioavailability of endogenous NO, leading to chronic NO deficiency. These studies highlight how the chronic NO deficiency then causes vasoconstriction, proliferative vasculopathy, pulmonary hypertension, and activation of platelets [26,27,28]." },
    { pmid := 42134075, year := 2026, kind := .review, polarity := .supports, note := "Intravascular and erythrophagocytic haemolysis cause convergent inside-out and outside-in pulmonary vascular injury via nitric oxide depletion and oxidative damage, promoting pre-capillary PH; hypoxia, inflammation, and thrombosis amplify remodelling, helping explain why combined phenotypes predominate." },
    { pmid := 42756920, year := 2026, kind := .observational, polarity := .supports, note := "Microvascular occlusion with sickle cells, together with trauma, infection or warm climate, and hemolysis-induced nitric oxide deprivation with consequent vasoconstriction are the mechanisms through which ulcers develop." }
  ]

def st_chronicHemolysis_chronicHemolyticAnemia : Statement where
  id := "st_chronicHemolysis_chronicHemolyticAnemia"
  text := "chronic hemolysis raises chronic hemolytic anemia"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_chronicHemolyticAnemia)
  evidence := [
    { pmid := 20301551, year := 1993, kind := .review, polarity := .supports, note := "Chronic hemolysis can result in varying degrees of anemia, jaundice, cholelithiasis, and delayed growth and sexual maturation as well as activating pathways that contribute to the pathophysiology directly." }
  ]

def st_chronicHemolysis_endothelialActivationAndLeukocyteRecruitment : Statement where
  id := "st_chronicHemolysis_endothelialActivationAndLeukocyteRecruitment"
  text := "chronic hemolysis raises endothelial activation and leukocyte recruitment"
  claim := .effect s_chronicHemolysis .pos (.phenotype s_endothelialActivationAndLeukocyteRecruitment)
  evidence := [
    { pmid := 41158674, year := 2025, kind := .review, polarity := .supports, note := "Free heme and HbS act as DAMPs to activate TLR4 and other receptors on endothelial cells, monocytes, and neutrophils to promote cytokine release, adhesion molecule expression, and TF upregulation." },
    { pmid := 42121947, year := 2026, kind := .review, polarity := .supports, note := "RBC hemolysis, vascular damage, and activation of inflammatory molecules or platelets are the predominant causes of EC activation in SCD [4,6]." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Heme serves as a strong damage-associateddamage-associated molecular pattern that activates immune cells, induces oxidative stress, and increases the expression of adhesion molecules on endothelial cells." },
    { pmid := 42683031, year := 2026, kind := .review, polarity := .supports, note := "Red blood cell breakdown releases damage-associated molecular patterns, including free heme and hemoglobin, which activate innate immune pathways, endothelial cells and coagulation cascades." }
  ]

def st_chronicHemolysis_jaundice : Statement where
  id := "st_chronicHemolysis_jaundice"
  text := "chronic hemolysis raises jaundice"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_jaundice)
  evidence := [
    { pmid := 20301551, year := 1993, kind := .review, polarity := .supports, note := "Chronic hemolysis can result in varying degrees of anemia, jaundice, cholelithiasis, and delayed growth and sexual maturation as well as activating pathways that contribute to the pathophysiology directly." }
  ]

def st_chronicHemolysis_pigmentGallstones : Statement where
  id := "st_chronicHemolysis_pigmentGallstones"
  text := "chronic hemolysis raises pigment gallstones"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_pigmentGallstones)
  evidence := [
    { pmid := 22570746, year := 2012, kind := .review, polarity := .supports, note := "In sickle cell disease, chronic hemolysis leads to excessive bilirubin excretion with the formation of black pigment stones composed of calcium bilirubinate." },
    { pmid := 40225473, year := 2025, kind := .observational, polarity := .supports, note := "Cholelithiasis and choledocholithiasis, resulting from accelerated pigment gallstone formation due to increased hemolysis, are common in SCD patients." },
    { pmid := 40502501, year := 2025, kind := .review, polarity := .supports, note := "Chronic hemolysis in SCD leads to elevated bilirubin levels, contributing to pigment stone formation[11]." },
    { pmid := 41878069, year := 2025, kind := .observational, polarity := .supports, note := "Sickle Cell Anaemia (SCA), a hereditary hemoglobinopathy prevalent in sub-Saharan Africa, is associated with chronic haemolysis that predisposes patients to pigment gallstones." },
    { pmid := 41692868, year := 2026, kind := .observational, polarity := .supports, note := "Individuals with SCD are at increased risk of developing cholelithiasis due to persistent hemolysis and subsequent excess production of bilirubin. The accumulation of unconjugated bilirubin contributes to the formation of calcium bilirubinate gallstones." },
    { pmid := 41798428, year := 2026, kind := .observational, polarity := .supports, note := "Chronic hemolysis in sickle cell disease (SCD) predisposes patients to hepatobiliary complications, including pigment gallstones." },
    { pmid := 41815586, year := 2026, kind := .observational, polarity := .supports, note := "Hemolytic disorders, particularly sickle cell disease, continue to represent a major cause of pigment stone formation in adolescents [6]. Chronic hemolysis leads to sustained hyperbilirubinemia, predisposing patients to early gallstone development [7]." },
    { pmid := 41924582, year := 2026, kind := .observational, polarity := .supports, note := "Specifically, the continuous breakdown of sickled red blood cells leads to an overload of unconjugated bilirubin, which subsequently crystallizes in the gallbladder to form black pigment stones." },
    { pmid := 42039864, year := 2026, kind := .observational, polarity := .supports, note := "Patients with sickle cell disease (SCD) frequently develop pigment gallstones due to chronic hemolysis and often require cholecystectomy [6, 7]; however, the disease is not associated with congenital biliary anomalies [8]." }
  ]

def st_chronicHemolysis_reticulocytosis : Statement where
  id := "st_chronicHemolysis_reticulocytosis"
  text := "chronic hemolysis raises reticulocytosis"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_reticulocytosis)
  evidence := [
    { pmid := 40590713, year := 2025, kind := .mechanistic, polarity := .supports, note := "More importantly, blood transfusion normalized the reticulocyte levels that were elevated by phlebotomy and PHZ-induced hemolysis." },
    { pmid := 42428213, year := 2026, kind := .observational, polarity := .supports, note := "In the setting of chronic hemolysis and expected compensatory reticulocytosis in SCD, this relative reticulocytopenia raised concern for superimposed bone marrow suppression (Table 1)." },
    { pmid := 42666633, year := 2026, kind := .observational, polarity := .supports, note := "Third, the laboratory data confirmed active hemolysis with an appropriate marrow response (reticulocytosis peaking at 23.2%) and iron overload, with serum iron exceeding total iron‐binding capacity and markedly elevated ferritin." },
    { pmid := 42940449, year := 2026, kind := .review, polarity := .supports, note := "Increased reticulocyte counts are usually indicative of a compensatory erythropoiesis response to chronic hemolysis, as in sickle cell disease, hereditary spherocytosis, or glucose-6-phosphate dehydrogenase deficiency, while decreased or inappropriately normal reticulocyte counts are indicative of ineffective erythropoiesis or bone marrow failure, as in β-thalassemia major, congenital dyserythropoietic anemia, and Diamond–Blackfan anemia." }
  ]

def st_chronicHemolysis_pulmonaryArterialHypertension : Statement where
  id := "st_chronicHemolysis_pulmonaryArterialHypertension"
  text := "chronic hemolysis raises pulmonary arterial hypertension"
  claim := .effect s_chronicHemolysis .pos (.phenotype p_pulmonaryArterialHypertension)
  evidence := [
    { pmid := 40526198, year := 2025, kind := .observational, polarity := .supports, note := "Chronic hemolysis, in particular, plays a critical role in PH development. It accelerates the consumption of NO by plasma hemoglobin released from hemolyzed sickle erythrocytes, leading to a deficiency in NO bioavailability. This deficiency disrupts endothelial function, promoting pulmonary vasoconstriction, hypercoagulability, and eventually, PH [7]." },
    { pmid := 40895943, year := 2025, kind := .observational, polarity := .supports, note := "Research shows that intravascular hemolysis in SCD results in the release of cell-free hemoglobin, which scavenges nitric oxide and disrupts vascular endothelial function [6]. This process is one of the primary contributors to pre-capillary PH in these patients." },
    { pmid := 42134075, year := 2026, kind := .review, polarity := .supports, note := "Intravascular and erythrophagocytic haemolysis cause convergent inside-out and outside-in pulmonary vascular injury via nitric oxide depletion and oxidative damage, promoting pre-capillary PH; hypoxia, inflammation, and thrombosis amplify remodelling, helping explain why combined phenotypes predominate." }
  ]

def st_chronicOrganDamage_splenicSequestration : Statement where
  id := "st_chronicOrganDamage_splenicSequestration"
  text := "chronic organ damage raises splenomegaly"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_splenicSequestration)
  evidence := [
    { pmid := 42492007, year := 2026, kind := .observational, polarity := .supports, note := "This can occur when the splenic drainage vasculature is occluded by sickled cells, leading to pooling of blood within the splenic parenchyma.[910] This complication is called splenic sequestration crisis and is a dreaded complication of SCA." },
    { pmid := 42756401, year := 2026, kind := .observational, polarity := .supports, note := "Splenic Sequestration is a rare, yet life-threatening complication which involves the sudden entrapment of sickled RBCs within the splenic sinusoids. 2 This mechanical obstruction propagates, leading to rapid spleen enlargement, significant drop in hemoglobin, and reticulocytosis." }
  ]

def st_chronicOrganDamage_abnormalityOfTheSpleen : Statement where
  id := "st_chronicOrganDamage_abnormalityOfTheSpleen"
  text := "chronic organ damage raises abnormality of the spleen"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_abnormalityOfTheSpleen)
  evidence := [
    { pmid := 42382863, year := 2026, kind := .observational, polarity := .supports, note := "Autosplenectomy refers to the spontaneous atrophy and functional loss of the spleen in the absence of prior surgical removal or traumatic injury. It is most commonly described in sickle cell disease, where repeated vaso-occlusive episodes result in progressive splenic infarction and fibrosis [1]." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "In SCD, there is recurrent vaso-occlusive injury within the spleen subjecting the organ to progressive infarction, and often progresses to functional asplenia early in life." }
  ]

def st_chronicOrganDamage_recurrentInfections : Statement where
  id := "st_chronicOrganDamage_recurrentInfections"
  text := "chronic organ damage raises recurrent infections"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_recurrentInfections)
  evidence := [
    { pmid := 41952925, year := 2026, kind := .observational, polarity := .supports, note := "Patients with sickle cell disease are uniquely susceptible to severe infection due to functional asplenia, chronic hemolysis, endothelial dysfunction, and frequent exposure to intravascular devices, yet native valve endocarditis in this population remains rarely described." },
    { pmid := 42411720, year := 2026, kind := .observational, polarity := .supports, note := "Children with sickle cell disease (SCD) remain at risk for invasive pneumococcal disease (IPD) because of impaired splenic function and increased susceptibility to encapsulated bacteria." },
    { pmid := 42621990, year := 2026, kind := .review, polarity := .supports, note := "Functional asplenia can develop during childhood, and leaves patients very susceptible to invasive bloodstream infection." },
    { pmid := 42756920, year := 2026, kind := .observational, polarity := .supports, note := "The major cause of mortality among children with sickle cell disease is overwhelming sepsis from encapsulated organisms. This is due to immune defects from hyposplenism (loss of splenic function due to autosplenectomy), as the spleen is a major organ of the reticulo-endothelial system and failure to produce specific immunoglobulin G (IgG) to polysaccharide antigens." }
  ]

def st_chronicOrganDamage_thrombocytosis : Statement where
  id := "st_chronicOrganDamage_thrombocytosis"
  text := "chronic organ damage raises thrombocytosis"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_thrombocytosis)
  evidence := [
    { pmid := 42207175, year := 2026, kind := .review, polarity := .supports, note := "The aetiology of thrombocytosis in SCD is multifactorial, stemming from the loss of splenic function, chronic inflammation, reperfusion injury following ischaemia and compensatory upregulation of the thrombopoietic drive (Figure 1)." }
  ]

def st_chronicOrganDamage_chronicKidneyDisease : Statement where
  id := "st_chronicOrganDamage_chronicKidneyDisease"
  text := "chronic organ damage raises chronic kidney disease"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_chronicKidneyDisease)
  evidence := [
    { pmid := 42795956, year := 2026, kind := .review, polarity := .supports, note := "Early descriptions of renal involvement in SCD focused largely on isolated hemodynamic changes; this view has since given way to a multi-hit hypothesis, in which hemolysis, chronic inflammation, oxidative stress, and genetic modifiers act in concert to drive injury. Together, these mechanisms produce progressive glomerular, tubular, vascular, and interstitial damage that culminates in chronic kidney disease (CKD) and, in a subset of patients, in end-stage kidney disease (ESKD) [16]." }
  ]

def st_chronicOrganDamage_retinopathy : Statement where
  id := "st_chronicOrganDamage_retinopathy"
  text := "chronic organ damage raises retinopathy"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_retinopathy)
  evidence := [
    { pmid := 41018426, year := 2025, kind := .observational, polarity := .supports, note := "SCR is categorized into non-proliferative and proliferative forms, with the latter posing a substantial risk of vision loss due to neovascularization, vitreous hemorrhage, and retinal detachment [4]. The pathogenesis of these retinal changes is rooted in the occlusion of small retinal vessels, leading to ischemia, infarction, and subsequent neovascularization [4]." },
    { pmid := 42649757, year := 2026, kind := .review, polarity := .supports, note := "SCR arises from peripheral retinal ischemia due to vaso-occlusion and is staged according to the Goldberg classification [9,10,11]." },
    { pmid := 43031948, year := 2026, kind := .observational, polarity := .supports, note := "Sickle cell retinopathy (SCR) is a microvascular complication of sickle cell disease caused by recurrent vaso-occlusive events and chronic hypoxia, leading to progressive peripheral retinal ischemia and, in advanced stages, ischemia-driven neovascularization [1-3]." }
  ]

def st_chronicOrganDamage_pulmonaryArterialHypertension : Statement where
  id := "st_chronicOrganDamage_pulmonaryArterialHypertension"
  text := "chronic organ damage raises pulmonary arterial hypertension"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_pulmonaryArterialHypertension)
  evidence := [
    { pmid := 42063764, year := 2026, kind := .observational, polarity := .supports, note := "Acute chest syndrome contributes to pulmonary hypertension by causing vaso-occlusion, hypoxic vasoconstriction, hemolysis-mediated nitric oxide depletion, and thrombosis, which together increase pulmonary vascular resistance and right ventricular afterload (1, 2)." },
    { pmid := 42134075, year := 2026, kind := .review, polarity := .supports, note := "While post-capillary PH primarily reflects left-heart adaptation to chronic anaemia, pre-capillary PH is driven by direct pulmonary vascular injury from erythrocyte toxins—haemoglobin, haem, and iron—released during haemolysis, leading to pulmonary vascular remodelling and chronic thrombotic events.14" }
  ]

def st_chronicOrganDamage_osteoporosis : Statement where
  id := "st_chronicOrganDamage_osteoporosis"
  text := "chronic organ damage raises osteoporosis"
  claim := .effect s_chronicOrganDamage .pos (.phenotype p_osteoporosis)
  evidence := [
    { pmid := 42564584, year := 2026, kind := .observational, polarity := .supports, note := "Recurrent marrow and cortical ischemia from vaso-occlusion, marrow hyperplasia, chronic inflammation, oxidative stress, and endocrine disturbances interact to disrupt the balance between osteoclastic resorption and osteoblastic formation. These pathophysiologic processes alter the RANKL/OPG axis and other local regulators of bone remodelling, producing net bone loss, defective mineralization, and focal bone infarction that underlie clinical entities such as AVN and low bone mass3." }
  ]

end BioLean.Diseases.SickleCellDisease
