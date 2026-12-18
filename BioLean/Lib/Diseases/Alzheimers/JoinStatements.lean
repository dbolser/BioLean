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
    { pmid := 21223585, year := 2011, kind := .inVitro, polarity := .supports, note := "Additionally, we found that ABI3 expression induces senescence, determined by positive results of SA-β-gal staining, which is a specific cellular senescence marker." },
    { pmid := 38062164, year := 2024, kind := .inVitro, polarity := .supports, note := "ABI3 knockdown abolished macrophage senescence, and the NF-κB signaling pathway contributed to ABI3-mediated macrophage senescence." }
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
    { pmid := 28073925, year := 2017, kind := .inVitro, polarity := .supports, note := "The acidification of lysosomes was facilitated in cells transfected with PGRN." },
    { pmid := 37974165, year := 2023, kind := .inVitro, polarity := .supports, note := "Using fluorescence microscopy, we confirmed that PGRN-deficient lysosomes are less acidic and have decreased cathepsin B enzymatic activity compared to WT lysosomes." },
    { pmid := 42992881, year := 2026, kind := .inVitro, polarity := .supports, note := "We and others have previously demonstrated that progranulin deficiency causes accumulation of lysosomal hydrolases within neuronal lysosomes together with impaired lysosomal degradative capacity and elevated lysosome pH." }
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

def drug_aducanumab_amyloidPlaqueFormation : Statement where
  id := "drug_aducanumab_amyloidPlaqueFormation"
  text := "aducanumab lowers amyloid plaque formation (clears amyloid-beta plaques)"
  claim := .effect aducanumab .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 28703543, year := 2017, kind := .review, polarity := .supports, note := "Aducanumab reduces the burden of amyloid plaques in Alzheimer's disease, with significant improvement of clinical scores." },
    { pmid := 35177833, year := 2022, kind := .review, polarity := .supports, note := "However, four anti-Aβ antibodies have been shown to mediate the removal of amyloid plaque from brains of patients with AD, and the FDA has recently granted accelerated approval to one of these, aducanumab, using reduction of amyloid plaque as a surrogate end point." },
    { pmid := 37215506, year := 2023, kind := .review, polarity := .supports, note := "Consistent pharmacodynamic effect (amyloid beta [Aβ] plaque reduction) in clinical studies and a clear relationship between Aβ plaque reduction and clinical endpoint Clinical Dementia Rating Sum of Boxes (CDR‐SB) for aducanumab." },
    { pmid := 37729908, year := 2023, kind := .review, polarity := .supports, note := "Thus far, the antibodies that yielded the greatest removal of Aβ deposition (>60% after 18 months of treatment) - lecanemab, donanemab and aducanumab - have shown evidence of slowed clinical decline1–3, though it is important to stress that direct comparison of clinical efficacy is hindered by differences in the trials such as dosage, treatment schedule, and the patient populations evaluated." },
    { pmid := 37955845, year := 2024, kind := .review, polarity := .supports, note := "Substudies from both trials demonstrated a dose- and time-dependent decrease in Aβ, as seen on amyloid PET with aducanumab treatment [2]." },
    { pmid := 40650049, year := 2025, kind := .review, polarity := .supports, note := "The FDA provided accelerated approval to aducanumab in June 2021 based on the EMERGE trial (NCT02484547) results, which involved 1638 patients receiving 10 mg/kg of IV treatment every four weeks [24]. The medication resulted in a 60% reduction of amyloid PET plaques, together with a 22% slowdown of the Clinical Dementia Rating—Sum of Boxes (CDR-SB) decline in patients with mild cognitive impairment (MCI) or mild AD who had MMSE scores between 24 and 30 [24]." },
    { pmid := 41363055, year := 2025, kind := .review, polarity := .supports, note := "The first FDA‐approved antibody was Aducanumab, a human IgG1 monoclonal antibody, that targets soluble oligomers and insoluble fibrils to prevent the formation of Aβ plaques." }
  ]

def drug_donanemab_amyloidPlaqueFormation : Statement where
  id := "drug_donanemab_amyloidPlaqueFormation"
  text := "donanemab lowers amyloid plaque formation (clears amyloid-beta plaques)"
  claim := .effect donanemab .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 33614890, year := 2021, kind := .observational, polarity := .supports, note := "DISCUSSION: Intravenous donanemab 10 mg/kg can reduce amyloid deposits in AD despite having a shorter than expected half-life." },
    { pmid := 33720637, year := 2021, kind := .observational, polarity := .supports, note := "At 76 weeks, the reductions in the amyloid plaque level and the global tau load were 85.06 centiloids and 0.01 greater, respectively, with donanemab than with placebo." },
    { pmid := 36094645, year := 2022, kind := .observational, polarity := .supports, note := "Individual amyloid trajectories show that in contrast to placebo, donanemab induced a robust amyloid plaque reduction in essentially all participants at 24 weeks (Figure 2)." },
    { pmid := 36805552, year := 2023, kind := .observational, polarity := .supports, note := "Donanemab is an amyloid-targeting therapy that resulted in robust amyloid plaque reduction and slowed Alzheimer's disease (AD) progression compared with placebo in the phase II TRAILBLAZER-ALZ study (NCT03367403)." },
    { pmid := 37729908, year := 2023, kind := .review, polarity := .supports, note := "Donanemab is directed at AβN3pE, and it has been shown to be highly effective at removing amyloid in symptomatic patients2." },
    { pmid := 39865265, year := 2025, kind := .review, polarity := .supports, note := "The level of amyloid plaques in the brain was reduced by 88.2 CL in the donanemab group compared to that in the placebo group." },
    { pmid := 40155270, year := 2025, kind := .review, polarity := .supports, note := "Treatment with donanemab leads to macrophage-mediated clearance of Aβ plaques in transgenic Alzheimer's disease (AD) mouse models [1] and in human clinical trials [2,3]." },
    { pmid := 41082199, year := 2025, kind := .observational, polarity := .supports, note := "In Assessment of Safety, Tolerability, and Efficacy of Donanemab in Early Symptomatic Alzheimer's Disease, a phase 3 trial in early symptomatic AD (TRAILBLAZER-ALZ 2), donanemab significantly reduced amyloid plaque by 87 Centiloids (CL) over 76 weeks." },
    { pmid := 41330788, year := 2026, kind := .observational, polarity := .supports, note := "In both groups, >75 % of participants assessed by positron emission tomography 76 weeks after starting donanemab achieved amyloid clearance (<24.1 Centiloids)." }
  ]

def drug_lecanemab_amyloidPlaqueFormation : Statement where
  id := "drug_lecanemab_amyloidPlaqueFormation"
  text := "lecanemab lowers amyloid plaque formation (clears amyloid-beta plaques)"
  claim := .effect lecanemab .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 36449413, year := 2023, kind := .observational, polarity := .supports, note := "In a substudy involving 698 participants, there were greater reductions in brain amyloid burden with lecanemab than with placebo (difference, -59.1 centiloids; 95% CI, -62.6 to -55.6)." },
    { pmid := 36749830, year := 2023, kind := .review, polarity := .supports, note := "In addition, this dose of lecanemab significantly reduced brain amyloid burden on PET imaging (by a standardized uptake value ratio of −0.306)." },
    { pmid := 37729908, year := 2023, kind := .review, polarity := .supports, note := "Thus far, the antibodies that yielded the greatest removal of Aβ deposition (>60% after 18 months of treatment) - lecanemab, donanemab and aducanumab - have shown evidence of slowed clinical decline1–3, though it is important to stress that direct comparison of clinical efficacy is hindered by differences in the trials such as dosage, treatment schedule, and the patient populations evaluated." },
    { pmid := 40437535, year := 2025, kind := .observational, polarity := .supports, note := "Lecanemab, a monoclonal antibody targeting amyloid beta, was recently approved for the treatment of early-stage AD based on evidence demonstrating its ability to reduce amyloid plaque accumulation and slow cognitive decline [2]." },
    { pmid := 41355080, year := 2025, kind := .observational, polarity := .supports, note := "Results presented in our paper demonstrate that lecanemab continued suppression of amyloid plaque levels and significantly slowed clinical decline on multiple measures of cognition, function, and quality of life in early AD at 18 months and continued for 36 months to date." },
    { pmid := 41286448, year := 2026, kind := .mechanistic, polarity := .supports, note := "Using a human microglia xenograft mouse model, we show that Lecanemab significantly reduces Aβ pathology and associated neuritic damage, while neither fragment crystallizable (Fc)-silenced Lecanemab nor microglia deficiency elicits this effect despite intact plaque binding." }
  ]

def drug_donepezil_basalForebrainCholinergicNeuronDegeneration : Statement where
  id := "drug_donepezil_basalForebrainCholinergicNeuronDegeneration"
  text := "donepezil raises synaptic transmission, cholinergic (inhibits acetylcholinesterase, so more acetylcholine at the synapse)"
  claim := .effect donepezil .pos (.process s_basalForebrainCholinergicNeuronDegeneration)
  evidence := [
    { pmid := 9108896, year := 1997, kind := .review, polarity := .supports, note := "In vivo, donepezil inhibited acetylcholinesterase activity in human erythrocytes and increased extracellular acetylcholine levels in the cerebral cortex and hippocampus of the rat." },
    { pmid := 15134572, year := 2004, kind := .review, polarity := .supports, note := "Both [(11)C]MP4A- and [(11)C]MP4P-PET have demonstrated not only the reduction of AChE activity in the cerebral cortex of patients with Alzheimer's disease (AD) but also the inhibitory effects of donepezil and rivastigmine on AChE activity in the brain of AD patients." },
    { pmid := 29273047, year := 2017, kind := .inVitro, polarity := .supports, note := "The major mechanism of donepezil’s effects is to inhibit AChE activity thereby increasing the acetylcholine (ACh) levels." },
    { pmid := 29923184, year := 2018, kind := .review, polarity := .supports, note := "One approach to symptomatic treatment of Alzheimer's disease is to enhance cholinergic neurotransmission in the brain by blocking the action of the enzyme responsible for the breakdown of the neurotransmitter acetylcholine. This can be done by a group of drugs known as cholinesterase inhibitors. Donepezil is a cholinesterase inhibitor." },
    { pmid := 33230575, year := 2021, kind := .review, polarity := .supports, note := "Acetylcholinesterase inhibitors such as donepezil delay the progression of Alzheimer's dementia by increasing acetylcholine concentrations in the central nervous system." },
    { pmid := 33704781, year := 2021, kind := .review, polarity := .supports, note := "Three cholinesterase inhibitors (donepezil, galantamine, and rivastigmine) are licenced for the treatment of dementia due to Alzheimer's disease. They are thought to work by compensating for reduced cholinergic neurotransmission, which is also a feature of VCI." }
  ]

def drug_galantamine_basalForebrainCholinergicNeuronDegeneration : Statement where
  id := "drug_galantamine_basalForebrainCholinergicNeuronDegeneration"
  text := "galantamine raises synaptic transmission, cholinergic (inhibits acetylcholinesterase, so more acetylcholine at the synapse)"
  claim := .effect galantamine .pos (.process s_basalForebrainCholinergicNeuronDegeneration)
  evidence := [
    { pmid := 16437532, year := 2006, kind := .review, polarity := .supports, note := "Since the introduction of the first cholinesterase inhibitor (ChEI) in 1997, most clinicians and probably most patients would consider the cholinergic drugs, donepezil, galantamine and rivastigmine, to be the first line pharmacotherapy for mild to moderate Alzheimer's disease.The drugs have slightly different pharmacological properties, but they all work by inhibiting the breakdown of acetylcholine, an important neurotransmitter associated with memory, by blocking the enzyme acetylcholinesterase." },
    { pmid := 16863272, year := 2006, kind := .review, polarity := .supports, note := "Galantamine inhibits acetylcholinesterase (AChE) to slow acetylcholine hydrolysis, and may also modulate presynaptic nicotinic receptor activation, thereby increasing neurotransmitter concentrations in the synaptic cleft." },
    { pmid := 24179466, year := 2013, kind := .review, polarity := .supports, note := "Reversible, competitive or noncompetitive, inhibitors (donepezil, rivastigmine, galantamine) are protagonists in the pharmacotherapy of AD symptoms. Their therapeutic effect is based on maintaining ACh level through slowing down its hydrolysis rate. Hence, these generally well tolerated drugs enhance cholinergic neurotransmission in forebrain regions and compensate for the loss of functioning brain cells." },
    { pmid := 33704781, year := 2021, kind := .review, polarity := .supports, note := "Three cholinesterase inhibitors (donepezil, galantamine, and rivastigmine) are licenced for the treatment of dementia due to Alzheimer's disease. They are thought to work by compensating for reduced cholinergic neurotransmission, which is also a feature of VCI." },
    { pmid := 34471432, year := 2021, kind := .review, polarity := .supports, note := "Galantamine is an acetylcholinesterase inhibitor and nicotinic receptor agonist [7]. It is widely recommended and used as a cognitive enhancer as it inhibits acetylcholinesterase which leads to prolonged exposure of acetylcholine in the brain [7]." },
    { pmid := 38439609, year := 2024, kind := .review, polarity := .supports, note := "The most commonly used drugs are acetylcholinesterase inhibitors, i.e., donepezil, galantamine and rivastigmine, which increase levels of acetylcholine." },
    { pmid := 38566385, year := 2024, kind := .review, polarity := .supports, note := "Donepezil, rivastigmine, galantamine, and other acetylcholinesterase inhibitors are among the medications now used to treat Alzheimer's disease." },
    { pmid := 39766362, year := 2024, kind := .review, polarity := .supports, note := "Galantamine is an AChEI and may have a dual action, as it has been reported to be a positive allosteric modulator (PAM) of α7 nicotinic acetylcholine receptors (α7nAChR) as well as the α4β2 subtype of nicotinic cholinergic receptors, which are the most abundant nicotinic receptor in the brain [126]." }
  ]

def drug_rivastigmine_basalForebrainCholinergicNeuronDegeneration : Statement where
  id := "drug_rivastigmine_basalForebrainCholinergicNeuronDegeneration"
  text := "rivastigmine raises synaptic transmission, cholinergic (inhibits acetylcholinesterase and butyrylcholinesterase, so more acetylcholine at the synapse)"
  claim := .effect rivastigmine .pos (.process s_basalForebrainCholinergicNeuronDegeneration)
  evidence := [
    { pmid := 16437532, year := 2006, kind := .review, polarity := .supports, note := "Since the introduction of the first cholinesterase inhibitor (ChEI) in 1997, most clinicians and probably most patients would consider the cholinergic drugs, donepezil, galantamine and rivastigmine, to be the first line pharmacotherapy for mild to moderate Alzheimer's disease.The drugs have slightly different pharmacological properties, but they all work by inhibiting the breakdown of acetylcholine, an important neurotransmitter associated with memory, by blocking the enzyme acetylcholinesterase." },
    { pmid := 24179466, year := 2013, kind := .review, polarity := .supports, note := "Reversible, competitive or noncompetitive, inhibitors (donepezil, rivastigmine, galantamine) are protagonists in the pharmacotherapy of AD symptoms. Their therapeutic effect is based on maintaining ACh level through slowing down its hydrolysis rate. Hence, these generally well tolerated drugs enhance cholinergic neurotransmission in forebrain regions and compensate for the loss of functioning brain cells." },
    { pmid := 33342413, year := 2021, kind := .review, polarity := .supports, note := "Rivastigmine (the same as tacrine) is a non-competitive, pseudo-irreversible inhibitor of both AChE and BChE [25]." },
    { pmid := 33669097, year := 2021, kind := .review, polarity := .supports, note := "Cholinesterase inhibitors (ChEi) such as galantamine and rivastigmine mainly bind to the peripheral site in a competitive and reversible manner and spare the ACh at the synapse and thus help in the improvement of cholinergic transmission [31,32]." },
    { pmid := 33704781, year := 2021, kind := .review, polarity := .supports, note := "Three cholinesterase inhibitors (donepezil, galantamine, and rivastigmine) are licenced for the treatment of dementia due to Alzheimer's disease. They are thought to work by compensating for reduced cholinergic neurotransmission, which is also a feature of VCI." },
    { pmid := 38202655, year := 2023, kind := .review, polarity := .supports, note := "Rivastigmine, a dual inhibitor of AChE and BChE, has been used in patients affected by AD." },
    { pmid := 39766362, year := 2024, kind := .review, polarity := .supports, note := "Currently, the only US Food and Drug Administration-approved treatment for PDD is rivastigmine, which inhibits acetylcholinesterase and butyrylcholinesterase increasing the level of acetylcholine in the brain." }
  ]

def drug_memantine_synapticDysfunction : Statement where
  id := "drug_memantine_synapticDysfunction"
  text := "memantine lowers synaptic dysfunction (blocks excess NMDA receptor activity)"
  claim := .effect memantine .neg (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 28412305, year := 2018, kind := .mechanistic, polarity := .supports, note := "Compared to vehicle-treated mice, memantine-treated mice had reduced tau phosphorylation at acute time points after injury, and less glial activation and LTP deficit 1 month after injury." },
    { pmid := 34715352, year := 2021, kind := .mechanistic, polarity := .supports, note := "Consistent with the rescued cognitive deficits in OBX mice, long-term potentiation (LTP) in the hippocampal cornu ammonis (CA) 1 region was markedly restored with memantine administration." },
    { pmid := 35587310, year := 2022, kind := .mechanistic, polarity := .supports, note := "Consistent with the rescued cognitive deficits in APP-KI mice, repeated administration of propolis markedly ameliorated memantine-dependent rescue of injured long-term potentiation (LTP) in APP-KI mice, concomitant with increased CaMKII autophosphorylation and calcium/calmodulin-dependent protein kinase IV (CaMKIV) phosphorylation in the hippocampal CA1 region." }
  ]

end BioLean.Diseases.Alzheimers
