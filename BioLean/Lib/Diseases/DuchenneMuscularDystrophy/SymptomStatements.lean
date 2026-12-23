import BioLean
import BioLean.Lib.Diseases.DuchenneMuscularDystrophy.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/duchenne_muscular_dystrophy/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.DuchenneMuscularDystrophy

def st_progressiveMuscleDegeneration_hypotonia : Statement where
  id := "st_progressiveMuscleDegeneration_hypotonia"
  text := "progressive muscle degeneration raises hypotonia"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_hypotonia)
  evidence := [
    { pmid := 28624186, year := 2017, kind := .inVitro, polarity := .supports, note := "Classic infantile patients are characterized by left ventricle hypertrophic cardiomyopathy, severe skeletal muscle wasting resulting in hypotonia and respiratory failure, and CNS abnormalities." }
  ]

def st_cnsDystrophinIsoformDeficiency_mildIntellectualDisability : Statement where
  id := "st_cnsDystrophinIsoformDeficiency_mildIntellectualDisability"
  text := "cns dystrophin isoform deficiency raises mild intellectual disability"
  claim := .effect s_cnsDystrophinIsoformDeficiency .pos (.phenotype p_mildIntellectualDisability)
  evidence := [
    { pmid := 20098710, year := 2010, kind := .observational, polarity := .supports, note := "A recent paper by Daoud and colleagues [33] investigated the role of mutations affecting Dp140 in DMD, and concluded that mild mental retardation is significantly more frequent with mutations affecting Dp140." }
  ]

-- st_progressiveMuscleDegeneration_hyporeflexia: no sound quote, no statement.

def st_myocardialFibrosis_congestiveHeartFailure : Statement where
  id := "st_myocardialFibrosis_congestiveHeartFailure"
  text := "myocardial fibrosis raises congestive heart failure"
  claim := .effect s_myocardialFibrosis .pos (.phenotype p_congestiveHeartFailure)
  evidence := [
    { pmid := 38892293, year := 2024, kind := .review, polarity := .supports, note := "The pathophysiology of dystrophin-deficient cardiomyopathy involves cardiac fibrosis and progressive left ventricle (LV) dysfunction, which ultimately leads to heart failure [73]." },
    { pmid := 40729215, year := 2024, kind := .observational, polarity := .supports, note := "Over time, this leads to progressive fibrosis, left ventricular (LV) dysfunction, and dilation leading to end-stage heart failure." }
  ]

def st_progressiveMuscleDegeneration_achillesTendonContracture : Statement where
  id := "st_progressiveMuscleDegeneration_achillesTendonContracture"
  text := "progressive muscle degeneration raises achilles tendon contracture"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_achillesTendonContracture)
  evidence := [
    { pmid := 33825942, year := 2021, kind := .review, polarity := .supports, note := "In DMD patients, the ongoing cycles of myofiber degeneration and regeneration increase fibrosis and results in pseudohypertrophy of certain muscles, especially in the early stages of the disease [114], which results in excessive strain on tendons and in their shortening and contracture (often the case with the Achilles tendon) [115]." },
    { pmid := 40452441, year := 2025, kind := .review, polarity := .supports, note := "Muscle involvement in LGMD leads to decreased muscle strength, reduced joint range of motion, and orthopedic issues (such as foot deformities, scoliosis, and Achilles tendon contractures).40,73 Accordingly, it is recommended that a combination of aerobic exercises (e.g., swimming and/or cycling) be incorporated with a controlled strength training program." }
  ]

def st_respiratoryMuscleWeakness_restrictiveVentilatoryDefect : Statement where
  id := "st_respiratoryMuscleWeakness_restrictiveVentilatoryDefect"
  text := "skeletal muscle contraction lowers restrictive ventilatory defect"
  claim := .effect s_respiratoryMuscleWeakness .neg (.phenotype p_restrictiveVentilatoryDefect)
  evidence := [
    { pmid := 35747106, year := 2022, kind := .observational, polarity := .supports, note := "Similarly, non-invasive ventilation is a treatment option for restrictive ventilatory defects resulting from progressive respiratory muscle weakness [28]." },
    { pmid := 36497753, year := 2022, kind := .observational, polarity := .supports, note := "Steady disease progression deteriorates respiratory muscle function, resulting in restrictive ventilator defect [2,3]." }
  ]

def st_progressiveMuscleDegeneration_delayedGrossMotorDevelopment : Statement where
  id := "st_progressiveMuscleDegeneration_delayedGrossMotorDevelopment"
  text := "progressive muscle degeneration raises delayed gross motor development"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_delayedGrossMotorDevelopment)
  evidence := [
    { pmid := 39328620, year := 2024, kind := .review, polarity := .supports, note := "Patients with DMD are diagnosed at the age of four, but many boys have symptoms sooner owing to proximal muscular weakness, which causes delayed physical milestones (e.g., walking, running, and climbing stairs)." }
  ]

def st_respiratoryMuscleWeakness_respiratoryInsufficiencyDueToMuscleWeakness : Statement where
  id := "st_respiratoryMuscleWeakness_respiratoryInsufficiencyDueToMuscleWeakness"
  text := "skeletal muscle contraction lowers respiratory insufficiency due to muscle weakness"
  claim := .effect s_respiratoryMuscleWeakness .neg (.phenotype p_respiratoryInsufficiencyDueToMuscleWeakness)
  evidence := [
    { pmid := 39600918, year := 2024, kind := .mechanistic, polarity := .supports, note := "In Duchenne muscular dystrophy (DMD), diaphragm muscle dysfunction results in respiratory insufficiency which is a leading cause of death in patients." },
    { pmid := 39919154, year := 2025, kind := .mechanistic, polarity := .supports, note := "As the disease progresses, diaphragm and respiratory muscle weakness leads to respiratory function deterioration which clinically causes respiratory insufficiency and the need for ventilatory support [8,9]." },
    { pmid := 41386560, year := 2026, kind := .review, polarity := .supports, note := "Respiratory complications in NMDs can eventually lead to ventilatory insufficiency. This insufficiency is due to the progressive weakness of the respiratory muscles, such as the diaphragm, intercostal, bulbar, and glottic muscles, leading to hypoventilation, impaired cough, airway collapse, and an inability to control secretions, which can result in aspiration pneumonia[2, 3, 4]." },
    { pmid := 42469579, year := 2026, kind := .observational, polarity := .supports, note := "Children with NMD develop loss of respiratory muscle strength resulting in progressive restrictive lung disease, ineffective cough, chronic atelectasis, and chronic respiratory insufficiency [2]." },
    { pmid := 42707926, year := 2026, kind := .observational, polarity := .supports, note := "Progressive respiratory muscle weakness leads to chronic respiratory insufficiency and ultimately to reliance on mechanical ventilation." },
    { pmid := 42852007, year := 2026, kind := .mechanistic, polarity := .supports, note := "Respiratory failure from progressive weakening of respiratory muscles remains a primary cause of morbidity and mortality DMD." }
  ]

def st_respiratoryMuscleWeakness_hypoventilation : Statement where
  id := "st_respiratoryMuscleWeakness_hypoventilation"
  text := "skeletal muscle contraction lowers hypoventilation"
  claim := .effect s_respiratoryMuscleWeakness .neg (.phenotype p_hypoventilation)
  evidence := [
    { pmid := 31619245, year := 2019, kind := .observational, polarity := .supports, note := "As respiratory muscle weakness progresses, it results in the inability to generate a sufficient respiratory pressure to maintain adequate alveolar ventilation, leading to constant alveolar hypoventilation [3]." },
    { pmid := 38123347, year := 2024, kind := .review, polarity := .supports, note := "Inspiratory muscle weakness initially causes nocturnal hypoventilation and contributes to sleep-disordered breathing." },
    { pmid := 38658324, year := 2024, kind := .mechanistic, polarity := .supports, note := "Diaphragmatic weakness in DMD causes hypoventilation and elevated afterload on the right ventricle (RV)." },
    { pmid := 40396417, year := 2025, kind := .review, polarity := .supports, note := "The weakness of inspiratory muscles leads to decreased lung volumes and affects the ability to ventilate leading to alveolar hypoventilation and hypercapnia.✓At onset, ventilatory insufficiency may be only nocturnal." },
    { pmid := 41391907, year := 2025, kind := .review, polarity := .supports, note := "Progressive weakness of inspiratory and expiratory muscles leads to ineffective cough, mucus retention, sleep-disordered breathing, nocturnal hypoventilation, and ultimately chronic respiratory failure." },
    { pmid := 41386560, year := 2026, kind := .review, polarity := .supports, note := "This insufficiency is due to the progressive weakness of the respiratory muscles, such as the diaphragm, intercostal, bulbar, and glottic muscles, leading to hypoventilation, impaired cough, airway collapse, and an inability to control secretions, which can result in aspiration pneumonia[2, 3, 4]." },
    { pmid := 42788628, year := 2026, kind := .review, polarity := .supports, note := "Progressive respiratory muscle weakness leads to hypoventilation during sleep and impaired clearance of respiratory secretions." }
  ]

def st_respiratoryMuscleWeakness_obstructiveSleepApnea : Statement where
  id := "st_respiratoryMuscleWeakness_obstructiveSleepApnea"
  text := "skeletal muscle contraction lowers obstructive sleep apnea"
  claim := .effect s_respiratoryMuscleWeakness .neg (.phenotype p_obstructiveSleepApnea)
  evidence := [
    { pmid := 23024736, year := 2012, kind := .observational, polarity := .supports, note := "Particularly, weakness of the upper airway dilator muscles may lead to sleep-related breathing disorders such as obstructive sleep apnea (OSA) by increasing airway resistance [3, 4]." },
    { pmid := 23182642, year := 2012, kind := .review, polarity := .supports, note := "Weak oro-pharyngeal and respiratory muscles leading to obstructive sleep apnea and alveolar hypoventilation have been regarded as causative factors of daytime sleepiness; however, there is increasing evidence that tiredness primarily results from central nervous system dysfunction rather than progressive respiratory weakness [14]." },
    { pmid := 39919154, year := 2025, kind := .mechanistic, polarity := .supports, note := "In addition, in patients with DMD, progressive tongue weakness leads to obstructive sleep apnea, failure to control upper airway secretions, aspiration pneumonia and resultant hypoventilation, hypoxia and hypercapnia [23]." },
    { pmid := 42788628, year := 2026, kind := .review, polarity := .supports, note := "Hypotonia of the upper airway muscles, macroglossia, adenotonsillar hypertrophy, and GC‐associated obesity, can lead to OSA [17]." }
  ]

def st_respiratoryMuscleWeakness_respiratoryFailure : Statement where
  id := "st_respiratoryMuscleWeakness_respiratoryFailure"
  text := "skeletal muscle contraction lowers respiratory failure"
  claim := .effect s_respiratoryMuscleWeakness .neg (.phenotype p_respiratoryFailure)
  evidence := [
    { pmid := 39919154, year := 2025, kind := .mechanistic, polarity := .supports, note := "If left untreated, this progressive respiratory muscle weakness leads to death from respiratory failure in the second to third decade of life [9–12]" },
    { pmid := 40195304, year := 2025, kind := .mechanistic, polarity := .supports, note := "This has great translational relevance since one of the most common causes of death for patients is respiratory failure due to diaphragm impairment." },
    { pmid := 40922015, year := 2025, kind := .review, polarity := .supports, note := "Historically, the clinical focus in DMD was on skeletal muscle deterioration, as early loss of mobility and respiratory failure—caused by weakness of the diaphragm and intercostal muscles—were the most immediate life-limiting complications." },
    { pmid := 41552386, year := 2026, kind := .review, polarity := .supports, note := "At that time, these patients also develop progressive respiratory muscle weakness, which often leads to respiratory failure within the second or third decade of life.8,9,10,11" },
    { pmid := 42707926, year := 2026, kind := .observational, polarity := .supports, note := "This structural defect causes progressive deterioration of skeletal, respiratory, and cardiac muscles, which explains the development of chronic respiratory failure and the patient′s dependence on long‐term mechanical ventilation." },
    { pmid := 42852007, year := 2026, kind := .mechanistic, polarity := .supports, note := "Respiratory failure from progressive weakening of respiratory muscles remains a primary cause of morbidity and mortality DMD.40" }
  ]

-- st_progressiveMuscleDegeneration_hamstringContractures: no sound quote, no statement.

def st_myocardialFibrosis_abnormalEKG : Statement where
  id := "st_myocardialFibrosis_abnormalEKG"
  text := "myocardial fibrosis raises abnormal ekg"
  claim := .effect s_myocardialFibrosis .pos (.phenotype p_abnormalEKG)
  evidence := [
    { pmid := 35987773, year := 2022, kind := .review, polarity := .supports, note := "Some studies have suggested that a high R wave at lead V1 or right ventricular hypertrophy (RVH) in children with DMD is caused by fibrosis of the posterior basal part of the heart, which suggests that, with the progression of fibrosis, cardiac function is imparied, and RVH should be more apparent on ECG." },
    { pmid := 39075955, year := 2024, kind := .review, polarity := .supports, note := "This results in an increase in the amplitude of the R wave in V1 and/or V2 due to myocardial fibrosis, also detected by CMR." },
    { pmid := 43028453, year := 2026, kind := .observational, polarity := .supports, note := "Unlike the Q waves seen in hypertrophic cardiomyopathy, which are attributed to septal hypertrophy, the Q waves in DMD arise in the absence of increased wall thickness and are directly related to the fibrotic process that disrupts normal ventricular depolarization [15,16,17,18,19]." }
  ]

def st_progressiveMuscleDegeneration_hyperlordosis : Statement where
  id := "st_progressiveMuscleDegeneration_hyperlordosis"
  text := "progressive muscle degeneration raises hyperlordosis"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_hyperlordosis)
  evidence := [
    { pmid := 31443395, year := 2019, kind := .review, polarity := .supports, note := "Initial clinical symptoms tend to be noticed around 3–5 years of age and typically include apparent muscle weakness and fatigue in the legs and pelvic region, causing an abnormal gait, lordosis, and use of Gowers’ maneuver." },
    { pmid := 32080072, year := 2020, kind := .observational, polarity := .supports, note := "Sagittal spinal imbalance due to pelvic extensor and paraspinal muscle weakness leads to the characteristic hyperlordosis deformity." }
  ]

def st_progressiveMuscleDegeneration_difficultyClimbingStairs : Statement where
  id := "st_progressiveMuscleDegeneration_difficultyClimbingStairs"
  text := "progressive muscle degeneration raises difficulty climbing stairs"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_difficultyClimbingStairs)
  evidence := [
    { pmid := 39051216, year := 2024, kind := .review, polarity := .supports, note := "Proximal muscle weakness results in waddling gait and challenges in activities like sprinting, leaping, climbing stairs, and rising from a crouch." },
    { pmid := 40922015, year := 2025, kind := .review, polarity := .supports, note := "The weakness initially affects proximal muscle groups, such as those in the pelvic and shoulder girdles, leading to difficulties with tasks such as standing up from the floor, climbing stairs, and walking." },
    { pmid := 42647267, year := 2026, kind := .observational, polarity := .supports, note := "Weakness was also evident in the proximal muscles of both the upper and lower extremities, making it difficult for the patient to stand from a seated position, climb stairs, or lift his arms above shoulder height." },
    { pmid := 43013792, year := 2026, kind := .review, polarity := .supports, note := "As the commonest form of muscular dystrophy in childhood, affecting 1 in 5,000 live male births,1 Duchenne muscular dystrophy (DMD) causes progressive muscle weakness, leading to functional motor difficulties with activities such as walking, running, jumping, and climbing stairs.2 It is an X-linked genetic condition caused by pathogenic variants in the DMD gene, which encodes the protein dystrophin.3,4 The reduction or absence of dystrophin leads to membrane fragility and progressive loss of muscle tissue and function.3,4 Thousands of different pathogenic variants in DMD have been identified in people with dystrophinopathies.5 While de novo pathogenic variants are common in DMD, maternally inherited variants exist in two-thirds of patients.6,7" }
  ]

def st_progressiveMuscleDegeneration_kneeFlexionContracture : Statement where
  id := "st_progressiveMuscleDegeneration_kneeFlexionContracture"
  text := "progressive muscle degeneration raises knee flexion contracture"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_kneeFlexionContracture)
  evidence := [
    { pmid := 41752033, year := 2026, kind := .review, polarity := .supports, note := "Orthopedic correlate: In DMD, the earliest biomechanical failure is often at the ankle–plantarflexor interface, where eccentric loading during gait promotes preferential gastrocnemius–soleus degeneration → equinus contracture → altered gait kinematics → hip/knee flexion contractures [20,33]." }
  ]

def st_fibrofattyMuscleReplacement_calfMuscleHypertrophy : Statement where
  id := "st_fibrofattyMuscleReplacement_calfMuscleHypertrophy"
  text := "fibrofatty muscle replacement raises calf muscle hypertrophy"
  claim := .effect s_fibrofattyMuscleReplacement .pos (.phenotype p_calfMuscleHypertrophy)
  evidence := [
    { pmid := 39056750, year := 2024, kind := .review, polarity := .supports, note := "Calf hypertrophy tends to develop during early childhood due to the localized accumulation of fatty and fibrotic tissue [60]." }
  ]

def st_myocardialFibrosis_arrhythmia : Statement where
  id := "st_myocardialFibrosis_arrhythmia"
  text := "myocardial fibrosis raises arrhythmia"
  claim := .effect s_myocardialFibrosis .pos (.phenotype p_arrhythmia)
  evidence := [
    { pmid := 41923738, year := 2026, kind := .review, polarity := .supports, note := "Structural changes, including fibrosis and abnormal electrical conduction pathways, contribute to the development of arrhythmias, often leading to sudden cardiac death [34]." },
    { pmid := 42069587, year := 2026, kind := .mechanistic, polarity := .supports, note := "DMD causes early myocardial injury that advances to dilated cardiomyopathy, whereby fibrosis impairs heart function and increases arrhythmia risk and sudden cardiac death in young individuals [75–77]." },
    { pmid := 42524785, year := 2026, kind := .observational, polarity := .supports, note := "Over time, progressive myocardial fibrosis leads to ventricular dilation, systolic dysfunction, impaired diastolic relaxation, and an increased risk of ventricular arrhythmias." },
    { pmid := 42737844, year := 2026, kind := .review, polarity := .supports, note := "In turn, the subsequent increased deposition of collagen reinforces the existing mechano-profibrotic signals, aggravating myocardial remodeling and causing cardiac dysfunction and arrhythmogenesis [7,47,125,126,127]." },
    { pmid := 42784045, year := 2026, kind := .review, polarity := .supports, note := "Early progressive myocardial fibrosis generates arrhythmogenic substrates that predispose patients to ventricular tachycardia and sudden cardiac death, reinforcing the necessity of routine ambulatory Holter monitoring and early initiation of cardioprotective therapy (McNally et al., 2015) [51]." }
  ]

def st_progressiveMuscleDegeneration_tipToeGait : Statement where
  id := "st_progressiveMuscleDegeneration_tipToeGait"
  text := "progressive muscle degeneration raises tip-toe gait"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_tipToeGait)
  evidence := [
    { pmid := 24711886, year := 2014, kind := .observational, polarity := .supports, note := "The increasing weakness in the lower limbs led to toe walking and loss of ambulation by the age of 8 years." },
    { pmid := 28332368, year := 2017, kind := .observational, polarity := .supports, note := "The cell membrane destabilization resulting from the loss of dystrophin causes myofiber necrosis and progressive muscle weakness.2 As a consequence, the early symptoms of DMD are usually related to limb muscle weakness, leading to delayed onset of walking, toe walking, and waddling gait." },
    { pmid := 42548612, year := 2026, kind := .review, polarity := .supports, note := "As the disease progresses, muscle weakness can lead to progressive orthopedic deformities such as toe walking, pes cavus, or triceps surae contractures." },
    { pmid := 42707926, year := 2026, kind := .observational, polarity := .supports, note := "Common symptoms include delayed motor milestones, frequent stumbles, difficulty getting up from the floor (Gowers′ maneuver), and toe walking due to proximal muscle weakness." }
  ]

def st_sarcolemmalFragility_elevatedCreatineKinase : Statement where
  id := "st_sarcolemmalFragility_elevatedCreatineKinase"
  text := "plasma membrane organization lowers elevated circulating creatine kinase activity"
  claim := .effect s_sarcolemmalFragility .neg (.phenotype p_elevatedCreatineKinase)
  evidence := [
    { pmid := 40433579, year := 2025, kind := .review, polarity := .supports, note := "Increased sarcolemma permeability in children with dysfunctional dystrophin leads to creatine kinase release from muscle fibers [16]." },
    { pmid := 40724990, year := 2025, kind := .review, polarity := .supports, note := "This fragility results in membrane tears, leakage of enzymes such as creatine kinase (CK), and increased susceptibility to damage in heavily used muscles, like the diaphragm [9]." },
    { pmid := 40922015, year := 2025, kind := .review, polarity := .supports, note := "A defining biochemical hallmark of DMD is the elevation of plasma creatine kinase (CK) levels [19] which reflects ongoing sarcolemmal membrane damage [20]." },
    { pmid := 41089138, year := 2025, kind := .observational, polarity := .supports, note := "Muscle membrane damage increases sarcolemmal permeability, leading to leakage of CK, AST, ALT, and other intracellular proteins into the plasma [2,8]." },
    { pmid := 41328300, year := 2025, kind := .review, polarity := .supports, note := "This ultimately results in the formation of sarcolemmal lesions and membrane leakage,36 with the outflow of creatine kinase (CK) and lactate dehydrogenase (LDH) from the muscles,37 well-known serum markers of DMD,38 and the increase in intracellular Ca2+ concentration.39,40 Calcium influx has been demonstrated in both human and animal models.41,42 Furthermore, the loss of dystrophin leads to abnormal activity of various channels, including calcium-permeable channels, due to disturbed interactions between caveolin-3 and β-DG, exacerbating the influx of calcium.43 Repeated muscle injuries lead to mitochondrial dysfunction and a significant increase in reactive oxygen species (ROS) generation through dysregulation of the nuclear factor erythroid 2-related factor 2 (NRF2) activity and the expression of its targets, like NADPH oxidase 2 (NOX2) or heme oxygenase-1 (HO-1).44" }
  ]

end BioLean.Diseases.DuchenneMuscularDystrophy
