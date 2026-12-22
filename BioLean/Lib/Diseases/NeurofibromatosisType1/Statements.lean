import BioLean
import BioLean.Lib.Diseases.NeurofibromatosisType1

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/neurofibromatosis_type_1/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.NeurofibromatosisType1

def st_nf1TumorSuppressorLoss_rasMAPKPathwayHyperactivation : Statement where
  id := "st_nf1TumorSuppressorLoss_rasMAPKPathwayHyperactivation"
  text := "regulation of Ras protein signal transduction lowers ras-mapk pathway hyperactivation"
  claim := .effect s_nf1TumorSuppressorLoss .neg (.phenotype s_rasMAPKPathwayHyperactivation)
  evidence := [
    { pmid := 41036607, year := 2026, kind := .inVitro, polarity := .supports, note := "NF1-deficient clones also show increased basal RAS–GTP levels, as expected, when compared with the isogenic-matched NF1-proficient sister clones (Supplementary Fig. S2)." },
    { pmid := 42201959, year := 2026, kind := .inVitro, polarity := .supports, note := "Hence, the loss of neurofibromin results in increased RAS-GTP levels (17–20)." },
    { pmid := 42266657, year := 2026, kind := .observational, polarity := .supports, note := "Loss-of-function mutations in NF1 result in constitutive RAS activation and sustained stimulation of downstream effectors, including the RAF (rapidly accelerated fibrosarcoma)-MEK (mitogen-activated protein kinase kinase)-ERK (extracellular signal-regulated kinase) cascade and the PI3K (phosphatidylinositol 3-kinase)-AKT (protein kinase B)-mTOR (mechanistic target of rapamycin) pathway." }
  ]

def st_nf1TumorSuppressorLoss_pi3kAKTMTORPathwayHyperactivation : Statement where
  id := "st_nf1TumorSuppressorLoss_pi3kAKTMTORPathwayHyperactivation"
  text := "regulation of Ras protein signal transduction lowers pi3k-akt-mtor pathway hyperactivation"
  claim := .effect s_nf1TumorSuppressorLoss .neg (.phenotype s_pi3kAKTMTORPathwayHyperactivation)
  evidence := [
    { pmid := 32102484, year := 2020, kind := .inVitro, polarity := .supports, note := "Neurofibromin is a negative regulator of the rat sarcoma (RAS) proto-oncogenes, and a loss of function in NF1 enhances RAS-dependent and subsequent activation of the mitogen-activated protein kinase (MAPK) pathway and the PI3K/AKT/mTOR pathway, which have been demonstrated to be essential for NF1-associated malignancies [3,4]." },
    { pmid := 41785270, year := 2026, kind := .mechanistic, polarity := .supports, note := "Loss of Nf1 upregulates the activity of multiple downstream pathways, including mitogen-activated protein kinase (MAPK) signaling (Raf/MEK/ERK) and PI3K/Akt/mTOR." },
    { pmid := 42125750, year := 2026, kind := .inVitro, polarity := .supports, note := "Neurofibromin is a RasGAP, so NF1 loss results in constitutive activation of RAS and its downstream signals through Raf/MEK/ERK and PI3K/mTOR." }
  ]

def st_nf1TumorSuppressorLoss_campPKASignalingDysregulation : Statement where
  id := "st_nf1TumorSuppressorLoss_campPKASignalingDysregulation"
  text := "regulation of Ras protein signal transduction lowers camp-pka signaling dysregulation"
  claim := .effect s_nf1TumorSuppressorLoss .neg (.phenotype s_campPKASignalingDysregulation)
  evidence := [
    { pmid := 34362135, year := 2021, kind := .review, polarity := .supports, note := "Loss of NF1 leads to the activation of the cAMP/PKA pathway, which consequently phosphorylates the melanocyte-associated transcription factor MITF [46]." },
    { pmid := 35053664, year := 2022, kind := .review, polarity := .supports, note := "The synthesis of melanin is intensified upon the inactivation of the NF1 gene as a result of increased signaling activity via the PKA and Erk pathways, which are cAMP-mediated." },
    { pmid := 39804140, year := 2025, kind := .mechanistic, polarity := .supports, note := "We investigated the transcriptional changes that accompany Nf1 loss in the context of intradermal and uveal melanomas and found evidence for upregulation of cAMP signaling and downregulation of myogenesis gene expression, respectively." }
  ]

def st_rasMAPKPathwayHyperactivation_schwannCellNeurofibromaInitiation : Statement where
  id := "st_rasMAPKPathwayHyperactivation_schwannCellNeurofibromaInitiation"
  text := "ras-mapk pathway hyperactivation raises schwann cell neurofibroma initiation"
  claim := .effect s_rasMAPKPathwayHyperactivation .pos (.process s_schwannCellNeurofibromaInitiation)
  evidence := [
    { pmid := 41133725, year := 2025, kind := .review, polarity := .supports, note := "The loss or malfunction of neurofibromin results in the constitutive activation of Ras pathway signaling, leading to unregulated cellular proliferation, particularly in neural crest-derived cells like Schwann cells." },
    { pmid := 42764387, year := 2026, kind := .review, polarity := .supports, note := "Biallelic loss of NF1 in Schwann cell lineage constitutively activates the Ras pathway, increasing cell proliferation and dedifferentiation, which underlie the formation of both cutaneous and plexiform neurofibromas [18]." }
  ]

def st_rasMAPKPathwayHyperactivation_melanocytePigmentationProgramActivation : Statement where
  id := "st_rasMAPKPathwayHyperactivation_melanocytePigmentationProgramActivation"
  text := "ras-mapk pathway hyperactivation raises melanocyte pigmentation program activation"
  claim := .effect s_rasMAPKPathwayHyperactivation .pos (.phenotype s_melanocytePigmentationProgramActivation)
  evidence := [
    { pmid := 41417041, year := 2026, kind := .observational, polarity := .supports, note := "Activating mutations in MAP2K1 can lead to constitutive ERK signaling, driving melanocyte proliferation and survival." },
    { pmid := 42882860, year := 2026, kind := .inVitro, polarity := .supports, note := "Sustained MAPK signaling aberrantly promotes melanocyte proliferation, enhances cell survival, and disrupts normal terminal differentiation, thereby driving clonal expansion and accumulation of mutant melanocytes, ultimately contributing to the development and progressive enlargement of GCMN." }
  ]

def st_rasMAPKPathwayHyperactivation_glialProgenitorHyperproliferation : Statement where
  id := "st_rasMAPKPathwayHyperactivation_glialProgenitorHyperproliferation"
  text := "ras-mapk pathway hyperactivation raises glial progenitor hyperproliferation"
  claim := .effect s_rasMAPKPathwayHyperactivation .pos (.phenotype s_glialProgenitorHyperproliferation)
  evidence := [
    { pmid := 38318325, year := 2023, kind := .review, polarity := .supports, note := "Subsequently, the loss of Neurofibromin led to increased ERK, AKT, and in turn, mTOR activation, to drive NF1-deficient astrocyte proliferation in vitro and NF1 optic glioma growth in vivo (97)." },
    { pmid := 41769942, year := 2026, kind := .review, polarity := .supports, note := "Recent studies have demonstrated that MEK inhibitors, which target the hyperactivated RAS/MAPK pathway downstream of NF1 loss, can effectively reduce optic glioma volume and astrocyte proliferation in preclinical models." }
  ]

def st_rasMAPKPathwayHyperactivation_neurodevelopmentalGABAergicPlasticityDefect : Statement where
  id := "st_rasMAPKPathwayHyperactivation_neurodevelopmentalGABAergicPlasticityDefect"
  text := "ras-mapk pathway hyperactivation raises neurodevelopmental gabaergic plasticity defect"
  claim := .effect s_rasMAPKPathwayHyperactivation .pos (.phenotype s_neurodevelopmentalGABAergicPlasticityDefect)
  evidence := [
    { pmid := 34576341, year := 2021, kind := .mechanistic, polarity := .supports, note := "A previous study showed that the specific deletion of neurofibromin in GABAergic neurons, but not pyramidal neurons, results in deficits in spatial learning (Morris water maze) that are caused by enhanced Erk activation in GABAergic neurons, increase in GABA release and subsequent deficits in hippocampal long-term potentiation LTP [56]." },
    { pmid := 35188187, year := 2022, kind := .review, polarity := .supports, note := "Although the exact mechanism underlying neurofibromin control of GABA levels has yet to be elucidated, it is known that decreased neurofibromin expression causes RAS hyperactivation in NF1+/− neurons, which in turn results in increased GABA transmission." }
  ]

def st_rasMAPKPathwayHyperactivation_osteoblastOsteoclastRemodelingDefect : Statement where
  id := "st_rasMAPKPathwayHyperactivation_osteoblastOsteoclastRemodelingDefect"
  text := "ras-mapk pathway hyperactivation raises osteoblast-osteoclast remodeling defect"
  claim := .effect s_rasMAPKPathwayHyperactivation .pos (.phenotype s_osteoblastOsteoclastRemodelingDefect)
  evidence := [
    { pmid := 40098424, year := 2025, kind := .review, polarity := .supports, note := "The loss of neurofibromin leads to enhanced Ras/extracellular signal-regulated protein kinase (ERK) signaling, which has been shown to disrupt osteoblast differentiation and function, contributing to reduced bone formation and mineralization.[13]" },
    { pmid := 40756144, year := 2025, kind := .review, polarity := .supports, note := "In pseudarthrosis, loss of NF1 causes hyperactivation of RAS-regulated pathways, which results in impaired osteogenesis and delayed fracture healing." },
    { pmid := 42376030, year := 2026, kind := .observational, polarity := .supports, note := "At the molecular level, loss-of-function alterations in the NF1 gene lead to sustained hyperactivation of the Ras-MAPK (ERK) signaling pathway, which disrupts the balance between osteoblast and osteoclast activity and contributes to the formation of low-density regions (17, 20)." }
  ]

def st_pi3kAKTMTORPathwayHyperactivation_opticGliomaMTORDependentMaintenance : Statement where
  id := "st_pi3kAKTMTORPathwayHyperactivation_opticGliomaMTORDependentMaintenance"
  text := "pi3k-akt-mtor pathway hyperactivation raises optic glioma mtor-dependent maintenance"
  claim := .effect s_pi3kAKTMTORPathwayHyperactivation .pos (.phenotype s_opticGliomaMTORDependentMaintenance)
  evidence := [
    { pmid := 38318325, year := 2023, kind := .review, polarity := .supports, note := "Subsequently, the loss of Neurofibromin led to increased ERK, AKT, and in turn, mTOR activation, to drive NF1-deficient astrocyte proliferation in vitro and NF1 optic glioma growth in vivo (97)." }
  ]

def st_pi3kAKTMTORPathwayHyperactivation_malignantPeripheralNerveSheathTumorProgression : Statement where
  id := "st_pi3kAKTMTORPathwayHyperactivation_malignantPeripheralNerveSheathTumorProgression"
  text := "pi3k-akt-mtor pathway hyperactivation raises malignant peripheral nerve sheath tumor progression"
  claim := .effect s_pi3kAKTMTORPathwayHyperactivation .pos (.phenotype s_malignantPeripheralNerveSheathTumorProgression)
  evidence := [
    { pmid := 41463204, year := 2025, kind := .review, polarity := .supports, note := "Indeed, PTEN mutations or loss led to hyperactivation of the PI3K/AKT pathway, promoting the survival and proliferation of MPNST cells [34]." },
    { pmid := 42764387, year := 2026, kind := .review, polarity := .supports, note := "Progression to MPNSTs can occur through additional genetic alterations, including CDKN2A loss, RB1 loss, TP53/p53 inactivation, PTEN loss, and epigenetic dysregulation [22–24]. These alterations further promote cell-cycle deregulation, genomic instability, Ras/MAPK and PI3K/AKT/mTOR pathway activation, and malignant transformation [22–24]." },
    { pmid := 42794917, year := 2026, kind := .review, polarity := .supports, note := "Persistent PI3K/AKT/mTOR signaling is recognized as one of the key drivers of malignancy in NF1-associated MPNST, and monotherapy—whether directed against MEK or against the pathway itself—has proved insufficient [47]." }
  ]

def st_campPKASignalingDysregulation_melanocytePigmentationProgramActivation : Statement where
  id := "st_campPKASignalingDysregulation_melanocytePigmentationProgramActivation"
  text := "camp-pka signaling dysregulation raises melanocyte pigmentation program activation"
  claim := .effect s_campPKASignalingDysregulation .pos (.phenotype s_melanocytePigmentationProgramActivation)
  evidence := [
    { pmid := 35053664, year := 2022, kind := .review, polarity := .supports, note := "The synthesis of melanin is intensified upon the inactivation of the NF1 gene as a result of increased signaling activity via the PKA and Erk pathways, which are cAMP-mediated." },
    { pmid := 39804140, year := 2025, kind := .mechanistic, polarity := .supports, note := "In melanocytes, NF1 inactivation was previously linked to increased activity of cAMP-mediated PKA and ERK, which led to the overexpression of Mitf (16)." },
    { pmid := 41189087, year := 2025, kind := .inVitro, polarity := .supports, note := "Cotreatment with pathway-specific inhibitors (SB203580 for p38 and H89 for PKA/CREB) attenuated melanogenesis, whereas forskolin (a PKA/CREB activator) enhanced melanogenesis, confirming the involvement of these signaling pathways." },
    { pmid := 41752190, year := 2026, kind := .inVitro, polarity := .supports, note := "As shown in Figure 7A,B, PKA inhibition with H-89 significantly suppressed histamine-induced melanin synthesis in both B16F10 cells and NHEMs (p < 0.001), reducing melanin content to levels comparable to or below control." },
    { pmid := 42006260, year := 2026, kind := .review, polarity := .supports, note := "In the skin, increased cAMP signaling in melanocytes enhances tyrosinase activity and melanin synthesis, producing the characteristic café-au-lait macules (3)." },
    { pmid := 42074027, year := 2026, kind := .inVitro, polarity := .supports, note := "α-MSH promotes melanogenesis via the cAMP/PKA-CREB-MITF axis, which transcriptionally upregulates tyrosinase and tyrosinase-related proteins such as TRP-1 [42]." }
  ]

def st_melanocytePigmentationProgramActivation_cafeAuLaitMacules : Statement where
  id := "st_melanocytePigmentationProgramActivation_cafeAuLaitMacules"
  text := "melanocyte pigmentation program activation raises multiple cafe-au-lait spots"
  claim := .effect s_melanocytePigmentationProgramActivation .pos (.phenotype p_cafeAuLaitMacules)
  evidence := [
    { pmid := 39217323, year := 2024, kind := .review, polarity := .supports, note := "CALMs, which are observed in 99% of NF1 patients by age 1 [166], consist of melanocytes with biallelic NF1 inactivation [10, 167]." },
    { pmid := 39355740, year := 2024, kind := .inVitro, polarity := .supports, note := "Conclusions Melanocyte proliferation and migration leading to CALMs in NF1 arises from biallelic NF1 loss, resulting in RAS/MAPK pathway activation, and reduced expression of the tumour suppressor PEDF." },
    { pmid := 42088742, year := 2026, kind := .observational, polarity := .supports, note := "Both lentigines and CALMs are caused by increased melanin production and can occur as an isolated condition or as part of rare, multisystem genetic syndromes, including Peutz‐Jeghers syndrome (PJS), Leopard syndrome (LS), Carney complex (CNC), and Neurofibromatosis type 1 (NF1) [7, 8, 9, 10]." }
  ]

-- st_melanocytePigmentationProgramActivation_lischNodules: no sound quote, no statement.

def st_schwannCellNeurofibromaInitiation_mastCellRichNeurofibromaMicroenvironment : Statement where
  id := "st_schwannCellNeurofibromaInitiation_mastCellRichNeurofibromaMicroenvironment"
  text := "schwann cell neurofibroma initiation raises mast cell-rich neurofibroma microenvironment"
  claim := .effect s_schwannCellNeurofibromaInitiation .pos (.phenotype s_mastCellRichNeurofibromaMicroenvironment)
  evidence := [
    { pmid := 34604833, year := 2021, kind := .review, polarity := .supports, note := "It was also demonstrated that NF1–/– Schwann cells secrete five- to six-fold higher levels of SCF than NF1+/– or WT cells, in turn promoting the migration of NF1+/– mast cells to the Schwann cells and surrounding tumor region (Yang et al., 2003)." },
    { pmid := 37817770, year := 2023, kind := .mechanistic, polarity := .supports, note := "NF1-/- Schwann cells have been shown to secrete pathologic concentrations of stem cell factor (SCF) that signal the recruitment of NF1+/- mast cells via a cKIT-dependent pathway (144, 145); NF1+/- mast cells were observed to be hypersensitive to SCF (146)." },
    { pmid := 42764387, year := 2026, kind := .review, polarity := .supports, note := "Loss of neurofibromin in NF1-deficient Schwann cells activates Ras/MAPK signaling and promotes secretion of stem cell factor (SCF), leading to mast cell recruitment and activation." }
  ]

def st_schwannCellNeurofibromaInitiation_cutaneousNeurofibromas : Statement where
  id := "st_schwannCellNeurofibromaInitiation_cutaneousNeurofibromas"
  text := "schwann cell neurofibroma initiation raises neurofibroma"
  claim := .effect s_schwannCellNeurofibromaInitiation .pos (.phenotype p_cutaneousNeurofibromas)
  evidence := [
    { pmid := 40891287, year := 2025, kind := .mechanistic, polarity := .supports, note := "In mice, biallelic loss of NF1 in skin‐derived precursor cells leads to the formation of dermal neurofibromas, but only during pregnancy, which accelerates and enhances their occurrence (Le et al. 2009)." },
    { pmid := 41374990, year := 2025, kind := .review, polarity := .supports, note := "CALMs and Lisch nodules often present in infancy or early childhood and progressively develop in nearly all patients with NF1. cNFs arise predominantly due to loss of heterozygosity (LOH) of the NF1 gene within Schwann cells, affecting superficial nerves and generally remaining benign [51]." },
    { pmid := 42764387, year := 2026, kind := .review, polarity := .supports, note := "However, with biallelic NF1 loss, cutaneous neurofibromas arise from non-myelinating Schwann cells after postnatal biallelic NF1 loss, and these tumors mayproliferate in response to local trauma [3]." }
  ]

def st_schwannCellNeurofibromaInitiation_plexiformNeurofibromas : Statement where
  id := "st_schwannCellNeurofibromaInitiation_plexiformNeurofibromas"
  text := "schwann cell neurofibroma initiation raises plexiform neurofibroma"
  claim := .effect s_schwannCellNeurofibromaInitiation .pos (.phenotype p_plexiformNeurofibromas)
  evidence := [
    { pmid := 41294711, year := 2025, kind := .review, polarity := .supports, note := "While both pNFs and cNFs arise from NF1-deficient Schwann cells, researchers have adopted distinct strategies for identifying novel therapeutic targets for each tumor type, owing to their developmental and biological differences." },
    { pmid := 41341331, year := 2025, kind := .observational, polarity := .supports, note := "Mechanistically, haploinsufficiency of NF1 and subsequent somatic loss of the second NF1 allele in affected cells leads to hyperactive Rat sarcoma - Mitogen activate protein kinase (RAS-MAPK) signaling, promoting abnormal Schwann-cell and glial proliferation that underlies plexiform neurofibroma and OPG formation [7]." },
    { pmid := 42764387, year := 2026, kind := .review, polarity := .supports, note := "Plexiform neurofibromas develop from Schwann cells after biallelic NF1 loss, often during embryonic development when Schwann cell precursors are abundant and more susceptible to transformation [20]." }
  ]

def st_mastCellRichNeurofibromaMicroenvironment_cutaneousNeurofibromas : Statement where
  id := "st_mastCellRichNeurofibromaMicroenvironment_cutaneousNeurofibromas"
  text := "mast cell-rich neurofibroma microenvironment raises neurofibroma"
  claim := .effect s_mastCellRichNeurofibromaMicroenvironment .pos (.phenotype p_cutaneousNeurofibromas)
  evidence := [
    { pmid := 30735009, year := 2019, kind := .observational, polarity := .supports, note := "In NF1, Yang et al33 demonstrated in experimental models that the pathogenesis of cutaneous and plexiform neurofibromas involved not only the loss of heterozygosity of the NF1 gene (Nf1 −/−) in Schwann cells, but was also necessarily associated to a microenvironment composed of haploinsufficient cells (Nf1 +/−), especially mast cells, which could be more sensitive to the mediators secreted by tumor cells." }
  ]

def st_mastCellRichNeurofibromaMicroenvironment_plexiformNeurofibromas : Statement where
  id := "st_mastCellRichNeurofibromaMicroenvironment_plexiformNeurofibromas"
  text := "mast cell-rich neurofibroma microenvironment raises plexiform neurofibroma"
  claim := .effect s_mastCellRichNeurofibromaMicroenvironment .pos (.phenotype p_plexiformNeurofibromas)
  evidence := [
    { pmid := 30735009, year := 2019, kind := .observational, polarity := .supports, note := "In NF1, Yang et al33 demonstrated in experimental models that the pathogenesis of cutaneous and plexiform neurofibromas involved not only the loss of heterozygosity of the NF1 gene (Nf1 −/−) in Schwann cells, but was also necessarily associated to a microenvironment composed of haploinsufficient cells (Nf1 +/−), especially mast cells, which could be more sensitive to the mediators secreted by tumor cells." },
    { pmid := 41987183, year := 2026, kind := .review, polarity := .supports, note := "This drives abnormal cell proliferation and survival, and promotes a pro-tumorigenic microenvironment rich in mast cells and inflammation, all contributing to plexiform neurofibroma (PN) growth." }
  ]

-- st_mastCellRichNeurofibromaMicroenvironment_malignantPeripheralNerveSheathTumorProgression: no sound quote, no statement.

def st_malignantPeripheralNerveSheathTumorProgression_malignantPeripheralNerveSheathTumor : Statement where
  id := "st_malignantPeripheralNerveSheathTumorProgression_malignantPeripheralNerveSheathTumor"
  text := "malignant peripheral nerve sheath tumor progression raises neurofibrosarcoma"
  claim := .effect s_malignantPeripheralNerveSheathTumorProgression .pos (.phenotype p_malignantPeripheralNerveSheathTumor)
  evidence := [
    { pmid := 41827682, year := 2026, kind := .inVitro, polarity := .supports, note := "Additional somatic mutations or copy number changes in PRC2 components SUZ12 and EED [17,18], TP53 [19], PTEN [20], and many other genes [21] promote ANNUBP transformation into MPNSTs." },
    { pmid := 42598732, year := 2026, kind := .inVitro, polarity := .supports, note := "Accumulation of additional mutations in ANNUBP drives the formation of MPNST, including LOF mutations or deletions in SUZ12 or EED, whose protein products form components of the polycomb repressor complex 2 (PRC2)." },
    { pmid := 42794917, year := 2026, kind := .review, polarity := .supports, note := "Transformation to MPNST requires further events superimposed on biallelic NF1 loss and CDKN2A/B inactivation. The most characteristic of these is loss of the polycomb repressive complex 2 (PRC2) through inactivation of SUZ12 or EED, which is confined to the malignant stage and is not found in benign or atypical neurofibromas; attenuation of the p53 network is the other recurrent event at this step." }
  ]

-- st_glialProgenitorHyperproliferation_opticGliomaMTORDependentMaintenance: no sound quote, no statement.

def st_opticGliomaMTORDependentMaintenance_opticPathwayGlioma : Statement where
  id := "st_opticGliomaMTORDependentMaintenance_opticPathwayGlioma"
  text := "optic glioma mtor-dependent maintenance raises optic nerve glioma"
  claim := .effect s_opticGliomaMTORDependentMaintenance .pos (.phenotype p_opticPathwayGlioma)
  evidence := [
    { pmid := 38318325, year := 2023, kind := .review, polarity := .supports, note := "Subsequently, the loss of Neurofibromin led to increased ERK, AKT, and in turn, mTOR activation, to drive NF1-deficient astrocyte proliferation in vitro and NF1 optic glioma growth in vivo (97)." }
  ]

def st_neurodevelopmentalGABAergicPlasticityDefect_learningDifficulties : Statement where
  id := "st_neurodevelopmentalGABAergicPlasticityDefect_learningDifficulties"
  text := "neurodevelopmental gabaergic plasticity defect raises specific learning disability"
  claim := .effect s_neurodevelopmentalGABAergicPlasticityDefect .pos (.phenotype p_learningDifficulties)
  evidence := [
    { pmid := 34576341, year := 2021, kind := .mechanistic, polarity := .supports, note := "A previous study showed that the specific deletion of neurofibromin in GABAergic neurons, but not pyramidal neurons, results in deficits in spatial learning (Morris water maze) that are caused by enhanced Erk activation in GABAergic neurons, increase in GABA release and subsequent deficits in hippocampal long-term potentiation LTP [56]." },
    { pmid := 36351971, year := 2022, kind := .mechanistic, polarity := .supports, note := "Like NF1 patients, they have deficits in synaptic plasticity leading to deficits in learning and memory formation in various neurobehavioral tests, including visual-spational motor learning." },
    { pmid := 41755573, year := 2026, kind := .review, polarity := .supports, note := "Animal model studies suggest that learning alterations in NF1 are related to enhanced Ras activity, leading to increased gamma-aminobutyric acid (GABA)-mediated inhibition and reduced long-term synaptic potentiation, which partially explains the observed deficits in working memory and executive functions [50]." }
  ]

def st_osteoblastOsteoclastRemodelingDefect_scoliosis : Statement where
  id := "st_osteoblastOsteoclastRemodelingDefect_scoliosis"
  text := "osteoblast-osteoclast remodeling defect raises scoliosis"
  claim := .effect s_osteoblastOsteoclastRemodelingDefect .pos (.phenotype p_scoliosis)
  evidence := [
    { pmid := 40098424, year := 2025, kind := .review, polarity := .supports, note := "In NF1, the impaired regulation of these cells disrupts the remodeling process, leading to the accumulation of defective bone tissue and structural abnormalities such as scoliosis and long bone dysplasia.[16]" },
    { pmid := 41397954, year := 2025, kind := .mechanistic, polarity := .supports, note := "Overall, the Prss56-Nf1 KO mouse model unravels the role of osteoblasts from the Prss56 lineage as the cellular origin of NF1 spine deformity and highlights RAS-MAPK pathway inhibition as a promising therapeutic strategy for preventing NF1 spine deformity." },
    { pmid := 42464674, year := 2026, kind := .review, polarity := .supports, note := "This dysregulation leads to NF1‑associated skeletal diseases, such as low bone mineral density, osteoporosis, congenital pseudarthrosis of the tibia and scoliosis through disordered bone remodeling." }
  ]

def st_osteoblastOsteoclastRemodelingDefect_tibialPseudarthrosis : Statement where
  id := "st_osteoblastOsteoclastRemodelingDefect_tibialPseudarthrosis"
  text := "osteoblast-osteoclast remodeling defect raises tibial pseudarthrosis"
  claim := .effect s_osteoblastOsteoclastRemodelingDefect .pos (.phenotype p_tibialPseudarthrosis)
  evidence := [
    { pmid := 21909471, year := 2011, kind := .inVitro, polarity := .supports, note := "Conclusions Congenital pseudarthrosis of the tibia appears to be caused by fibrous hamartoma originating from aberrant growth of Nf1 haploinsufficient periosteal cells, which failed in terminal osteoblastic differentiation and arrested at a certain stage of this process." },
    { pmid := 42464674, year := 2026, kind := .review, polarity := .supports, note := "This dysregulation leads to NF1‑associated skeletal diseases, such as low bone mineral density, osteoporosis, congenital pseudarthrosis of the tibia and scoliosis through disordered bone remodeling." }
  ]

end BioLean.Diseases.NeurofibromatosisType1
