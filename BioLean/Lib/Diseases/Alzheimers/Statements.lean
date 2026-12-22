import BioLean
import BioLean.Lib.Diseases.Alzheimers

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alzheimers/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Alzheimers

def st_amyloidPlaqueFormation_neurofibrillaryTangleFormation : Statement where
  id := "st_amyloidPlaqueFormation_neurofibrillaryTangleFormation"
  text := "amyloid plaque formation raises neurofibrillary tangle formation"
  claim := .effect s_amyloidPlaqueFormation .pos (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 25941885, year := 2015, kind := .review, polarity := .supports, note := "The 'amyloid cascade hypothesis' posits that an extracellular build-up of amyloid-β oligomers (Aβ-os) and polymers (fibrils) subsequently inducing toxic hyperphosphorylated (p)-Tau oligomers (p-Tau-os) and neurofibrillary tangles starts the sporadic late-onset Alzheimer's disease (LOAD) in the aged lateral entorhinal cortex." },
    { pmid := 43095550, year := 2026, kind := .review, polarity := .refutes, note := "In an autopsy series of patients who had been treated with anti-amyloid therapies, the pattern and number of neurofibrillary tangles were unchanged despite the remarkable clearance of amyloid-beta, as well as the neuritic dystrophies surrounding the amyloid.36" }
  ]

def st_amyloidPlaqueFormation_synapticDysfunction : Statement where
  id := "st_amyloidPlaqueFormation_synapticDysfunction"
  text := "amyloid plaque formation raises synaptic dysfunction"
  claim := .effect s_amyloidPlaqueFormation .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 24493463, year := 2014, kind := .review, polarity := .refutes, note := "During the past dozen years, a steadily accumulating body of evidence has indicated that soluble forms of Aβ and tau work together, independently of their accumulation into plaques and tangles, to drive healthy neurons into the diseased state and that hallmark toxic properties of Aβ require tau. For instance, acute neuron death, delayed neuron death following ectopic cell cycle reentry, and synaptic dysfunction are triggered by soluble, extracellular Aβ species and depend on soluble, cytoplasmic tau." },
    { pmid := 41328904, year := 2026, kind := .observational, polarity := .supports, note := "It is characterized by the accumulation of amyloid-beta (Aβ) plaques and tau tangles, leading to synaptic dysfunction and neuronal death (Braak & Del Tredici, 2020)." }
  ]

def st_amyloidPlaqueFormation_neuroinflammation : Statement where
  id := "st_amyloidPlaqueFormation_neuroinflammation"
  text := "amyloid plaque formation raises neuroinflammation"
  claim := .effect s_amyloidPlaqueFormation .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 41750318, year := 2026, kind := .review, polarity := .supports, note := "In AD, aberrant APP processing favors Aβ overproduction, leading to self-assembly into soluble oligomers, protofibrils, and eventually extracellular plaques. These species impair synaptic plasticity, disrupt neuronal calcium homeostasis, and trigger inflammatory cascades [6]." },
    { pmid := 42554889, year := 2026, kind := .review, polarity := .supports, note := "With aging, their TREM2-induced Aβ clearance decreases and their IFITM3-induced Aβ production increases, resulting in Aβ deposition. This further triggers glial activation and results in synaptic damage, which causes neuroinflammation and neurodegeneration" }
  ]

def st_neurofibrillaryTangleFormation_synapticDysfunction : Statement where
  id := "st_neurofibrillaryTangleFormation_synapticDysfunction"
  text := "neurofibrillary tangle formation raises synaptic dysfunction"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 34116706, year := 2021, kind := .mechanistic, polarity := .supports, note := "During disease progression, abnormally phosphorylated forms of tau aggregate and accumulate into neurofibrillary tangles, leading to synapse loss, neuroinflammation, and neurodegeneration." },
    { pmid := 41784914, year := 2026, kind := .review, polarity := .supports, note := "However, PAR-1 activation promotes Tau hyperphosphorylation and neurofibrillary tangle formation, contributing to synaptic loss and cognitive decline." },
    { pmid := 42448639, year := 2026, kind := .review, polarity := .supports, note := "Oligomeric Aβ activates kinases driving tau hyperphosphorylation, its detachment from microtubules, and the formation of neurofibrillary tangles (Guo et al. 2020; Zhang et al. 2023). This creates a pathogenic feedback loop in which Aβ‐induced tau changes amplify synaptic failure and neuronal loss (Guo et al. 2020; Zhang et al. 2023)." }
  ]

-- st_neurofibrillaryTangleFormation_necroptoticNeuronalDeath: no sound quote, no statement.

-- st_neurofibrillaryTangleFormation_intercellularTauTransmissionViaExtracellularVesicles: no sound quote, no statement.

def st_neurofibrillaryTangleFormation_agnosia : Statement where
  id := "st_neurofibrillaryTangleFormation_agnosia"
  text := "neurofibrillary tangle formation raises disturbed sensory perception"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_agnosia)
  evidence := [
    { pmid := 17028557, year := 2006, kind := .review, polarity := .supports, note := "On the other hand, AD is also characterized by another inescapable degenerating process: tauopathy, an intraneuronal aggregation of tau proteins into neurofibrillary tangles. Remarkably enough, progression of tauopathy in neocortical areas fully explains the progressive clinical deficits of AD, from memory loss to aphasia, apraxia, agnosia." }
  ]

-- st_neurofibrillaryTangleFormation_aphasia: no sound quote, no statement.

def st_neurofibrillaryTangleFormation_corticalAndEntorhinalNeuronalLoss : Statement where
  id := "st_neurofibrillaryTangleFormation_corticalAndEntorhinalNeuronalLoss"
  text := "neurofibrillary tangle formation raises cortical and entorhinal neuronal loss"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.process s_corticalAndEntorhinalNeuronalLoss)
  evidence := [
    { pmid := 33418848, year := 2021, kind := .review, polarity := .refutes, note := "The formation of insoluble NFTs was suggested rather to be a protective mechanism than a necessary precursor of the neuronal death in tauopathies [9]." },
    { pmid := 39096489, year := 2024, kind := .mechanistic, polarity := .refutes, note := "At any time point, neurons without tangles died at >3 times the rate as neurons with tangles." }
  ]

def st_neurofibrillaryTangleFormation_basalForebrainCholinergicNeuronDegeneration : Statement where
  id := "st_neurofibrillaryTangleFormation_basalForebrainCholinergicNeuronDegeneration"
  text := "neurofibrillary tangle formation lowers synaptic transmission, cholinergic"
  claim := .effect s_neurofibrillaryTangleFormation .neg (.process s_basalForebrainCholinergicNeuronDegeneration)
  evidence := [
    { pmid := 29850777, year := 2018, kind := .review, polarity := .supports, note := "Neurofibrillary degeneration in the basal forebrain is believed to be the primary cause for the dysfunction and death of forebrain cholinergic neurons, giving rise to a widespread presynaptic cholinergic denervation." }
  ]

-- st_synapticDysfunction_corticalStructuralConnectivityDegeneration: no sound quote, no statement.

def st_synapticDysfunction_memoryLoss : Statement where
  id := "st_synapticDysfunction_memoryLoss"
  text := "synaptic dysfunction raises memory impairment"
  claim := .effect s_synapticDysfunction .pos (.phenotype p_memoryLoss)
  evidence := [
    { pmid := 26982728, year := 2016, kind := .mechanistic, polarity := .supports, note := "Because it is known that the EC/HPC network is among the earliest to show altered synaptic/dendritic properties and these alterations have been suggested as underlying the memory deficits in early AD16–17, we focused on labeling the DG component of CFC memory engram cells of 7-month old AD mice using a double adeno-associated virus system (Fig. 1p–q and see Methods)." },
    { pmid := 27662312, year := 2017, kind := .review, polarity := .supports, note := "Albeit any aberration in the mechanisms associated with transmission of these signals leads to loss of synaptic contacts in both the neocortex and hippocampus thereby causing insidious cognitive decline and memory dysfunction." }
  ]

def st_corticalStructuralConnectivityDegeneration_memoryLoss : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_memoryLoss"
  text := "cortical structural connectivity degeneration raises memory impairment"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_memoryLoss)
  evidence := [
    { pmid := 31209121, year := 2019, kind := .observational, polarity := .supports, note := "Microstructural damage to fronto-parietal and frontotemporal white matter structural connections have previously been implicated in episodic memory dysfunction in syndromes such as amnestic Mild Cognitive Impairment (Rose et al. 2006) and AD (Irish et al. 2014a), as these long-range fibres form subcortical routes essential to communicating information relevant to the retrieval of episodic information." }
  ]

def st_neuroinflammation_amyloidPlaqueFormation : Statement where
  id := "st_neuroinflammation_amyloidPlaqueFormation"
  text := "neuroinflammation raises amyloid plaque formation"
  claim := .effect s_neuroinflammation .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 29293211, year := 2017, kind := .mechanistic, polarity := .supports, note := "ASC specks released by microglia bind rapidly to amyloid-β and increase the formation of amyloid-β oligomers and aggregates, acting as an inflammation-driven cross-seed for amyloid-β pathology." }
  ]

-- st_neuroinflammation_neurofibrillaryTangleFormation: no sound quote, no statement.

def st_neuroinflammation_oxidativeStress : Statement where
  id := "st_neuroinflammation_oxidativeStress"
  text := "neuroinflammation raises oxidative stress"
  claim := .effect s_neuroinflammation .pos (.phenotype s_oxidativeStress)
  evidence := [
    { pmid := 21546088, year := 2011, kind := .review, polarity := .supports, note := "In age related diseases, such as Alzheimer's disease (AD), accumulating amyloid proteins elicit complement activation and a local, chronic inflammatory response that leads to attraction and activation of glial cells that, under such activation conditions, can produce neurotoxic substances, including pro-inflammatory cytokines and oxygen radicals." },
    { pmid := 24664866, year := 2014, kind := .review, polarity := .supports, note := "The brain is more vulnerable than other organs to oxidative stress, and most of the components of neurons (lipids, proteins, and nucleic acids) can be oxidized in AD due to mitochondrial dysfunction, increased metal levels, inflammation, and β-amyloid (Aβ) peptides." },
    { pmid := 28059794, year := 2017, kind := .review, polarity := .supports, note := "Another source of ROS production directly mediated by Aβ involves microglia activated in the brain during an inflammatory response to the deposition of extracellular amyloid plaques [124]." },
    { pmid := 36935511, year := 2023, kind := .review, polarity := .supports, note := "The long-term chronic inflammatory response also exacerbates endoplasmic reticulum oxidative stress in microglia, which triggers microglia-dependent immune responses, ultimately leading to the occurrence and deterioration of AD." }
  ]

def st_neuroinflammation_vascularDysfunction : Statement where
  id := "st_neuroinflammation_vascularDysfunction"
  text := "neuroinflammation raises vascular dysfunction"
  claim := .effect s_neuroinflammation .pos (.phenotype s_vascularDysfunction)
  evidence := [
    { pmid := 36293539, year := 2022, kind := .review, polarity := .supports, note := "The authors found that short-term occlusion of the middle cerebral artery and lipopolysaccharide-mediated neuroinflammation induce an increase in vascular regression followed by metabolic impairments and reduction of neuronal activity." },
    { pmid := 38475929, year := 2024, kind := .mechanistic, polarity := .supports, note := "Exogenous amyloid β deteriorates vascular function via amplifying neuroinflammation, activating glial cells, and disturbing endothelial metabolism [11]." },
    { pmid := 39305744, year := 2024, kind := .inVitro, polarity := .supports, note := "This study suggests that G-Rg2 can inhibit the TLR4/MyD88/MMP9 inflammatory pathway by reducing the activation of MA-c and the binding of TLR4 to MyD88, thereby decreasing the secretion of inflammatory factors and matrix metalloproteinases (MMPs), hence maintaining the stability of TJs in bEnd3, which may be one of the mechanisms of G-Rg2 in reducing AD-related BBB damage." }
  ]

def st_neuroinflammation_senescentCellAccumulation : Statement where
  id := "st_neuroinflammation_senescentCellAccumulation"
  text := "neuroinflammation raises senescent cell accumulation"
  claim := .effect s_neuroinflammation .pos (.process s_senescentCellAccumulation)
  evidence := [
    { pmid := 38378788, year := 2024, kind := .review, polarity := .supports, note := "Thus, neuroinflammation may be a secondary consequence of cellular senescence and an amplification of cellular senescence as well as a primary driver of brain aging." }
  ]

def st_oxidativeStress_synapticDysfunction : Statement where
  id := "st_oxidativeStress_synapticDysfunction"
  text := "oxidative stress raises synaptic dysfunction"
  claim := .effect s_oxidativeStress .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 30737462, year := 2019, kind := .review, polarity := .supports, note := "These considerations support the notion that lipid peroxidation, and perhaps other forms of oxidative damage in synaptic membranes, accounts for the loss of long-term potentiation (LTP) and other synaptic functions involved in learning and memory12,15,16,20–22,34,35." },
    { pmid := 41597275, year := 2026, kind := .review, polarity := .supports, note := "ROS further impair synaptic vesicle dynamics by oxidizing proteins involved in vesicle docking and recycling, leading to reduced neurotransmitter release and early synaptic failure [191]." },
    { pmid := 41929944, year := 2026, kind := .review, polarity := .supports, note := "This oxidative stress can disrupt the integrity of synapses, impairing neurotransmitter release and receptor function." },
    { pmid := 41977185, year := 2026, kind := .mechanistic, polarity := .supports, note := "Aβ peptides are known to induce a state of intense localized oxidative stress by promoting the generation of reactive oxygen species (ROS), which in turn leads to lipid peroxidation, protein oxidation, and ultimately, synaptic failure [45,46]." },
    { pmid := 42291413, year := 2026, kind := .review, polarity := .supports, note := "Moreover, reduced glutathione (GSH) levels exacerbate oxidative stress, which further impairs synaptic plasticity and promotes neurodegeneration in AD." },
    { pmid := 43022201, year := 2026, kind := .review, polarity := .supports, note := "Using pathway-specific optical stimulation, investigators have demonstrated that oxidative stress selectively impairs hippocampal and cortical synaptic plasticity before overt neuronal degeneration becomes apparent, suggesting that redox imbalance represents one of the earliest functional abnormalities during neurodegenerative disease progression (16)." },
    { pmid := 43161682, year := 2026, kind := .review, polarity := .supports, note := "Chronic gliosis releases pro-inflammatory cytokines (e.g., TNF-α, IL-1β) which directly suppress LTP and promote synaptic weakening [74]Oxidative stressOxidative stress (e.g., ROS and RNS) can oxidize lipids and proteins and impair synaptic plasticity [75]." }
  ]

def st_mitochondrialQualityControlFailure_amyloidPlaqueFormation : Statement where
  id := "st_mitochondrialQualityControlFailure_amyloidPlaqueFormation"
  text := "autophagy of mitochondrion lowers amyloid plaque formation"
  claim := .effect s_mitochondrialQualityControlFailure .neg (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 32471464, year := 2020, kind := .review, polarity := .supports, note := "This underscores an intertwined role of defective mitophagy in the development of amyloid pathology, which makes mitophagy as an important node for intervention." }
  ]

def st_mitochondrialQualityControlFailure_neurofibrillaryTangleFormation : Statement where
  id := "st_mitochondrialQualityControlFailure_neurofibrillaryTangleFormation"
  text := "autophagy of mitochondrion lowers neurofibrillary tangle formation"
  claim := .effect s_mitochondrialQualityControlFailure .neg (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 28190529, year := 2017, kind := .review, polarity := .supports, note := "Thus, impaired SIRT1 activity can cause mitochondrial dysfunction and autophagy/mitophagy inhibition, leading to accumulation of damaged mitochondria as well as Aβ plaques and Tau tangles." }
  ]

def st_mitochondrialQualityControlFailure_memoryLoss : Statement where
  id := "st_mitochondrialQualityControlFailure_memoryLoss"
  text := "autophagy of mitochondrion lowers memory impairment"
  claim := .effect s_mitochondrialQualityControlFailure .neg (.phenotype p_memoryLoss)
  evidence := [
    { pmid := 30742114, year := 2019, kind := .mechanistic, polarity := .supports, note := "Here we propose that defective mitophagy induces the accumulation of dysfunctional mitochondria, thereby promoting AD pathology and memory loss, and suggest that it is a target for drug therapy." }
  ]

def st_mitochondrialQualityControlFailure_neuroinflammation : Statement where
  id := "st_mitochondrialQualityControlFailure_neuroinflammation"
  text := "autophagy of mitochondrion lowers neuroinflammation"
  claim := .effect s_mitochondrialQualityControlFailure .neg (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 30742114, year := 2019, kind := .mechanistic, polarity := .supports, note := "Mitophagy defects lead to the accumulation of damaged mitochondria, energy deprivation, inflammation, and eventually neuronal loss2,11,12,21." },
    { pmid := 39220869, year := 2024, kind := .review, polarity := .supports, note := "Conversely, impaired mitophagy may activate the cGAS-STING pathway, leading to chronic neuroinflammation." }
  ]

def st_vascularDysfunction_amyloidPlaqueFormation : Statement where
  id := "st_vascularDysfunction_amyloidPlaqueFormation"
  text := "vascular dysfunction raises amyloid plaque formation"
  claim := .effect s_vascularDysfunction .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 19742193, year := 2009, kind := .review, polarity := .supports, note := "Vascular hypothesis is also proposed for AD and it concludes that advancing age and the presence of vascular risk factors create a Critically Attained Threshold of Cerebral Hypoperfusion (CATCH) which leads to cellular and subcellular pathology involving protein synthesis, development of plaques, inflammatory response, and synaptic damage leading to the manifestations of AD." },
    { pmid := 32885025, year := 2020, kind := .review, polarity := .refutes, note := "Imaging studies in humans, however, support a role for amyloid deposition, causing rather than being a result of cerebral hypoperfusion." },
    { pmid := 33557692, year := 2021, kind := .review, polarity := .supports, note := "In contrast, the two-hit vascular hypothesis suggests that early vascular damage leads to increased accumulation of Aβ deposits in the brain." }
  ]

def st_vascularDysfunction_synapticDysfunction : Statement where
  id := "st_vascularDysfunction_synapticDysfunction"
  text := "vascular dysfunction raises synaptic dysfunction"
  claim := .effect s_vascularDysfunction .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 29377008, year := 2018, kind := .review, polarity := .supports, note := "The pathogenic mechanisms by which BBB breakdown leads to neuronal injury, synaptic dysfunction, loss of neuronal connectivity and neurodegeneration are described." },
    { pmid := 33670754, year := 2021, kind := .review, polarity := .supports, note := "Defective signaling leads to BBB disruption, a decrease in CBF, and hypoxia, which in turn triggers neuronal and synaptic dysfunction (Figure 3, step 2b) [102]." },
    { pmid := 35382554, year := 2022, kind := .mechanistic, polarity := .supports, note := "Furthermore, the initial endothelial damage provokes chronic reduction of cerebral blood flow, blood-brain barrier leakage, microbleeds, tau hyperphosphorylation, synaptic loss, and cognitive impairment in endothelial-specific BACE1 transgenic mice." }
  ]

def st_glymphaticClearanceFailure_amyloidPlaqueFormation : Statement where
  id := "st_glymphaticClearanceFailure_amyloidPlaqueFormation"
  text := "glymphatic clearance failure raises amyloid plaque formation"
  claim := .effect s_glymphaticClearanceFailure .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 35356146, year := 2021, kind := .observational, polarity := .supports, note := "This finding provides indirect evidence that amyloid deposition as a result of disrupted glymphatic clearance might contribute to cognitive decline in RBD." },
    { pmid := 39747869, year := 2025, kind := .mechanistic, polarity := .supports, note := "The glymphatic drainage has been found to be suppressed in the early stages of AD, contributing to Aβ plaque accumulation and memory deficits in mouse models of AD pathology21,22." }
  ]

def st_autophagyLysosomalDysfunction_amyloidPlaqueFormation : Statement where
  id := "st_autophagyLysosomalDysfunction_amyloidPlaqueFormation"
  text := "autophagy-lysosomal dysfunction raises amyloid plaque formation"
  claim := .effect s_autophagyLysosomalDysfunction .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 31257024, year := 2019, kind := .mechanistic, polarity := .refutes, note := "Mice that are autophagy-deficient (5xFAD, FIP200, LysM- or MG-cre+) displayed no differences in Aβ deposition when compared to LysM- or MG-cre− littermates (Fig. 1A-D)." },
    { pmid := 39259382, year := 2024, kind := .review, polarity := .supports, note := "In AD, an imbalance between heightened autophagy induction and diminished lysosomal function in highly vulnerable pyramidal neuron populations yields an intracellular lysosomal build-up of undegraded substrates, including APP-βCTF, an inhibitor of lysosomal acidification, and membrane-damaging Aβ peptide. In the most compromised of these neurons, β-amyloid accumulates intraneuronally in plaque-like aggregates that become extracellular senile plaques when these neurons die, reflecting an 'inside-out' origin of amyloid plaques seen in human AD brain and in mouse models of AD pathology." },
    { pmid := 40719096, year := 2025, kind := .mechanistic, polarity := .supports, note := "Recent studies have shown that lysosomal acidification disorders induce the autophagic accumulation of Aβ in neurons, which produces PANTHOS (poisonous anthos (flower)), and is followed by changes in lysosomal membrane permeability, cathepsin release, lysosomal cell death, and subsequent extracellular release of Aβ culminating in extracellular plaque formation." }
  ]

def st_autophagyLysosomalDysfunction_neurofibrillaryTangleFormation : Statement where
  id := "st_autophagyLysosomalDysfunction_neurofibrillaryTangleFormation"
  text := "autophagy-lysosomal dysfunction raises neurofibrillary tangle formation"
  claim := .effect s_autophagyLysosomalDysfunction .pos (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 28190529, year := 2017, kind := .review, polarity := .supports, note := "Thus, impaired SIRT1 activity can cause mitochondrial dysfunction and autophagy/mitophagy inhibition, leading to accumulation of damaged mitochondria as well as Aβ plaques and Tau tangles." }
  ]

def st_hsv1ReactivationInRORBGlutamatergicNeurons_synapticDysfunction : Statement where
  id := "st_hsv1ReactivationInRORBGlutamatergicNeurons_synapticDysfunction"
  text := "hsv-1 reactivation in rorb+ glutamatergic neurons raises synaptic dysfunction"
  claim := .effect s_hsv1ReactivationInRORBGlutamatergicNeurons .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 28717130, year := 2017, kind := .observational, polarity := .supports, note := "Thus, infection of neuronal cells by HSV-1 induces the synthesis and processing of β-amyloid, oxidative stress and synaptic dysfunction25–29." },
    { pmid := 29559905, year := 2018, kind := .review, polarity := .supports, note := "HSV-1 causes additional AD pathologies through mechanisms that promote neuroinflammation, oxidative stress, mitochondrial damage, synaptic dysfunction, and neuronal apoptosis." },
    { pmid := 38819045, year := 2025, kind := .review, polarity := .supports, note := "In fact, Anakinra did not significantly affect HSV-1 titer in the supernatants of infected cultured murine neurons (Li Puma et al., 2023), thus indicating that IL-1β is a major determinant of HSV-1-induced synaptic dysfunction (Figure 1)." },
    { pmid := 41243027, year := 2025, kind := .review, polarity := .supports, note := "The cytokine IL-1β may be crucial to these outcomes, as repeated HSV-1 reactivations induced increases in IL-1β, which impaired cognitive performances, affected hippocampal synaptic plasticity, and reduced expression of pre- and post-synaptic proteins." },
    { pmid := 41498633, year := 2026, kind := .review, polarity := .supports, note := "HSV-1 induces synaptic damage through two mechanisms." },
    { pmid := 41721402, year := 2026, kind := .inVitro, polarity := .supports, note := "Finally, by exploiting organotypic hippocampal slices as an ex vivo model of HSV-1 brain infection, we confirmed that the virus triggers microglial pruning of synapses by activating the C3-dependent pathway, which results in excitatory synaptic signalling alteration." },
    { pmid := 42500662, year := 2026, kind := .review, polarity := .supports, note := "HSV-1 has been found to induce the accumulation of Aβ in mouse cortical neurons resulting in synaptic dysfunction (76)." },
    { pmid := 42628844, year := 2026, kind := .review, polarity := .supports, note := "Mechanistic studies employing animal models and cell cultures have shown that HSV-1 infection can facilitate the aberrant aggregation of β-amyloid and tau proteins, activate microglia, induce neuroinflammatory responses, and reduce synaptic plasticity and neuronal viability (Bruno et al., 2023; Levine et al., 2023; Zhu and Viejo-Borbolla, 2021)." }
  ]

-- st_intercellularTauTransmissionViaExtracellularVesicles_neurofibrillaryTangleFormation: no sound quote, no statement.

def st_parp1MediatedParthanatos_neuroinflammation : Statement where
  id := "st_parp1MediatedParthanatos_neuroinflammation"
  text := "parp1-mediated parthanatos raises neuroinflammation"
  claim := .effect s_parp1MediatedParthanatos .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 38552851, year := 2024, kind := .review, polarity := .supports, note := "Parthanatos triggers the activation and recruitment of microglia and astrocytes, playing a significant role in neuroinflammation through pathways such as cGAS/STING/NLRP3 and the activation of the AIM2-ASC inflammasome." },
    { pmid := 39980662, year := 2025, kind := .mechanistic, polarity := .supports, note := "PARP-1-induced parthanatos contributes to neurodegenerative disorders by upregulating inflammatory mediators, including TNF-α and iNOS, exacerbating inflammation [43]." },
    { pmid := 41904723, year := 2026, kind := .review, polarity := .supports, note := "Parthanatos contributes to neuroinflammatory responses that facilitate AD progression by activating microglia and astrocytes and by engaging DNA-sensor signaling pathways [156]." },
    { pmid := 41964970, year := 2026, kind := .review, polarity := .supports, note := "During PARthanatos, released PAR polymers function as DAMPs, triggering microglial activation and pyroptosis in nearby neurons [105]." },
    { pmid := 42180530, year := 2026, kind := .review, polarity := .supports, note := "The parthanatos-mediated neuroinflammatory cascade orchestrates glial recruitment to pathological loci characterized by oxidative damage and proteopathic stress." },
    { pmid := 43017785, year := 2026, kind := .review, polarity := .supports, note := "In turn, parthanatos promotes the release of damage-associated signals that activate microglia and astrocytes, thereby amplifying neuroinflammation [123–127]." }
  ]

def st_parp1MediatedParthanatos_oxidativeStress : Statement where
  id := "st_parp1MediatedParthanatos_oxidativeStress"
  text := "parp1-mediated parthanatos raises oxidative stress"
  claim := .effect s_parp1MediatedParthanatos .pos (.phenotype s_oxidativeStress)
  evidence := [
    { pmid := 40389413, year := 2025, kind := .inVitro, polarity := .supports, note := "Finally, we investigated whether the inhibition of parthanatos with olaparib or DFP would rescue MNU-induced oxidative stress and cell death in retinal explants (Fig. 6e). We observed that, as in cells, DFP and olaparib decrease the oxidative stress induced by MNU in the retinas (Fig. 6f, g), and also, DFP decreases inflammation determined with GFAP staining (Fig. 6h)." }
  ]

-- st_parp1MediatedParthanatos_mitochondrialQualityControlFailure: no sound quote, no statement.

def st_adaptiveImmuneTCellResponseToTauPathology_synapticDysfunction : Statement where
  id := "st_adaptiveImmuneTCellResponseToTauPathology_synapticDysfunction"
  text := "adaptive immune t cell response to tau pathology raises synaptic dysfunction"
  claim := .effect s_adaptiveImmuneTCellResponseToTauPathology .pos (.phenotype s_synapticDysfunction)
  evidence := [
    { pmid := 41957675, year := 2026, kind := .review, polarity := .supports, note := "In mouse models of neurodegenerative disease, T-cells recruited by microglia are located near p-tau pathology promoting glial inflammation [22, 50], synaptic dysfunction [27], and neuronal loss [22]." }
  ]

def st_muscarinicM1ReceptorSignalingLoss_amyloidPlaqueFormation : Statement where
  id := "st_muscarinicM1ReceptorSignalingLoss_amyloidPlaqueFormation"
  text := "muscarinic m1 receptor signaling loss raises amyloid plaque formation"
  claim := .effect s_muscarinicM1ReceptorSignalingLoss .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 21704011, year := 2011, kind := .mechanistic, polarity := .supports, note := "Ablating the M(1)R increased plaque and tangle levels in the brains of 3xTgAD mice and elevated cerebrovascular deposition of fibrillar Aβ in Tg-SwDI mice." }
  ]

def st_muscarinicM1ReceptorSignalingLoss_neurofibrillaryTangleFormation : Statement where
  id := "st_muscarinicM1ReceptorSignalingLoss_neurofibrillaryTangleFormation"
  text := "muscarinic m1 receptor signaling loss raises neurofibrillary tangle formation"
  claim := .effect s_muscarinicM1ReceptorSignalingLoss .pos (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 21704011, year := 2011, kind := .mechanistic, polarity := .supports, note := "Ablating the M(1)R increased plaque and tangle levels in the brains of 3xTgAD mice and elevated cerebrovascular deposition of fibrillar Aβ in Tg-SwDI mice." },
    { pmid := 32329686, year := 2020, kind := .review, polarity := .supports, note := "On the other hand, loss of M1 mAChRs in transgenic mouse models of AD caused an increase in plaque and tangle levels and activation of tau kinase GSK3β." }
  ]

-- st_basalForebrainCholinergicNeuronDegeneration_muscarinicM1ReceptorSignalingLoss: no sound quote, no statement.

def st_basalForebrainCholinergicNeuronDegeneration_corticalAndEntorhinalNeuronalLoss : Statement where
  id := "st_basalForebrainCholinergicNeuronDegeneration_corticalAndEntorhinalNeuronalLoss"
  text := "synaptic transmission, cholinergic lowers cortical and entorhinal neuronal loss"
  claim := .effect s_basalForebrainCholinergicNeuronDegeneration .neg (.process s_corticalAndEntorhinalNeuronalLoss)
  evidence := [
    { pmid := 32203580, year := 2020, kind := .observational, polarity := .supports, note := "Our findings suggest that degeneration of the basal forebrain cholinergic projection system is a robust and reliable upstream event of entorhinal and neocortical degeneration, calling into question a prevailing view of Alzheimer's disease pathogenesis." }
  ]

def st_basalForebrainCholinergicNeuronDegeneration_memoryLoss : Statement where
  id := "st_basalForebrainCholinergicNeuronDegeneration_memoryLoss"
  text := "synaptic transmission, cholinergic lowers memory impairment"
  claim := .effect s_basalForebrainCholinergicNeuronDegeneration .neg (.phenotype p_memoryLoss)
  evidence := [
    { pmid := 30853882, year := 2019, kind := .review, polarity := .supports, note := "Profound and early basal forebrain cholinergic neuron (BFCN) degeneration is a hallmark of Alzheimer's disease (AD). Loss of synapses between basal forebrain and hippocampal and cortical target tissue correlates highly with the degree of dementia and is thought to be a major contributor to memory loss." },
    { pmid := 41096819, year := 2025, kind := .mechanistic, polarity := .refutes, note := "We found here that lesioning the p75NTR-expressing subpopulation of cerebellar Purkinje cells or the cholinergic neurons in the BF by direct intraparenchymal injections of the 192 IgG-saporin toxin into either target did not affect the animals’ ability to perform in the reference memory version of the Morris water maze, where the spatial relationship between the platform location and the external cues remain constant throughout the testing period." }
  ]

def st_corticalAndEntorhinalNeuronalLoss_memoryLoss : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_memoryLoss"
  text := "cortical and entorhinal neuronal loss raises memory impairment"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_memoryLoss)
  evidence := [
    { pmid := 22078174, year := 2011, kind := .review, polarity := .supports, note := "The striking impairment in episodic memory now considered to be the cognitive hallmark of AD is thought to result from the pathological alterations (including synaptic dysfunction, neuronal loss and presence of neurofibrillary tangles and neuritic plaques) that are seen in medial temporal lobe regions early in the course of disease (Hyman et al., 1984; Selkoe, 2005). These alterations are particularly evident in the entorhinal cortex and CA1 region of the hippocampus (Gomez-Isla et al., 1996), brain regions critical for normal memory (Squire & Zola, 1996)." }
  ]

-- st_complementMediatedMicroglialSynapseElimination_synapticDysfunction: no sound quote, no statement.

def st_neuronalEndosomalLysosomalAcidificationFailure_amyloidPlaqueFormation : Statement where
  id := "st_neuronalEndosomalLysosomalAcidificationFailure_amyloidPlaqueFormation"
  text := "neuronal endosomal-lysosomal acidification failure raises amyloid plaque formation"
  claim := .effect s_neuronalEndosomalLysosomalAcidificationFailure .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 37482676, year := 2023, kind := .review, polarity := .supports, note := "This schematic representation presents the new suggested sequence of events initiated by lysosomal deacidification leading to amyloid deposition." },
    { pmid := 40719096, year := 2025, kind := .mechanistic, polarity := .supports, note := "Recent studies have shown that lysosomal acidification disorders induce the autophagic accumulation of Aβ in neurons, which produces PANTHOS (poisonous anthos (flower)), and is followed by changes in lysosomal membrane permeability, cathepsin release, lysosomal cell death, and subsequent extracellular release of Aβ culminating in extracellular plaque formation." }
  ]

def st_neuronalEndosomalLysosomalAcidificationFailure_autophagyLysosomalDysfunction : Statement where
  id := "st_neuronalEndosomalLysosomalAcidificationFailure_autophagyLysosomalDysfunction"
  text := "neuronal endosomal-lysosomal acidification failure raises autophagy-lysosomal dysfunction"
  claim := .effect s_neuronalEndosomalLysosomalAcidificationFailure .pos (.phenotype s_autophagyLysosomalDysfunction)
  evidence := [
    { pmid := 27197071, year := 2016, kind := .review, polarity := .supports, note := "Correcting the pH deficit in these cells with lysosomally-targeted acidic nanoparticles reverses all aspects of lysosome and autophagy dysfunction (Lee et al., 2015)." },
    { pmid := 35947489, year := 2022, kind := .mechanistic, polarity := .supports, note := "We discovered that autophagy dysfunction in these models arises from exceptionally early failure of autolysosome/lysosome acidification, which then drives downstream AD pathogenesis." },
    { pmid := 36843263, year := 2023, kind := .inVitro, polarity := .refutes, note := "It is interesting to note that ATP6V0C-depletion impairs endolysosomal acidification, but additional Aβ burden is required to cause cell death and proteolytic defects." },
    { pmid := 37494443, year := 2023, kind := .inVitro, polarity := .supports, note := "Lysosomal pH was significantly increased in DS fibroblasts compared to control (2N) (Fig. 1A). Consequently, the activity of the lysosomal hydrolase, cathepsin D (CTSD), is impaired in DS fibroblasts (5)." },
    { pmid := 39259382, year := 2024, kind := .review, polarity := .supports, note := "Particularly influential to the autophagy pathway decline in aging cells of lower species [30] and likely also mammals [24] is progressive lysosomal dysfunction tied to failing lumenal acidification [230]." }
  ]

-- st_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons_neurofibrillaryTangleFormation: no sound quote, no statement.

def st_necroptoticNeuronalDeath_neuroinflammation : Statement where
  id := "st_necroptoticNeuronalDeath_neuroinflammation"
  text := "necroptotic neuronal death raises neuroinflammation"
  claim := .effect s_necroptoticNeuronalDeath .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 30467385, year := 2019, kind := .review, polarity := .supports, note := "Necroptosis promotes further cell death and neuroinflammation in the pathogenesis of several neurodegenerative diseases, including multiple sclerosis, amyotrophic lateral sclerosis, Parkinson disease and Alzheimer disease." },
    { pmid := 31048504, year := 2019, kind := .review, polarity := .supports, note := "Neurons with damaged mitochondria and lysosomes may undergo necroptosis. In turn, necroptosis of either oligodendrocytes or neurons promotes inflammation by driving the cell-autonomous expression of proinflammatory cytokines in microglia as well as by releasing of the cellular content from necrotic cells (including DAMPs) into the CNS." }
  ]

-- st_necroptoticNeuronalDeath_corticalAndEntorhinalNeuronalLoss: no sound quote, no statement.

def st_senescentCellAccumulation_neurofibrillaryTangleFormation : Statement where
  id := "st_senescentCellAccumulation_neurofibrillaryTangleFormation"
  text := "senescent cell accumulation raises neurofibrillary tangle formation"
  claim := .effect s_senescentCellAccumulation .pos (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 30232451, year := 2018, kind := .mechanistic, polarity := .supports, note := "Collectively, these results indicate that senescent cell accumulation promotes the formation of hyperphosphorylated tau aggregates." },
    { pmid := 35216123, year := 2022, kind := .review, polarity := .supports, note := "It is worth mentioning that a recent study showed that genetic or pharmacological removal of senescent cells alleviated gliosis and cognitive deficit and also diminished NFT in a well-characterized tauopathy mouse model, PS19 mice, suggesting that cell senescence, in turn, facilitates tauopathy, forming a vicious cycle [24]." }
  ]

def st_senescentCellAccumulation_neuroinflammation : Statement where
  id := "st_senescentCellAccumulation_neuroinflammation"
  text := "senescent cell accumulation raises neuroinflammation"
  claim := .effect s_senescentCellAccumulation .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 30936558, year := 2019, kind := .mechanistic, polarity := .supports, note := "Senolytic treatment of AD mice selectively removed senescent cells from the plaque environment, reduced neuroinflammation, lessened Aβ load, and ameliorated cognitive deficits. Our findings suggest a role for Aβ-induced OPC cell senescence in neuroinflammation and cognitive deficits in AD, and a potential therapeutic benefit of senolytic treatments." },
    { pmid := 41006208, year := 2025, kind := .observational, polarity := .supports, note := "The accumulation of senescent cells, which undergo stable cell cycle arrest and produce a distinct senescence-associated secretory phenotype (SASP), has been reported in age-related diseases, where they actively promote low-grade tissue inflammation and further disruption of tissue homeostasis9." }
  ]

def st_oligodendrocyteAndMyelinDysfunction_amyloidPlaqueFormation : Statement where
  id := "st_oligodendrocyteAndMyelinDysfunction_amyloidPlaqueFormation"
  text := "oligodendrocyte and myelin dysfunction raises amyloid plaque formation"
  claim := .effect s_oligodendrocyteAndMyelinDysfunction .pos (.phenotype s_amyloidPlaqueFormation)
  evidence := [
    { pmid := 37258678, year := 2023, kind := .mechanistic, polarity := .supports, note := "Here we identify genetic pathways of myelin dysfunction and demyelinating injuries as potent drivers of amyloid deposition in mouse models of AD." },
    { pmid := 39103558, year := 2024, kind := .mechanistic, polarity := .supports, note := "We also recently showed that OL dysfunction drives neuronal amyloid deposition in AD mouse models9." },
    { pmid := 41024223, year := 2025, kind := .review, polarity := .supports, note := "This demyelination process has also been implicated as a source of amyloid deposition. Myelin dysfunction causes the accumulation of the Aβ-producing machinery within axonal swellings and increases the cleavage of cortical amyloid precursor protein [113]." }
  ]

-- st_microglialLipidDropletAccumulation_neurofibrillaryTangleFormation: no sound quote, no statement.

def st_microglialLipidDropletAccumulation_neuroinflammation : Statement where
  id := "st_microglialLipidDropletAccumulation_neuroinflammation"
  text := "microglial lipid droplet accumulation raises neuroinflammation"
  claim := .effect s_microglialLipidDropletAccumulation .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 37204119, year := 2023, kind := .mechanistic, polarity := .supports, note := "Julia et al. reported that a buildup of microglial LDs in aging brain induced production of ROS and proinflammatory cytokines, but provided no mechanistic basis for this observation [25]." },
    { pmid := 38657612, year := 2024, kind := .mechanistic, polarity := .supports, note := "Consistent with these findings, our study provides evidence that glial LD burden contributes to neuroinflammation and neurotoxicity in tauopathy brains, aligning with recent reports 41,42." },
    { pmid := 39252446, year := 2024, kind := .mechanistic, polarity := .supports, note := "Lipid droplet (LD) accumulation in microglia results in a dysfunctional and pro-inflammatory state in the aged brain and worsens the outcome of neuroinflammatory and neurodegenerative diseases." },
    { pmid := 41318530, year := 2025, kind := .review, polarity := .supports, note := "LDs accumulation in male microglia impairs tau clearance and exacerbates tauopathy and neuroinflammation, highlighting microglial LDs as key modulators of disease progression37." }
  ]

def st_interneuronDysfunctionAndNetworkHypersynchrony_memoryLoss : Statement where
  id := "st_interneuronDysfunctionAndNetworkHypersynchrony_memoryLoss"
  text := "interneuron dysfunction and network hypersynchrony raises memory impairment"
  claim := .effect s_interneuronDysfunctionAndNetworkHypersynchrony .pos (.phenotype p_memoryLoss)
  evidence := [
    { pmid := 22541439, year := 2012, kind := .mechanistic, polarity := .supports, note := "We conclude that reduced Nav1.1 levels and PV cell dysfunction critically contribute to abnormalities in oscillatory rhythms, network synchrony, and memory in hAPP mice and possibly in AD." },
    { pmid := 38791587, year := 2024, kind := .review, polarity := .supports, note := "Evidence specifically implicating PV+ interneuron dysfunction as a key pathogenic mechanism in AD-associated memory impairment has been provided from several animal and human studies." }
  ]

def st_interneuronDysfunctionAndNetworkHypersynchrony_seizures : Statement where
  id := "st_interneuronDysfunctionAndNetworkHypersynchrony_seizures"
  text := "interneuron dysfunction and network hypersynchrony raises seizure"
  claim := .effect s_interneuronDysfunctionAndNetworkHypersynchrony .pos (.phenotype p_seizures)
  evidence := [
    { pmid := 38791587, year := 2024, kind := .review, polarity := .supports, note := "One of the proposed mechanisms of epileptogenesis in AD is selective impairment of GABAergic interneurons in the hippocampus and parietal cortex [40]." },
    { pmid := 41325895, year := 2026, kind := .review, polarity := .supports, note := "Parallels with mTLE, where similar IN and dopaminergic deficits precipitate seizures, provide a mechanistic framework for interpreting EEG abnormalities and seizure susceptibility in prodromal AD." },
    { pmid := 42690681, year := 2026, kind := .mechanistic, polarity := .supports, note := "Together, these findings indicate that impaired inhibitory interneuron function may destabilize CTC oscillations and contribute to the epileptogenesis of absence seizures." }
  ]

def st_tauInducedNucleocytoplasmicTransportFailure_neurofibrillaryTangleFormation : Statement where
  id := "st_tauInducedNucleocytoplasmicTransportFailure_neurofibrillaryTangleFormation"
  text := "nucleocytoplasmic transport lowers neurofibrillary tangle formation"
  claim := .effect s_tauInducedNucleocytoplasmicTransportFailure .neg (.phenotype s_neurofibrillaryTangleFormation)
  evidence := [
    { pmid := 32086712, year := 2020, kind := .review, polarity := .supports, note := "One common theme in neurodegeneration is the cytoplasmic aggregation of proteins, including nuclear RNA binding proteins, repeat expansion associated gene products, and tau. These cytoplasmic aggregations are partly a consequence of failed nucleocytoplasmic transport machinery, but can also further disrupt transport, creating cyclical feed-forward mechanisms that exacerbate neurodegeneration." },
    { pmid := 34502116, year := 2021, kind := .review, polarity := .supports, note := "Upon interaction with hyperphosphorylated tau, NUP98 becomes mislocalized to the cytoplasm and promotes tau aggregation into NFT." },
    { pmid := 34535174, year := 2021, kind := .review, polarity := .supports, note := "NPC components are found mislocalized to the cytoplasm, interacting with neurofibrillary tangles (NFTs), leading to accelerated phosphorylated tau aggregation and eventually impaired nucleoplasmic transport." },
    { pmid := 36978103, year := 2023, kind := .review, polarity := .supports, note := "Hyp-tau localizes also near NPCs, releasing NUP98 in the cytoplasm and further compromising NPCs function. The release of NUP98, accelerates hyp-tau aggregation." },
    { pmid := 39135336, year := 2024, kind := .review, polarity := .supports, note := "They also discovered that cytoplasmic phospho-tau sequesters Nup98 into the cytoplasm and that Nup98 accumulates in the cell bodies of some neurons with tau tangles, promoting tau aggregation and filament assembly in vitro [177]." }
  ]

-- st_scarna13NuclearNcRNAUpregulation_neurofibrillaryTangleFormation: no sound quote, no statement.

-- st_brainNGlycanHyperglycosylation_memoryLoss: no sound quote, no statement.

def st_microMKKS63MicroproteinDepletion_microglialOxidativePhosphorylationFailure : Statement where
  id := "st_microMKKS63MicroproteinDepletion_microglialOxidativePhosphorylationFailure"
  text := "micro-mkks63 microprotein depletion raises microglial oxidative phosphorylation failure"
  claim := .effect s_microMKKS63MicroproteinDepletion .pos (.phenotype s_microglialOxidativePhosphorylationFailure)
  evidence := [
    { pmid := 42736449, year := 2026, kind := .inVitro, polarity := .supports, note := "A small ORF expressed by MKKS encodes a 63-amino-acid MP that is the locus's predominant translation product and is downregulated in AD; its loss impairs microglial mitochondrial respiration, implicating it in microglial bioenergetics." }
  ]

def st_adaptiveImmuneTCellResponseToTauPathology_neuroinflammation : Statement where
  id := "st_adaptiveImmuneTCellResponseToTauPathology_neuroinflammation"
  text := "adaptive immune t cell response to tau pathology raises neuroinflammation"
  claim := .effect s_adaptiveImmuneTCellResponseToTauPathology .pos (.phenotype s_neuroinflammation)
  evidence := [
    { pmid := 39985073, year := 2025, kind := .review, polarity := .supports, note := "In AD patients, BBB dysfunction facilitates the infiltration of peripheral immune cells, particularly CD8+ T cells, into the CNS, thereby exacerbating neuroinflammation and accelerating disease progression [17]." },
    { pmid := 40129145, year := 2025, kind := .review, polarity := .supports, note := "In these transgenic mouse models of tauopathy, the infiltration of CD8+ T cells into the hippocampus promotes neuroinflammation and contributes to cognitive decline, independent of impacts on tau protein deposition or phosphorylation [37]." },
    { pmid := 41695615, year := 2026, kind := .review, polarity := .refutes, note := "Conversely, genetic knockout of CD8+ T cells increased p-tau accumulation, reactive astrocytes, highly activated microglia, and neuronal injury in P301S mice [115]." },
    { pmid := 41957675, year := 2026, kind := .observational, polarity := .supports, note := "In mouse models of neurodegenerative disease, T-cells recruited by microglia are located near p-tau pathology promoting glial inflammation [22, 50], synaptic dysfunction [27], and neuronal loss [22]." },
    { pmid := 42464410, year := 2026, kind := .observational, polarity := .supports, note := "T-cell infiltration promoting astrocytosis, microgliosis and neurodegeneration has been reported in mouse models of tauopathy [16, 17] and the presence of T-cells in human post-mortem brain tissue from patients with Alzheimer’s disease (AD), frontotemporal lobar degeneration (FTLD), and dementia with Lewy bodies (DLB) [18–22]." },
    { pmid := 42992662, year := 2026, kind := .review, polarity := .supports, note := "52 Importantly, in the PS19 tauopathy model, T‐cell depletion reduced neuroinflammation, brain atrophy, and cognitive impairment, providing direct evidence that infiltrating T cells can contribute causally to tau‐associated neurodegeneration." }
  ]

def st_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons_corticalAndEntorhinalNeuronalLoss : Statement where
  id := "st_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons_corticalAndEntorhinalNeuronalLoss"
  text := "selective vulnerability of rorb+ entorhinal excitatory neurons raises cortical and entorhinal neuronal loss"
  claim := .effect s_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons .pos (.process s_corticalAndEntorhinalNeuronalLoss)
  evidence := [
    { pmid := 33432193, year := 2021, kind := .observational, polarity := .supports, note := "We identified RORB as a marker of selectively vulnerable excitatory neurons in the entorhinal cortex and subsequently validated their depletion and selective susceptibility to neurofibrillary inclusions during disease progression using quantitative neuropathological methods." },
    { pmid := 36046338, year := 2022, kind := .inVitro, polarity := .supports, note := "Of the many TFs identified, one stood out in the RELN7 cluster, namely RORB which has been recently identified as a marker for vulnerable EC excitatory neurons that are lost in AD (Leng et al., 2021)." },
    { pmid := 36447241, year := 2022, kind := .review, polarity := .supports, note := "Leng et al. [45] showed that RORB+ glutamatergic neurons are selectively depleted in the entorhinal cortex, but not in the superior frontal gyrus, evidence for layer- and subset-specific early-stage neurodegeneration in AD." },
    { pmid := 37198436, year := 2023, kind := .review, polarity := .supports, note := "In the caudal entorhinal cortex, specific excitatory neuron subpopulations expressing RORB were depleted during disease progression in AD." },
    { pmid := 39048816, year := 2024, kind := .observational, polarity := .supports, note := "We identified five excitatory neuron subtypes that were reduced in patients with AD (vulnerable subtypes) in the early-affected EC and HC1,17,18, including EC layer II (L2), RORB-positive L5 (AGBL1+GPC5+)19 and hippocampal CA1 subfield neurons20–23." },
    { pmid := 39435008, year := 2024, kind := .review, polarity := .supports, note := "During AD progression, RORB+ excitatory neurons in the EC are gradually depleted, as demonstrated in the reduction of RORB+ neurons in higher Braak stages [57], making RORB a promising marker for early AD detection." }
  ]

end BioLean.Diseases.Alzheimers
