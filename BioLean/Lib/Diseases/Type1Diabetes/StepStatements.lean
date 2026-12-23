import BioLean
import BioLean.Lib.Diseases.Type1Diabetes

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_1_diabetes/steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type1Diabetes

def st_geneticSusceptibility_autoimmuneDestructionOfBetaCells : Statement where
  id := "st_geneticSusceptibility_autoimmuneDestructionOfBetaCells"
  text := "genetic susceptibility raises autoimmune destruction of beta cells"
  claim := .effect s_geneticSusceptibility .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 39859479, year := 2025, kind := .review, polarity := .supports, note := "The genetic predisposition to DM1, particularly through MHC loci like HLA class I and II alleles, further compounds the autoimmune response by presenting autoantigens to T cells, driving the destruction of beta cells [23]." },
    { pmid := 41081710, year := 2025, kind := .review, polarity := .supports, note := "Both MHC/HLA class I and II variants interactively contribute to T1D by respectively driving autoreactive CD8 and CD4 T cell responses that cooperatively destroy insulin-producing pancreatic β cells." },
    { pmid := 41696098, year := 2026, kind := .review, polarity := .supports, note := "The peptide-binding properties of HLA-DQ2 and HLA-DQ8 enhance autoreactive T-cell activation, promoting β-cell destruction." },
    { pmid := 41767434, year := 2026, kind := .review, polarity := .supports, note := "Particularly HLA class II alleles, such as HLA-DR3-DQ2 and HLA-DR4-DQ8, increase susceptibility to autoimmune β-cell destruction [4]." },
    { pmid := 41930083, year := 2026, kind := .observational, polarity := .supports, note := "Type 1 diabetes is characterized by autoimmune destruction of pancreatic β-cells, driven by a combination of genetic susceptibility and environmental triggers." },
    { pmid := 42050914, year := 2026, kind := .review, polarity := .supports, note := "The pathophysiology of T1D involves a complex interplay between genetic susceptibility and environmental triggers, culminating in T cell– and B cell–mediated autoimmune destruction of β-cells." },
    { pmid := 42233023, year := 2026, kind := .observational, polarity := .supports, note := "Type 1 diabetes (T1D) is a chronic autoimmune disorder arising from the interaction of genetic predisposition and environmental influences, ultimately resulting in immune-mediated destruction of pancreatic β cells (1, 2)." },
    { pmid := 42356291, year := 2026, kind := .review, polarity := .supports, note := "Type 1 Diabetes (T1D) is a complex autoimmune disorder characterized by immune-mediated destruction of pancreatic β cells, driven by genetic susceptibility and modulated by environmental factors, notably the gut microbiome." },
    { pmid := 42496430, year := 2026, kind := .review, polarity := .supports, note := "Certain HLA variants significantly increase the risk of T1DM by making the immune system more likely to mistakenly attack the body’s own pancreatic β-cells." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "The HLA region on chromosome 6p21 accounts for approximately 50% of T1D genetic risk, with HLA-DR3/DQ2 and HLA-DR4/DQ8 haplotypes predisposing and HLA-DR15/DQ6 protecting against autoimmune beta-cell destruction84,85." }
  ]

-- st_environmentalTriggers_interferonDrivenBetaCellResponse: no sound quote, no statement.

-- st_environmentalTriggers_persistentLowGradeIsletEnteroviralInfection: no sound quote, no statement.

-- st_environmentalTriggers_gutPancreasLymphNodeCrosstalk: no sound quote, no statement.

def st_environmentalTriggers_autoimmuneDestructionOfBetaCells : Statement where
  id := "st_environmentalTriggers_autoimmuneDestructionOfBetaCells"
  text := "environmental triggers raises autoimmune destruction of beta cells"
  claim := .effect s_environmentalTriggers .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 33599437, year := 2021, kind := .review, polarity := .supports, note := "Type 1 diabetes develops in people who are genetically predisposed for it, after specific autoimmune destruction of pancreatic β cells is induced by environmental factors." },
    { pmid := 38628629, year := 2024, kind := .review, polarity := .supports, note := "These results provide consistent evidence that enteroviruses trigger the autoimmune response against pancreatic islets resulting in inflammation, destruction of β-cells, and initiation of T1DM (20,25)." },
    { pmid := 40352233, year := 2025, kind := .observational, polarity := .supports, note := "Environmental triggers, including viral infections (e.g., enteroviruses) and advanced glycation end-products (AGEs), exacerbate β-cell destruction by activating the immune system [18,19]." },
    { pmid := 41373764, year := 2025, kind := .review, polarity := .supports, note := "This review synthesizes compelling evidence that environmental factors are pivotal drivers in the pathogenesis and progression of Type 1 Diabetes (T1D), interacting with genetic susceptibility to trigger and modulate the autoimmune destruction of pancreatic β-cells [1,2,99]." },
    { pmid := 41915459, year := 2026, kind := .review, polarity := .supports, note := "Type 1 diabetes arises from the interplay of genetic susceptibility and environmental exposures, leading to autoimmune β-cell destruction." },
    { pmid := 41930083, year := 2026, kind := .observational, polarity := .supports, note := "Type 1 diabetes is characterized by autoimmune destruction of pancreatic β-cells, driven by a combination of genetic susceptibility and environmental triggers." },
    { pmid := 42050914, year := 2026, kind := .review, polarity := .supports, note := "The pathophysiology of T1D involves a complex interplay between genetic susceptibility and environmental triggers, culminating in T cell– and B cell–mediated autoimmune destruction of β-cells." },
    { pmid := 42233023, year := 2026, kind := .observational, polarity := .supports, note := "Type 1 diabetes (T1D) is a chronic autoimmune disorder arising from the interaction of genetic predisposition and environmental influences, ultimately resulting in immune-mediated destruction of pancreatic β cells (1, 2)." },
    { pmid := 42714681, year := 2026, kind := .review, polarity := .supports, note := "Type 1 Diabetes (T1D) is an autoimmune disorder where a combination of genetic predisposition and environmental factors trigger the immune system to destroy the pancreatic β-cells, resulting in a severe and absolute insulin deficiency." }
  ]

def st_persistentLowGradeIsletEnteroviralInfection_interferonDrivenBetaCellResponse : Statement where
  id := "st_persistentLowGradeIsletEnteroviralInfection_interferonDrivenBetaCellResponse"
  text := "persistent low-grade islet enteroviral infection raises interferon-driven beta cell response"
  claim := .effect s_persistentLowGradeIsletEnteroviralInfection .pos (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 38446892, year := 2024, kind := .inVitro, polarity := .supports, note := "However, besides causing β cell lysis and self-antigen release, CVB infection triggers a type I IFN response (1), which may create an immunogenic environment and induce the secondary HLA-I hyperexpression colocalized with viral VP1 protein in islets of patients with T1D (10) and persisting years after clinical diagnosis (40)." },
    { pmid := 41053097, year := 2025, kind := .inVitro, polarity := .supports, note := "In line with previous reports11,57,58, infection of human islets with CVB3 and CVB4 induced a strong type I interferon response, evidenced by the upregulation of IFN-β (IFNB1) mRNA and the consequent production of of interferon-stimulated genes (ISGs), including CXCL10 and OAS1 (Figure S7G–I)." }
  ]

def st_gutPancreasLymphNodeCrosstalk_autoimmuneDestructionOfBetaCells : Statement where
  id := "st_gutPancreasLymphNodeCrosstalk_autoimmuneDestructionOfBetaCells"
  text := "gut-pancreas lymph node crosstalk raises autoimmune destruction of beta cells"
  claim := .effect s_gutPancreasLymphNodeCrosstalk .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 30158926, year := 2018, kind := .review, polarity := .supports, note := "Macromolecules derived from diet and microbial antigens are able to pass through the epithelial barrier and consequently trigger intestinal inflammation that could lead to pancreatic beta cell attack (95)." },
    { pmid := 40607421, year := 2025, kind := .review, polarity := .supports, note := "These alterations in gut integrity led to a higher presence of bacterial 16S DNA in the pancreatic-draining lymph nodes, suggesting a ‘leaky’ gut that may exacerbate T1D onset and development by activating dendritic cells and promoting autoreactive, cytotoxic T-cell responses in the pancreatic islets." },
    { pmid := 42356291, year := 2026, kind := .review, polarity := .supports, note := "These microbial alterations may contribute to impaired intestinal barrier integrity, thereby facilitating the translocation of microbial components and luminal antigens that can activate islet-reactive T cells and promote autoimmune responses involved in β-cell destruction." }
  ]

def st_interferonDrivenBetaCellResponse_autoimmuneDestructionOfBetaCells : Statement where
  id := "st_interferonDrivenBetaCellResponse_autoimmuneDestructionOfBetaCells"
  text := "interferon-driven beta cell response raises autoimmune destruction of beta cells"
  claim := .effect s_interferonDrivenBetaCellResponse .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 32226409, year := 2020, kind := .review, polarity := .supports, note := "Additionally, the IFN-α-triggered overexpression of MHC-| (major histocompatibility complex class I) can evoke more efficient self-antigen presentation and render beta-cells more easily attacked by autoreactive immune cells (35)." },
    { pmid := 33679609, year := 2020, kind := .review, polarity := .supports, note := "The presence of IFNα/β is correlated with characteristic MHC class I (MHC-I) hyperexpression found in the islets of patients with T1D, suggesting that T1-IFNs enhance β cell recognition by autoreactive cytotoxic CD8+ T lymphocytes and insulin-producing pancreatic β cells through increasing MHC I expression (48)." },
    { pmid := 34335595, year := 2021, kind := .review, polarity := .supports, note := "It is known that pancreatic IFN-α upregulates the expression of MHC I and costimulatory molecules on the pancreatic β cells in T1D patients, leading to autoantigen presentation and activation of cytotoxic CD8+ T cells, which is considered as the early event of T1D (46, 47)." },
    { pmid := 35650334, year := 2022, kind := .review, polarity := .supports, note := "Furthermore, overexpression of HLA-I molecules mediated by local IFNα production enhances the presentation of viral antigens and/or islet autoantigens, which could promote the recruitment and activation of pre-existing specific autoreactive T cells in genetically predisposed individuals, as well as β-cell destruction145,165–168." },
    { pmid := 36289205, year := 2022, kind := .inVitro, polarity := .supports, note := "IFN-Ι signalling is involved in the aetiology of T1D through upregulation of MHC Class Ι expression and antigen presentation, which leads to the targeting of cytotoxic autoimmunity towards β-cells5,6." },
    { pmid := 38926794, year := 2024, kind := .other, polarity := .supports, note := "In T1DM susceptible individuals, both normal or activated antiviral responses could trigger apoptosis of infected pancreatic β cells, which express an elevated quantity of IFIH1 RNA, and lead to type 1 interferon signalling, improving HLA class I expression on β-cells, thus enhancing cytotoxic CD-8 T cell-mediated destruction [36]." },
    { pmid := 40966855, year := 2025, kind := .inVitro, polarity := .supports, note := "IFN-α expression was detected in islets from individuals with type 1 diabetes and there is evidence for a type I IFN signature before the onset of the disease, suggesting its relevant role in early stages of type 1 diabetes.4 This cytokine directly induces endoplasmic reticulum (ER) stress, chemokine release and the overexpression of HLA class I proteins in human beta cells, three hallmarks of type 1 diabetes7,8 that contribute to beta cell recognition and islet infiltration by CD8+ T cells, eventually causing beta cell death.2" },
    { pmid := 41026533, year := 2025, kind := .observational, polarity := .supports, note := "Evidence from human and mouse studies demonstrated that IFN-α can enhance HLA class I expression in islets, promoting β cell antigen presentation and CD8+ T cell–mediated cytotoxicity in T1D (29, 30)." },
    { pmid := 41153754, year := 2025, kind := .review, polarity := .supports, note := "Specifically, IFN-α (1) upregulates MHC class I expression on pancreatic β-cells, enhancing their visibility to CD8+ T cells; (2) induces the production of chemokines that attract cytotoxic T lymphocytes (CTLs) and natural killer (NK) cells to the islets; (3) stimulates autoimmune reactivity against β-cells; (4) promotes endoplasmic reticulum (ER) stress; and (5) inhibits insulin synthesis, further contributing to β-cell dysfunction and destruction [168]." },
    { pmid := 41200280, year := 2025, kind := .review, polarity := .supports, note := "Specifically, locally released IFN‐I induces aberrantly high expression of human leukocyte antigen class I (HLA‐I) on islet cells, facilitating T‐cell activation and ultimately leading to β‐cell destruction [290]." },
    { pmid := 42072684, year := 2026, kind := .review, polarity := .supports, note := "Mechanistic studies in human β cells have shown that IFN-α enhances antigen presentation, induces chemokine production such as CXCL10, and promotes cellular stress pathways that increase β-cell visibility to autoreactive CD8+ T cells [69,70,71]." },
    { pmid := 42974164, year := 2026, kind := .review, polarity := .supports, note := "This interaction becomes self-reinforcing as type I interferons and T-cell-derived IFN-γ activate JAK–STAT signaling and increase β-cell HLA class I expression, enhancing recognition by cytotoxic CD8+ T cells." }
  ]

def st_autoimmuneDestructionOfBetaCells_insulinDeficiency : Statement where
  id := "st_autoimmuneDestructionOfBetaCells_insulinDeficiency"
  text := "autoimmune destruction of beta cells raises insulin deficiency"
  claim := .effect s_autoimmuneDestructionOfBetaCells .pos (.phenotype s_insulinDeficiency)
  evidence := [
    { pmid := 11473026, year := 2001, kind := .inVitro, polarity := .supports, note := "Type 1 diabetes generally results from autoimmune destruction of pancreatic islet beta-cells, with consequent absolute insulin deficiency and complete dependence on exogenous insulin treatment." },
    { pmid := 11596660, year := 2001, kind := .review, polarity := .supports, note := "Type I (insulin-dependent) diabetes mellitus is caused by an autoimmune destruction of the insulin producing beta cells, resulting in insulin deficiency." },
    { pmid := 22454627, year := 2012, kind := .review, polarity := .supports, note := "Unlike type 2 diabetes which is caused by the loss of insulin sensitivity, type 1 diabetes (T1D) is manifested by the absolute deficiency of insulin secretion due to the loss of β mass by autoimmune response against β-cell self-antigens." },
    { pmid := 29514095, year := 2018, kind := .observational, polarity := .supports, note := "The long-standing view of T1D pathogenesis was that autoimmune β cell destruction resulted in complete loss of pancreatic insulin secretion." },
    { pmid := 31792456, year := 2019, kind := .observational, polarity := .supports, note := "Viruses are implicated in autoimmune destruction of pancreatic islet β cells, which results in insulin deficiency and type 1 diabetes (T1D) 1-4 ." },
    { pmid := 37111467, year := 2023, kind := .review, polarity := .supports, note := "Type 1 diabetes mellitus (T1D) is an autoimmune disease characterized by progressive and irreversible autoimmune destruction of pancreatic beta cell islets, resulting in absolute insulin deficiency." },
    { pmid := 39594662, year := 2024, kind := .review, polarity := .supports, note := "In T1D, autoimmune destruction of beta cells results in insulin deficiency, which in turn may dysregulate alpha cell function, leading to elevated glucagon levels and impaired glucose homeostasis." },
    { pmid := 40734585, year := 2025, kind := .review, polarity := .supports, note := "Type 1 diabetes is characterized by autoimmune destruction of pancreatic β‐cells, leading to absolute insulin deficiency, and represents about 5%–10% of diagnosed cases of diabetes." },
    { pmid := 41147756, year := 2025, kind := .inVitro, polarity := .supports, note := "Type 1 Diabetes (T1D) is characterized by autoimmune destruction of pancreatic beta cells, resulting in insulin deficiency." },
    { pmid := 41258222, year := 2025, kind := .observational, polarity := .supports, note := "Type 1 diabetes (T1D) results from a T cell-driven autoimmune process that leads to destruction of the majority of pancreatic beta cells, leading to insulin deficiency1." },
    { pmid := 42789098, year := 2027, kind := .review, polarity := .supports, note := "Childhood- and adult-onset type 1 diabetes share a common autoimmune pathogenesis, defined by diabetes autoantibody positivity and progressive beta cell destruction, ultimately leading to insulin deficiency." }
  ]

def st_insulinDeficiency_hyperglycemia : Statement where
  id := "st_insulinDeficiency_hyperglycemia"
  text := "insulin deficiency raises hyperglycemia"
  claim := .effect s_insulinDeficiency .pos (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 21423183, year := 2011, kind := .observational, polarity := .supports, note := "For instance, by the time relative insulin deficiency manifests itself as hyperglycemia and the diagnosis of type 2 diabetes is made, significant pancreatic α-cell insufficiency has already occurred1." },
    { pmid := 28138367, year := 2017, kind := .review, polarity := .supports, note := "Insulin deficiency results in elevated blood glucose levels (hyperglycemia) and impaired metabolism of carbohydrates, fat and proteins." },
    { pmid := 43027859, year := 2026, kind := .review, polarity := .supports, note := "Insulin deficiency is observed as post-prandial hyperglycemia due to delayed early insulin secretion [631]." }
  ]

def st_insulinDeficiency_impairedGlucoseUtilization : Statement where
  id := "st_insulinDeficiency_impairedGlucoseUtilization"
  text := "insulin deficiency raises impaired glucose utilization"
  claim := .effect s_insulinDeficiency .pos (.phenotype s_impairedGlucoseUtilization)
  evidence := [
    { pmid := 40461763, year := 2025, kind := .mechanistic, polarity := .supports, note := "Insulin deficiency impairs glucose uptake and glycolysis." },
    { pmid := 40700575, year := 2025, kind := .review, polarity := .supports, note := "Nonetheless, the hypoinsulinemia of fasting reduces GLUT4 in myocyte plasma membranes of resting skeletal muscle (59), effectively driving a reduction in glucose uptake." },
    { pmid := 41154746, year := 2025, kind := .mechanistic, polarity := .supports, note := "Insulin deficiency impairs glucose uptake in skeletal muscles, contributing to hyperglycemia." },
    { pmid := 41614828, year := 2025, kind := .review, polarity := .supports, note := "Insulinopenia leads to decreased glucose uptake by muscle and adipose tissues, reduction in glycogen synthesis, and diminished lipogenesis [6]." },
    { pmid := 41883449, year := 2026, kind := .observational, polarity := .supports, note := "Insulin deficiency results in excess hepatic glucose output (from increased gluconeogenesis and glycogenolysis) along with impaired glucose uptake by skeletal muscle and adipose tissue associated with symptomatic hyperglycemia (polydipsia and polyurea) seen in DKA[2]." },
    { pmid := 42124340, year := 2026, kind := .observational, polarity := .supports, note := "BACKGROUND Insulin deficiency can cause hypothermia by preventing glucose uptake into cells, and acidosis can impair metabolic rate." },
    { pmid := 42368513, year := 2026, kind := .mechanistic, polarity := .supports, note := "Insulin-deficient diabetes develops primarily through immune-mediated destruction of pancreatic β-cells, resulting in absolute insulin deficiency. This leads to reduced glucose uptake and persistent hyperglycemia, ultimately disrupting normal glucose homeostasis." },
    { pmid := 42627054, year := 2026, kind := .review, polarity := .supports, note := "Insulin deficiency reduces glucose uptake and suppresses glycolysis, resulting in decreased ATP production in osteoblasts (153)." },
    { pmid := 42737831, year := 2026, kind := .mechanistic, polarity := .supports, note := "These symptoms arise as complications of insulin deficiency, which reduces peripheral glucose uptake and causes subsequent glucosuria-driven diuresis [7]." },
    { pmid := 42798428, year := 2026, kind := .observational, polarity := .supports, note := "However, in the context of diabetes, where insulin deficiency hampers glucose utilization, fatty acids become the predominant energy substrate and undergo extensive oxidation in the liver, resulting in increased ketone body production." },
    { pmid := 43041405, year := 2026, kind := .observational, polarity := .supports, note := "On one hand, insulin deficiency in the body or reduced insulin sensitivity in tissues and organs can lead to impaired glucose uptake and utilization and exacerbate lipolysis, leading to excessive ketogenesis (46), thereby inducing DKA." }
  ]

def st_insulinDeficiency_increasedLipolysis : Statement where
  id := "st_insulinDeficiency_increasedLipolysis"
  text := "insulin deficiency raises increased lipolysis"
  claim := .effect s_insulinDeficiency .pos (.phenotype s_increasedLipolysis)
  evidence := [
    { pmid := 41281883, year := 2025, kind := .review, polarity := .supports, note := "Among them, insulin deficiency is believed to contribute to severe HTG by over-activating lipolysis, increasing FFA levels, and suppressing lipoprotein lipase, leading to decreased clearance of very low density lipoprotein (VLDL) and chylomicrons." },
    { pmid := 41961206, year := 2026, kind := .review, polarity := .supports, note := "Hyperlipolytic states driven by insulin deficiency, inflammation, or hormonal excess often associate with insulin resistance despite reduced adiposity." },
    { pmid := 41963916, year := 2026, kind := .review, polarity := .supports, note := "Conversely, low insulin levels—as seen in untreated type 1 diabetes—permit ongoing lipolysis and do not support lipogenesis, resulting in weight loss." },
    { pmid := 42807966, year := 2026, kind := .observational, polarity := .supports, note := "When insulin is lacking, unchecked lipolysis increases the delivery of free fatty acids to the liver, where they are converted to acetoacetate and β‐hydroxybutyrate." },
    { pmid := 42984684, year := 2026, kind := .observational, polarity := .supports, note := "Patients with T1DM are insulin-dependent, and absolute insulin deficiency results in increased lipolysis, free fatty acid transport to the liver, and increased fatty acid metabolism." },
    { pmid := 43044660, year := 2026, kind := .observational, polarity := .supports, note := "Thus, SGLT2i can exacerbate insulin-insufficiency and hyperglucagonemia in type 2 diabetes, which, in the right setting, can promote lipolysis and ketogenesis and lead to ketoacidosis." }
  ]

def st_hyperglycemia_glucosuria : Statement where
  id := "st_hyperglycemia_glucosuria"
  text := "hyperglycemia raises glycosuria"
  claim := .effect s_hyperglycemia .pos (.phenotype p_glucosuria)
  evidence := [
    { pmid := 39082939, year := 2024, kind := .mechanistic, polarity := .supports, note := "In conditions such as overt hyperglycemia (beyond the renal glucose threshold), genetic loss of glucose transporters like GLUT2 (de Souza Cordeiro et al., 2021; de Souza Cordeiro et al., 2022; Sakamoto et al., 2000) or SGLT2 (Kleta et al., 2004), and/or renal dysfunction, glucose is excreted in the urine." },
    { pmid := 41479824, year := 2025, kind := .review, polarity := .supports, note := "B: Glucosuria occurs when glucose reabsorption in the proximal tubule is inhibited or when the plasma glucose concentration exceeds the kidney threshold for glucose reabsorption." },
    { pmid := 42676592, year := 2026, kind := .review, polarity := .supports, note := "In diabetes mellitus, chronic hyperglycemia can exceed the tubular reabsorptive capacity. Once plasma glucose concentrations surpass the tubular transport maximum historically termed the “renal threshold” glucose begins to spill into the urine, producing measurable glucosuria." }
  ]

def st_hyperglycemia_polyuria : Statement where
  id := "st_hyperglycemia_polyuria"
  text := "hyperglycemia raises polyuria"
  claim := .effect s_hyperglycemia .pos (.phenotype p_polyuria)
  evidence := [
    { pmid := 27297342, year := 2016, kind := .review, polarity := .supports, note := "While lowering glucose concentrations will ameliorate immediate symptoms of hyperglycemia (polyuria, polydipsia, and weight loss) and longer term microvascular disease, there is less evidence for targeting HbA1c to lower cardiovascular risk." },
    { pmid := 41631218, year := 2025, kind := .observational, polarity := .supports, note := "HHS results from relative insulin deficiency with relative absence of ketosis, leading to osmotic diuresis from hyperglycemia." },
    { pmid := 43027859, year := 2026, kind := .review, polarity := .supports, note := "Plasma glucose criteria include fasting plasma glucose (FPG) level and two-hour plasma glucose (2 h PG) level during a 75 g oral glucose tolerance test (OGTT); it can also be indicated by characteristic symptoms of hyperglycemia, such as polyuria, polydipsia, unexplained weight loss, or a hyperglycemic crisis, such as diabetic ketoacidosis (DKA) or a hyperglycemic hyperosmolar state (HHS) [6]." }
  ]

def st_hyperglycemia_polydipsia : Statement where
  id := "st_hyperglycemia_polydipsia"
  text := "hyperglycemia raises polydipsia"
  claim := .effect s_hyperglycemia .pos (.phenotype p_polydipsia)
  evidence := [
    { pmid := 42643696, year := 2026, kind := .observational, polarity := .supports, note := "Polydipsia is a hallmark symptom of metabolic abnormalities in diabetes and is not merely a response to dehydration. It is primarily driven by osmotic diuresis caused by hyperglycemia." }
  ]

-- st_hyperglycemia_diabeticKetoacidosisDKA: no sound quote, no statement.

-- st_impairedGlucoseUtilization_weightLoss: no sound quote, no statement.

-- st_impairedGlucoseUtilization_fatigue: no sound quote, no statement.

def st_erStressAndUnfoldedProteinResponse_autoimmuneDestructionOfBetaCells : Statement where
  id := "st_erStressAndUnfoldedProteinResponse_autoimmuneDestructionOfBetaCells"
  text := "er stress and unfolded protein response raises autoimmune destruction of beta cells"
  claim := .effect s_erStressAndUnfoldedProteinResponse .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 41915459, year := 2026, kind := .review, polarity := .supports, note := "IR and β-cell compensation: increased insulin demand drives β-cell hypersecretion, leading to oxidative and ER stress that enhances autoimmune β-cell injury." },
    { pmid := 42907150, year := 2026, kind := .review, polarity := .supports, note := "Under conditions of inflammatory, metabolic, viral, or endoplasmic reticulum (ER) stress, β-cells undergo adaptive and maladaptive responses that can enhance their immunogenicity and susceptibility to immune-mediated killing [10,11]." }
  ]

def st_increasedLipolysis_diabeticKetoacidosisDKA : Statement where
  id := "st_increasedLipolysis_diabeticKetoacidosisDKA"
  text := "increased lipolysis raises diabetic ketoacidosis (dka)"
  claim := .effect s_increasedLipolysis .pos (.phenotype s_diabeticKetoacidosisDKA)
  evidence := [
    { pmid := 7476323, year := 1995, kind := .mechanistic, polarity := .supports, note := "Insulin deficiency as seen in insulin-dependent diabetes mellitus causes an activation of lipolysis in adipose tissue that results in hydrolysis of stored triglycerides and release of large amounts of fatty acids into the plasma, leading to diabetic ketoacidosis (DKA)." },
    { pmid := 12668546, year := 2003, kind := .review, polarity := .supports, note := "Associated with elevated levels of counterregulatory hormones, insulin deficiency can trigger hepatic glucose production and reduced glucose uptake, resulting in hyperglycemia, and can also stimulate lipolysis and ketogenesis, resulting in ketoacidosis." },
    { pmid := 42704622, year := 2026, kind := .observational, polarity := .supports, note := "Moreover, SGLT2 inhibitors mimic fasting state shifting metabolism toward enhanced lipolysis and ketogenesis. They reduce insulin levels and increase glucagon concentrations, creating a hormonal environment that favours accelerated hepatic ketone production. This metabolic shift can deepen the degree of ketoacidosis once it begins, thereby lowering pH more profoundly than in patients not taking these agents." }
  ]

-- st_chronicComplications_diabeticRetinopathy: no sound quote, no statement.

-- st_chronicComplications_diabeticNeuropathy: no sound quote, no statement.

-- st_chronicComplications_diabeticNephropathy: no sound quote, no statement.

-- st_chronicComplications_coronaryArteryDisease: no sound quote, no statement.

-- st_chronicComplications_stroke: no sound quote, no statement.

def st_polyuria_polydipsia : Statement where
  id := "st_polyuria_polydipsia"
  text := "polyuria raises polydipsia"
  claim := .effect p_polyuria .pos (.phenotype p_polydipsia)
  evidence := [
    { pmid := 24578711, year := 2014, kind := .review, polarity := .supports, note := "Nephrogenic diabetes insipidus (NDI), which can be inherited or acquired and is caused by an impaired response of the kidney to the antidiuretic hormone (ADH), results in a decreased ability to concentrate urine, which leads to polyuria and compensatory polydipsia." },
    { pmid := 31004513, year := 2019, kind := .review, polarity := .supports, note := "While central diabetes insipidus is characterized by a complete (complete central diabetes insipidus) or partial (partial central diabetes insipidus) insufficient vasopressin (AVP) secretion from the pituitary,39, 40 nephrogenic diabetes insipidus results from an AVP resistance of the kidneys41 both leading to hypotonic polyuria with compensatory polydipsia." },
    { pmid := 35771962, year := 2022, kind := .review, polarity := .supports, note := "AVP deficiency leads to the inability to concentrate urine and excessive renal water losses, resulting in a clinical syndrome of hypotonic polyuria with compensatory thirst." },
    { pmid := 40806548, year := 2025, kind := .observational, polarity := .supports, note := "Because NDI results from renal resistance to AVP, affected individuals excrete large volumes of dilute urine, leading to compensatory polydipsia." },
    { pmid := 41688875, year := 2026, kind := .review, polarity := .supports, note := "Causes of polyuria and polydipsia (PU/PD) can be divided into primary polyuria with compensatory polydipsia or primary polydipsia with secondary polyuria." },
    { pmid := 42589388, year := 2026, kind := .review, polarity := .supports, note := "The resulting polyuria and compensatory polydipsia create a state of chronic vulnerability whereby any interruption in fluid intake, such as during acute illness, can rapidly shift the balance toward toxicity." },
    { pmid := 42737831, year := 2026, kind := .mechanistic, polarity := .supports, note := "Osmotic diuresis occurs when excess glucose filtration exceeds the tubular maximum for glucose, thereby reducing water reabsorption in the tubules and collecting ducts; this ultimately results in polyuria, natriuresis, and compensatory polydipsia [4,5,6]." }
  ]

end BioLean.Diseases.Type1Diabetes
