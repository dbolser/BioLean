import BioLean
import BioLean.Lib.Diseases.GaucherDisease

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
    { pmid := 41199336, year := 2025, kind := .review, polarity := .supports, note := "Red cross indicates lysosomal GlcCer catabolic deficiency in Gaucher disease by dysfunctional acid beta glucocerebrosidase." },
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "GD is caused by pathogenic variants in the GBA1 that reduce glucocerebrosidase (GCase) activity, resulting in impaired lysosomal hydrolysis of glucosylceramide (GlcCer) to ceramide and glucose and, consequently, accumulation of GlcCer and its deacylated metabolite glucosylsphingosine (lyso-Gb1) [2]." },
    { pmid := 43058190, year := 2026, kind := .review, polarity := .supports, note := "The “loss of function” model arose based on the observation that reduced GCase activity is a hallmark across GBA1-PD, leading to impaired degradation of glucosylceramide (GlcCer)." }
  ]

def st_glucocerebrosidaseDeficiency_neuronalGlycosphingolipidAccumulation : Statement where
  id := "st_glucocerebrosidaseDeficiency_neuronalGlycosphingolipidAccumulation"
  text := "glucosylceramidase activity lowers neuronal glycosphingolipid accumulation"
  claim := .effect s_glucocerebrosidaseDeficiency .neg (.phenotype s_neuronalGlycosphingolipidAccumulation)
  evidence := [
    { pmid := 41901003, year := 2026, kind := .observational, polarity := .supports, note := "In neuronopathic forms of GD (nGD), GCase activity is minimal or absent, insufficient to degrade even small amounts of endogenous substrate present in the central nervous system (originating from gangliosides synthesized in neurons). Undegraded glucocerebroside, deposited mainly in the endoplasmic reticulum, ultimately leads to neuronal damage and death." }
  ]

def st_glucocerebrosidaseDeficiency_gba1AssociatedAlphaSynucleinProteostasis : Statement where
  id := "st_glucocerebrosidaseDeficiency_gba1AssociatedAlphaSynucleinProteostasis"
  text := "glucosylceramidase activity raises GBA1-Associated Alpha-Synuclein Proteostasis"
  claim := .effect s_glucocerebrosidaseDeficiency .pos (.phenotype s_gba1AssociatedAlphaSynucleinProteostasis)
  evidence := [
    { pmid := 21700325, year := 2011, kind := .inVitro, polarity := .supports, note := "Here, we show that functional loss of GD-linked glucocerebrosidase (GCase) in primary cultures or human iPS neurons compromises lysosomal protein degradation, causes accumulation of α-synuclein (α-syn), and results in neurotoxicity through aggregation-dependent mechanisms." }
  ]

-- st_glucocerebrosidaseDeficiency_stromalInflammatorySecretome: no sound quote, no statement.

-- st_impairedSphingolipidCatabolism_glucocerebrosideAccumulationInMacrophages: no sound quote, no statement.

def st_impairedSphingolipidCatabolism_glucosylsphingosineAccumulation : Statement where
  id := "st_impairedSphingolipidCatabolism_glucosylsphingosineAccumulation"
  text := "sphingolipid catabolic process lowers glucosylsphingosine accumulation"
  claim := .effect s_impairedSphingolipidCatabolism .neg (.phenotype s_glucosylsphingosineAccumulation)
  evidence := [
    { pmid := 42278317, year := 2026, kind := .review, polarity := .supports, note := "GD is caused by pathogenic variants in the GBA1 that reduce glucocerebrosidase (GCase) activity, resulting in impaired lysosomal hydrolysis of glucosylceramide (GlcCer) to ceramide and glucose and, consequently, accumulation of GlcCer and its deacylated metabolite glucosylsphingosine (lyso-Gb1) [2]." }
  ]

def st_glucocerebrosideAccumulationInMacrophages_gaucherCellFormation : Statement where
  id := "st_glucocerebrosideAccumulationInMacrophages_gaucherCellFormation"
  text := "glucocerebroside accumulation in macrophages raises gaucher cell formation"
  claim := .effect s_glucocerebrosideAccumulationInMacrophages .pos (.process s_gaucherCellFormation)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The consequences of this deficiency are generally attributed to the accumulation of the GCase substrate, GlcCer, in macrophages, inducing their transformation into Gaucher cells." }
  ]

-- st_glucocerebrosideAccumulationInMacrophages_complementC5aR1Activation: no sound quote, no statement.

-- st_glucocerebrosideAccumulationInMacrophages_mincleDependentLipidSensing: no sound quote, no statement.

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
    { pmid := 42159762, year := 2026, kind := .review, polarity := .supports, note := "Hematological involvement includes anemia and thrombocytopenia, most often secondary to hypersplenism or marrow infiltration by Gaucher cells (Fig. 2)." }
  ]

def st_boneMarrowInfiltration_anemia : Statement where
  id := "st_boneMarrowInfiltration_anemia"
  text := "hemopoiesis lowers anemia"
  claim := .effect s_boneMarrowInfiltration .neg (.phenotype p_anemia)
  evidence := [
    { pmid := 42159762, year := 2026, kind := .review, polarity := .supports, note := "Hematological involvement includes anemia and thrombocytopenia, most often secondary to hypersplenism or marrow infiltration by Gaucher cells (Fig. 2)." }
  ]

-- st_boneMarrowInfiltration_fatigue: no sound quote, no statement.

-- st_macrophageInflammatoryMediatorRelease_boneRemodelingImbalance: no sound quote, no statement.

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
    { pmid := 40671914, year := 2025, kind := .observational, polarity := .supports, note := "Therefore, the accumulation of Gb-1 and Lyso-Gb-1 in the bone marrow triggers a cascade of downstream events, including the activation of proinflammatory cytokines that alter the functions of osteoclasts and osteoblasts in bone remodeling and lead to a loss of BMD (3, 18–20)." },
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
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "The use of bisphosphonates is controversial in GD because the pathophysiology of bone mass decline remains poorly understood. It appears to be the consequence of either an osteoclast or osteoblast disorder or, more likely, of an osteoblast–osteoclast coupling disorder." }
  ]

-- st_boneRemodelingImbalance_pathologicFractures: no sound quote, no statement.

def st_boneRemodelingImbalance_erlenmeyerFlaskDeformity : Statement where
  id := "st_boneRemodelingImbalance_erlenmeyerFlaskDeformity"
  text := "bone remodeling imbalance raises erlenmeyer flask deformity of the femurs"
  claim := .effect s_boneRemodelingImbalance .pos (.phenotype p_erlenmeyerFlaskDeformity)
  evidence := [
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
    { pmid := 42653437, year := 2026, kind := .review, polarity := .supports, note := "The release of these toxic factors can accelerate chronic inflammation and neuronal dysfunction. This inflammatory state in the CNS impairs synaptic function, promotes neuronal loss, and contributes to neurodegeneration." }
  ]

-- st_neuronalDysfunctionAndLoss_oculomotorApraxia: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_horizontalSupranuclearGazePalsy: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_seizures: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_myoclonus : Statement where
  id := "st_neuronalDysfunctionAndLoss_myoclonus"
  text := "neuronal dysfunction and loss raises myoclonus"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_myoclonus)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." }
  ]

-- st_neuronalDysfunctionAndLoss_dysphagia: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_spasticity : Statement where
  id := "st_neuronalDysfunctionAndLoss_spasticity"
  text := "neuronal dysfunction and loss raises progressive spasticity"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." }
  ]

-- st_neuronalDysfunctionAndLoss_globalDevelopmentalDelay: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_strabismus: no sound quote, no statement.

def st_gba1AssociatedAlphaSynucleinProteostasis_parkinsonism : Statement where
  id := "st_gba1AssociatedAlphaSynucleinProteostasis_parkinsonism"
  text := "GBA1-Associated Alpha-Synuclein Proteostasis lowers parkinsonism"
  claim := .effect s_gba1AssociatedAlphaSynucleinProteostasis .neg (.phenotype p_parkinsonism)
  evidence := [
    { pmid := 28170377, year := 2017, kind := .review, polarity := .supports, note := "Alterations in α-synuclein dosage lead to familial Parkinson's disease (PD), and its accumulation results in synucleinopathies that include PD, dementia with Lewy bodies (DLB) and multiple system atrophy (MSA)." }
  ]

-- st_splenicSequestration_anemia: no sound quote, no statement.

def st_splenicSequestration_thrombocytopenia : Statement where
  id := "st_splenicSequestration_thrombocytopenia"
  text := "splenic sequestration raises thrombocytopenia"
  claim := .effect s_splenicSequestration .pos (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 42245690, year := 2026, kind := .review, polarity := .supports, note := "Evidence specific to MF is limited, but small case series suggest that PSE can achieve platelet count improvements and serve as a bridge to allo-HSCT by reducing tumor burden before conditioning, or as a palliative measure for refractory thrombocytopenia caused by splenic sequestration (1)." },
    { pmid := 42290801, year := 2026, kind := .observational, polarity := .supports, note := "The enlarged spleen sequesters and destroys circulating blood elements, resulting in peripheral cytopenias involving white blood cells, red blood cells, and platelets. Although hypersplenism is classically associated with thrombocytopenia, anemia and leukopenia can also occur, producing a pancytopenic picture [13]." },
    { pmid := 42359425, year := 2026, kind := .observational, polarity := .supports, note := "The pathogenesis of thrombocytopenia is multifactorial and may involve immune-mediated platelet destruction, reduced platelet production, direct infection of megakaryocytes, and splenic sequestration [8]." },
    { pmid := 42558364, year := 2026, kind := .review, polarity := .supports, note := "Hypersplenism represents an underrecognized but clinically significant contributor to cytopenias in WAS, driven by excessive splenic sequestration and destruction of blood cells. This process can exacerbate thrombocytopenia, anemia, and leukopenia independently of bone marrow function, thereby compounding the hematologic burden of the disease (97)." }
  ]

-- st_complementC5aR1Activation_increasedGlucosylceramideSynthesis: no sound quote, no statement.

def st_complementC5aR1Activation_macrophageInflammatoryMediatorRelease : Statement where
  id := "st_complementC5aR1Activation_macrophageInflammatoryMediatorRelease"
  text := "complement c5ar1 activation raises macrophage inflammatory mediator release"
  claim := .effect s_complementC5aR1Activation .pos (.phenotype s_macrophageInflammatoryMediatorRelease)
  evidence := [
    { pmid := 42939591, year := 2026, kind := .review, polarity := .supports, note := "Studies have shown that C5a activates macrophages through its receptor C5aR1 (CD88), enhancing their phagocytic activity and the release of inflammatory cytokines such as TNF-α and IL-6 [44]." }
  ]

-- st_increasedGlucosylceramideSynthesis_glucocerebrosideAccumulationInMacrophages: no sound quote, no statement.

-- st_lysolipidReactiveBCellStimulation_monoclonalGammopathy: no sound quote, no statement.

-- st_boneInfarction_osteonecrosis: no sound quote, no statement.

-- st_boneInfarction_bonePain: no sound quote, no statement.

-- st_mincleDependentLipidSensing_macrophageInflammatoryMediatorRelease: no sound quote, no statement.

def st_stromalInflammatorySecretome_boneRemodelingImbalance : Statement where
  id := "st_stromalInflammatorySecretome_boneRemodelingImbalance"
  text := "stromal inflammatory secretome raises bone remodeling imbalance"
  claim := .effect s_stromalInflammatorySecretome .pos (.phenotype s_boneRemodelingImbalance)
  evidence := [
    { pmid := 43061417, year := 2026, kind := .review, polarity := .supports, note := "Cellular senescence has emerged as a key driver of age-related bone loss, with senescent osteoprogenitors, osteocytes, and marrow stromal cells adopting a pro-inflammatory senescence-associated secretory phenotype (SASP) that disrupts bone remodeling." }
  ]

end BioLean.Diseases.GaucherDisease
