import BioLean
import BioLean.Lib.Diseases.GaucherDisease
import BioLean.Lib.Diseases.GaucherDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/gaucher_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.GaucherDisease

def st_gba1Mutation_glucocerebrosidaseDeficiency : Statement where
  id := "st_gba1Mutation_glucocerebrosidaseDeficiency"
  text := "gba1 mutation lowers glucosylceramidase activity"
  claim := .effect s_gba1Mutation .neg (.activity s_glucocerebrosidaseDeficiency)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Mutations in the GBA1 gene lead to a marked decrease in GCase activity." }
  ]

def st_glucocerebrosidaseDeficiency_impairedSphingolipidCatabolism : Statement where
  id := "st_glucocerebrosidaseDeficiency_impairedSphingolipidCatabolism"
  text := "glucosylceramidase activity raises sphingolipid catabolic process"
  claim := .effect s_glucocerebrosidaseDeficiency .pos (.process s_impairedSphingolipidCatabolism)
  evidence := [
    { pmid := 23034917, year := 2012, kind := .observational, polarity := .supports, note := "GBA encodes a lysosomal enzyme (GCase) that catalyses the metabolism of the sphingolipid glucosylceramide to ceramide and glucose. Deficiency of GCase activity results in accumulation of substrate in the lysosomes of several tissues, including brain." },
    { pmid := 41199336, year := 2025, kind := .review, polarity := .supports, note := "Red cross indicates lysosomal GlcCer catabolic deficiency in Gaucher disease by dysfunctional acid beta glucocerebrosidase." },
    { pmid := 41465169, year := 2025, kind := .review, polarity := .supports, note := "Altered sphingolipid metabolism, endoplasmic reticulum (ER) stress, mitochondrial impairment, oxidative stress, and neuroinflammation have all been implicated as downstream consequences of GCase deficiency [7]." },
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "GD is caused by pathogenic variants in the GBA1 that reduce glucocerebrosidase (GCase) activity, resulting in impaired lysosomal hydrolysis of glucosylceramide (GlcCer) to ceramide and glucose and, consequently, accumulation of GlcCer and its deacylated metabolite glucosylsphingosine (lyso-Gb1) [2]." },
    { pmid := 42450239, year := 2026, kind := .review, polarity := .supports, note := "The absence of a functional glucocerebrosidase enzyme leads to changes in the sphingolipid rheostat of cells. Primarily, there is an accumulation of the main substrate of glucocerebrosidase, glucosylceramide (Gb1) [51]." },
    { pmid := 43028460, year := 2026, kind := .review, polarity := .supports, note := "Pathogenic variants in GBA1 or reduced glucocerebrosidase (GCase) activity can alter the metabolism and lysosomal handling of glycosphingolipids, including glucosylceramide and glucosylsphingosine." },
    { pmid := 43058190, year := 2026, kind := .review, polarity := .supports, note := "The “loss of function” model arose based on the observation that reduced GCase activity is a hallmark across GBA1-PD, leading to impaired degradation of glucosylceramide (GlcCer)." }
  ]

def st_glucocerebrosidaseDeficiency_neuronalGlycosphingolipidAccumulation : Statement where
  id := "st_glucocerebrosidaseDeficiency_neuronalGlycosphingolipidAccumulation"
  text := "glucosylceramidase activity lowers neuronal glycosphingolipid accumulation"
  claim := .effect s_glucocerebrosidaseDeficiency .neg (.phenotype s_neuronalGlycosphingolipidAccumulation)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The pathophysiological mechanisms of neurological involvement remain poorly explained; GlcCer turnover in neurons is low and its accumulation is only significant when residual GCase activity is drastically decreased, i.e., only with some types of GBA1 mutations [9]." },
    { pmid := 41901003, year := 2026, kind := .observational, polarity := .supports, note := "In neuronopathic forms of GD (nGD), GCase activity is minimal or absent, insufficient to degrade even small amounts of endogenous substrate present in the central nervous system (originating from gangliosides synthesized in neurons). Undegraded glucocerebroside, deposited mainly in the endoplasmic reticulum, ultimately leads to neuronal damage and death." }
  ]

def st_glucocerebrosidaseDeficiency_gba1AssociatedAlphaSynucleinProteostasis : Statement where
  id := "st_glucocerebrosidaseDeficiency_gba1AssociatedAlphaSynucleinProteostasis"
  text := "glucosylceramidase activity raises GBA1-Associated Alpha-Synuclein Proteostasis"
  claim := .effect s_glucocerebrosidaseDeficiency .pos (.phenotype s_gba1AssociatedAlphaSynucleinProteostasis)
  evidence := [
    { pmid := 21700325, year := 2011, kind := .inVitro, polarity := .supports, note := "Here, we show that functional loss of GD-linked glucocerebrosidase (GCase) in primary cultures or human iPS neurons compromises lysosomal protein degradation, causes accumulation of α-synuclein (α-syn), and results in neurotoxicity through aggregation-dependent mechanisms." }
  ]

def st_glucocerebrosidaseDeficiency_stromalInflammatorySecretome : Statement where
  id := "st_glucocerebrosidaseDeficiency_stromalInflammatorySecretome"
  text := "glucosylceramidase activity lowers stromal inflammatory secretome"
  claim := .effect s_glucocerebrosidaseDeficiency .neg (.phenotype s_stromalInflammatorySecretome)
  evidence := [
    { pmid := 19587377, year := 2009, kind := .inVitro, polarity := .supports, note := "Transcriptome analysis on normal MSCs treated with the glucocerebrosidase inhibitor conduritol B epoxide showed an up-regulation of an array of inflammatory mediators, including CCL2, and other differentially regulated pathways." },
    { pmid := 42866281, year := 2026, kind := .inVitro, polarity := .refutes, note := "Given that several inflammatory cytokines act as regulatory factors in osteoclastogenesis, we assessed the secretion of IL-1β, IL-6, TNF-α, and IL-8 by GBA1 KO cells. No significant differences in the levels of these factors were observed compared to WT (Fig. 3E), excluding an additional contribution of these cytokines to the enhanced osteoclastogenic process." }
  ]

def st_impairedSphingolipidCatabolism_glucocerebrosideAccumulationInMacrophages : Statement where
  id := "st_impairedSphingolipidCatabolism_glucocerebrosideAccumulationInMacrophages"
  text := "sphingolipid catabolic process lowers glucocerebroside accumulation in macrophages"
  claim := .effect s_impairedSphingolipidCatabolism .neg (.phenotype s_glucocerebrosideAccumulationInMacrophages)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "It is caused by a deficiency of the lysosomal enzyme, glucocerebrosidase, which leads to an accumulation of its substrate, glucosylceramide, in macrophages." }
  ]

def st_impairedSphingolipidCatabolism_glucosylsphingosineAccumulation : Statement where
  id := "st_impairedSphingolipidCatabolism_glucosylsphingosineAccumulation"
  text := "sphingolipid catabolic process lowers glucosylsphingosine accumulation"
  claim := .effect s_impairedSphingolipidCatabolism .neg (.phenotype s_glucosylsphingosineAccumulation)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "GlcCer is also the substrate of an alternative pathway in which a ceramidase transforms it into glucosylsphingosine (or Lyso-glucosylceramide), which then diffuses into fluids due to its reduced hydrophobicity. This pathway is favored in cases of GCase deficiency." },
    { pmid := 35764179, year := 2022, kind := .review, polarity := .supports, note := "Reduced GCase activity leads to the accumulation of glucosylceramide (GlcCer), which is deacylated by lysosomal acid ceramidase to a toxic metabolite, glucosylshpingosine (GlcSph)." },
    { pmid := 41901003, year := 2026, kind := .observational, polarity := .supports, note := "Due to a deficiency in β-glucocerebrosidase (GCase) activity, proper catabolism of glucocerebroside (into glucose and ceramide)—one of the main components of the cell membrane—is impaired. As a consequence of this deficiency, substrate (GlcCer) and its deacylated form—glycosylsphingosine (Lyso-Gb1)—accumulate primarily in macrophages, inducing their transformation into Gaucher cells." },
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "GD is caused by pathogenic variants in the GBA1 that reduce glucocerebrosidase (GCase) activity, resulting in impaired lysosomal hydrolysis of glucosylceramide (GlcCer) to ceramide and glucose and, consequently, accumulation of GlcCer and its deacylated metabolite glucosylsphingosine (lyso-Gb1) [2]." },
    { pmid := 42450239, year := 2026, kind := .review, polarity := .supports, note := "Primarily, there is an accumulation of the main substrate of glucocerebrosidase, glucosylceramide (Gb1) [51]. Glucosylceramide can be deacetylated to lyso-Gb1, whose concentration is also elevated in GD [52]." },
    { pmid := 42857171, year := 2026, kind := .observational, polarity := .supports, note := "The two measurements also assess different biological dimensions: the DBS assay measures ex vivo hydrolysis of an artificial substrate in a small whole-blood specimen at a single time point, whereas lyso-Gb1 is an accumulated downstream metabolite reflecting systemic disturbance of glucosylceramide catabolism." }
  ]

def st_glucocerebrosideAccumulationInMacrophages_gaucherCellFormation : Statement where
  id := "st_glucocerebrosideAccumulationInMacrophages_gaucherCellFormation"
  text := "glucocerebroside accumulation in macrophages raises gaucher cell formation"
  claim := .effect s_glucocerebrosideAccumulationInMacrophages .pos (.process s_gaucherCellFormation)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The consequences of this deficiency are generally attributed to the accumulation of the GCase substrate, GlcCer, in macrophages, inducing their transformation into Gaucher cells." }
  ]

-- st_glucocerebrosideAccumulationInMacrophages_complementC5aR1Activation: no sound quote, no statement.

def st_glucocerebrosideAccumulationInMacrophages_mincleDependentLipidSensing : Statement where
  id := "st_glucocerebrosideAccumulationInMacrophages_mincleDependentLipidSensing"
  text := "glucocerebroside accumulation in macrophages raises mincle-dependent lipid sensing"
  claim := .effect s_glucocerebrosideAccumulationInMacrophages .pos (.phenotype s_mincleDependentLipidSensing)
  evidence := [
    { pmid := 38599166, year := 2024, kind := .review, polarity := .supports, note := "For example, in Gaucher disease, the accumulation of β-GlcCer triggers excessive CLEC4E-mediated responses, which exacerbate symptoms through aberrant microglia activation." }
  ]

-- st_gaucherCellFormation_visceralReticuloendothelialInfiltration: no sound quote, no statement.

def st_gaucherCellFormation_boneMarrowInfiltration : Statement where
  id := "st_gaucherCellFormation_boneMarrowInfiltration"
  text := "gaucher cell formation lowers hemopoiesis"
  claim := .effect s_gaucherCellFormation .neg (.process s_boneMarrowInfiltration)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "These cells, known as Gaucher cells, infiltrate various organs (e.g., bone marrow, spleen, and liver) and are responsible for the major signs of the disease." }
  ]

-- st_gaucherCellFormation_macrophageInflammatoryMediatorRelease: no sound quote, no statement.

def st_gaucherCellFormation_boneInfarction : Statement where
  id := "st_gaucherCellFormation_boneInfarction"
  text := "gaucher cell formation raises bone infarction"
  claim := .effect s_gaucherCellFormation .pos (.phenotype s_boneInfarction)
  evidence := [
    { pmid := 41035386, year := 2025, kind := .review, polarity := .supports, note := "This accumulation of lipid-laden Gaucher cells in the bone marrow is hypothesized to cause osteonecrosis by elevating intraosseous pressure or directly compressing vessels [18,23]." }
  ]

def st_visceralReticuloendothelialInfiltration_hepatomegaly : Statement where
  id := "st_visceralReticuloendothelialInfiltration_hepatomegaly"
  text := "visceral reticuloendothelial infiltration raises hepatomegaly"
  claim := .effect s_visceralReticuloendothelialInfiltration .pos (.phenotype p_hepatomegaly)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }
  ]

def st_visceralReticuloendothelialInfiltration_splenomegaly : Statement where
  id := "st_visceralReticuloendothelialInfiltration_splenomegaly"
  text := "visceral reticuloendothelial infiltration raises splenomegaly"
  claim := .effect s_visceralReticuloendothelialInfiltration .pos (.phenotype p_splenomegaly)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }
  ]

-- st_visceralReticuloendothelialInfiltration_failureToThrive: no sound quote, no statement.

-- st_visceralReticuloendothelialInfiltration_splenicSequestration: no sound quote, no statement.

def st_boneMarrowInfiltration_thrombocytopenia : Statement where
  id := "st_boneMarrowInfiltration_thrombocytopenia"
  text := "hemopoiesis lowers thrombocytopenia"
  claim := .effect s_boneMarrowInfiltration .neg (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 42159762, year := 2026, kind := .review, polarity := .supports, note := "Hematological involvement includes anemia and thrombocytopenia, most often secondary to hypersplenism or marrow infiltration by Gaucher cells (Fig. 2)." },
    { pmid := 42794692, year := 2026, kind := .observational, polarity := .supports, note := "Thrombocytopenia in GD is multifactorial, resulting primarily from hypersplenism associated with splenomegaly and impaired megakaryopoiesis related to bone-marrow infiltration by Gaucher cells [3]." }
  ]

def st_boneMarrowInfiltration_anemia : Statement where
  id := "st_boneMarrowInfiltration_anemia"
  text := "hemopoiesis lowers anemia"
  claim := .effect s_boneMarrowInfiltration .neg (.phenotype p_anemia)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Anemia is less common (56% of cases) and moderate, with hemoglobin levels rarely found to be less than 9 g/dL; leukopenia is rare. Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 42159762, year := 2026, kind := .review, polarity := .supports, note := "Hematological involvement includes anemia and thrombocytopenia, most often secondary to hypersplenism or marrow infiltration by Gaucher cells (Fig. 2)." }
  ]

-- st_boneMarrowInfiltration_fatigue: no sound quote, no statement.

def st_macrophageInflammatoryMediatorRelease_boneRemodelingImbalance : Statement where
  id := "st_macrophageInflammatoryMediatorRelease_boneRemodelingImbalance"
  text := "macrophage inflammatory mediator release raises bone remodeling imbalance"
  claim := .effect s_macrophageInflammatoryMediatorRelease .pos (.phenotype s_boneRemodelingImbalance)
  evidence := [
    { pmid := 40671914, year := 2025, kind := .observational, polarity := .supports, note := "In GD, Gaucher cell infiltration in bone marrow further amplifies local inflammation, elevating TNF-α and other cytokines (e.g., IL-1, IL-6), which disrupt the bone microenvironment, impair hematopoiesis, and bone remodeling." }
  ]

def st_glucosylsphingosineAccumulation_neuronalDysfunctionAndLoss : Statement where
  id := "st_glucosylsphingosineAccumulation_neuronalDysfunctionAndLoss"
  text := "glucosylsphingosine accumulation raises neuronal dysfunction and loss"
  claim := .effect s_glucosylsphingosineAccumulation .pos (.phenotype s_neuronalDysfunctionAndLoss)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "In addition, the accumulation of glucosylsphingosine may cause neuronal dysfunction and death, leading mainly to GD-related neurological symptoms [21]." }
  ]

def st_glucosylsphingosineAccumulation_boneRemodelingImbalance : Statement where
  id := "st_glucosylsphingosineAccumulation_boneRemodelingImbalance"
  text := "glucosylsphingosine accumulation raises bone remodeling imbalance"
  claim := .effect s_glucosylsphingosineAccumulation .pos (.phenotype s_boneRemodelingImbalance)
  evidence := [
    { pmid := 40671914, year := 2025, kind := .observational, polarity := .supports, note := "Our recent findings indicate that the accumulation of Lyso-Gb-1, along with elevated levels of chitotriosidase and CCL18, are contributing factors to osteoporosis in GD." },
    { pmid := 41751844, year := 2026, kind := .review, polarity := .supports, note := "Plasma lyso-Gb1 levels are between 200- and 500-fold higher in patients with GD compared to healthy controls [6,40,42], and an excess of lyso-Gb1 is understood to induce hepatosplenomegaly and pancytopenia and contribute to the impairment of osteoblasts, leading to the bone disease commonly experienced by patients with GD1." }
  ]

def st_glucosylsphingosineAccumulation_lysolipidReactiveBCellStimulation : Statement where
  id := "st_glucosylsphingosineAccumulation_lysolipidReactiveBCellStimulation"
  text := "glucosylsphingosine accumulation raises lysolipid-reactive b-cell stimulation"
  claim := .effect s_glucosylsphingosineAccumulation .pos (.phenotype s_lysolipidReactiveBCellStimulation)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The glucosylsphingosine might mediate B-cell activation in GD and might indeed be the antigenic origin of GD-associated monoclonal gammopathy." },
    { pmid := 41751844, year := 2026, kind := .review, polarity := .supports, note := "Lyso-Gb1 may also act as an antigen driving B-cell and plasma cell activation." },
    { pmid := 42159762, year := 2026, kind := .review, polarity := .supports, note := "In GD-associated MGUS/MM, the monoclonal immunoglobulin frequently recognizes Lyso-Gb1. Notably, reactivity to Lyso-Gb1 has also been observed in approximately one-third of sporadic MGUS/MM cases, suggesting that persistent antigenic stimulation mediated by Lyso-Gb1 may underlie B-cell clonal expansion [61]." },
    { pmid := 42279355, year := 2026, kind := .review, polarity := .supports, note := "The accumulation of glucosylceramide and glucosylsphingosine (GlcSph) due to a hereditary deficiency of glucocerebrosidase, along with associated chronic lipid-mediated metabolic inflammation in Gaucher disease, may increase the risk of monoclonal gammopathy. This is because GlcSph may serve as a mediator of B-cell stimulation and as an antigenic target for Gaucher disease-associated PCD [35]." }
  ]

-- st_boneRemodelingImbalance_bonePain: no sound quote, no statement.

def st_boneRemodelingImbalance_osteopenia : Statement where
  id := "st_boneRemodelingImbalance_osteopenia"
  text := "bone remodeling imbalance raises osteopenia"
  claim := .effect s_boneRemodelingImbalance .pos (.phenotype p_osteopenia)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The use of bisphosphonates is controversial in GD because the pathophysiology of bone mass decline remains poorly understood. It appears to be the consequence of either an osteoclast or osteoblast disorder or, more likely, of an osteoblast–osteoclast coupling disorder." },
    { pmid := 42458565, year := 2026, kind := .review, polarity := .supports, note := "This condition features an imbalance between osteoblast and osteoclast activity resulting in progressive bone loss, deterioration of bone microarchitecture, reduced bone mineral density and elevated fracture risk." },
    { pmid := 42990837, year := 2026, kind := .observational, polarity := .supports, note := "Bone marrow infiltration by Gaucher cells can lead to mineralization defects caused by abnormal bone remodeling, osteoblast dysfunction, and inflammation-driven bone resorption (Hughes et al., 2019). Therefore, patients with GD frequently present with bone diseases and symptoms, such as osteopenia, leading to bone pain and weakening." }
  ]

-- st_boneRemodelingImbalance_pathologicFractures: no sound quote, no statement.

def st_boneRemodelingImbalance_erlenmeyerFlaskDeformity : Statement where
  id := "st_boneRemodelingImbalance_erlenmeyerFlaskDeformity"
  text := "bone remodeling imbalance raises erlenmeyer flask deformity of the femurs"
  claim := .effect s_boneRemodelingImbalance .pos (.phenotype p_erlenmeyerFlaskDeformity)
  evidence := [
    { pmid := 31233632, year := 2019, kind := .review, polarity := .supports, note := "This category of GD‐related bone disease was created to bring together those features linked by the putative common pathological mechanism of imbalance between bone formation and breakdown, between the actions of osteoblasts and osteoclasts. Here we include a disorder of primary bone modeling that takes place as part of long bone growth: the Erlenmeyer flask deformity." },
    { pmid := 39767201, year := 2024, kind := .review, polarity := .supports, note := "The most significant finding is the appearance of the Erlenmeyer flask deformity (caused by impaired bone remodeling and elongation of the metaphyseal region of the long bones), with the femur being one of the most affected bones [17]." }
  ]

-- st_neuronalGlycosphingolipidAccumulation_neuroinflammation: no sound quote, no statement.

def st_neuronalGlycosphingolipidAccumulation_neuronalDysfunctionAndLoss : Statement where
  id := "st_neuronalGlycosphingolipidAccumulation_neuronalDysfunctionAndLoss"
  text := "neuronal glycosphingolipid accumulation raises neuronal dysfunction and loss"
  claim := .effect s_neuronalGlycosphingolipidAccumulation .pos (.phenotype s_neuronalDysfunctionAndLoss)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "In addition, the accumulation of glucosylsphingosine may cause neuronal dysfunction and death, leading mainly to GD-related neurological symptoms [21]. Glucosylsphingosine is normally absent from the human brain, but it is detectable in the brains of patients with GD-related neurological lesions, even if Gaucher cells are not observed in their nervous system." }
  ]

def st_neuroinflammation_neuronalDysfunctionAndLoss : Statement where
  id := "st_neuroinflammation_neuronalDysfunctionAndLoss"
  text := "neuroinflammation raises neuronal dysfunction and loss"
  claim := .effect s_neuroinflammation .pos (.phenotype s_neuronalDysfunctionAndLoss)
  evidence := [
    { pmid := 33239064, year := 2020, kind := .review, polarity := .supports, note := "Lipopolysaccharide, a ligand of TLRs, can also cause dopaminergic neuronal death by activating the pro-inflammatory phenotype of microglia [28]." },
    { pmid := 37433768, year := 2023, kind := .review, polarity := .supports, note := "Studies in neurodegenerative diseases, including Alzheimer's disease, Parkinson's disease and Amyotrophic lateral sclerosis, Huntington's disease, and so on, have suggested that inflammation is not only a result of neurodegeneration but also a crucial player in this process." },
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "Disease pathobiology extends beyond lysosomal substrate accumulation to encompass dysregulated sphingolipid signaling, particularly sphingosine-1-phosphate (S1P)-mediated 'inside-out' signaling, alongside neuroinflammation, oxidative stress, and glial activation, which collectively drive neurodegeneration." },
    { pmid := 42449370, year := 2026, kind := .review, polarity := .supports, note := "Across these axes, early introduction of inflammatory and immunomodulatory strategies is essential because immune activation precedes and accelerates neuronal injury rather than simply accompanying it [21]." },
    { pmid := 42523600, year := 2026, kind := .review, polarity := .supports, note := "NVU dysfunction, triggered by neuroinflammation, oxidative stress, advanced glycation end products (AGEs), excitotoxicity and mitochondrial dysfunction, serves as the pivotal pathway mediating neuronal injury." },
    { pmid := 42653437, year := 2026, kind := .review, polarity := .supports, note := "The release of these toxic factors can accelerate chronic inflammation and neuronal dysfunction. This inflammatory state in the CNS impairs synaptic function, promotes neuronal loss, and contributes to neurodegeneration." },
    { pmid := 42964993, year := 2026, kind := .review, polarity := .supports, note := "Neuroinflammation is a protective CNS response to injury that, when dysregulated, becomes chronic and maladaptive, contributing to synaptic dysfunction and neuronal damage (10, 16)." }
  ]

-- st_neuronalDysfunctionAndLoss_oculomotorApraxia: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_horizontalSupranuclearGazePalsy: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_seizures : Statement where
  id := "st_neuronalDysfunctionAndLoss_seizures"
  text := "neuronal dysfunction and loss raises seizure"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_seizures)
  evidence := [
    { pmid := 41622484, year := 2026, kind := .review, polarity := .supports, note := "Chronic neuronal loss and reactive gliosis from prolonged cell death signaling drive pathological network remodeling, predisposing circuits to synchronized epileptic discharges (Fassio et al., 2020; Madireddy and Madireddy, 2023). These cascades are exemplified in Lafora disease, where autophagy deficiency causes glycogen aggregation, neuronal stress, and heightened seizure susceptibility." }
  ]

def st_neuronalDysfunctionAndLoss_myoclonus : Statement where
  id := "st_neuronalDysfunctionAndLoss_myoclonus"
  text := "neuronal dysfunction and loss raises myoclonus"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_myoclonus)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." }
  ]

def st_neuronalDysfunctionAndLoss_dysphagia : Statement where
  id := "st_neuronalDysfunctionAndLoss_dysphagia"
  text := "neuronal dysfunction and loss raises dysphagia"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_dysphagia)
  evidence := [
    { pmid := 28933363, year := 2017, kind := .review, polarity := .supports, note := "The brainstem deterioration seen in these children is fairly rapid and eventually leads to laryngeal obstruction/spasms, apnea, and dysphagia, often provoking aspiration." },
    { pmid := 38553911, year := 2024, kind := .observational, polarity := .supports, note := "On the other hand, the clinical course of our patient suggests that ambroxol does not necessarily improve brainstem dysfunction leading to laryngospasm and dysphagia." },
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "Dysphagia, i.e., impaired coordination of sucking/bolus preparation, swallowing, and breathing, reflects dysfunction of bulbar/brainstem and suprabulbar pathways and is a common, clinically consequential manifestation of GD2, with aspiration and feeding failure as major drivers of morbidity; it is also reported in GD3." }
  ]

def st_neuronalDysfunctionAndLoss_spasticity : Statement where
  id := "st_neuronalDysfunctionAndLoss_spasticity"
  text := "neuronal dysfunction and loss raises progressive spasticity"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." }
  ]

def st_neuronalDysfunctionAndLoss_globalDevelopmentalDelay : Statement where
  id := "st_neuronalDysfunctionAndLoss_globalDevelopmentalDelay"
  text := "neuronal dysfunction and loss raises global developmental delay"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_globalDevelopmentalDelay)
  evidence := [
    { pmid := 39525762, year := 2024, kind := .review, polarity := .supports, note := "Individuals with MPS may present with developmental delay, cognitive impairment, and behavioral abnormalities, reflecting the widespread neuroinflammation and progressive neurodegeneration observed in affected individuals." },
    { pmid := 42123674, year := 2026, kind := .review, polarity := .supports, note := "Despite arising from different molecular pathways, these mechanisms share common downstream consequences, including synaptic dysfunction, neuronal injury, impaired brain maturation, and progressive neurodegeneration. In children, these effects may also disrupt ongoing brain development, including synaptogenesis, myelination, and circuit maturation, thereby contributing not only to developmental regression but also to developmental delay and failure of expected neurologic acquisition." }
  ]

-- st_neuronalDysfunctionAndLoss_strabismus: no sound quote, no statement.

def st_gba1AssociatedAlphaSynucleinProteostasis_parkinsonism : Statement where
  id := "st_gba1AssociatedAlphaSynucleinProteostasis_parkinsonism"
  text := "GBA1-Associated Alpha-Synuclein Proteostasis lowers parkinsonism"
  claim := .effect s_gba1AssociatedAlphaSynucleinProteostasis .neg (.phenotype p_parkinsonism)
  evidence := [
    { pmid := 28170377, year := 2017, kind := .review, polarity := .supports, note := "Alterations in α-synuclein dosage lead to familial Parkinson's disease (PD), and its accumulation results in synucleinopathies that include PD, dementia with Lewy bodies (DLB) and multiple system atrophy (MSA)." }
  ]

def st_splenicSequestration_anemia : Statement where
  id := "st_splenicSequestration_anemia"
  text := "splenic sequestration raises anemia"
  claim := .effect s_splenicSequestration .pos (.phenotype p_anemia)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Anemia is less common (56% of cases) and moderate, with hemoglobin levels rarely found to be less than 9 g/dL; leukopenia is rare. Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 42290801, year := 2026, kind := .observational, polarity := .supports, note := "The enlarged spleen sequesters and destroys circulating blood elements, resulting in peripheral cytopenias involving white blood cells, red blood cells, and platelets. Although hypersplenism is classically associated with thrombocytopenia, anemia and leukopenia can also occur, producing a pancytopenic picture [13]." }
  ]

def st_splenicSequestration_thrombocytopenia : Statement where
  id := "st_splenicSequestration_thrombocytopenia"
  text := "splenic sequestration raises thrombocytopenia"
  claim := .effect s_splenicSequestration .pos (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 32293205, year := 2020, kind := .review, polarity := .supports, note := "Hematologic abnormalities (i.e., leukopenia, lymphopenia, anemia, thrombocytopenia, and/or pancytopenia) are manifestations of sarcoidosis that raise the possibility of bone marrow involvement, although this is not the most common cause of such abnormalities. Splenomegaly with sequestration may be a more common cause of hematologic abnormalities." },
    { pmid := 42245690, year := 2026, kind := .review, polarity := .supports, note := "Evidence specific to MF is limited, but small case series suggest that PSE can achieve platelet count improvements and serve as a bridge to allo-HSCT by reducing tumor burden before conditioning, or as a palliative measure for refractory thrombocytopenia caused by splenic sequestration (1)." },
    { pmid := 42290801, year := 2026, kind := .observational, polarity := .supports, note := "The enlarged spleen sequesters and destroys circulating blood elements, resulting in peripheral cytopenias involving white blood cells, red blood cells, and platelets. Although hypersplenism is classically associated with thrombocytopenia, anemia and leukopenia can also occur, producing a pancytopenic picture [13]." },
    { pmid := 42359425, year := 2026, kind := .observational, polarity := .supports, note := "The pathogenesis of thrombocytopenia is multifactorial and may involve immune-mediated platelet destruction, reduced platelet production, direct infection of megakaryocytes, and splenic sequestration [8]." },
    { pmid := 42558364, year := 2026, kind := .review, polarity := .supports, note := "Hypersplenism represents an underrecognized but clinically significant contributor to cytopenias in WAS, driven by excessive splenic sequestration and destruction of blood cells. This process can exacerbate thrombocytopenia, anemia, and leukopenia independently of bone marrow function, thereby compounding the hematologic burden of the disease (97)." },
    { pmid := 43175145, year := 2026, kind := .review, polarity := .supports, note := "Bleeding thresholds derived from ITP should therefore not be extrapolated to CLD, in which thrombocytopenia results predominantly from sequestration and reduced production." }
  ]

def st_complementC5aR1Activation_increasedGlucosylceramideSynthesis : Statement where
  id := "st_complementC5aR1Activation_increasedGlucosylceramideSynthesis"
  text := "complement c5ar1 activation raises increased glucosylceramide synthesis"
  claim := .effect s_complementC5aR1Activation .pos (.phenotype s_increasedGlucosylceramideSynthesis)
  evidence := [
    { pmid := 28225753, year := 2017, kind := .mechanistic, polarity := .supports, note := "Subsequent C5aR1 activation controlled UDP-glucose ceramide glucosyltransferase production, thereby tipping the balance between GC formation and degradation." },
    { pmid := 40565032, year := 2025, kind := .review, polarity := .supports, note := "Importantly, C5a engagement with its receptor, C5aR1, triggers a pro-inflammatory cascade that includes upregulation of UDP-glucose ceramide glucosyltransferase (UGCG), a key enzyme in GC biosynthesis creating a pathogenic feed-forward loop." }
  ]

def st_complementC5aR1Activation_macrophageInflammatoryMediatorRelease : Statement where
  id := "st_complementC5aR1Activation_macrophageInflammatoryMediatorRelease"
  text := "complement c5ar1 activation raises macrophage inflammatory mediator release"
  claim := .effect s_complementC5aR1Activation .pos (.phenotype s_macrophageInflammatoryMediatorRelease)
  evidence := [
    { pmid := 42939591, year := 2026, kind := .review, polarity := .supports, note := "Studies have shown that C5a activates macrophages through its receptor C5aR1 (CD88), enhancing their phagocytic activity and the release of inflammatory cytokines such as TNF-α and IL-6 [44]." }
  ]

-- st_increasedGlucosylceramideSynthesis_glucocerebrosideAccumulationInMacrophages: no sound quote, no statement.

def st_lysolipidReactiveBCellStimulation_monoclonalGammopathy : Statement where
  id := "st_lysolipidReactiveBCellStimulation_monoclonalGammopathy"
  text := "lysolipid-reactive b-cell stimulation raises paraproteinemia"
  claim := .effect s_lysolipidReactiveBCellStimulation .pos (.phenotype p_monoclonalGammopathy)
  evidence := [
    { pmid := 26863356, year := 2016, kind := .observational, polarity := .supports, note := "Thus, long-term immune activation by lysolipids may underlie both Gaucher's disease-associated gammopathies and some sporadic monoclonal gammopathies." },
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The glucosylsphingosine might mediate B-cell activation in GD and might indeed be the antigenic origin of GD-associated monoclonal gammopathy." },
    { pmid := 42279355, year := 2026, kind := .review, polarity := .supports, note := "The accumulation of glucosylceramide and glucosylsphingosine (GlcSph) due to a hereditary deficiency of glucocerebrosidase, along with associated chronic lipid-mediated metabolic inflammation in Gaucher disease, may increase the risk of monoclonal gammopathy. This is because GlcSph may serve as a mediator of B-cell stimulation and as an antigenic target for Gaucher disease-associated PCD [35]." }
  ]

-- st_boneInfarction_osteonecrosis: no sound quote, no statement.

def st_boneInfarction_bonePain : Statement where
  id := "st_boneInfarction_bonePain"
  text := "bone infarction raises bone pain"
  claim := .effect s_boneInfarction .pos (.phenotype p_bonePain)
  evidence := [
    { pmid := 34805213, year := 2021, kind := .review, polarity := .supports, note := "Avascular necrosis of the bone marrow results in a spectrum of clinical conditions, including dactylitis (hand-foot syndrome), bone pain crisis of adolescence and early adult life, and avascular necrosis of the femoral head (ANFH), each of which has a characteristic epidemiology." },
    { pmid := 37223189, year := 2023, kind := .observational, polarity := .supports, note := "Bone pain is usually attributed to vaso-occlusive crises and avascular necrosis, which can impair osseous healing and predispose to low BMD." },
    { pmid := 38929247, year := 2024, kind := .review, polarity := .supports, note := "The typical non-neurological manifestations are (epato)-splenomegaly, anaemia, thrombocytopenia with easy bruising and bleeding, bone pain caused by infarction, aseptic osteonecrosis, osteopenia and fractures and bone marrow infiltration [8]." },
    { pmid := 40590912, year := 2025, kind := .observational, polarity := .supports, note := "Hemoglobinopathies, such as thalassemias, were also included in the differential diagnosis because of the patient’s origin from a high- prevalence Greek island, microcytic and hypochromic erythrocytes, possible sickle cells seen in the peripheral blood smear, as well as bone pain, which can be attributed to marrow expansion or bone infarcts." },
    { pmid := 40951170, year := 2025, kind := .review, polarity := .supports, note := "The most typical presenting complaint of SCD patients that results in hospitalization is acute severe bone pain that could be a result of acute bone infarction resulting from either a VOC or an osteomyelitis superimposed bacterial infection [1,2]." }
  ]

-- st_mincleDependentLipidSensing_macrophageInflammatoryMediatorRelease: no sound quote, no statement.

def st_stromalInflammatorySecretome_boneRemodelingImbalance : Statement where
  id := "st_stromalInflammatorySecretome_boneRemodelingImbalance"
  text := "stromal inflammatory secretome raises bone remodeling imbalance"
  claim := .effect s_stromalInflammatorySecretome .pos (.phenotype s_boneRemodelingImbalance)
  evidence := [
    { pmid := 43061417, year := 2026, kind := .review, polarity := .supports, note := "Cellular senescence has emerged as a key driver of age-related bone loss, with senescent osteoprogenitors, osteocytes, and marrow stromal cells adopting a pro-inflammatory senescence-associated secretory phenotype (SASP) that disrupts bone remodeling." }
  ]

def st_anemia_fatigue : Statement where
  id := "st_anemia_fatigue"
  text := "anemia raises fatigue"
  claim := .effect p_anemia .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 43005340, year := 2026, kind := .observational, polarity := .supports, note := "Anemia is also often characterized by clinical manifestations such as breathlessness and fatigue (37)." }
  ]

-- st_dysphagia_failureToThrive: no sound quote, no statement.

def st_feedingDifficulties_failureToThrive : Statement where
  id := "st_feedingDifficulties_failureToThrive"
  text := "feeding difficulties raises failure to thrive"
  claim := .effect p_feedingDifficulties .pos (.phenotype p_failureToThrive)
  evidence := [
    { pmid := 10795561, year := 2000, kind := .observational, polarity := .supports, note := "We hypothesise that these feeding problems contribute to failure to thrive and psychosocial distress after discharge from the neonatal unit and propose potential neonatal measures to reduce their incidence." }
  ]

end BioLean.Diseases.GaucherDisease
