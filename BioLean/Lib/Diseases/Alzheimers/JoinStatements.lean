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
    { pmid := 23467355, year := 2013, kind := .mechanistic, polarity := .supports, note := "We show that ABCA7 loss doubled insoluble Aβ levels and thioflavine-S-positive plaques in the brain." },
    { pmid := 26260791, year := 2015, kind := .inVitro, polarity := .supports, note := "Suppression of endogenous ABCA7 in several different cell lines resulted in increased β-secretase cleavage and elevated Aβ." },
    { pmid := 30903345, year := 2019, kind := .review, polarity := .supports, note := "Besides Aβ clearance, ABCA7 was also shown to directly affect Aβ production. Both in vitro and in vivo findings show an increase of Aβ upon suppression of ABCA7, presumably through β-secretase cleavage [32]." }
  ]

def gene_ABI3_senescentCellAccumulation : Statement where
  id := "gene_ABI3_senescentCellAccumulation"
  text := "ABI3 raises cellular senescence"
  claim := .effect g_abi3 .pos (.process s_senescentCellAccumulation)
  evidence := [
    { pmid := 21223585, year := 2011, kind := .inVitro, polarity := .supports, note := "Additionally, we found that ABI3 expression induces senescence, determined by positive results of SA-β-gal staining, which is a specific cellular senescence marker." }
  ]

-- gene_ACE_synapticDysfunction: no sound quote, no statement.

def gene_ADAM10_amyloidPlaqueFormation : Statement where
  id := "gene_ADAM10_amyloidPlaqueFormation"
  text := "ADAM10 lowers amyloid-beta formation"
  claim := .effect g_adam10 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 15146243, year := 2004, kind := .mechanistic, polarity := .supports, note := "In this report we show that a moderate neuronal overexpression of ADAM10 in mice transgenic for human APP([V717I]) increased the secretion of the neurotrophic soluble alpha-secretase-released N-terminal APP domain (APPs alpha), reduced the formation of A beta peptides, and prevented their deposition in plaques." },
    { pmid := 33731436, year := 2021, kind := .mechanistic, polarity := .supports, note := "ADAM10 cleaves APP to generate neuroprotective soluble APPα (sAPPα), which precludes the generation of Aβ, a defining feature of Alzheimer's disease (AD) pathophysiology." },
    { pmid := 42826722, year := 2026, kind := .inVitro, polarity := .supports, note := "In conclusion, the R. aculeatus extract suppresses Aβ production by modulating multiple APP processing pathways, primarily through enhancing non-amyloidogenic pathway via ADAM10 activation." }
  ]

def gene_APH1B_amyloidPlaqueFormation : Statement where
  id := "gene_APH1B_amyloidPlaqueFormation"
  text := "APH1B raises amyloid-beta formation"
  claim := .effect g_aph1b .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 34732252, year := 2021, kind := .observational, polarity := .supports, note := "Compared to Aph-1a γ-secretase complexes, Aph-1b γ-secretase complexes produced more Aβ peptides with higher Aβ1–42/1–40 ratio in a mouse AD model [44]." }
  ]

-- gene_APOE_basalForebrainCholinergicNeuronDegeneration: no sound quote, no statement.

-- gene_APP_basalForebrainCholinergicNeuronDegeneration: no sound quote, no statement.

def gene_BIN1_amyloidPlaqueFormation : Statement where
  id := "gene_BIN1_amyloidPlaqueFormation"
  text := "BIN1 lowers amyloid-beta formation"
  claim := .effect g_bin1 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 27179792, year := 2016, kind := .inVitro, polarity := .supports, note := "Here we report that the depletion of BIN1 increases cellular BACE1 levels through impaired endosomal trafficking and reduces BACE1 lysosomal degradation, resulting in increased Aβ production." },
    { pmid := 30692199, year := 2019, kind := .mechanistic, polarity := .refutes, note := "These results indicate that BIN1 function does not regulate Aβ generation in vivo ." },
    { pmid := 35241726, year := 2022, kind := .inVitro, polarity := .supports, note := "Overexpression of BIN1V1 also attenuated Aβ generation in a RIN3-dependent manner." },
    { pmid := 37298634, year := 2023, kind := .mechanistic, polarity := .supports, note := "A knock-down of BIN1 prevents in neurons the transport of BACE1 out of the early endosomes toward the recycling endosomes leading to excessive accumulation/encounter between BACE1 and APP, which eventually gives rise to accelerated Aβ production and accumulation [67,68,69]." }
  ]

-- gene_CASS4_neurofibrillaryTangleFormation: no sound quote, no statement.

-- gene_CD2AP_intercellularTauTransmissionViaExtracellularVesicles: no sound quote, no statement.

def gene_CD33_neuroinflammation : Statement where
  id := "gene_CD33_neuroinflammation"
  text := "CD33 lowers neuroinflammatory cytokine production"
  claim := .effect g_cd33 .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 43088355, year := 2026, kind := .review, polarity := .refutes, note := "Zou et al. showed that surgery increased hippocampal CD33 expression and CD33 knockdown restored TREM2 levels and attenuated neuroinflammation after surgery [62]." }
  ]

-- gene_CLU_neurofibrillaryTangleFormation: no sound quote, no statement.

-- gene_CR1_adaptiveImmuneTCellResponseToTauPathology: no sound quote, no statement.

-- gene_CTSH_adaptiveImmuneTCellResponseToTauPathology: no sound quote, no statement.

def gene_GRN_neuronalEndosomalLysosomalAcidificationFailure : Statement where
  id := "gene_GRN_neuronalEndosomalLysosomalAcidificationFailure"
  text := "GRN lowers neuronal endosomal-lysosomal acidification failure"
  claim := .effect g_grn .neg (.phenotype s_neuronalEndosomalLysosomalAcidificationFailure)
  evidence := [
    { pmid := 37974165, year := 2023, kind := .inVitro, polarity := .supports, note := "Using fluorescence microscopy, we confirmed that PGRN-deficient lysosomes are less acidic and have decreased cathepsin B enzymatic activity compared to WT lysosomes." }
  ]

-- gene_HFE_neuroinflammation: no sound quote, no statement.

-- gene_IL34_neurofibrillaryTangleFormation: no sound quote, no statement.

-- gene_MME_vascularDysfunction: no sound quote, no statement.

-- gene_NECTIN2_adaptiveImmuneTCellResponseToTauPathology: no sound quote, no statement.

def gene_PICALM_amyloidPlaqueFormation : Statement where
  id := "gene_PICALM_amyloidPlaqueFormation"
  text := "PICALM raises amyloid-beta formation"
  claim := .effect g_picalm .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 22539346, year := 2012, kind := .inVitro, polarity := .supports, note := "PICALM knockdown resulted in reduced APP internalization and Aβ generation. Conversely, PICALM overexpression increased APP internalization and Aβ production." },
    { pmid := 27430330, year := 2016, kind := .inVitro, polarity := .refutes, note := "Following depletion of all the isoforms of PICALM by siRNA in H4 cells, levels of intracellular APP, intracellular β-C-terminal fragment (β-CTF) and secreted sAPPβ (APP fragments produced by β-secretase cleavage) were significantly reduced but Aβ40 was not affected." },
    { pmid := 36552756, year := 2022, kind := .review, polarity := .supports, note := "While PICALM overexpression increases APP internalization and Aβ production, PICALM knockdown decreases amyloid load [35]." }
  ]

-- gene_PLCG2_neuroinflammation: no sound quote, no statement.

def gene_PSEN1_amyloidPlaqueFormation : Statement where
  id := "gene_PSEN1_amyloidPlaqueFormation"
  text := "PSEN1 raises amyloid-beta formation"
  claim := .effect g_psen1 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 9450754, year := 1998, kind := .inVitro, polarity := .supports, note := "Cleavage by alpha- and beta-secretase of the extracellular domain of APP was not affected by the absence of PS1, whereas cleavage by gamma-secretase of the transmembrane domain of APP was prevented, causing carboxyl-terminal fragments of APP to accumulate and a fivefold drop in the production of amyloid peptide." },
    { pmid := 10206644, year := 1999, kind := .inVitro, polarity := .supports, note := "Here we report that mutation of either of two conserved transmembrane (TM) aspartate residues in presenilin-1, Asp 257 (in TM6) and Asp 385 (in TM7), substantially reduces Abeta production and increases the amounts of the carboxy-terminal fragments of beta-amyloid precursor protein that are the substrates of gamma-secretase." },
    { pmid := 11102478, year := 2000, kind := .mechanistic, polarity := .supports, note := "Moreover, the PS-1 knock-in mutation selectively increases Abeta42 levels in the mouse brain and accelerates the onset of amyloid deposition and its attendant reactive gliosis, even as a single mutant allele." },
    { pmid := 41615513, year := 2026, kind := .review, polarity := .supports, note := "Two further genes linked to familial forms of AD, PSEN1 on chromosome 14 and PSEN2 on chromosome 1, contribute to the generation of amyloid beta." }
  ]

def gene_PSEN2_amyloidPlaqueFormation : Statement where
  id := "gene_PSEN2_amyloidPlaqueFormation"
  text := "PSEN2 raises amyloid-beta formation"
  claim := .effect g_psen2 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 10497236, year := 1999, kind := .inVitro, polarity := .supports, note := "The reduced gamma-secretase activity results in the almost complete inhibition of Abeta and p3 production in cells stably expressing PS2 D366A, whereas cells overexpressing the wild-type PS2 cDNA produce robust levels of Abeta and p3." },
    { pmid := 20974250, year := 2011, kind := .mechanistic, polarity := .supports, note := "Presenilin 2 (PS2) mutation increases Aβ generation and neuronal cell death in the brains of Alzheimer disease (AD) patients." }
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

def gene_TREM2_vascularDysfunction : Statement where
  id := "gene_TREM2_vascularDysfunction"
  text := "TREM2 lowers vascular amyloid-beta accumulation"
  claim := .effect g_trem2 .neg (.phenotype s_vascularDysfunction)
  evidence := [
    { pmid := 39308178, year := 2024, kind := .mechanistic, polarity := .refutes, note := "Loss of Trem2 led to a dramatic decrease in CAA and microglial association, despite a marked increase in overall brain Aβ load." }
  ]

-- gene_TSPOAP1_synapticDysfunction: no sound quote, no statement.

end BioLean.Diseases.Alzheimers
