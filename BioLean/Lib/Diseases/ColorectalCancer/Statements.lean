import BioLean
import BioLean.Lib.Diseases.ColorectalCancer
import BioLean.Lib.Diseases.ColorectalCancer.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/colorectal_cancer/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.ColorectalCancer

def st_apcLossInIntestinalStemCells_wntAndRASPathwayCooperation : Statement where
  id := "st_apcLossInIntestinalStemCells_wntAndRASPathwayCooperation"
  text := "apc loss in intestinal stem cells raises wnt and ras pathway cooperation"
  claim := .effect s_apcLossInIntestinalStemCells .pos (.phenotype s_wntAndRASPathwayCooperation)
  evidence := [
    { pmid := 27617575, year := 2017, kind := .review, polarity := .supports, note := "Loss of APC is the main driver of Wnt signaling in colorectal cancer and its important role was further highlighted by several recent studies." },
    { pmid := 34980884, year := 2022, kind := .review, polarity := .supports, note := "The APC protein is located in the cytoplasm, and mutations in this protein cause Wnt pathway activation in human cancers." },
    { pmid := 42147347, year := 2026, kind := .review, polarity := .supports, note := "APC loss activates Wnt/β-catenin signaling; KRAS/BRAF mutations activate the RAS–RAF–MEK–ERK (MAPK) cascade; PIK3CA mutations activate PI3K–AKT–mTOR signaling; and TP53 loss impairs DNA-damage response and apoptosis." },
    { pmid := 42681653, year := 2026, kind := .review, polarity := .supports, note := "APC inactivation inhibits low-density lipoprotein (LDL) uptake by activating the β-catenin-proprotein convertase subtilisin/kexin type 9 (PCSK9) signaling axis, while simultaneously enhancing the mevalonate metabolic pathway, thereby promoting the production of isoprenoid metabolites as intermediate products. The resulting accumulation of geranylgeranyl pyrophosphate (GGPP) promotes the localization of KRAS to the cell membrane, thereby maintaining sustained activation of the KRAS signaling pathway and ultimately driving CRC cell proliferation [123]." },
    { pmid := 42782784, year := 2026, kind := .review, polarity := .supports, note := "In conventional adenomas, APC loss establishes a permissive, WNT-driven stem-like background upon which additional alterations act cumulatively." },
    { pmid := 42782861, year := 2026, kind := .review, polarity := .supports, note := "However, mutations in APC disrupt the pathway regulation, resulting in β-catenin accumulation and therefore hyperactivation of Wnt signalling." },
    { pmid := 42919442, year := 2026, kind := .review, polarity := .supports, note := "APC loss establishes constitutive Wnt/β-catenin signaling in CRC, creating a background on which oncogenic KRAS can accelerate plasticity and progression [83, 89]." }
  ]

def st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence : Statement where
  id := "st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence"
  text := "receptor guanylyl cyclase signaling pathway lowers adenoma-carcinoma sequence"
  claim := .effect s_gucy2cTumorSuppressiveAxisSilencing .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 37927469, year := 2023, kind := .review, polarity := .supports, note := "In CRC, the GN and GU expression is lost due to abnormal APC-β-catenin-TCF transcriptional regulation in the early phase of tumor formation. This impairs the GC-C signaling axis and disrupts intestinal homeostasis, contributing to tumor initiation." },
    { pmid := 41960141, year := 2025, kind := .review, polarity := .supports, note := "Silencing GUCY2C is a universal characteristic of colorectal tumorigenesis, which contributes to the promotion of crypt hyperplasia, acceleration of the cell cycle, induction of DNA damage, and higher susceptibility to tumor development." },
    { pmid := 42502958, year := 2026, kind := .review, polarity := .supports, note := "Deficiency in GUCY2C signaling accelerates tumorigenesis in the context of APC mutations in mice by enhancing proliferation and reducing genomic stability." }
  ]

def st_wntAndRASPathwayCooperation_emtLinkedInvasiveDissemination : Statement where
  id := "st_wntAndRASPathwayCooperation_emtLinkedInvasiveDissemination"
  text := "wnt and ras pathway cooperation raises emt-linked invasive dissemination"
  claim := .effect s_wntAndRASPathwayCooperation .pos (.phenotype s_emtLinkedInvasiveDissemination)
  evidence := [
    { pmid := 41899428, year := 2026, kind := .review, polarity := .supports, note := "In addition, Wnt signaling is activated by RHBDD1, inducing phosphorylated 0-catenin that enhances EMT and stemness by upregulating ZEB1 [100]." },
    { pmid := 42147347, year := 2026, kind := .review, polarity := .supports, note := "Research has shown that CAFs in CRC cells release exosomes that increase miR-92a-3p levels, thereby stimulating activation of the Wnt/β-catenin pathway (Lin et al., 2024), preventing mitochondrial apoptosis while promoting CRC stemness, epithelial-mesenchymal transition (EMT), and resistance to 5-fluorouracil (5-FU) and oxaliplatin (Hu J. L. et al., 2019)." },
    { pmid := 42613325, year := 2026, kind := .review, polarity := .supports, note := "By promoting EMT, WNT signaling enhances the invasive capacity of cancer cells, facilitating local tissue infiltration and distant metastasis." },
    { pmid := 43115001, year := 2026, kind := .review, polarity := .supports, note := "The increase in CRNDE half‐life induces the Ras/mitogen‐activated protein kinase signaling pathway, which is crucial in enhancing proliferation, metastasis, and invasion of cancer cells, as well as predicting poor prognosis in CRC [36]." },
    { pmid := 43141547, year := 2026, kind := .inVitro, polarity := .supports, note := "Moreover, Wnt-driven transcriptional programs play a pivotal role in promoting the epithelial-mesenchymal transition (EMT), which facilitates tumor invasion, metastasis, and resistance to therapy [12]. The crosstalk between the Wnt pathway and other signaling cascades, such as the PI3K/Akt, MAPK/ERK, and TGF-β pathways, further amplifies its oncogenic effects in CRC [13]." },
    { pmid := 43176646, year := 2026, kind := .review, polarity := .supports, note := "Collectively, these epigenetic regulators such as G9a/H3K9me2 and CALR, together with syndecan-2-mediated activation of Wnt/β-catenin signaling, converge on transcriptional and chromatin-level silencing of CDH1, thereby coupling Wnt/β-catenin pathway activity to E-cadherin loss and EMT progression in cancer cells (Table 1)." }
  ]

def st_liverTropismAndHepaticColonization_seedAndSoilMicroenvironmentSupport : Statement where
  id := "st_liverTropismAndHepaticColonization_seedAndSoilMicroenvironmentSupport"
  text := "liver tropism and hepatic colonization raises seed-and-soil microenvironment support"
  claim := .effect s_liverTropismAndHepaticColonization .pos (.process s_seedAndSoilMicroenvironmentSupport)
  evidence := [
    { pmid := 42511550, year := 2026, kind := .review, polarity := .supports, note := "Tumor colonization can induce the release of inflammatory mediators, including CCL2, CCL5, and CXCL5, which recruit MDSCs, tumor-associated macrophages (TAMs), and Tregs into the hepatic niche and contribute to an immunosuppressive microenvironment [48,49]. These recruited populations can further reinforce hepatic immunosuppression." }
  ]

-- st_liverTropismAndHepaticColonization_angiogenicRemodeling: no sound quote, no statement.

def st_emtLinkedInvasiveDissemination_anoikisEscape : Statement where
  id := "st_emtLinkedInvasiveDissemination_anoikisEscape"
  text := "emt-linked invasive dissemination raises anoikis escape"
  claim := .effect s_emtLinkedInvasiveDissemination .pos (.phenotype s_anoikisEscape)
  evidence := [
    { pmid := 27878502, year := 2016, kind := .review, polarity := .supports, note := "Re-activation of the EMT during cancer promotes disease progression and enhances the metastatic phenotype by bestowing upon previously benign carcinoma cell traits such as migration, invasion, resistance to anoikis, chemoresistance and tumour-initiating potential." },
    { pmid := 41847133, year := 2026, kind := .review, polarity := .supports, note := "Tumor cells with p-EMT state can be better adapted to stress situations, such as anoikis (Fonseca et al., 2023)." },
    { pmid := 42157790, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, EMT may contribute to the acquisition of anoikis resistance by altering the biochemical composition and mechanical properties of the ECM." },
    { pmid := 42350656, year := 2026, kind := .inVitro, polarity := .supports, note := "Tumor cells can resist anoikis through multiple pathways, such as enhanced PIK3-AKT and NF-κB signaling [7, 8], increased intracellular oxidative stress levels [9], and activation of epithelial-mesenchymal transition (EMT) [10, 11], ultimately leading to anoikis resistance and promoting metastasis." }
  ]

def st_anoikisEscape_liverTropismAndHepaticColonization : Statement where
  id := "st_anoikisEscape_liverTropismAndHepaticColonization"
  text := "anoikis escape raises liver tropism and hepatic colonization"
  claim := .effect s_anoikisEscape .pos (.phenotype s_liverTropismAndHepaticColonization)
  evidence := [
    { pmid := 39027256, year := 2024, kind := .mechanistic, polarity := .supports, note := "The Warburg effect activated by KHK-A assists colorectal cancer cells in overcoming anoikis during metastatic progression and finally results in liver metastasis formation." },
    { pmid := 41380489, year := 2026, kind := .mechanistic, polarity := .supports, note := "Our study demonstrates that INHBB drives CRC liver metastasis by upregulating the TGF-β/Smad2/3/Smad4 pathway and anoikis resistance, highlighting its potential as a therapeutic target and prognostic biomarker for metastatic CRC." },
    { pmid := 41737219, year := 2026, kind := .review, polarity := .supports, note := "(3) CRC: siRNA-mediated VASH-1 knockdown promotes anoikis, reducing liver metastases by approximately 70% (55)." }
  ]

-- st_pdlim4UpregulationAfterChemotherapy_pi3kAktMTORActivationUnderChemotherapeuticStress: no sound quote, no statement.

def st_pi3kAktMTORActivationUnderChemotherapeuticStress_sphingomyelinAccumulation : Statement where
  id := "st_pi3kAktMTORActivationUnderChemotherapeuticStress_sphingomyelinAccumulation"
  text := "pi3k/akt/mtor activation under chemotherapeutic stress raises sphingomyelin accumulation"
  claim := .effect s_pi3kAktMTORActivationUnderChemotherapeuticStress .pos (.process s_sphingomyelinAccumulation)
  evidence := [
    { pmid := 42436219, year := 2026, kind := .inVitro, polarity := .supports, note := "Constitutively active PI3K/Akt/mTOR signaling drives lipid metabolism reprogramming, promoting chemoresistance. Thus, we propose that PDLIM4 regulates SM accumulation via PI3K/Akt/mTOR activation, thereby modulating CSCs' stemness and chemoresistance in CRC." }
  ]

def st_sphingomyelinAccumulation_chemoresistantCancerStemCellPhenotype : Statement where
  id := "st_sphingomyelinAccumulation_chemoresistantCancerStemCellPhenotype"
  text := "sphingomyelin accumulation raises chemoresistant cancer stem cell phenotype"
  claim := .effect s_sphingomyelinAccumulation .pos (.phenotype s_chemoresistantCancerStemCellPhenotype)
  evidence := [
    { pmid := 38285090, year := 2024, kind := .inVitro, polarity := .supports, note := "Our results also suggested that overexpression of SMS2 increased the content of SM in breast cancer cells. This alteration significantly enhanced the resistance of breast cancer cells toward ADR both in vitro and vivo, while the intracellular accumulation of ADR was decreased. SMS2 downregulation lessened the content of SM and sensitized the cells to ADR treatment." }
  ]

def st_liverTropismAndHepaticColonization_jaundice : Statement where
  id := "st_liverTropismAndHepaticColonization_jaundice"
  text := "liver tropism and hepatic colonization raises jaundice"
  claim := .effect s_liverTropismAndHepaticColonization .pos (.phenotype p_jaundice)
  evidence := [
    { pmid := 42981239, year := 2026, kind := .observational, polarity := .supports, note := "Patients who develop jaundice due to colorectal liver metastases (CLM) are typically managed with best supportive care, which is associated with a poor median overall survival of approximately 1 to 2 months [1,2]." }
  ]

def st_adenomaCarcinomaSequence_intestinalObstruction : Statement where
  id := "st_adenomaCarcinomaSequence_intestinalObstruction"
  text := "adenoma-carcinoma sequence raises intestinal obstruction"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_intestinalObstruction)
  evidence := [
    { pmid := 30123315, year := 2018, kind := .review, polarity := .supports, note := "Obstruction and perforation due to colorectal cancer represent challenging matters in terms of diagnosis, life-saving strategies, obstruction resolution and oncologic challenge." },
    { pmid := 38946096, year := 2024, kind := .observational, polarity := .supports, note := "It is estimated that between 10% and 20% of patients present with bowel obstruction [2, 3]. Historically, obstructing CRC has been primarily managed with emergency surgery and the Hartmann procedure." },
    { pmid := 40932970, year := 2025, kind := .observational, polarity := .supports, note := "Upon exploratory laparotomy, the content was discovered to be an obstructed sigmoid colon due to a sigmoid colon neoplasm." },
    { pmid := 40966674, year := 2025, kind := .observational, polarity := .supports, note := "CReST2 was designed to determine which stent design, covered or uncovered, is the more efficacious (in terms of stent patency and complications) and better in improving the quality of life (QoL) in patients with bowel obstruction arising from colorectal cancer in the palliative setting." },
    { pmid := 41294698, year := 2025, kind := .observational, polarity := .supports, note := "The occurrence of intestinal obstruction attributable to colorectal cancer is observed in approximately 10–29% of patients presenting with an emergency condition [3]." },
    { pmid := 28722918, year := 2026, kind := .review, polarity := .supports, note := "Obstruction is often the first sign of colorectal cancer, particularly left-sided cancer. LBO occurs in about 8% to 13% of patients with colon cancer, and obstruction accounts for most emergency admissions for colorectal cancer." },
    { pmid := 42426861, year := 2026, kind := .observational, polarity := .supports, note := "Colorectal cancer (CRC) is one of the leading causes of cancer-related mortality worldwide [1]. Approximately 20% of patients present with stage IV disease at initial diagnosis, and 8–29% of these patients develop malignant large bowel obstruction (MLBO), a life-threatening surgical emergency requiring immediate intervention [2, 3]." },
    { pmid := 42528659, year := 2026, kind := .observational, polarity := .supports, note := "Malignant colonic obstruction is a common and serious complication of advanced colon cancer, often requiring urgent intervention (6–8)." },
    { pmid := 42892709, year := 2026, kind := .observational, polarity := .supports, note := "We report the case of an adolescent with MSI-H-associated CRC presenting with acute intestinal obstruction." },
    { pmid := 43011943, year := 2026, kind := .observational, polarity := .supports, note := "The sensitivity of CT for detecting colorectal cancer as the cause of a large bowl obstruction is 91–95% and specificity is 91–99% in the context of mechanical obstruction with most false positives due to benign strictures or mass-like lesions such as diverticulosis or fecal impaction." }
  ]

def st_intestinalObstruction_abdominalPain : Statement where
  id := "st_intestinalObstruction_abdominalPain"
  text := "intestinal obstruction raises abdominal pain"
  claim := .effect p_intestinalObstruction .pos (.phenotype p_abdominalPain)
  evidence := [
    { pmid := 43011943, year := 2026, kind := .observational, polarity := .supports, note := "It is essential for emergency medicine physicians to recognize LBO with associated stercoral colitis as a cause of abdominal pain in a patient with a history of colon cancer and partial colectomy." },
    { pmid := 43164049, year := 2026, kind := .observational, polarity := .supports, note := "Small bowel obstruction (SBO) is a common cause of abdominal pain, nausea, bloating, and obstipation and is responsible for approximately 300,000 hospital admissions annually in the United States of America [1]." }
  ]

def st_intestinalObstruction_constipation : Statement where
  id := "st_intestinalObstruction_constipation"
  text := "intestinal obstruction raises constipation"
  claim := .effect p_intestinalObstruction .pos (.phenotype p_constipation)
  evidence := [
    { pmid := 22904637, year := 2012, kind := .review, polarity := .supports, note := "The prevalence of symptoms in consolidated MBO are nausea 100%, vomiting 87%–100%, colic pain 72%–80%, pain due to distension 56%–90%, and the absence of stools or emission of gases in the previous 72 hours in 85%–93%." },
    { pmid := 41809330, year := 2026, kind := .review, polarity := .supports, note := "Large bowel obstruction usually presents with abdominal pain, distention, and obstipation[14,26]. The majority of these cases (> 50%) are due to neoplasms, most often CRC, but a significant proportion of cases arise from other causes." },
    { pmid := 43005857, year := 2026, kind := .observational, polarity := .supports, note := "Our interpretation is that because the patient was unable to tolerate even liquids due to complete duodenal obstruction, and because the sigmoid mass did not cause complete colonic obstruction, the typical clinical manifestations of large-bowel obstruction, such as abdominal distension and constipation, did not become apparent." }
  ]

def st_adenomaCarcinomaSequence_hematochezia : Statement where
  id := "st_adenomaCarcinomaSequence_hematochezia"
  text := "adenoma-carcinoma sequence raises hematochezia"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_hematochezia)
  evidence := [
    { pmid := 33085290, year := 2026, kind := .review, polarity := .supports, note := "Although benign anorectal causes such as hemorrhoids and anal fissures qualify as hematochezia, clinicians often reserve the term for bleeding from more concerning etiologies such as colorectal cancers, diverticular or inflammatory disorders, or vascular ectasias." },
    { pmid := 41809535, year := 2026, kind := .review, polarity := .supports, note := "Rectal cancer is the cause of lower gastrointestinal bleeding (LGIB), defined as hematochezia or bright red blood per rectum originating from a colorectal source, in 2%–11% of the cases, whereas the most common cause is diverticular disease (27, 28)." },
    { pmid := 42278901, year := 2026, kind := .observational, polarity := .supports, note := "Right-sided colon cancers are more likely to present with occult blood loss and iron deficiency anemia due to surface ulcerations of advanced tumors, which often bleed slowly and are less likely to cause visible hematochezia compared to left-sided tumors [27]." },
    { pmid := 43133199, year := 2026, kind := .observational, polarity := .supports, note := "In contrast, left-sided colon cancer patients frequently reported abdominal distension (P < 0.001), whereas rectal cancer patients predominantly presented with bleeding per rectum (P < 0.001)." }
  ]

def st_adenomaCarcinomaSequence_anemia : Statement where
  id := "st_adenomaCarcinomaSequence_anemia"
  text := "adenoma-carcinoma sequence raises anemia"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_anemia)
  evidence := [
    { pmid := 26694926, year := 2016, kind := .observational, polarity := .supports, note := "Although differing by tumor location, the overall prevalence of anemia in colon cancer was around 48 % with moderate to severe anemia found in more than 20 % of cases [2]. The etiology of anemia in cancer patients is typically multifactorial, mainly caused by systemic inflammation with increased hepcidin levels promoted by the tumor itself as well as by iron deficiency due to gastrointestinal blood loss that occurs in association with tumor ulceration and with malnutrition derived from the disease itself [3, 4]." },
    { pmid := 42882106, year := 2026, kind := .observational, polarity := .supports, note := "In patients with colorectal cancer, iron deficiency represents an important cause of anemia because of chronic gastrointestinal blood loss, malignancy-associated inflammation, and inadequate nutritional intake." }
  ]

def st_adenomaCarcinomaSequence_weightLoss : Statement where
  id := "st_adenomaCarcinomaSequence_weightLoss"
  text := "adenoma-carcinoma sequence raises weight loss"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_weightLoss)
  evidence := [
    { pmid := 42193331, year := 2026, kind := .mechanistic, polarity := .supports, note := "Two different mouse models predisposed to cachexia were used: Colon 26 carcinoma (C26), which induces cachexia in BALB/c mice, and Lewis lung carcinoma (LLC), which induces cachexia in C57BL/6 mice." },
    { pmid := 42588607, year := 2026, kind := .review, polarity := .supports, note := "Colorectal cancer (CRC) is complicated by cachexia, a wasting syndrome with muscle and fat loss that worsens survival and treatment outcomes." },
    { pmid := 42958135, year := 2026, kind := .observational, polarity := .supports, note := "The study cohort comprised nine pediatric colorectal cancer patients (5 females and 4 males) with a median age of 13 years (range: 11–15 years). The median symptom duration prior to diagnosis was 4 weeks, ranging from 1 to 20 weeks. The most common presenting symptom was abdominal pain (n = 9), followed by weight loss (n = 3), intestinal obstruction (n = 2), and vomiting (n = 2)." }
  ]

def st_adenomaCarcinomaSequence_anorexia : Statement where
  id := "st_adenomaCarcinomaSequence_anorexia"
  text := "adenoma-carcinoma sequence raises anorexia"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_anorexia)
  evidence := [
    { pmid := 24963216, year := 2014, kind := .mechanistic, polarity := .supports, note := "Our study demonstrates that the SJDBT ameliorates cancer-induced anorexia and cachexia in CT-26 tumor-bearing mouse model by altering the production of IL-6, MCP-1, PYY, and GLP-1." },
    { pmid := 26636649, year := 2015, kind := .mechanistic, polarity := .supports, note := "While the two week exercise protocol does not affect, or even reduces, food intake in the C26 hosts (Figure S1B), eight week training prevents C26-induced anorexia (Figure S2B)." },
    { pmid := 42143365, year := 2026, kind := .review, polarity := .supports, note := "In addition, CRC can lead to increased levels of ghrelin and suppressed leptin signaling, disrupting energy homeostasis and exacerbating cancer-related anorexia and cachexia [84]." },
    { pmid := 43034609, year := 2026, kind := .mechanistic, polarity := .supports, note := "Therefore, we investigated the protective effects of ARE against colon cancer-induced anorexia, skeletal muscle wasting, and adipose tissue loss in CT26 tumor-bearing BALB/c mice and explored the underlying mechanisms of action." }
  ]

def st_anemia_fatigue : Statement where
  id := "st_anemia_fatigue"
  text := "anemia raises fatigue"
  claim := .effect p_anemia .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 42496447, year := 2026, kind := .review, polarity := .supports, note := "Beyond physiological consequences, anemia contributes significantly to fatigue, exercise intolerance, cognitive dysfunction, and reduced quality of life." },
    { pmid := 42648243, year := 2026, kind := .review, polarity := .supports, note := "Biomarkers such as C-reactive protein (CRP), IL-6, and interferons may contribute to central fatigue by inducing anemia and cachexia [[34], [35], [36], [37], [38]]." },
    { pmid := 43016689, year := 2026, kind := .review, polarity := .supports, note := "Anemia-related fatigue, dyspnea, and cognitive dysfunction impair daily function and quality of life, and fatigue has been recognized as one of the most distressing symptoms in oncology (10)." }
  ]

def st_emtLinkedInvasiveDissemination_lymphadenopathy : Statement where
  id := "st_emtLinkedInvasiveDissemination_lymphadenopathy"
  text := "emt-linked invasive dissemination raises lymphadenopathy"
  claim := .effect s_emtLinkedInvasiveDissemination .pos (.phenotype p_lymphadenopathy)
  evidence := [
    { pmid := 42421082, year := 2026, kind := .mechanistic, polarity := .supports, note := "This circHELQ/miR-4793-3p/VEGFC axis drives LNM in CRC by upregulating VEGFC expression." },
    { pmid := 42898045, year := 2026, kind := .observational, polarity := .supports, note := "This case demonstrates that regional lymph node metastasis can occur in colorectal IMC even without conventional adverse histologic features such as poor differentiation or tumor budding, challenging current risk-stratification frameworks and supporting a more cautious approach when lymphatic invasion is identified." },
    { pmid := 42997740, year := 2026, kind := .review, polarity := .supports, note := "CRC cancer cells readily spread to lymph nodes and may even escape lymph nodes to metastasize to distant organs (3)." },
    { pmid := 43031697, year := 2026, kind := .observational, polarity := .supports, note := "Lymph node metastasis (LNM) is central to colorectal cancer staging and treatment decisions and marks a critical transition from local growth to regional dissemination." }
  ]

def st_intestinalObstruction_nauseaVomiting : Statement where
  id := "st_intestinalObstruction_nauseaVomiting"
  text := "intestinal obstruction raises nausea and vomiting"
  claim := .effect p_intestinalObstruction .pos (.phenotype p_nauseaVomiting)
  evidence := [
    { pmid := 21966219, year := 2011, kind := .review, polarity := .supports, note := "An elderly patient with worsening nausea and vomiting due to a mechanical obstruction of the small bowel was well palliated with antiemetics (plus octreotide) until death occurred a short time later, averting the need for a laparotomy or placement of a drainage gastrostomy tube." },
    { pmid := 22904637, year := 2012, kind := .review, polarity := .supports, note := "The onset of MBO may be subacute with the presence of colic pain, abdominal distension, nausea, and vomiting, which spontaneously cease (subocclusive crisis)." },
    { pmid := 41777023, year := 2026, kind := .review, polarity := .supports, note := "The main symptoms of bowel obstruction are abdominal pain, colic, nausea and vomiting." },
    { pmid := 43011924, year := 2026, kind := .observational, polarity := .supports, note := "Abdominal pain, distension, vomiting, and other features of intestinal obstruction may occur." },
    { pmid := 43130826, year := 2026, kind := .review, polarity := .supports, note := "The etiology and pathophysiology of nausea and vomiting in patients with cancer are multifactorial. Treatment-related causes include chemotherapy-induced nausea and vomiting (CINV) and radiation-induced nausea and vomiting (RINV). Nontreatment-related causes include concomitant medications (e.g., opioids and iron preparations) and underlying medical conditions, including constipation, gastroparesis or other gastrointestinal dysmotility, malignant bowel obstruction, ascites, infectious gastroenteritis, brain metastases associated with increased intracranial pressure, metabolic abnormalities (e.g., hypercalcemia and uremia), and anticipatory nausea and vomiting [27, 56, 59–68]." }
  ]

-- st_intestinalObstruction_anorexia: no sound quote, no statement.

def st_emtLinkedInvasiveDissemination_peritonealMetastasis : Statement where
  id := "st_emtLinkedInvasiveDissemination_peritonealMetastasis"
  text := "emt-linked invasive dissemination raises peritoneal metastasis"
  claim := .effect s_emtLinkedInvasiveDissemination .pos (.phenotype p_peritonealMetastasis)
  evidence := [
    { pmid := 16432354, year := 2006, kind := .review, polarity := .supports, note := "Although hematogenous dissemination forms the greatest threat to patients with CRC, peritoneal carcinomatosis (PC), presumably arising from intraperitoneal seeding of cancer cells, is a relatively frequent event in patients with recurrent CRC." },
    { pmid := 42634209, year := 2026, kind := .mechanistic, polarity := .supports, note := "Through a combination of in vitro and in vivo functional assays, pathway analysis, and epigenetic investigations, we further uncovered the pivotal role of the KDM6B–DKK1–Wnt/EMT axis in driving CRC peritoneal metastasis, thereby providing new theoretical insights for molecular subtyping and potential therapeutic strategies against PM." },
    { pmid := 42974413, year := 2026, kind := .observational, polarity := .supports, note := "Colorectal cancer (CRC) is the third most common malignancy worldwide, with the liver and peritoneum being the predominant sites of metastasis." },
    { pmid := 43130914, year := 2026, kind := .review, polarity := .supports, note := "As the incidence of colorectal cancer continues to increase, so too does the risk of colorectal peritoneal metastasis (CRPM) which is present at initial diagnosis in 10–20% of patients and up a fifth of those who develop subsequent recurrence. Transcoelomic spread of malignant cells can lead to invasion of the submesothelial layer of the peritoneum resulting in metastatic nodular deposits, which biologically and clinically distinct from hepatic or pulmonary metastases." }
  ]

def st_peritonealMetastasis_ascites : Statement where
  id := "st_peritonealMetastasis_ascites"
  text := "peritoneal metastasis raises ascites"
  claim := .effect p_peritonealMetastasis .pos (.phenotype p_ascites)
  evidence := [
    { pmid := 29785074, year := 2018, kind := .review, polarity := .supports, note := "Findings of peritoneal carcinomatosis on CT include ascites, peritoneal thickening, contrast enhancement, nodular bowel wall thickening, and soft-tissue infiltration of the omentum[16]." },
    { pmid := 34503128, year := 2021, kind := .review, polarity := .supports, note := "Even after the disaggregation of spheroids, tumor cells present in the ascites can evade immunological surveillance, and it has been suggested that malignant ascites may be the body’s response to intraperitoneal metastases due to the presence of immunomodulatory factors within ascitic fluid [36,38]." },
    { pmid := 42193466, year := 2026, kind := .review, polarity := .supports, note := "Malignant ascites develops due to peritoneal cancer spread, with only 11% of patients surviving beyond six months [1,2]." },
    { pmid := 42865930, year := 2026, kind := .review, polarity := .supports, note := "Ascites develops when fluid production exceeds absorption. The most common causes of ascites include cirrhosis with portal hypertension, hypoalbuminemia, inflammatory or malignant infiltration of the peritoneum, and obstruction of lymphatic drainage in the abdominal cavity." },
    { pmid := 42921477, year := 2026, kind := .observational, polarity := .supports, note := "Mucinous ascites are indicative of disease progression and illustrate the spread of malignant, fluid-producing cells in the abdominal cavity." }
  ]

def st_liverTropismAndHepaticColonization_hepatomegaly : Statement where
  id := "st_liverTropismAndHepaticColonization_hepatomegaly"
  text := "liver tropism and hepatic colonization raises hepatomegaly"
  claim := .effect s_liverTropismAndHepaticColonization .pos (.phenotype p_hepatomegaly)
  evidence := [
    { pmid := 37434684, year := 2023, kind := .review, polarity := .supports, note := "When metastasis damages or destroys the liver structure, pain in the liver area, hepatomegaly, ascites, and jaundice can also appear." },
    { pmid := 40959926, year := 2025, kind := .observational, polarity := .supports, note := "Metastases of various tumor histologies can induce hepatomegaly due to their progressive growth.12 Hepatomegaly is defined with a volume larger than 1890 ml.13 Hepatomegaly secondary to diffuse metastatic spread to the liver can, in turn, lead to portal hypertension and splenomegaly." },
    { pmid := 41573463, year := 2025, kind := .observational, polarity := .supports, note := "Assuming the metastatic origin of the lesions, a full-body CT scan performed later revealed multiple adenopathies (in the mediastinum, pulmonary hila, and left lumbo-aortic chain), several hepatic metastases (causing significant hepatomegaly), and a single metastasis in the lung and spleen." },
    { pmid := 41938411, year := 2026, kind := .observational, polarity := .supports, note := "However, extensive primary tumors or progressive hepatic metastases leading to massive hepatomegaly pose significant risks for life-threatening complications such as hemorrhage or abdominal compartment syndrome (ACS)[1]." },
    { pmid := 42421093, year := 2026, kind := .observational, polarity := .supports, note := "A CT scan at the time of readmission showed significant hepatomegaly due to multiple liver metastases, and we diagnosed the condition as progressive disease (Fig. 1)." },
    { pmid := 43069827, year := 2026, kind := .observational, polarity := .supports, note := "Subsequent imaging demonstrated additional skeletal metastases and marked hepatomegaly from extensive hepatic tumor burden (Figure 4)." }
  ]

def st_liverTropismAndHepaticColonization_elevatedTransaminases : Statement where
  id := "st_liverTropismAndHepaticColonization_elevatedTransaminases"
  text := "liver tropism and hepatic colonization raises elevated circulating hepatic transaminase concentration"
  claim := .effect s_liverTropismAndHepaticColonization .pos (.phenotype p_elevatedTransaminases)
  evidence := [
    { pmid := 41114357, year := 2025, kind := .observational, polarity := .supports, note := "Patients with liver metastases were found to have increased total bilirubin, AST, and alkaline phosphatase levels, a trend identified in prior studies and likely explained by the structural disruption caused by liver metastases (14–16)." },
    { pmid := 42482761, year := 2026, kind := .observational, polarity := .supports, note := "Concurrently, due to liver metastases, her aspartate aminotransferase (AST) and alanine aminotransferase (ALT) levels were notably elevated." }
  ]

def st_adenomaCarcinomaSequence_gastrointestinalHemorrhage : Statement where
  id := "st_adenomaCarcinomaSequence_gastrointestinalHemorrhage"
  text := "adenoma-carcinoma sequence raises gastrointestinal hemorrhage"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_gastrointestinalHemorrhage)
  evidence := [
    { pmid := 41753314, year := 2026, kind := .observational, polarity := .supports, note := "Inclusion criteria were: patients aged 18 years and over, that underwent emergency surgery due to one of the following complications of colon cancer: bowel obstruction, colonic perforation, or gastrointestinal bleeding as the initial manifestation." },
    { pmid := 42771814, year := 2026, kind := .observational, polarity := .supports, note := "Other causes of gastrointestinal bleeding identified during colonoscopy, such as advanced colorectal cancer, ulcerative colitis, Crohn's disease, or infectious colitis;" }
  ]

def st_adenomaCarcinomaSequence_intestinalBleeding : Statement where
  id := "st_adenomaCarcinomaSequence_intestinalBleeding"
  text := "adenoma-carcinoma sequence raises intestinal bleeding"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_intestinalBleeding)
  evidence := [
    { pmid := 36658649, year := 2023, kind := .review, polarity := .supports, note := "Colorectal cancers (CRCs) often result in intestinal bleeding and hence anemia, and limited Fe2+ levels in the intestinal lumen can reduce tissue gut infiltration and therefore promote intestinal repair [41, 42]." },
    { pmid := 39154016, year := 2024, kind := .review, polarity := .supports, note := "Two years later, Felli et al. [79] described a case of an 86-year-old woman admitted to the emergency unit for massive intestinal bleeding due to ascending colon cancer." }
  ]

def st_adenomaCarcinomaSequence_tenesmus : Statement where
  id := "st_adenomaCarcinomaSequence_tenesmus"
  text := "adenoma-carcinoma sequence raises tenesmus"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_tenesmus)
  evidence := [
    { pmid := 41375739, year := 2025, kind := .other, polarity := .supports, note := "These include polypoid masses with focal bleeding, ulcerated low rectal tumours, and exophytic, annular constricting, or infiltrative intraluminal lesions that cause pain, partial obstruction, tenesmus, or changes in bowel habit." },
    { pmid := 42260223, year := 2026, kind := .observational, polarity := .supports, note := "This anatomical trend may influence symptomatology, with rectal cancers more likely to cause tenesmus, rectal bleeding, or altered bowel habit symptoms, which may prompt earlier medical consultation in younger, health-aware individuals." },
    { pmid := 42699804, year := 2026, kind := .review, polarity := .supports, note := "Although tenesmus can occur in HD from prolapsing hemorrhoidal tissue, in RC, it is caused by direct tumor infiltration or mass effect.4" }
  ]

def st_adenomaCarcinomaSequence_colonCancer : Statement where
  id := "st_adenomaCarcinomaSequence_colonCancer"
  text := "adenoma-carcinoma sequence raises colon cancer"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_colonCancer)
  evidence := [
    { pmid := 12799628, year := 2003, kind := .observational, polarity := .supports, note := "Genetic studies also support the view that there are at least two pathways that lead to the development of colonic cancer, including polyp-cancer sequence and de novo (Hirota et al, 1995; Tsujitani et al, 1996; Wada et al, 1996)." },
    { pmid := 40180222, year := 2025, kind := .observational, polarity := .supports, note := "In the majority of CRC cases, colon cancer develops from alterations in the adenoma-carcinoma sequence pathway." }
  ]

def st_adenomaCarcinomaSequence_neoplasmOfTheRectum : Statement where
  id := "st_adenomaCarcinomaSequence_neoplasmOfTheRectum"
  text := "adenoma-carcinoma sequence raises neoplasm of the rectum"
  claim := .effect s_adenomaCarcinomaSequence .pos (.phenotype p_neoplasmOfTheRectum)
  evidence := [
    { pmid := 40629614, year := 2025, kind := .observational, polarity := .supports, note := "Postoperative pathology showed rectal tumor: tube-villous adenoma with high-grade intraepithelial neoplasia, focal canceration (intramucosal adenocarcinoma), cancer tissue did not invade the muscularis mucosa, and the resection margin was negative (Fig. 3B)." }
  ]

def st_mismatchRepair_adenomaCarcinomaSequence : Statement where
  id := "st_mismatchRepair_adenomaCarcinomaSequence"
  text := "mismatch repair lowers adenoma-carcinoma sequence"
  claim := .effect s_mismatchRepair .neg (.phenotype s_adenomaCarcinomaSequence)
  evidence := [
    { pmid := 36715493, year := 2023, kind := .review, polarity := .supports, note := "A conditional mouse model, Msh2 loxp/loxp ; Vill‐Cre mice, in which Msh2 is specifically deleted in the intestinal epithelium using Vill‐Cre, develops intestinal tumors and avoids lymphoma development. 26 Tumors develop in Msh2 loxp/loxp ; Vill‐Cre mice over the course of more than 1 year in the small intestine, and tumors showed high microsatellite instability (MSI), a marker for MMR deficiency." },
    { pmid := 42147347, year := 2026, kind := .review, polarity := .supports, note := "In CRC, the absence of crucial MMR genes-MLH1, MSH2, MSH6, and PMS2-leads to dMMR/MSI-H, which promotes the accumulation of mutations and tumor formation (Song et al., 2023)." },
    { pmid := 42319629, year := 2026, kind := .review, polarity := .supports, note := "This reinforces the role of mismatch repair deficiency as a key mechanism driving colorectal cancer development56.Tanabe, H. et al. 2025Early genetic events in the colorectal carcinogenic pathway of familial adenomatous polyposis and sporadic polyp: germline and somatic alterations in carcinogenesisColorectal CancerEarly colorectal tumorigenesis was characterised by predominant APC alterations, with additional mutations in KRAS, FBXW7, CTNNB1, BRAF, and PIK3CA." },
    { pmid := 42382906, year := 2026, kind := .observational, polarity := .supports, note := "Defective MMR function results in microsatellite instability-high (MSI-H) and accumulation of somatic mutations, significantly accelerating the adenoma-to-carcinoma sequence compared with sporadic colorectal carcinogenesis [5]." },
    { pmid := 42428534, year := 2026, kind := .mechanistic, polarity := .supports, note := "The MMR pathway plays a critical role in preventing the accumulation of mutations (He et al. 2022; Pećina‐Šlaus et al. 2020), and its deficiency has been shown to exacerbate intestinal tumorigenesis in ApcMin/+ mice (Haigis et al. 2004; Reitmair et al. 1996; Shoemaker et al. 2000)." },
    { pmid := 42934339, year := 2026, kind := .mechanistic, polarity := .supports, note := "Consistent with previous studies (Sansom et al, 2001), MMRd induced intestinal tumors in isolation, and accelerated tumorigenesis caused by Apcdel/+, Apcmin/+, and BrafV600E (Figs. 1D and EV1B)." },
    { pmid := 43169146, year := 2026, kind := .other, polarity := .supports, note := "Colorectal cancer and other malignancies are frequently driven by defects in DNA mismatch repair (MMR), leading to genomic instability and tumor progression1,2." }
  ]

def st_apcLossInIntestinalStemCells_colorectalPolyposis : Statement where
  id := "st_apcLossInIntestinalStemCells_colorectalPolyposis"
  text := "apc loss in intestinal stem cells raises colorectal polyposis"
  claim := .effect s_apcLossInIntestinalStemCells .pos (.phenotype p_colorectalPolyposis)
  evidence := [
    { pmid := 41129004, year := 2025, kind := .observational, polarity := .supports, note := "Patients with FAP inherit a mutated copy of the APC gene, leading to the early development of numerous colorectal adenomas." },
    { pmid := 42079337, year := 2026, kind := .observational, polarity := .supports, note := "Germline mutations in the APC gene are the definitive cause of Familial Adenomatous Polyposis (FAP), an autosomal dominant syndrome characterized by the development of hundreds to thousands of colorectal adenomas and a near-100% lifetime risk of CRC if left untreated [5]." },
    { pmid := 42131449, year := 2026, kind := .observational, polarity := .supports, note := "1 This syndrome results from a germline mutation in the adenomatous polyposis coli (APC) gene on chromosome 5q21, leading to constitutive activation of the Wnt signaling pathway.2,3 Patients with Gardner syndrome invariably develop hundreds to thousands of colorectal adenomas, conferring a near‑100% lifetime risk of colorectal carcinoma if prophylactic colectomy is not performed." },
    { pmid := 42327719, year := 2026, kind := .mechanistic, polarity := .supports, note := "Once both alleles of APC are mutated, cell growth is not controlled properly, which leads to the development of hundreds to thousands of polyps around the colon and/or rectum." },
    { pmid := 42516388, year := 2026, kind := .mechanistic, polarity := .supports, note := "The human APC1309 results in a truncated APC protein and drives early, severe, profuse colorectal polyposis (6)." },
    { pmid := 42553361, year := 2026, kind := .review, polarity := .supports, note := "Familial adenomatous polyposis (FAP) is a hereditary disorder caused by mutations in the adenomatous polyposis coli (APC) gene, leading to the development of numerous colorectal adenomas and a nearly certain lifetime risk of colorectal cancer if untreated [1]." },
    { pmid := 42707074, year := 2026, kind := .observational, polarity := .supports, note := "Triggered by a germline loss-of-function mutation in the adenomatous polyposis coli (APC) gene, familial adenomatous polyposis (FAP) leads to the development of hundreds of colorectal adenomatous polyps." },
    { pmid := 42965624, year := 2026, kind := .observational, polarity := .supports, note := "FAP is responsible of around 1% of all colorectal cancers, and is caused by germline loss of function mutations in the APC gene, leading to the development of hundreds to thousands of adenomatous polyps, with about 100% life-time risk of colorectal cancer if untreated [1, 4]." },
    { pmid := 42643670, year := 2027, kind := .observational, polarity := .supports, note := "Colonic adenomatous polyposis is most commonly caused by germline pathogenic variants in the APC gene; however, recent genetic studies have identified patients without APC mutations." }
  ]

def st_mismatchRepair_hereditaryNonpolyposisColorectalCarcinoma : Statement where
  id := "st_mismatchRepair_hereditaryNonpolyposisColorectalCarcinoma"
  text := "mismatch repair lowers hereditary nonpolyposis colorectal carcinoma"
  claim := .effect s_mismatchRepair .neg (.phenotype p_hereditaryNonpolyposisColorectalCarcinoma)
  evidence := [
    { pmid := 39343572, year := 2025, kind := .observational, polarity := .supports, note := "Lynch syndrome, also known as hereditary non-polyposis colorectal cancer, is an autosomal dominant hereditary disorder primarily caused by germline variants of mismatch repair (MMR) genes (1)." },
    { pmid := 40244260, year := 2025, kind := .review, polarity := .supports, note := "Lynch syndrome (LS)-also known as Hereditary Non-Polyposis Colorectal Cancer (HNPCC)-is caused by pathogenic germline mutations in DNA mismatch repair (MMR) genes such as MLH1 , MSH2 , MSH6 , and PMS2 ." },
    { pmid := 40426889, year := 2025, kind := .review, polarity := .supports, note := "Lynch syndrome, also referred to as hereditary nonpolyposis colorectal cancer (HNPCC), is an autosomal dominant disorder caused by germline mutations in DNA mismatch repair (MMR) genes, most frequently MLH1 and MSH2, but also MSH6 and PMS2 [3,4]." },
    { pmid := 40831808, year := 2025, kind := .observational, polarity := .supports, note := "LS, also known as hereditary non-polyposis colorectal cancer (HNPCC), is an autosomal dominant disorder caused by germline mutations in DNA mismatch repair (MMR) genes, predisposing individuals to multiple malignancies, particularly colorectal and endometrial cancers [3]." },
    { pmid := 40978308, year := 2025, kind := .review, polarity := .supports, note := "Background Lynch syndrome, also known as hereditary nonpolyposis colorectal cancer (HNPCC), is an autosomal dominant disorder caused by germline mutations in DNA mismatch repair (MMR) genes that confer increased lifetime risks for colorectal, endometrial, and other cancers." },
    { pmid := 41613130, year := 2025, kind := .observational, polarity := .supports, note := "Lynch syndrome (LS), also known as hereditary nonpolyposis colorectal cancer, is a genetic condition that increases the risk of developing colorectal cancer (CRC) and other cancers due to defective DNA mismatch repair (dMMR)." },
    { pmid := 41606657, year := 2026, kind := .review, polarity := .supports, note := "Lynch syndrome (LS), also referred to as hereditary non-polyposis colorectal cancer (HNPCC), is an autosomal dominant cancer predisposition syndrome caused by germline pathogenic variants in DNA mismatch repair (MMR) genes—MLH1, MSH2, MSH6, and PMS2." },
    { pmid := 41782063, year := 2026, kind := .observational, polarity := .supports, note := "Lynch syndrome (LS), also known as hereditary nonpolyposis colorectal cancer (HNPCC), is an autosomal dominant hereditary cancer predisposition syndrome caused by germline mutations in one of the DNA mismatch repair (MMR) genes, including MLH1, MSH2, MSH6, PMS2, or the EPCAM gene [1]." },
    { pmid := 42328348, year := 2026, kind := .observational, polarity := .supports, note := "Lynch syndrome (LS), also known as hereditary nonpolyposis colorectal cancer, is caused by mutations in the mismatch repair genes and confers genetic predisposition to colorectal and other cancers." },
    { pmid := 42433780, year := 2026, kind := .review, polarity := .supports, note := "Lynch syndrome, also known as hereditary non-polyposis colorectal cancer (HNPCC), is primarily caused by mutations in DNA mismatch repair (MMR) genes such as MLH1, MSH2, MSH6, and PMS2." },
    { pmid := 42965624, year := 2026, kind := .observational, polarity := .supports, note := "Germline pathogenic variants (PVs) of the APC gene cause familial adenomatous polyposis (FAP), whereas PVs in DNA mismatch repair (MMR) genes underlie Lynch Syndrome (LS), formerly known as hereditary non polyposis colorectal cancer (HNPCC)." }
  ]

def st_mismatchRepair_neoplasmOfTheStomach : Statement where
  id := "st_mismatchRepair_neoplasmOfTheStomach"
  text := "mismatch repair lowers neoplasm of the stomach"
  claim := .effect s_mismatchRepair .neg (.phenotype p_neoplasmOfTheStomach)
  evidence := [
    { pmid := 39649899, year := 2024, kind := .observational, polarity := .supports, note := "Genetic predispositions, such as Lynch syndrome, significantly increase the risk of both colorectal and gastric cancers, as these patients carry mutations in DNA mismatch repair genes, predisposing them to multiple primary malignancies across the gastrointestinal tract36." },
    { pmid := 41430483, year := 2026, kind := .review, polarity := .supports, note := "Whereas HDGC is associated with CDH1 and CTNNA1 variants and defined by an increased risk of diffuse gastric cancer and lobular breast cancer, Lynch syndrome results from alterations in mismatch repair genes, whose main manifestations include colorectal, endometrial, ovarian, breast, prostate, stomach, and urological tumours." },
    { pmid := 42226957, year := 2026, kind := .observational, polarity := .supports, note := "Germline mutations in the CDH1 gene, associated with hereditary diffuse gastric cancer (HDGC), have been linked to diffuse gastric carcinoma and occasionally colorectal tumours with signet-ring cell morphology.7 In addition, Lynch syndrome, caused by mutations in DNA mismatch repair genes (MLH1, MSH2, MSH6, and PMS2), predisposes individuals to several gastrointestinal cancers including colorectal, gastric, and small intestinal malignancies.8 These mechanisms may partially explain the clustering of gastrointestinal second primary malignancies observed in patients with colorectal SRCC." },
    { pmid := 42621635, year := 2026, kind := .review, polarity := .supports, note := "For example, GPVs in MMR genes cause Lynch syndrome (colorectal, endometrial, ovarian, gastric cancers), while TP53 (tumour protein p53) and CHEK2 (checkpoint kinase 2) genes are linked to Li-Fraumeni syndrome (leukaemia, breast cancer, sarcoma, brain tumours)." },
    { pmid := 43201894, year := 2026, kind := .review, polarity := .supports, note := "Patients with germline pathogenic variants in mismatch repair genes such as MLH1 and MSH2 have a significantly increased risk of gastric cancer in addition to colorectal cancer (51)." }
  ]

def st_mismatchRepair_ovarianNeoplasm : Statement where
  id := "st_mismatchRepair_ovarianNeoplasm"
  text := "mismatch repair lowers ovarian neoplasm"
  claim := .effect s_mismatchRepair .neg (.phenotype p_ovarianNeoplasm)
  evidence := [
    { pmid := 40144212, year := 2025, kind := .review, polarity := .supports, note := "Lynch syndrome (LS), a hereditary condition caused by germline mutations in mismatch repair (MMR) genes, significantly elevates the lifetime risk of endometrial cancer (EC) (40-60%) and ovarian cancer (8-10%) in affected women." },
    { pmid := 40282418, year := 2025, kind := .observational, polarity := .supports, note := "Traditionally, germline mutations in the BRCA1 and BRCA2 genes confer a significantly elevated lifetime risk of breast (BC) and ovarian (OC) cancers, and germline defects in the DNA mismatch repair (MMR) genes predispose individuals to colorectal, endometrium, and ovary cancer [1,2]." },
    { pmid := 41541272, year := 2025, kind := .review, polarity := .supports, note := "For instance, Lynch syndrome and hereditary non-polyposis colon cancer are associated with MMR gene mutations and increase the risk of endometrial, colon, and ovarian cancer [95]." },
    { pmid := 42482767, year := 2026, kind := .review, polarity := .supports, note := "Lynch syndrome, resulting from pathogenic variants in MLH1, MSH2, MSH6, PMS2 and deletions of the 3′ end of EPCAM, predisposes primarily to colorectal, endometrial and ovarian cancers." }
  ]

def st_mismatchRepair_glioblastomaMultiforme : Statement where
  id := "st_mismatchRepair_glioblastomaMultiforme"
  text := "mismatch repair lowers glioblastoma multiforme"
  claim := .effect s_mismatchRepair .neg (.phenotype p_glioblastomaMultiforme)
  evidence := [
    { pmid := 34961301, year := 2021, kind := .review, polarity := .supports, note := "Glioblastoma may be caused by MMR gene mutations, specifically in MLH1, whereas medulloblastomas are associated with mutations of APC [20]." },
    { pmid := 38079020, year := 2023, kind := .observational, polarity := .supports, note := "The deleterious mutations in mismatch repair genes were often present in the germline in the heterozygous state with somatic inactivation of the remaining allele, consistent with glioblastomas arising due to underlying Lynch syndrome." },
    { pmid := 41168197, year := 2025, kind := .observational, polarity := .supports, note := "Thus, germline predisposition does play a role in the development of adult glioblastoma, with mismatch repair deficiency being the main mechanism." },
    { pmid := 41695365, year := 2026, kind := .observational, polarity := .supports, note := "This case elucidates the pathogenic interplay between LS and GBM through concurrent germline MSH2 and somatic MSH6 mutations, which synergistically disrupt DNA MMR function, induce MSI-H, and drive gliomagenesis." }
  ]

def st_liverTropismAndHepaticColonization_neoplasmOfTheLiver : Statement where
  id := "st_liverTropismAndHepaticColonization_neoplasmOfTheLiver"
  text := "liver tropism and hepatic colonization raises neoplasm of the liver"
  claim := .effect s_liverTropismAndHepaticColonization .pos (.phenotype p_neoplasmOfTheLiver)
  evidence := [
    { pmid := 39767776, year := 2024, kind := .observational, polarity := .supports, note := "Secondary hepatic malignancies are a more heterogeneous group of diseases and are even more common than primary liver tumors [3], with colorectal cancer, lung cancer, breast cancer, and prostate cancer as the most frequent primary malignancies for liver metastases [2,4,5,6,7]." },
    { pmid := 41372955, year := 2025, kind := .observational, polarity := .supports, note := "Colorectal liver metastases (CRLMs) refer to secondary malignant liver tumours originating from primary colorectal cancer and represent the most common site of distant spread." },
    { pmid := 42084778, year := 2026, kind := .observational, polarity := .supports, note := "Hepatocellular carcinoma (HCC) and secondary hepatic malignancies, primarily metastasizing from colorectal cancer, are major causes of cancer-related morbidity and mortality worldwide." },
    { pmid := 42663230, year := 2026, kind := .observational, polarity := .supports, note := "Second, the distribution of primary sites among metastatic liver tumors aligns with established epidemiologic patterns, with colorectal, lung, and pancreatic primaries predominating [2, 9]." },
    { pmid := 42794898, year := 2026, kind := .review, polarity := .supports, note := "This single-center retrospective cohort included 26 treated patients and 56 metastatic liver tumors, with colorectal cancer as the most common primary tumor (32%) [56]." },
    { pmid := 42906966, year := 2026, kind := .observational, polarity := .supports, note := "Hepatocellular carcinoma (HCC) [1-3] and colorectal cancer liver metastases (CRLM) [4] are, respectively, the most common primary and secondary liver tumors." }
  ]

def st_emtLinkedInvasiveDissemination_neoplasmOfTheLung : Statement where
  id := "st_emtLinkedInvasiveDissemination_neoplasmOfTheLung"
  text := "emt-linked invasive dissemination raises neoplasm of the lung"
  claim := .effect s_emtLinkedInvasiveDissemination .pos (.phenotype p_neoplasmOfTheLung)
  evidence := [
    { pmid := 37226476, year := 2023, kind := .observational, polarity := .supports, note := "As one of the leading causes of tumor-related death, colorectal cancer (CRC) remains a significant public health challenge globally.1,2 Because of the presence of hematogenous metastases, pulmonary metastases (PMs) are common lung malignant lesions in patients with CRC, accounting for approximately 10% to 20% of patients." },
    { pmid := 37310661, year := 2023, kind := .observational, polarity := .supports, note := "In addition, the patient was diagnosed with metastatic lung tumours from CRC." },
    { pmid := 37969373, year := 2023, kind := .mechanistic, polarity := .supports, note := "We found that the CT-26-WT-LUC cell line, which was constructed from a liver metastasis in a CRC mouse, could cause metastatic lung tumors in mice, and we successfully formed a tumor through SC injection." },
    { pmid := 38044902, year := 2024, kind := .observational, polarity := .supports, note := "Oncologists should note that ulcer-forming colon cancer can develop metastatic lung tumors in a cavity-forming fashion." }
  ]

def st_emtLinkedInvasiveDissemination_neoplasmOfTheSkeletalSystem : Statement where
  id := "st_emtLinkedInvasiveDissemination_neoplasmOfTheSkeletalSystem"
  text := "emt-linked invasive dissemination raises neoplasm of the skeletal system"
  claim := .effect s_emtLinkedInvasiveDissemination .pos (.phenotype p_neoplasmOfTheSkeletalSystem)
  evidence := [
    { pmid := 29560010, year := 2018, kind := .observational, polarity := .supports, note := "In this case, metastatic bone tumor was pointed out before the identification of primary lesion of rectal cancer." },
    { pmid := 39386348, year := 2024, kind := .observational, polarity := .supports, note := "One patient with metastatic spinal tumors from colorectal cancer experienced malignant spinal cord compression (MSCC)." },
    { pmid := 39529341, year := 2024, kind := .observational, polarity := .supports, note := "Microscopic view of a spinal metastasis from a moderately differentiated adenocarcinoma of the right colon: (A) At the edge of the vertebral tumor there were small areas of carcinoma made of moderately differentiated gland with marked desmoplasia, osteolytic changes of the vertebral bone in the upper right corner; (B) In the center of the tumor there were sheets of cells with a cribriform pattern; small gland lumen was filled with necrotic debris (dirty necrosis) (arrow); (C) Tumor cells exhibited strong cytoplasmic positivity for CK AE1/AE3; (D) Tumor cells exhibited strong cytoplasmic positivity for CK20; (E) Tumor cells exhibited strong nuclear positivity for p53; (F) Tumor cells exhibited a very high Ki67 LI demonstrating an aggressive evolution (anti-Ki67 antibody, x40)." }
  ]

def st_intestinalObstruction_inflammationOfTheLargeIntestine : Statement where
  id := "st_intestinalObstruction_inflammationOfTheLargeIntestine"
  text := "intestinal obstruction raises inflammation of the large intestine"
  claim := .effect p_intestinalObstruction .pos (.phenotype p_inflammationOfTheLargeIntestine)
  evidence := [
    { pmid := 32016598, year := 2020, kind := .observational, polarity := .supports, note := "Obstructive colitis is an ulcero-inflammatory and necrotizing condition that occurs in the colon proximal to a stenotic lesion such as colon cancer [1]." },
    { pmid := 33055483, year := 2021, kind := .observational, polarity := .supports, note := "Obstructive colitis is a disease in which nonspecific inflammatory lesions or ulcer lesions develop on the oral side of an obstructive or stricture lesion in the colon due to an increase in canal pressure." },
    { pmid := 36959990, year := 2022, kind := .observational, polarity := .supports, note := "Acute necrotizing colitis is an ulcero–inflammatory lesion of the colon which complicates obstructive or partial obstructive CRC and occurs when obstructive colitis becomes severe." },
    { pmid := 37525751, year := 2023, kind := .observational, polarity := .supports, note := "Colorectal cancer with a large tumor circumference leads to intestinal obstruction and/or obstructive colitis following fecal obstruction." },
    { pmid := 37205318, year := 2024, kind := .observational, polarity := .supports, note := "Obstructive colitis is an acute condition caused by colorectal strictures, mainly owing to colorectal cancers, sigmoid volvulus, and diverticulosis." },
    { pmid := 40034993, year := 2024, kind := .observational, polarity := .supports, note := "However, obstructive colitis (OC), or extensive ischemic colitis, proximally to an obstructive colonic cancer is an uncommon condition." },
    { pmid := 40470667, year := 2025, kind := .review, polarity := .supports, note := "Obstructive colitis is generally defined as ulcerative inflammatory lesions of the colon caused by obstructive or potentially obstructive lesions." },
    { pmid := 40938534, year := 2025, kind := .observational, polarity := .supports, note := "Obstructive colitis is reportedly caused by cancer in approximately 90% of cases, making it a relatively common occurrence." }
  ]

def st_glioblastomaMultiforme_seizure : Statement where
  id := "st_glioblastomaMultiforme_seizure"
  text := "glioblastoma multiforme raises seizure"
  claim := .effect p_glioblastomaMultiforme .pos (.phenotype p_seizure)
  evidence := [
    { pmid := 25565956, year := 2014, kind := .review, polarity := .supports, note := "In the clinical context, GBM can lead to tumor-derived seizures, which represent a challenge to patients and clinicians, since drugs used for its treatment must be able to cross the BBB." },
    { pmid := 31911779, year := 2019, kind := .observational, polarity := .supports, note := "We report the case of a 35-year-old female on phenytoin for symptomatic epilepsy due to previously treated glioblastoma multiforme, who presented with status epilepticus 1 week after being treated for a urinary tract infection." },
    { pmid := 34092568, year := 2021, kind := .review, polarity := .supports, note := "For epilepsy secondary to glioblastoma, a novel class of antiepileptics such as levetiracetam and lacosamide is preferred given the lack of drug-drug interactions." },
    { pmid := 39796773, year := 2025, kind := .review, polarity := .supports, note := "Seizures are a common symptom in glioblastoma, often occurring due to tumor-related cortical irritation [56]." }
  ]

end BioLean.Diseases.ColorectalCancer
