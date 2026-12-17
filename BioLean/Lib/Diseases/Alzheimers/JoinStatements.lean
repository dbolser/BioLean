import BioLean
import BioLean.Lib.Diseases.Alzheimers.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alzheimers/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Alzheimers

-- gene_ABCA1_oligodendrocyteAndMyelinDysfunction: no sound quote, no statement.

def gene_ABCA7_amyloidPlaqueFormation : Statement where
  id := "gene_ABCA7_amyloidPlaqueFormation"
  text := "ABCA7 lowers amyloid-beta formation"
  claim := .effect g_abca7 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 26260791, year := 2015, kind := .inVitro, polarity := .supports, note := "Suppression of endogenous ABCA7 in several different cell lines resulted in increased β-secretase cleavage and elevated Aβ." },
    { pmid := 26517904, year := 2015, kind := .inVitro, polarity := .supports, note := "Our initial studies showed that transient overexpression of ABCA7 in Chinese hamster ovary cells stably expressing human amyloid precursor protein (APP) resulted in an approximate 50% inhibition in the production of the AD-related amyloid-β (Aβ) peptide as compared with mock-transfected cells." },
    { pmid := 27030769, year := 2016, kind := .mechanistic, polarity := .supports, note := "Interestingly, ABCA7 deletion facilitated the processing of APP to Aβ by increasing the levels of β-site APP cleaving enzyme 1 (BACE1) and sterol regulatory element-binding protein 2 (SREBP2) in primary neurons and mouse brains." }
  ]

def gene_ABI3_senescentCellAccumulation : Statement where
  id := "gene_ABI3_senescentCellAccumulation"
  text := "ABI3 raises cellular senescence"
  claim := .effect g_abi3 .pos (.process s_senescentCellAccumulation)
  evidence := [
    { pmid := 21223585, year := 2011, kind := .inVitro, polarity := .supports, note := "Additionally, we found that ABI3 expression induces senescence, determined by positive results of SA-β-gal staining, which is a specific cellular senescence marker." },
    { pmid := 38062164, year := 2024, kind := .inVitro, polarity := .supports, note := "ABI3 knockdown abolished macrophage senescence, and the NF-κB signaling pathway contributed to ABI3-mediated macrophage senescence." }
  ]

-- gene_ACE_synapticDysfunction: no sound quote, no statement.

def gene_ADAM10_amyloidPlaqueFormation : Statement where
  id := "gene_ADAM10_amyloidPlaqueFormation"
  text := "ADAM10 lowers amyloid-beta formation"
  claim := .effect g_adam10 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 24139026, year := 2013, kind := .review, polarity := .supports, note := "Importantly, the same principle applies for ADAM10, namely that increased ADAM10 activity leads to a reduction of β-secretase cleavage of APP and Aβ generation (Postina et al., 2004)." },
    { pmid := 28409746, year := 2017, kind := .review, polarity := .supports, note := "As a member of the A Disintegrin And Metalloproteinase (ADAM) family, ADAM10 has been identified as the constitutive α-secretase in the process of amyloid-β protein precursor (AβPP) cleavage and plays a critical role in reducing the generation of the amyloid-β (Aβ) peptides." },
    { pmid := 30820047, year := 2019, kind := .mechanistic, polarity := .supports, note := "Overexpression of ADAM10 in mouse models can halt Aβ production and subsequent aggregation69." },
    { pmid := 33129344, year := 2020, kind := .mechanistic, polarity := .supports, note := "Indeed, over-expression of ADAM10 in mouse models has been shown to halt Aβ production and subsequent aggregation [10], while downregulation of ADAM10—through increased levels of its inhibitor SFRP1 protein—anticipates the appearance of Alzheimer changes in an AD-like mouse model [20]." },
    { pmid := 33731436, year := 2021, kind := .mechanistic, polarity := .supports, note := "ADAM10 cleaves APP to generate neuroprotective soluble APPα (sAPPα), which precludes the generation of Aβ, a defining feature of Alzheimer's disease (AD) pathophysiology." }
  ]

def gene_APH1B_amyloidPlaqueFormation : Statement where
  id := "gene_APH1B_amyloidPlaqueFormation"
  text := "APH1B raises amyloid-beta formation"
  claim := .effect g_aph1b .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 26942869, year := 2016, kind := .mechanistic, polarity := .supports, note := "This strategy is based on the evidence that deletion of Aph1B/C proteins, which are components of the γ-secretase that cleaves ß-CTF, results in stabilization of ß-CTF and a reduction of Aβ." },
    { pmid := 37164155, year := 2023, kind := .mechanistic, polarity := .supports, note := "Additional evidence that the heterogeneity of γ-secretase is worthwhile to explore comes from genetic experiments in which the APH1B subunit was selectively deleted. In this model, Aβ plaque formation and memory problems in an AD mouse model were rescued, while Notch signaling overall seemed unaltered (21)." }
  ]

-- gene_APOE_basalForebrainCholinergicNeuronDegeneration: no sound quote, no statement.

-- gene_APP_basalForebrainCholinergicNeuronDegeneration: no sound quote, no statement.

def gene_BIN1_amyloidPlaqueFormation : Statement where
  id := "gene_BIN1_amyloidPlaqueFormation"
  text := "BIN1 lowers amyloid-beta formation"
  claim := .effect g_bin1 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 27179792, year := 2016, kind := .inVitro, polarity := .supports, note := "Here we report that the depletion of BIN1 increases cellular BACE1 levels through impaired endosomal trafficking and reduces BACE1 lysosomal degradation, resulting in increased Aβ production." },
    { pmid := 27895104, year := 2017, kind := .inVitro, polarity := .supports, note := "Both Bin1 loss of function and CD2AP loss of function raise Aβ generation by increasing APP and BACE1 convergence in early endosomes, however via distinct sorting events." },
    { pmid := 30497524, year := 2018, kind := .mechanistic, polarity := .supports, note := "Indeed, loss of BIN1 has been reported to increase the production of Aβ [3, 60], whereas knockdown of PICALM is reported to reduce Aβ production [37, 80]." },
    { pmid := 30506549, year := 2019, kind := .inVitro, polarity := .supports, note := "In contrast, the loss of BIN1 expression in cultured cells elevates Aβ production and Tau propagation by insfluencing endocytosis and recycling." },
    { pmid := 34375641, year := 2021, kind := .inVitro, polarity := .supports, note := "We previously found that Bin1 deficiency potentiates iAbeta production by enabling BACE1 cleavage of the amyloid precursor protein in enlarged early endosomes due to decreased BACE1 recycling." }
  ]

-- gene_CASS4_neurofibrillaryTangleFormation: no sound quote, no statement.

-- gene_CD2AP_intercellularTauTransmissionViaExtracellularVesicles: no sound quote, no statement.

def gene_CD33_neuroinflammation : Statement where
  id := "gene_CD33_neuroinflammation"
  text := "CD33 lowers neuroinflammatory cytokine production"
  claim := .effect g_cd33 .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 33539598, year := 2021, kind := .inVitro, polarity := .supports, note := "Transcript analysis by quantitative real-time polymerase chain reaction confirmed increased levels of interleukin (IL) 1B, IL8, and IL10 after knockout of CD33 in macrophages and microglia." },
    { pmid := 39088031, year := 2025, kind := .inVitro, polarity := .refutes, note := "This is evidenced by the suppression of pro-inflammatory cytokines following CD33 knockdown in microglia and the reversal of these effects when both CD33 and TREM2 are concurrently knocked down." }
  ]

-- gene_CLU_neurofibrillaryTangleFormation: no sound quote, no statement.

-- gene_CR1_adaptiveImmuneTCellResponseToTauPathology: no sound quote, no statement.

-- gene_CTSH_adaptiveImmuneTCellResponseToTauPathology: no sound quote, no statement.

def gene_GRN_neuronalEndosomalLysosomalAcidificationFailure : Statement where
  id := "gene_GRN_neuronalEndosomalLysosomalAcidificationFailure"
  text := "GRN lowers neuronal endosomal-lysosomal acidification failure"
  claim := .effect g_grn .neg (.phenotype s_neuronalEndosomalLysosomalAcidificationFailure)
  evidence := [
    { pmid := 36865171, year := 2023, kind := .inVitro, polarity := .supports, note := "Using fluorescence microscopy, we confirmed that PGRN-deficient lysosomes are less acidic and have decreased cathepsin B activity compared to WT lysosomes." },
    { pmid := 37974165, year := 2023, kind := .inVitro, polarity := .supports, note := "Using fluorescence microscopy, we confirmed that PGRN-deficient lysosomes are less acidic and have decreased cathepsin B enzymatic activity compared to WT lysosomes." }
  ]

-- gene_HFE_neuroinflammation: no sound quote, no statement.

-- gene_IL34_neurofibrillaryTangleFormation: no sound quote, no statement.

def gene_MME_vascularDysfunction : Statement where
  id := "gene_MME_vascularDysfunction"
  text := "MME lowers vascular amyloid-beta accumulation"
  claim := .effect g_mme .neg (.phenotype s_vascularDysfunction)
  evidence := [
    { pmid := 22002425, year := 2011, kind := .review, polarity := .supports, note := "The age- and disease-related changes in expression of more recently recognized Aβ-degrading enzymes (e.g. NEP-2 and cathepsin B) remain to be investigated, and there is strong evidence that reduced NEP activity contributes to the development of cerebral amyloid angiopathy." },
    { pmid := 25309424, year := 2014, kind := .review, polarity := .supports, note := "In contrast, NEP activity may help to maintain cerebral perfusion, by reducing the accumulation of Aβ in cerebral blood vessels and lessening its toxicity to vascular smooth muscle cells." }
  ]

-- gene_NECTIN2_adaptiveImmuneTCellResponseToTauPathology: no sound quote, no statement.

def gene_PICALM_amyloidPlaqueFormation : Statement where
  id := "gene_PICALM_amyloidPlaqueFormation"
  text := "PICALM raises amyloid-beta formation"
  claim := .effect g_picalm .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 36552756, year := 2022, kind := .review, polarity := .supports, note := "While PICALM overexpression increases APP internalization and Aβ production, PICALM knockdown decreases amyloid load [35]." },
    { pmid := 36552756, year := 2022, kind := .review, polarity := .refutes, note := "One study has shown a significant increase in amyloid load in PICALM+/− crossed with APPsw/0 and observed a 3.5-4-fold increase in Aβ load in the 9-month-old APPsw/0PICALM+/− mouse brain [34]." },
    { pmid := 38935046, year := 2024, kind := .mechanistic, polarity := .supports, note := "Genetic depletion and pharmacological blocking peptides on Picalm reduce the generation of amyloid β-peptide." },
    { pmid := 39596030, year := 2024, kind := .review, polarity := .refutes, note := "Animal studies examining haploinsufficient AD risk genes, such as vacuolar protein sorting-associated protein 35 (VPS35), sirtuin-3 (SIRT3), and PICALM, have shown that their knockout can exacerbate neurodegenerative processes by promoting amyloid production, accumulation, and inflammation." }
  ]

def gene_PLCG2_neuroinflammation : Statement where
  id := "gene_PLCG2_neuroinflammation"
  text := "PLCG2 raises neuroinflammatory cytokine production"
  claim := .effect g_plcg2 .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 32917267, year := 2020, kind := .mechanistic, polarity := .supports, note := "Apart from Trem2-dependent signaling, Plcγ2 mediates inflammatory responses and cytokine production through Toll-like receptors [6, 18]." },
    { pmid := 34607960, year := 2021, kind := .mechanistic, polarity := .refutes, note := "Despite these changes, Plcg2-/- mice showed generally normal proinflammatory cytokine and chemokine responses to lipopolysaccharide treatment, instead displaying a more restricted deficit in microglial activation that included impairments in prostaglandin production and CD68 expression." },
    { pmid := 37659412, year := 2023, kind := .mechanistic, polarity := .supports, note := "The data are consistent with the conclusion that PLCG2M28L is a loss-of-function variant due to reduced expression, impairing the microglial response to plaques, suppressing cytokine release, downregulating plaque-associated and disease-associated microglial genes, and increasing plaque deposition." }
  ]

def gene_PSEN1_amyloidPlaqueFormation : Statement where
  id := "gene_PSEN1_amyloidPlaqueFormation"
  text := "PSEN1 raises amyloid-beta formation"
  claim := .effect g_psen1 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 26280335, year := 2015, kind := .review, polarity := .supports, note := "Among these components, presenilin is responsible for the Aβ-producing proteolytic activity7,8." },
    { pmid := 33969176, year := 2021, kind := .inVitro, polarity := .supports, note := "Biochemical analysis of p.Thr291Pro PSEN1 revealed that although the mutation does not alter active γ-secretase reconstitution, it destabilizes γ-secretase-amyloid precursor protein (APP)/amyloid beta (Aβn) interactions during proteolysis, enhancing the production of longer Aβ peptides." }
  ]

def gene_PSEN2_amyloidPlaqueFormation : Statement where
  id := "gene_PSEN2_amyloidPlaqueFormation"
  text := "PSEN2 raises amyloid-beta formation"
  claim := .effect g_psen2 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 10497236, year := 1999, kind := .inVitro, polarity := .supports, note := "The reduced gamma-secretase activity results in the almost complete inhibition of Abeta and p3 production in cells stably expressing PS2 D366A, whereas cells overexpressing the wild-type PS2 cDNA produce robust levels of Abeta and p3." }
  ]

-- gene_PTK2B_neurofibrillaryTangleFormation: no sound quote, no statement.

def gene_SORL1_amyloidPlaqueFormation : Statement where
  id := "gene_SORL1_amyloidPlaqueFormation"
  text := "SORL1 lowers amyloid-beta formation"
  claim := .effect g_sorl1 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 16174740, year := 2005, kind := .mechanistic, polarity := .supports, note := "Overexpression of sorLA in neurons causes redistribution of APP to the Golgi and decreased processing to Abeta, whereas ablation of sorLA expression in knockout mice results in increased levels of Abeta in the brain similar to the situation in AD patients." },
    { pmid := 16407538, year := 2006, kind := .inVitro, polarity := .supports, note := "In line with this finding, sorLA and the sorLA tail significantly reduced secreted Abeta levels when BACE was overexpressed, suggesting that sorLA influences beta-cleavage." },
    { pmid := 22621900, year := 2012, kind := .inVitro, polarity := .supports, note := "We report that the LR11 ectodomain is required for LR11-mediated reduction of Aβ and that mutagenesis of the LR11 Golgi-localizing, γ-adaptin ear homology domain, ADP-ribosylation factor (GGA)-binding motif affects the endosomal distribution of LR11, as well as LR11's effects on APP traffic and Aβ production." },
    { pmid := 24001769, year := 2013, kind := .mechanistic, polarity := .supports, note := "Sorting-related receptor with A-type repeats (SORLA) is a sorting receptor for the amyloid precursor protein (APP) that prevents breakdown of APP into Aβ peptides, a hallmark of Alzheimer's disease (AD)." }
  ]

-- gene_TREM2_vascularDysfunction: no sound quote, no statement.

-- gene_TSPOAP1_synapticDysfunction: no sound quote, no statement.

end BioLean.Diseases.Alzheimers
