import BioLean
import BioLean.Lib.Diseases.Alzheimers.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alzheimers/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Alzheimers

def gene_ABCA1_amyloidPlaqueFormation : Statement where
  id := "gene_ABCA1_amyloidPlaqueFormation"
  text := "ABCA1 lowers amyloid-beta formation"
  claim := .effect g_abca1 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 16207707, year := 2005, kind := .mechanistic, polarity := .refutes, note := "Here we report that the deficiency of ABCA1 does not affect soluble or guanidine-extractable Abeta levels in Tg-SwDI/B or amyloid precursor protein/presenilin 1 (APP/PS1) mice, but rather is associated with a dramatic reduction in soluble apoE levels in brain." },
    { pmid := 16207708, year := 2005, kind := .mechanistic, polarity := .supports, note := "In contrast to this prediction, 12-month-old PDAPP Abca -/- mice had significantly higher levels of hippocampal Abeta, and cerebral amyloid angiopathy was significantly more common compared with PDAPP Abca1+/+ mice." },
    { pmid := 16207713, year := 2005, kind := .mechanistic, polarity := .supports, note := "We demonstrated that the targeted disruption of ABCA1 increases amyloid deposition in APP23 mice, and the effect is manifested by an increased level of Abeta immunoreactivity, as well as thioflavine S-positive plaques in brain parenchyma." },
    { pmid := 18202749, year := 2008, kind := .mechanistic, polarity := .supports, note := "PDAPP/Abca1 Tg mice developed a phenotype remarkably similar to that seen in PDAPP/Apoe(-/-) mice: there was significantly less amyloid beta-peptide (Abeta) deposition, a redistribution of Abeta to the hilus of the dentate gyrus in the hippocampus, and an almost complete absence of thioflavine S-positive amyloid plaques." },
    { pmid := 39345217, year := 2024, kind := .mechanistic, polarity := .supports, note := "Interestingly, several studies have shown that knocking out Abca1 in amyloidosis mouse models increases the formation of Aβ peptides and amyloid plaque deposition." }
  ]

def gene_ABCA7_amyloidPlaqueFormation : Statement where
  id := "gene_ABCA7_amyloidPlaqueFormation"
  text := "ABCA7 lowers amyloid-beta formation"
  claim := .effect g_abca7 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 23467355, year := 2013, kind := .mechanistic, polarity := .supports, note := "We show that ABCA7 loss doubled insoluble Aβ levels and thioflavine-S-positive plaques in the brain." },
    { pmid := 26260791, year := 2015, kind := .inVitro, polarity := .supports, note := "Suppression of endogenous ABCA7 in several different cell lines resulted in increased β-secretase cleavage and elevated Aβ." },
    { pmid := 30903345, year := 2019, kind := .review, polarity := .supports, note := "Besides Aβ clearance, ABCA7 was also shown to directly affect Aβ production. Both in vitro and in vivo findings show an increase of Aβ upon suppression of ABCA7, presumably through β-secretase cleavage [32]." }
  ]

def gene_ABI3_amyloidPlaqueFormation : Statement where
  id := "gene_ABI3_amyloidPlaqueFormation"
  text := "ABI3 lowers amyloid-beta formation"
  claim := .effect g_abi3 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 34731000, year := 2021, kind := .mechanistic, polarity := .supports, note := "We found that deletion of Abi3 locus significantly increased Aβ levels and amyloid plaques and decreased microglia clustering around the plaques." },
    { pmid := 35897046, year := 2022, kind := .mechanistic, polarity := .refutes, note := "In APP mice, loss of Abi3-Gngt2 resulted in a gene dose- and age-dependent reduction in Aβ deposition." },
    { pmid := 36895556, year := 2023, kind := .mechanistic, polarity := .supports, note := "Here, we demonstrate that deletion of the Abi3 locus increased Aβ plaque deposition, while there was no significant change in microgliosis and astrogliosis." },
    { pmid := 42781759, year := 2026, kind := .mechanistic, polarity := .supports, note := "At 12 months of age, ABI3 depletion markedly aggravated amyloid pathology in APP/PS1 mice." }
  ]

def gene_ACE_amyloidPlaqueFormation : Statement where
  id := "gene_ACE_amyloidPlaqueFormation"
  text := "ACE lowers amyloid-beta formation"
  claim := .effect g_ace .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 16912050, year := 2006, kind := .mechanistic, polarity := .refutes, note := "We analyzed beta-amyloid accumulation in brains from ACE-deficient mice and in mice treated with ACE inhibitors and found that ACE deficiency did not alter steady-state beta-amyloid concentration." },
    { pmid := 17321748, year := 2007, kind := .mechanistic, polarity := .refutes, note := "In both models, we show that captopril does not affect cerebral Abeta levels in either soluble or insoluble pools. Furthermore, we find no change in plaque deposition or in peripheral Abeta levels. Data from these Alzheimer models suggest that captopril and similar ACE inhibitors do not cause Abeta accumulation in vivo." },
    { pmid := 17687040, year := 2007, kind := .mechanistic, polarity := .supports, note := "Importantly, the treatment of Tg2576 mice with an ACE inhibitor, captopril, promotes predominant Abeta(1-42) deposition in the brain, suggesting that ACE regulates Abeta(1-42)/Abeta(1-40) ratio in vivo by converting secreted Abeta(1-42) to Abeta(1-40) and degrading Abetas." },
    { pmid := 24487585, year := 2014, kind := .mechanistic, polarity := .supports, note := "Administration of the ACE inhibitor ramipril increased Aβ levels in AD⁺ACE(10/10) mice compared with the levels induced by the ACE-independent vasodilator hydralazine." },
    { pmid := 40490625, year := 2025, kind := .mechanistic, polarity := .supports, note := "Here we show that boosting the expression of angiotensin-converting enzyme (ACE), a genome-wide association study LOAD risk-associated gene product, specifically in MG, reduces amyloid-β (Aβ) plaque load, preserves vulnerable neurons and excitatory synapses, and significantly reduces learning and memory abnormalities in the 5xFAD amyloid mouse model of AD." },
    { pmid := 40952998, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Our analyses revealed that neuronal ACE1 knockdown does not significantly affect amyloid plaque load and neuroinflammation in the hippocampus and cortex of 5XFAD mice at 6-months of age." }
  ]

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
    { pmid := 19299585, year := 2009, kind := .mechanistic, polarity := .supports, note := "However, we observed a significant reduction in total Aβ peptide production in brain extracts from Aph1BC−/− mice, demonstrating the important contribution of the Aph1B complex to total γ-secretase activity in the mouse brain." },
    { pmid := 34732252, year := 2021, kind := .observational, polarity := .supports, note := "Compared to Aph-1a γ-secretase complexes, Aph-1b γ-secretase complexes produced more Aβ peptides with higher Aβ1–42/1–40 ratio in a mouse AD model [44]." }
  ]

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

def gene_CASS4_amyloidPlaqueFormation : Statement where
  id := "gene_CASS4_amyloidPlaqueFormation"
  text := "CASS4 lowers amyloid-beta formation"
  claim := .effect g_cass4 .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 42944718, year := 2026, kind := .mechanistic, polarity := .supports, note := "Here, we show that full-body Cass4 deletion in 5xFAD mice increases amyloid-β (Aβ) deposition, neuronal dystrophy, and cognitive deficits." }
  ]

def gene_CD2AP_neurofibrillaryTangleFormation : Statement where
  id := "gene_CD2AP_neurofibrillaryTangleFormation"
  text := "CD2AP lowers tau phosphorylation and neurofibrillary tangle assembly"
  claim := .effect g_cd2ap .neg (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 39696695, year := 2024, kind := .mechanistic, polarity := .supports, note := "In APP/PS1 mice, neuronal knockout of Cd2ap significantly aggravated tau pathology, synaptic impairments and cognitive deficits." },
    { pmid := 40050982, year := 2025, kind := .review, polarity := .supports, note := "Xue et al. found that neuronal CD2AP deficiency exacerbated tau phosphorylation, synaptic injury, and cognitive impairment in an AD mouse model [79]." },
    { pmid := 40462155, year := 2025, kind := .review, polarity := .supports, note := "In the APP/PS1 mouse model of amyloidosis, Xue and colleagues reported that neuronal knockout of CD2AP exacerbates tau hyperphosphorylation, synaptic impairments and cognitive deficits [82]." }
  ]

def gene_CD33_amyloidPlaqueFormation : Statement where
  id := "gene_CD33_amyloidPlaqueFormation"
  text := "CD33 raises amyloid-beta formation"
  claim := .effect g_cd33 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 23623698, year := 2013, kind := .mechanistic, polarity := .supports, note := "Finally, brain levels of insoluble Aβ42 as well as amyloid plaque burden were markedly reduced in APP(Swe)/PS1(ΔE9)/CD33(-/-) mice." },
    { pmid := 23708142, year := 2013, kind := .mechanistic, polarity := .supports, note := "These results are consistent with a recent report that decreasing CD33 expression in mice leads to enhanced Aβ(42) uptake by macrophage/microglia and decreased accumulation of brain amyloid in a mouse model." },
    { pmid := 31301936, year := 2019, kind := .mechanistic, polarity := .supports, note := "We showed that knockout of CD33 attenuated amyloid beta (Aβ) pathology and improved cognition in 5xFAD mice, both of which were abrogated by additional TREM2 knockout." },
    { pmid := 40843775, year := 2025, kind := .mechanistic, polarity := .supports, note := "CD33 inhibits phagocytosis of Aβ42 in vitro, and CD33 deficiency in a mouse model of amyloid accumulation results in reduced plaque burden and increased microglial recruitment to plaques." },
    { pmid := 42469217, year := 2026, kind := .inVitro, polarity := .supports, note := "Activation of CD33M signaling in human monocytes impairs their ability to engulf Aβ and to clear amyloid plaques from ex vivo cortical slices from Amyloid Precursor Protein (APP)-transgenic mice." },
    { pmid := 42694464, year := 2026, kind := .review, polarity := .supports, note := "In 5xFAD mice expressing human CD33 isoforms, CD33M increased cerebral Aβ levels and the abundance of diffuse plaques, attenuated plaque-associated microglial responses, and exacerbated plaque-associated neuritic injury." }
  ]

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

def gene_IL34_corticalAndEntorhinalNeuronalLoss : Statement where
  id := "gene_IL34_corticalAndEntorhinalNeuronalLoss"
  text := "IL34 lowers cortical neuron loss"
  claim := .effect g_il34 .neg (.process s_corticalAndEntorhinalNeuronalLoss)
  evidence := [
    { pmid := 21872563, year := 2011, kind := .inVitro, polarity := .supports, note := "Consequently, microglia treated with IL-34 attenuated oAβ neurotoxicity in primary neuron-microglia co-cultures." },
    { pmid := 23296467, year := 2013, kind := .mechanistic, polarity := .supports, note := "CSF1 and IL-34 strongly reduced excitotoxin-induced neuronal cell loss and gliosis in wild-type mice when administered systemically before or up to 6 h after injury." },
    { pmid := 25535736, year := 2014, kind := .review, polarity := .supports, note := "Another study also demonstrated that IL-34 rescued neuronal damage in mouse models of AD and kinate-induced neurotoxicity [7]." },
    { pmid := 28973132, year := 2017, kind := .inVitro, polarity := .refutes, note := "While elevated IL-34 itself had no effect on the aggregation or the toxicity of mHTTx1 in neuronal culture, IL-34 expression in a rodent brain slice model with intact neuron-microglial networks exacerbated mHTTx1-induced degeneration of striatal medium-sized spiny neurons." },
    { pmid := 29490706, year := 2018, kind := .review, polarity := .supports, note := "A study by Luo and coworkers reported that CSF1 ameliorated memory deficits in the hAPP mouse model and CSF1 and IL34 administration strongly reduced excitotoxic neuronal loss, while deletion of CSF1R in neurons exacerbated excitotoxic neuronal death [25]." },
    { pmid := 30704498, year := 2019, kind := .review, polarity := .supports, note := "Similar to results reported here, IL34−/− mice exhibited increased neuronal death compared with wildtype controls." },
    { pmid := 31940023, year := 2020, kind := .review, polarity := .supports, note := "Similarly, administration of IL-34 or CSF-1 reduced microgliosis and neuronal loss after kainic acid–induced excitotoxicity, a model for neurodegeneration (Luo et al., 2013; Wang et al., 2005)." },
    { pmid := 38195627, year := 2024, kind := .mechanistic, polarity := .supports, note := "Taken together, these data strongly suggest a neuroprotective ADAM-dependent effect of IL-34 in ameliorating EAE and neuronal survival in vivo and in vitro." }
  ]

def gene_MME_amyloidPlaqueFormation : Statement where
  id := "gene_MME_amyloidPlaqueFormation"
  text := "MME lowers amyloid-beta formation"
  claim := .effect g_mme .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 11375493, year := 2001, kind := .mechanistic, polarity := .supports, note := "Neprilysin deficiency resulted in defects both in the degradation of exogenously administered Abeta and in the metabolic suppression of the endogenous Abeta levels in a gene dose-dependent manner." },
    { pmid := 14687544, year := 2003, kind := .mechanistic, polarity := .supports, note := "Here we show that transgenic overexpression of insulin-degrading enzyme (IDE) or neprilysin (NEP) in neurons significantly reduces brain Abeta levels, retards or completely prevents amyloid plaque formation and its associated cytopathology, and rescues the premature lethality present in amyloid precursor protein (APP) transgenic mice." },
    { pmid := 14742905, year := 2004, kind := .mechanistic, polarity := .supports, note := "Injection of NEPexpressing lentivirus, but not inactive NEP-expressing lentivirus, GFP-expressing lentivirus, or vehicle, into the hippocampus of 12-20-mo-old hAPP transgenic mice led to an approx 50% reduction in the number of amyloid plaques." },
    { pmid := 17591969, year := 2007, kind := .mechanistic, polarity := .supports, note := "NEP loss of function 1) elevated whole-brain and plasma levels of human Abeta(40) and Abeta(42), 2) prolonged the half-life of soluble Abeta in brain interstitial fluid of awake animals, 3) raised the concentration of Abeta dimers, 4) markedly increased hippocampal amyloid plaque burden, and 5) led to the development of amyloid angiopathy." },
    { pmid := 39348937, year := 2024, kind := .mechanistic, polarity := .supports, note := "Incidentally, Mme deficiency not only accelerated the deposition of both Aβ1-42 and Aβ3pE-42 in the AppNL-F line, but also increased the ratio of Aβ3pE-42 to Aβ1-42 (Fig 6B)." },
    { pmid := 40300834, year := 2025, kind := .mechanistic, polarity := .supports, note := "Here we found that NEP deficiency in App NL-F mice accelerates Aβ plaque formation more prominently than IDE deficiency in both male and female mice." }
  ]

def gene_NECTIN2_corticalAndEntorhinalNeuronalLoss : Statement where
  id := "gene_NECTIN2_corticalAndEntorhinalNeuronalLoss"
  text := "NECTIN2 lowers cortical neuron loss"
  claim := .effect g_nectin2 .neg (.process s_corticalAndEntorhinalNeuronalLoss)
  evidence := [
    { pmid := 27545667, year := 2016, kind := .mechanistic, polarity := .supports, note := "Genetic ablation of nectin-2 caused degeneration of astrocytic perivascular endfoot processes and neurons in the cerebral cortex." },
    { pmid := 37923804, year := 2023, kind := .mechanistic, polarity := .supports, note := "NECTIN2 knockout mice were reported to show degeneration of astrocytic perivascular end foot processes and neurons in the cerebral cortex38." },
    { pmid := 38172904, year := 2024, kind := .mechanistic, polarity := .supports, note := "Genetic global ablation of NECTIN2 causes loss of neurons and nerve fibers in mouse brains at 6-months of age [55], indicating a protective role of NECTIN2 in neurodegeneration." }
  ]

def gene_PICALM_amyloidPlaqueFormation : Statement where
  id := "gene_PICALM_amyloidPlaqueFormation"
  text := "PICALM raises amyloid-beta formation"
  claim := .effect g_picalm .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 22539346, year := 2012, kind := .inVitro, polarity := .supports, note := "PICALM knockdown resulted in reduced APP internalization and Aβ generation. Conversely, PICALM overexpression increased APP internalization and Aβ production." },
    { pmid := 27430330, year := 2016, kind := .inVitro, polarity := .refutes, note := "Following depletion of all the isoforms of PICALM by siRNA in H4 cells, levels of intracellular APP, intracellular β-C-terminal fragment (β-CTF) and secreted sAPPβ (APP fragments produced by β-secretase cleavage) were significantly reduced but Aβ40 was not affected." },
    { pmid := 36552756, year := 2022, kind := .review, polarity := .supports, note := "While PICALM overexpression increases APP internalization and Aβ production, PICALM knockdown decreases amyloid load [35]." }
  ]

def gene_PLCG2_neuroinflammation : Statement where
  id := "gene_PLCG2_neuroinflammation"
  text := "PLCG2 raises neuroinflammatory cytokine production"
  claim := .effect g_plcg2 .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 32514138, year := 2020, kind := .inVitro, polarity := .supports, note := "Independent of TREM2, PLCγ2 also signals downstream of Toll-like receptors to mediate inflammatory responses." },
    { pmid := 32917267, year := 2020, kind := .review, polarity := .supports, note := "Apart from Trem2-dependent signaling, Plcγ2 mediates inflammatory responses and cytokine production through Toll-like receptors [6, 18]." },
    { pmid := 41066163, year := 2025, kind := .inVitro, polarity := .supports, note := "Taken together, these results show that the protective P522R variant sensitizes MGLs to LPS stimulation, resulting in an enhanced inflammatory response, while partial loss of function (PLCG2M28L) leads to a generally blunted immune response." },
    { pmid := 41066163, year := 2025, kind := .inVitro, polarity := .refutes, note := "The response of PLCG2KO MGLs to LPS stimulation was more similar to PLCG2WT MGLs, with the exception of increased CCL2 secretion." },
    { pmid := 41507916, year := 2026, kind := .review, polarity := .refutes, note := "Conversely, the loss-of-function variant (PLCG2 M28L) confers risk by causing impaired Aβ clearance and the release of pro-inflammatory cytokines (TNF − α), thereby inducing neuroinflammation." }
  ]

def gene_PSEN1_amyloidPlaqueFormation : Statement where
  id := "gene_PSEN1_amyloidPlaqueFormation"
  text := "PSEN1 raises amyloid-beta formation"
  claim := .effect g_psen1 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 9450754, year := 1998, kind := .inVitro, polarity := .supports, note := "Cleavage by alpha- and beta-secretase of the extracellular domain of APP was not affected by the absence of PS1, whereas cleavage by gamma-secretase of the transmembrane domain of APP was prevented, causing carboxyl-terminal fragments of APP to accumulate and a fivefold drop in the production of amyloid peptide." },
    { pmid := 10206644, year := 1999, kind := .inVitro, polarity := .supports, note := "Here we report that mutation of either of two conserved transmembrane (TM) aspartate residues in presenilin-1, Asp 257 (in TM6) and Asp 385 (in TM7), substantially reduces Abeta production and increases the amounts of the carboxy-terminal fragments of beta-amyloid precursor protein that are the substrates of gamma-secretase." },
    { pmid := 11102478, year := 2000, kind := .mechanistic, polarity := .supports, note := "Moreover, the PS-1 knock-in mutation selectively increases Abeta42 levels in the mouse brain and accelerates the onset of amyloid deposition and its attendant reactive gliosis, even as a single mutant allele." },
    { pmid := 41615513, year := 2026, kind := .other, polarity := .supports, note := "Two further genes linked to familial forms of AD, PSEN1 on chromosome 14 and PSEN2 on chromosome 1, contribute to the generation of amyloid beta." }
  ]

def gene_PSEN2_amyloidPlaqueFormation : Statement where
  id := "gene_PSEN2_amyloidPlaqueFormation"
  text := "PSEN2 raises amyloid-beta formation"
  claim := .effect g_psen2 .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 10497236, year := 1999, kind := .inVitro, polarity := .supports, note := "The reduced gamma-secretase activity results in the almost complete inhibition of Abeta and p3 production in cells stably expressing PS2 D366A, whereas cells overexpressing the wild-type PS2 cDNA produce robust levels of Abeta and p3." },
    { pmid := 20974250, year := 2011, kind := .mechanistic, polarity := .supports, note := "Presenilin 2 (PS2) mutation increases Aβ generation and neuronal cell death in the brains of Alzheimer disease (AD) patients." }
  ]

def gene_PTK2B_synapticDysfunction : Statement where
  id := "gene_PTK2B_synapticDysfunction"
  text := "PTK2B raises synaptic dysfunction"
  claim := .effect g_ptk2b .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 29803828, year := 2018, kind := .mechanistic, polarity := .refutes, note := "In contrast, overexpression of Pyk2 in the hippocampus of 5XFAD mice, using adeno-associated virus, rescued autophosphorylated Pyk2 levels and improved synaptic markers and performance in several behavioral tasks." },
    { pmid := 30518596, year := 2019, kind := .mechanistic, polarity := .supports, note := "Of relevance for AD pathophysiology, Pyk2 -/- slices are protected from amyloid-β-oligomer (Aβo)-induced suppression of LTP in hippocampal slices." },
    { pmid := 30626696, year := 2019, kind := .inVitro, polarity := .supports, note := "Overexpression of Pyk2 reduces dendritic spine density of hippocampal neurons by a kinase-dependent mechanism." },
    { pmid := 33718872, year := 2020, kind := .mechanistic, polarity := .supports, note := "Moreover, Pyk2 has been shown to be detrimental in the double transgenic APP/PS1×Pyk−/− mouse model, where lack of Pyk2 protected from synapse loss and memory impairment (Salazar et al., 2019)." },
    { pmid := 33718872, year := 2020, kind := .inVitro, polarity := .refutes, note := "Overexpressing Pyk2 in the postsynaptic chamber blocked the detrimental effect of CHO-APPLDN co-culture on synaptic connectivity, as evidenced by 12.9% decrease in the fraction of Syp puncta assigned by Homer puncta (as compared to 33.9% decrease when overexpressing the control vector; Fig. 4C)." },
    { pmid := 35501917, year := 2022, kind := .mechanistic, polarity := .supports, note := "Recently, our group reported that genetic deletion of Pyk2 rescues a number of Aβ-associated phenotypes in APP/PS1 animals including memory impairment, synapse loss, astrogliosis and impaired synaptic plasticity [11]." },
    { pmid := 35501917, year := 2022, kind := .mechanistic, polarity := .refutes, note := "Overall, the absence of Pyk2 enhances several aspects of complement-related synaptic damage in PS19 mice." },
    { pmid := 37962454, year := 2024, kind := .review, polarity := .supports, note := "In addition to tau accumulation, Pyk2 mediates Aβ-induced synaptic dysfunction and loss in AD [112, 113]." },
    { pmid := 42951886, year := 2026, kind := .review, polarity := .supports, note := "PTK2B deletion in APP/PS1 mice lessened synaptic loss and enhanced spatial memory retention." }
  ]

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

def gene_TSPOAP1_synapticDysfunction : Statement where
  id := "gene_TSPOAP1_synapticDysfunction"
  text := "TSPOAP1 lowers synaptic dysfunction"
  claim := .effect g_tspoap1 .neg (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 33539324, year := 2021, kind := .mechanistic, polarity := .supports, note := "In mice, complete loss of RIMBP1, known to reduce neurotransmission, led to motor abnormalities reminiscent of dystonia, decreased Purkinje cell dendritic arborization, and reduced numbers of cerebellar synapses." },
    { pmid := 33867935, year := 2021, kind := .mechanistic, polarity := .refutes, note := "Hence, while RIM-BP2 is a positive regulator of synaptic CaV1.3 Ca2+-channel abundance (Krinner et al., 2017) and stabilizes physiological gating properties of CaV1.3 Ca2+-channels (Ortner et al., 2020) at IHC ribbon synapses, RIM-BP1 seems to play a minor – if any – role in regulating the number of synaptic CaV1.3 Ca2+-channels." },
    { pmid := 34343461, year := 2021, kind := .review, polarity := .supports, note := "A different RIM-BP1 single knockout study using mice showed decreased Ca2+ signalling in ribbon synapses [134]." },
    { pmid := 36960404, year := 2022, kind := .review, polarity := .supports, note := "Furthermore, a recent study has shown that homozygous loss of TSPOAP1 causes pediatric-onset dystonia through synaptic abnormalities in the cerebellum, underscoring that aberrant synaptic function in the cerebellum can also cause dystonia in humans (72)." },
    { pmid := 38612382, year := 2024, kind := .review, polarity := .supports, note := "Complete deletion of RIMBP1 impedes neurotransmission via the link between presynaptic action potentials and the exocytosis of synaptic vesicles, as well as via presynaptic voltage-gated Ca2+ channels (VGCCs)." },
    { pmid := 39181135, year := 2024, kind := .review, polarity := .supports, note := "Loss of RIMBP1 reduced neurotransmission and led to motor abnormalities in mice78." }
  ]

def gene_APOC1_neuroinflammation : Statement where
  id := "gene_APOC1_neuroinflammation"
  text := "APOC1 lowers neuroinflammatory cytokine production"
  claim := .effect g_apoc1 .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 22883744, year := 2012, kind := .inVitro, polarity := .supports, note := "ApoC-I potently reduced pro-inflammatory cytokine secretion from primary murine microglia and astrocytes, and human macrophages, stimulated with LPS, PIC, or Aβ." },
    { pmid := 31779116, year := 2019, kind := .review, polarity := .supports, note := "Furthermore, apoC1 suppressed glial inflammation in a manner dependent on apoE genotype in humans [171]." },
    { pmid := 43132746, year := 2026, kind := .review, polarity := .supports, note := "Interestingly, the most significantly induced molecule resulting from Apoe cKO, apoC1, has been demonstrated to be a potent inhibitor of inflammation in astrocytes, microglia, and peripheral macrophages." }
  ]

def gene_MS4A6A_neuroinflammation : Statement where
  id := "gene_MS4A6A_neuroinflammation"
  text := "MS4A6A lowers neuroinflammation"
  claim := .effect g_ms4a6a .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 40877951, year := 2025, kind := .mechanistic, polarity := .supports, note := "Importantly, Ms4a6d deficiency markedly exacerbated inflammatory responses in both microglia and astrocytes by disinhibiting NF-κB signaling. Overexpressing MS4A6A in human microglia cell line promoted gene expression related to plaque-associated responses and diminished inflammation signatures." },
    { pmid := 41340152, year := 2025, kind := .inVitro, polarity := .supports, note := "Knockdown (KD) of two hit genes, MS4A6A and EED, which lead to high levels of ROS in the presence of poly(I:C), increased the proportion of inflammatory cluster 2 cells and led to functionally related changes in gene expression." },
    { pmid := 42826647, year := 2026, kind := .review, polarity := .supports, note := "In poly(I:C)-treated cells, knockdown of the genes MS4A6A and EED led to significantly elevated ROS levels and an inflammatory response in microglia." },
    { pmid := 43074019, year := 2026, kind := .other, polarity := .supports, note := "For example, deficiency of MS4A6A/Ms4a6d exacerbates inflammation and accelerates AD pathology in experimental models, whereas its expression is increased in aging and AD brains, suggesting an adaptive response to disease-associated stress [69]." },
    { pmid := 43135088, year := 2026, kind := .review, polarity := .supports, note := "CRISPRi screening in human iPSC-derived microglia demonstrated that loss-of-function of the AD GWAS hits EED and MS4A6A drives inflammatory processes and increases reactive oxygen species production (43)." }
  ]

def gene_SIGLEC9_neuroinflammation : Statement where
  id := "gene_SIGLEC9_neuroinflammation"
  text := "SIGLEC9 lowers neuroinflammation"
  claim := .effect g_siglec9 .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 24227736, year := 2013, kind := .inVitro, polarity := .supports, note := "Siglec-E on microglia inhibited phagocytosis of neural debris and prevented the production of superoxide radicals induced by challenge with neural debris." },
    { pmid := 32725371, year := 2021, kind := .inVitro, polarity := .supports, note := "Correspondingly, CRISPR/Cas9-mediated Siglec-E knockout prevents inhibition of pro inflammatory activation by exogenously added polySia and leads to a strong increase of the LPS response." },
    { pmid := 35858866, year := 2022, kind := .inVitro, polarity := .supports, note := "However, the levels of PGE2 and cytokines were substantially higher in the Siglec-E knockout microglia when compared to the wild-type cells (Fig. 1B–E)." },
    { pmid := 37171513, year := 2023, kind := .review, polarity := .supports, note := "Besides the loss of inhibition by experimentally added polySia, Siglec-E deficiency resulted in a strong increase of the LPS response [60] that was comparable to the higher responsiveness of primary cultured microglia with abolished polySia synthesis (Fig. 4)." },
    { pmid := 38529039, year := 2024, kind := .review, polarity := .supports, note := "Siglece-deficient mice revealed an exacerbated hippocampal microgliosis following LPS treatment and increased neuronal cell death in oxygen–glucose deprivation (OGD)-treated cortical cultures." },
    { pmid := 42874920, year := 2026, kind := .review, polarity := .supports, note := "Similarly, no neurodevelopmental phenotype but increased neuroinflammation under pathological conditions has been observed in Siglec-E knockout mice (327), and in mice with transgenic expression of Siglec-11 under the microglia and macrophage-specific Iba1-promoter, only aged mice show reduced brain inflammation and oxidative stress (328)." }
  ]

def gene_SHARPIN_neuroinflammation : Statement where
  id := "gene_SHARPIN_neuroinflammation"
  text := "SHARPIN raises neuroinflammatory cytokine production"
  claim := .effect g_sharpin .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 38805141, year := 2024, kind := .mechanistic, polarity := .supports, note := "SHARPIN depletion attenuated hippocampus injury, repressed the expression of HMGB1 and M1-like macrophage markers (iNOS, TNF-α, IL-1β, IL-6), but enhanced the expression of M2-like macrophage markers (ARG-1, IL-10)." }
  ]

def gene_EPHA1_vascularDysfunction : Statement where
  id := "gene_EPHA1_vascularDysfunction"
  text := "EPHA1 raises vascular dysfunction"
  claim := .effect g_epha1 .pos (.phenotype s_vascularDysfunction)
  evidence := [
    { pmid := 38184788, year := 2024, kind := .inVitro, polarity := .supports, note := "Ligand engagement induced Y781 phosphorylation of EphA1 but not P460L. sEphA1 primed brain endothelial cells for increased T-cell recruitment; however, sP460L was less effective. sEphA1 decreased the integrity of the brain endothelial barrier, while sP460L had no effect." },
    { pmid := 39706267, year := 2025, kind := .inVitro, polarity := .supports, note := "The authors also reported that pretreatment with high (1000–5000 ng/ml) concentrations of the entire EPHA1 ectodomain dimerized by fusion to Fc activates ephrinA reverse signaling in cultured brain endothelial cells, promoting their ability to interact with immune cells. Furthermore, the WT ectodomain Fc fusion was reported to increase blood-brain barrier permeability, which could facilitate immune cell penetration into the brain." },
    { pmid := 41998081, year := 2026, kind := .review, polarity := .supports, note := "The EphA1 ectodomain plays a direct regulatory role in BBB function by engaging in reverse signaling with Ephrin-A1 on brain endothelial cells. Specifically, the soluble form of wild-type EphA1, when applied to endothelial cells, promotes T-cell adhesion and induces a transient decrease in transendothelial electrical resistance, indicating a controlled, temporary loosening of BBB tight junctions." },
    { pmid := 42233030, year := 2026, kind := .review, polarity := .refutes, note := "Genetic studies offer more direct evidence: the P460L variant of the AD risk-associated gene EPHA1 compromises the function of its protein product in regulating T-cell recruitment and maintaining barrier integrity through reverse signaling, thus directly linking a genetic risk locus to functional deficits in the immune-endothelial axis (73)." }
  ]

def gene_CTSB_amyloidPlaqueFormation : Statement where
  id := "gene_CTSB_amyloidPlaqueFormation"
  text := "CTSB raises amyloid-beta formation"
  claim := .effect g_ctsb .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 16982417, year := 2006, kind := .mechanistic, polarity := .refutes, note := "Genetic inactivation of CatB in mice with neuronal expression of familial AD-mutant human amyloid precursor protein (hAPP) increased the relative abundance of Abeta1-42, worsening plaque deposition and other AD-related pathologies." },
    { pmid := 18957217, year := 2008, kind := .mechanistic, polarity := .refutes, note := "Ablation of CatB in mice overexpressing human amyloid precursor protein (hAPP) with familial AD-linked mutations increased plaque load, the relative abundance of Aβ1–42, and neuronal deficits (Mueller-Steiner et al., 2006)." },
    { pmid := 19501042, year := 2009, kind := .mechanistic, polarity := .supports, note := "This study shows that knockout of the cathepsin B gene in mice expressing human wild-type APP (hAPPwt) results in substantial decreases in brain Abeta40 and Abeta42 by 67% and decreases in levels of the C-terminal beta-secretase fragment (CTFbeta) derived from APP." },
    { pmid := 19501042, year := 2009, kind := .mechanistic, polarity := .refutes, note := "In contrast, knockout of cathepsin B in mice expressing hAPP with the rare Swedish (Swe) and Indiana (Ind) mutations had no effect on Abeta." },
    { pmid := 20232515, year := 2010, kind := .review, polarity := .supports, note := "Accordingly, genetic ablation of cathepsin B has been reported to reduce Aβ 1–40 and Aβ 1–42 levels in the brains of mice that overexpress human wtAPP but not mtAPP with the Swedish and Indiana (V717F at the γ-secretase cleavage site) mutation (Hook et al. 2009)." },
    { pmid := 20232515, year := 2010, kind := .review, polarity := .refutes, note := "However, the picture becomes more complex if it is considered that cathepsin B can also degrade Aβ 1–42 and genetic ablation of cathepsin B has been reported to lead to increased plaque load and Aβ 1–42 levels in mice with the Swedish and Indiana mutation of APP (Mueller-Steiner et al. 2006)." },
    { pmid := 23293836, year := 2013, kind := .review, polarity := .refutes, note := "Mueller-Steiner, et al. [33] have demonstrated that cathepsin B actually reduces levels of A-beta peptides, especially the aggregation-prone species A-beta1-42 through proteolytic cleavage." },
    { pmid := 37386015, year := 2023, kind := .review, polarity := .refutes, note := "It has been demonstrated that genetic deletion of CatB significantly increased Aβ42 burden and worsened amyloid deposition in AD mice, whereas overexpression of CatB reduced amyloid plaques." },
    { pmid := 40092638, year := 2025, kind := .mechanistic, polarity := .supports, note := "In the present study, we show that genetic inactivation of CTSB completely abolishes accumulation of β-amyloid aggregates in the pyramidal cortical neurons of the MPS IIIC HgsnatP304L mouse model." },
    { pmid := 41463031, year := 2025, kind := .review, polarity := .supports, note := "Deletion of the CTSB gene in mice expressing human wild-type amyloid precursor protein (WT APP) has been shown to significantly impact AD pathology, resulting in a 67% reduction in cerebral levels of Aβ-40 and Aβ-42, as well as a decrease in the β-secretase-derived C-terminal fragment of APP (CTFβ)." },
    { pmid := 41463031, year := 2025, kind := .review, polarity := .refutes, note := "For example, Mueller-Steiner et al. demonstrated that inhibiting CTSB in mice expressing a familial mutant form of APP (hAPP) led to increased Aβ1-42 deposition and exacerbated amyloid plaque accumulation." },
    { pmid := 42668108, year := 2026, kind := .mechanistic, polarity := .supports, note := "In addition, reduction of CTSB in a mouse model of Alzheimer disease reduced β-amyloid accumulation [18]." },
    { pmid := 43116159, year := 2026, kind := .review, polarity := .refutes, note := "In CTSB knockout mice, Aβ levels and amyloid plaque deposition were increased when compared to wild-type mice." }
  ]

def gene_PILRA_amyloidPlaqueFormation : Statement where
  id := "gene_PILRA_amyloidPlaqueFormation"
  text := "PILRA raises amyloid-beta formation"
  claim := .effect g_pilra .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 41337541, year := 2025, kind := .mechanistic, polarity := .supports, note := "AD mice transplanted with human PILRA KO microglia exhibited reduced amyloid pathology and rescued synaptic markers." }
  ]

def gene_PILRA_microglialOxidativePhosphorylationFailure : Statement where
  id := "gene_PILRA_microglialOxidativePhosphorylationFailure"
  text := "PILRA raises microglial oxidative phosphorylation failure"
  claim := .effect g_pilra .pos (.phenotype s_microglialOxidativePhosphorylationFailure)
  evidence := [
    { pmid := 40300597, year := 2025, kind := .review, polarity := .supports, note := "PILRA hiPSC-derived microglia in the chimeric brain exhibited enhanced critical functions of human microglia, including improved ApoE uptake, increased lysosomal and mitochondrial activity, and reduced inflammatory response in an AD-like environment. Furthermore, developing an antagonist PILRA-targeting antibody successfully mimicked these effects, suggesting a novel immunomodulatory strategy for promoting microglial resilience and reducing AD risk100." },
    { pmid := 40324382, year := 2025, kind := .review, polarity := .supports, note := "Notably, a recent study in human iPSC-derived microglia and chimeric mice, reported that PILRA-KO microglia showed improved mitochondrial function, increased lysosomal degradation, enhanced migration, and reduced reactive oxygen species, suggesting PILRA targeting approaches as therapeutic interventions for AD117." },
    { pmid := 41337541, year := 2025, kind := .inVitro, polarity := .supports, note := "PILRA knockout (KO) in iMG rescued ApoE4-mediated immunometabolic deficits and prevented lipotoxicity through increased lipid storage, improved mitochondrial bioenergetics, and antioxidant activity." }
  ]

def gene_HFE_oxidativeStress : Statement where
  id := "gene_HFE_oxidativeStress"
  text := "HFE lowers oxidative stress"
  claim := .effect g_hfe .neg (.phenotype s_oxidativeStress)
  evidence := [
    { pmid := 17194693, year := 2007, kind := .inVitro, polarity := .supports, note := "We developed human neuroblastoma stable cell lines that express either wild-type (WT) or mutant HFE to determine the cellular consequences of the mutant forms of HFE. The presence of the C282Y mutation was associated with relatively higher labile iron pool and iron regulatory protein activity than WT or H63D HFE. Targeted gene arrays revealed that the signal transduction pathway was up-regulated in the C282Y cells. H63D cells had higher levels of lipid peroxidation, protein oxidation, and lower mitochondrial membrane potential, suggesting higher baseline stress." },
    { pmid := 23429074, year := 2013, kind := .mechanistic, polarity := .supports, note := "These findings demonstrate that the H63D HFE impacts brain iron homeostasis, and promotes an environment of oxidative stress and induction of adaptive mechanisms." },
    { pmid := 27295312, year := 2016, kind := .mechanistic, polarity := .refutes, note := "We further found that HFE mutation is resistant to Mn-associated oxidative stress in the brain." }
  ]

def gene_MPO_oxidativeStress : Statement where
  id := "gene_MPO_oxidativeStress"
  text := "MPO raises oxidative stress"
  claim := .effect g_mpo .pos (.phenotype s_oxidativeStress)
  evidence := [
    { pmid := 16014720, year := 2005, kind := .mechanistic, polarity := .supports, note := "Supporting the oxidative damaging role of MPO in this PD model are the demonstrations that MPO-specific biomarkers 3-chlorotyrosine and hypochlorous acid-modified proteins increase in the brains of MPTP-injected mice." },
    { pmid := 19059911, year := 2009, kind := .mechanistic, polarity := .supports, note := "We suggest that aberrant huMPO expression in astrocytes leads to a specific pattern of phospholipid peroxidation and neuronal dysfunction contributing to AD." },
    { pmid := 32508671, year := 2020, kind := .review, polarity := .supports, note := "N-acetyl lysyltyro sylcysteine amide (KYC, an MPO inhibitor) attenuated oxidative and nitrative damage in the cortex of ischemic core (Yu et al., 2016)." },
    { pmid := 42677254, year := 2026, kind := .mechanistic, polarity := .supports, note := "Excessive MPO activity has been shown to enhance ROS generation and promote neuronal injury [47,48]." }
  ]

def gene_RIN3_neuronalEndosomalLysosomalAcidificationFailure : Statement where
  id := "gene_RIN3_neuronalEndosomalLysosomalAcidificationFailure"
  text := "RIN3 raises neuronal endosomal-lysosomal acidification failure"
  claim := .effect g_rin3 .pos (.phenotype s_neuronalEndosomalLysosomalAcidificationFailure)
  evidence := [
    { pmid := 32552912, year := 2020, kind := .inVitro, polarity := .supports, note := "Since RIN3 is a GEF for Rab5, increased RIN3 expression likely contributes to enlarged Rab5 early endosomes in cultured BFCNs from APP/PS1." },
    { pmid := 41604486, year := 2026, kind := .mechanistic, polarity := .supports, note := "In the Rin3-CKO mouse brain, endosomal enlargement is attenuated compared to the wild type (WT)." }
  ]

def gene_DOCK4_synapticDysfunction : Statement where
  id := "gene_DOCK4_synapticDysfunction"
  text := "DOCK4 lowers synaptic dysfunction"
  claim := .effect g_dock4 .neg (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 32009906, year := 2019, kind := .inVitro, polarity := .supports, note := "Previous studies in both Dock4 KO mice and in Dock4-shRNA knockdown neurons have shown that Dock4 promotes dendritic spine formation and excitatory synaptic transmission in hippocampus (Ueda et al., 2013; Guo et al., 2019)." },
    { pmid := 31388105, year := 2021, kind := .mechanistic, polarity := .supports, note := "Dock4 deficiency in hippocampus leads to social deficit and impaired excitatory synaptic transmission." },
    { pmid := 36882763, year := 2023, kind := .mechanistic, polarity := .supports, note := "DOCK4 mutation at rs2074130 was associated with a decreased ability to activate downstream Rap1 and Rac1 and failed to promote neurite development and dendritic spine maturation, as well as excitatory synaptic transmission [15]." },
    { pmid := 38526744, year := 2024, kind := .observational, polarity := .supports, note := "The DOCK4-dependent RAC1 activation has been reported as important for neurite differentiation (Xiao et al. 2013) and interaction with the proline-rich C terminus with cortactin for dendritic spine formation (Ueda et al. 2013)." },
    { pmid := 39282658, year := 2024, kind := .mechanistic, polarity := .supports, note := "Studies have revealed that Dock4 deficiency significantly diminishes Rac1 activity in the hippocampus and reduces the expression of NMDAR subunits. The neural communication mediated by GluN2B was also decreased in the hippocampus in Dock4 knockout mice." }
  ]

-- gene_TSPAN14_neuroinflammation: no sound quote, no statement.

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
    { pmid := 33230575, year := 2021, kind := .other, polarity := .supports, note := "Acetylcholinesterase inhibitors such as donepezil delay the progression of Alzheimer's dementia by increasing acetylcholine concentrations in the central nervous system." },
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
    { pmid := 38202655, year := 2023, kind := .other, polarity := .supports, note := "Rivastigmine, a dual inhibitor of AChE and BChE, has been used in patients affected by AD." },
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

def gene_APOE_amyloidPlaqueFormation : Statement where
  id := "gene_APOE_amyloidPlaqueFormation"
  text := "APOE raises amyloid-beta formation"
  claim := .effect g_apoe .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 23296339, year := 2013, kind := .review, polarity := .supports, note := "ApoE is required for deposition of Aβ fibrils in amyloid mouse models.106 Recent studies have demonstrated that haploinsufficiency of human APOE results in significantly decreased amyloid plaque deposition in amyloid mouse models regardless of APOE isoform status.168, 169" },
    { pmid := 24259049, year := 2013, kind := .mechanistic, polarity := .supports, note := "APOE binds to Aβ and has been implicated in Aβ clearance (10, 21), but studies in Apoe knockout mice surprisingly show that Aβ deposits are substantially lower in the absence of Apoe." },
    { pmid := 25207746, year := 2014, kind := .other, polarity := .refutes, note := "The kinetics of aggregation, measured by the loss of fluorescence of tetramethylrhodamine-labeled Aβ, is shown to be dramatically slowed by the presence of substoichiometric concentrations of apoE." },
    { pmid := 41384508, year := 2025, kind := .mechanistic, polarity := .supports, note := "Both genetic deletion and pharmacological reduction of APOE reduced Aβ deposition in mouse models of AD." },
    { pmid := 42415114, year := 2026, kind := .review, polarity := .supports, note := "Knockout of human ApoE3 and ApoE4 in astrocytes of transgenic mice results in markedly decreased Aβ plaque pathology despite microglia continuing to produce ApoE [96]." },
    { pmid := 42425064, year := 2026, kind := .review, polarity := .supports, note := "Knockout of astrocytic APOE3 or APOE4 significantly reduces overall levels of APOE in the brain and strongly reduces amyloid accumulation in mouse models of amyloidosis." },
    { pmid := 42968523, year := 2026, kind := .review, polarity := .supports, note := "APOE4 contributes to impaired amyloid‐β (Aβ) clearance and increased Aβ aggregation and is associated with tau hyperphosphorylation and enhanced neuroinflammatory responses (Chai et al. 2021)." }
  ]

def gene_APP_amyloidPlaqueFormation : Statement where
  id := "gene_APP_amyloidPlaqueFormation"
  text := "APP raises amyloid-beta formation"
  claim := .effect g_app .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 9371838, year := 1997, kind := .mechanistic, polarity := .supports, note := "A 2-fold overexpression of human APP with the Swedish double mutation at positions 670/671 combined with the V717I mutation causes A beta deposition in neocortex and hippocampus of 18-month-old transgenic mice." },
    { pmid := 17021169, year := 2006, kind := .mechanistic, polarity := .supports, note := "Mutations in the genes for amyloid precursor protein (APP) and presenilins (PS1, PS2) increase production of beta-amyloid 42 (Abeta42) and cause familial Alzheimer's disease (FAD)." },
    { pmid := 29237809, year := 2017, kind := .review, polarity := .supports, note := "Additionally, stressors can upregulate APP expression and, therefore, Aβ secretion." },
    { pmid := 33370284, year := 2020, kind := .inVitro, polarity := .supports, note := "In fact, the A673T mutation was shown to reduce the formation of β-amyloid peptides in wildtype APP by about 40% in vitro [19–21]." },
    { pmid := 34456336, year := 2021, kind := .review, polarity := .supports, note := "Two subsequent proteolytic cleavages of APP by β-secretase (β-APP-cleaving enzyme-1 (BACE1)) at the ectodomain and γ-secretase at intra-membranous sites generate Aβ [9]." },
    { pmid := 40321438, year := 2025, kind := .review, polarity := .supports, note := "By reducing Aβ production and aggregation, the APP A673T variant, discovered in Icelandic populations, has been shown to protect against AD, significantly lowering the risk of developing AD." },
    { pmid := 40771197, year := 2025, kind := .review, polarity := .supports, note := "Thirty mutations in the APP gene on chromosome 21 have been discovered, with twenty-five of these mutations associated with AD and Aβ accumulation (Sirisi et al., 2024). Interestingly, a protective mutation, A673T, has been found to reduce Aβ secretion and lower the risk of developing AD." },
    { pmid := 42677302, year := 2026, kind := .inVitro, polarity := .supports, note := "Amyloid precursor protein triplication, in DS induced pluripotent stem cells, led to reduced stem cell proliferation, enhanced differentiation into neurons, increased amyloid pathology, and altered protein levels of selected genes on HSA21. Correction of APP gene dosage rescued the altered neurogenesis phenotype and reduced pathological amyloidogenic processing." },
    { pmid := 42754556, year := 2026, kind := .review, polarity := .supports, note := "The early onset of DSAD is the result of the overproduction of amyloid precursor protein (APP) gene products, including amyloid-β. This is caused by persons with DS carrying an extra copy of APP that is located on Hsa21." },
    { pmid := 42985938, year := 2026, kind := .review, polarity := .supports, note := "Production of Aβ or p3 required endoproteolytic processing of APP." }
  ]

def gene_CR1_neuroinflammation : Statement where
  id := "gene_CR1_neuroinflammation"
  text := "CR1 raises neuroinflammation"
  claim := .effect g_cr1 .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 25431548, year := 2014, kind := .review, polarity := .supports, note := "Along this line, CR1 inhibition was shown to prevent microglia activation (Crehan et al., 2013)." },
    { pmid := 26438529, year := 2015, kind := .review, polarity := .supports, note := "Recent results suggest that CR1 has a mixture of neuroprotective and neurodegenerative effects in AD: antagonizing CR1 prevents Aß phagocytosis by primary rat microglia, but also blocks microglial production of superoxide species and the pro-inflammatory cytokines TNFα and IL-1β." },
    { pmid := 27025652, year := 2016, kind := .review, polarity := .supports, note := "Blockade of CR1 inhibits microglial activation and potentiates microglial phagocytosis (Crehan et al, 2013)." },
    { pmid := 31011487, year := 2019, kind := .review, polarity := .supports, note := "In addition, the blockage of CR1 on microglia following LPS or amyloid-β 42 treatment prevented neuronal death induced by conditioned medium from LPS- or Amyloid-β 42-stimulated microglia [129]." },
    { pmid := 35847685, year := 2022, kind := .review, polarity := .supports, note := "However, with the aggravation of AD, the over-activated CR1 will prompt microglia to produce superoxide, secrete inflammatory factors, and then damage neurons (Crehan et al., 2013)." },
    { pmid := 35892700, year := 2022, kind := .review, polarity := .supports, note := "Crehan et al. treated primary rat microglia with Aβ after blocking complement receptor 1 and found reduced microglia activation [153]." },
    { pmid := 41398960, year := 2025, kind := .review, polarity := .supports, note := "In vitro, pharmacological blockade of CR1 suppressed Aβ-induced microglial activation in primary rodent microglia, highlighting a functional role for CR1 in glial complement signaling [103]." }
  ]

def gene_CLU_amyloidPlaqueFormation : Statement where
  id := "gene_CLU_amyloidPlaqueFormation"
  text := "CLU lowers amyloid-beta formation"
  claim := .effect g_clu .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 14741101, year := 2004, kind := .mechanistic, polarity := .refutes, note := "apoE(-/-) and clusterin(-/-) mice accumulated similar Abeta levels but much less fibrillar Abeta." },
    { pmid := 19734902, year := 2009, kind := .observational, polarity := .supports, note := "Furthermore, APOE and CLU have been shown to cooperate in suppressing Aβ deposition33 and APOE and CLU may critically modify Aβ clearance at the blood brain barrier, suggesting a role for clusterin in the amyloidogenic pathway34." },
    { pmid := 22179788, year := 2011, kind := .other, polarity := .supports, note := "Addition of equimolar quantities of clusterin to monomeric Aβ1–40 prior to the start of the aggregation reaction dramatically inhibits the appearance of small oligomeric species, a finding that is consistent with bulk measurements showing that clusterin strongly inhibits fibril formation (Fig. 2a)29,30." },
    { pmid := 30872998, year := 2019, kind := .review, polarity := .supports, note := "However, subsequent work by the same group showed that knocking out both CLU and APOE in PDAPP mice resulted in increased Aβ production and amyloid deposition and earlier onset of AD-pathology than the APOE-KO alone (DeMattos et al., 2004)." },
    { pmid := 30872998, year := 2019, kind := .review, polarity := .refutes, note := "In seminal work by DeMattos et al. (2002), plaque formation was reduced in CLU-KO PDAPP mice compared to CLU-expressing PDAPP mice." },
    { pmid := 40806404, year := 2025, kind := .review, polarity := .supports, note := "Furthermore, research suggests that the overexpression of Clu can decrease Aβ deposition and improve synaptic transmission in neurons, including reducing the decrease in the mEPSC current in neurons [80]." },
    { pmid := 40806404, year := 2025, kind := .review, polarity := .refutes, note := "However, studies using APP transgenic mice with Clu knockout reveal that while the knockout of Clu does not alter the total Aβ content in the mouse brain, it can reduce the formation of Aβ plaques and alleviate the neurofibrillary atrophy caused by Aβ deposition [64,88]." },
    { pmid := 40919646, year := 2025, kind := .review, polarity := .supports, note := "Whereas differences in Aβ species, aggregation protocols and incubation strategies have produced variable results, a common finding across multiple studies is that clusterin is able to bind to Aβ oligomers of varying sizes and interfere with Aβ aggregation to prevent fibril formation [21]." },
    { pmid := 41707523, year := 2026, kind := .review, polarity := .supports, note := "Mouse studies have shown that CLU loss worsens amyloid deposition [53], promotes tau pathology [54], and impairs synaptic function [55]." },
    { pmid := 42438074, year := 2026, kind := .review, polarity := .supports, note := "Clusterin inhibits the elongation stage of the aggregation process at low substoichiometric levels (1:100), by binding to the ends of Aβ fibrils and oligomer/prefibrils to stop addition of monomers [123]." },
    { pmid := 42836734, year := 2026, kind := .mechanistic, polarity := .supports, note := "In the APP/PS1 AD mouse model (expressing a chimeric mouse/human mutant amyloid precursor protein [APP695Swe] and a mutant human presenilin‐1), Clu overexpression reduced Aβ load while heterozygous Clu knockout (APP/PS1 Clu+/− ) caused elevated Aβ load." },
    { pmid := 42836734, year := 2026, kind := .mechanistic, polarity := .refutes, note := "Conversely, Clu double knockout (APP/PS1 Clu −/−) mice displayed reduced parenchymal Aβ load, with plaques accumulating near blood vessels." },
    { pmid := 43141878, year := 2026, kind := .review, polarity := .supports, note := "The binding of CLU to Aβ42 inhibits further growth of aggregates and reduces the neurotoxicity of amyloid (Kim et al., 2022)." }
  ]

def gene_TREM2_neuroinflammation : Statement where
  id := "gene_TREM2_neuroinflammation"
  text := "TREM2 lowers neuroinflammatory cytokine production"
  claim := .effect g_trem2 .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 27025652, year := 2016, kind := .review, polarity := .supports, note := "Conversely, TREM2 overexpression in hAPP tg mice decreased amyloid plaque burden, neuroinflammation, synapse loss, and spatial memory deficits (Jiang et al, 2014)." },
    { pmid := 28226226, year := 2017, kind := .review, polarity := .supports, note := "TREM2 promotes proliferation (119), survival (119), and phagocytosis of apoptotic cells (120–122). However, it curtails cytokine production in response to TLR ligands (122–124)." },
    { pmid := 28930663, year := 2017, kind := .mechanistic, polarity := .refutes, note := "Nanostring profiling of brain microglia from APP-PS1:Trem2−/− mice showed suppression of 7 inflammatory molecules (Trem2, Axl, Clec7a, Csf1, Itgax, Cd34 and Apoe), which were among the most upregulated genes in the common disease-associated signature (Figure 5D)." },
    { pmid := 41460571, year := 2025, kind := .review, polarity := .supports, note := "Supporting our data, Trem2 deletion exacerbates neuroinflammation and neuronal apoptosis in AD models, whereas its overexpression confers protection [29, 34]." },
    { pmid := 42458498, year := 2026, kind := .review, polarity := .supports, note := "For instance, inhibiting TREM2 expression exacerbates α-syn-induced microglial inflammation, upregulates TNF-α, IL-1β, iNOS, and COX2 expression, and drives microglia toward a pro-inflammatory state [136, 137]." },
    { pmid := 42761463, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, in primary microglia stimulated with Aβ42, IL-34 pretreatment suppressed NLRP3 inflammasome activation and proinflammatory cytokine release such as IL-1β and TNF-α; lentivirus-mediated TREM2 knockdown and co-immunoprecipitation assays confirmed that IL-34 directly binds to TREM2, and that TREM2 knockdown abolished its anti-inflammatory effects." },
    { pmid := 42796561, year := 2026, kind := .review, polarity := .supports, note := "Defective TREM2 signaling leads to inefficient amyloid removal, abnormal inflammatory modulation, poor cell survival, and inadequate protective mechanisms near amyloid plaques [124]. Consequently, the brain’s immune response becomes increasingly inefficient, leading to chronic neuroinflammation and neurodegeneration." },
    { pmid := 42802246, year := 2026, kind := .mechanistic, polarity := .supports, note := "In vivo, TREM2 deficiency was associated with enhanced hippocampal microglial pyroptosis and inflammatory cytokine release, and TREM2 knockdown promoted pyroptosis and inflammatory responses in BV2 microglial cells in vitro." },
    { pmid := 42943300, year := 2026, kind := .review, polarity := .supports, note := "Through these interactions, TREM2 promotes microglial phagocytosis, survival, and proliferation while helping to limit excessive TLR-mediated inflammatory responses [53]." },
    { pmid := 42953588, year := 2026, kind := .review, polarity := .refutes, note := "In the PS19 tauopathy mouse model (human tau transgene with the P301S mutation), which lacks amyloid pathology, TREM2 deficiency attenuated microglial activation and reduced tau-related neuroinflammation and neurodegeneration, suggesting that, in isolated tauopathy, TREM2-dependent microglial activation may contribute to inflammatory damage rather than provide protection." },
    { pmid := 43005561, year := 2026, kind := .review, polarity := .refutes, note := "DAM maturation proceeds in two phases: TREM2-independent down-regulation of homeostatic genes, followed by TREM2-driven activation of phagocytic, lipid-metabolic, and inflammatory programs (18)." },
    { pmid := 43060869, year := 2026, kind := .review, polarity := .supports, note := "Additionally, knockout of Trem2 or DAP12 in BV2 microglia revealed that LPS stimulation significantly up-regulated IL-1β and IL-6." },
    { pmid := 43088355, year := 2026, kind := .review, polarity := .supports, note := "Preoperative microglia-targeted AAV-mediated TREM2 overexpression restored PINK1/Parkin-mediated mitophagy, reduced hippocampal malondialdehyde (MDA) levels, enhanced superoxide dismutase (SOD) activity, and suppressed NLRP3 activation and IL-1β production, thereby interrupting this loop." },
    { pmid := 43190404, year := 2026, kind := .inVitro, polarity := .refutes, note := "Notably, silencing of TREM2 markedly reduced the protein expression of both PrPC and TNF‐α compared with the control group (Figure 6f,g), indicating that TREM2 may positively regulate PrPC expression and inflammatory responses in HMC3 cells." }
  ]

def gene_USP6NL_amyloidPlaqueFormation : Statement where
  id := "gene_USP6NL_amyloidPlaqueFormation"
  text := "USP6NL lowers amyloid-beta formation"
  claim := .effect g_usp6nl .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 12515826, year := 2003, kind := .inVitro, polarity := .supports, note := "A beta generation was dependent on endocytosis and was reduced after expression of the dynamin mutant K44A and the Rab5 GTPase-activating protein, RN-tre." },
    { pmid := 24373285, year := 2013, kind := .inVitro, polarity := .supports, note := "RN-TRE, a GAP that has previously been shown to affect amyloidogenic processing of APP (Ehehalt et al., 2003), reduced both Aβ and sAPPβ." }
  ]

end BioLean.Diseases.Alzheimers
