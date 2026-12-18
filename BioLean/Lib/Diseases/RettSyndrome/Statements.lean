import BioLean
import BioLean.Lib.Diseases.RettSyndrome

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rett_syndrome/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RettSyndrome

def st_mecp2PathogenicVariants_lossOfMeCP2EpigeneticRegulation : Statement where
  id := "st_mecp2PathogenicVariants_lossOfMeCP2EpigeneticRegulation"
  text := "mecp2 pathogenic variants raises loss of mecp2 epigenetic regulation"
  claim := .effect s_mecp2PathogenicVariants .pos (.phenotype s_lossOfMeCP2EpigeneticRegulation)
  evidence := [
    { pmid := 23260135, year := 2012, kind := .review, polarity := .supports, note := "The Rett-syndrome-causing mutation R133C preferentially inhibits 5hmC binding." },
    { pmid := 40943197, year := 2025, kind := .review, polarity := .supports, note := "The R306C mutation disrupts NCoR–SMRT interaction despite intact DNA binding, leading to partial loss of repression." },
    { pmid := 41360929, year := 2025, kind := .inVitro, polarity := .supports, note := "Mutants P101H, R106W, and R168X exhibited HOI values comparable to untransfected myoblasts (8–10 × 10−5), consistent with impaired heterochromatin coalescence." },
    { pmid := 42103737, year := 2026, kind := .inVitro, polarity := .supports, note := "MECP2 mutations remodeled three-dimensional genome organization by disrupting chromatin compartmentalization, destabilizing topologically associated domain boundaries, and redistributing frequent interaction hotspots and super-hotspots linked to genes involved in development and chromatin remodeling." },
    { pmid := 42248459, year := 2026, kind := .review, polarity := .supports, note := "Rett-associated mutations segregate into mechanistic classes: mutations within the methyl-CpG-binding domain (R106W and T158M) weaken methylation-dependent recognition and reduce binding affinity, whereas C-terminal mutations (R270X and R306C) preserve high-affinity binding but diminish cooperative interactions consistent with impaired higher-order bridging." },
    { pmid := 42456200, year := 2026, kind := .observational, polarity := .supports, note := "The capacity of MECP2 to regulate both local and global gene expression is essential for neuronal health, as pathogenic mutations are clustered in regions that disrupt methyl binding, interaction with the nuclear receptor corepressor 1/silencing mediator of retinoic acid and thyroid hormone receptor complex (NCoR/SMRT), or the ability to associate with RNA polymerase II (RNAP II)." },
    { pmid := 42839907, year := 2026, kind := .review, polarity := .supports, note := "At the molecular level, RTT mutations disrupt MeCP2 co-factor binding, protein stability, PTMs, and transcriptional regulation (Lyst et al., 2013; Ebert et al., 2013; Yang et al., 2016; Sheikh et al., 2017; Tillotson and Bird, 2020)." }
  ]

def st_mecp2PathogenicVariants_variantDependentClinicalSeverity : Statement where
  id := "st_mecp2PathogenicVariants_variantDependentClinicalSeverity"
  text := "mecp2 pathogenic variants raises variant-dependent clinical severity"
  claim := .effect s_mecp2PathogenicVariants .pos (.phenotype s_variantDependentClinicalSeverity)
  evidence := [
    { pmid := 18337588, year := 2008, kind := .observational, polarity := .supports, note := "Participants with the R133C mutation are less severely affected than those with R168X or large DNA deletions (p < 0.05). Likewise, individuals with the R168X mutation are more severely affected than those with R294X and late carboxy-terminal truncating mutations (p < 0.05)." },
    { pmid := 25762136, year := 2015, kind := .mechanistic, polarity := .supports, note := "In addition, when comparing two disease-causing MeCP2 mutations (MeCP2-R270X and MeCP2-G273X) that differ in the rate and severity with which they cause disease, we find that the magnitude of length-dependent gene misregulation correlates with the severity of RTT phenotypes8 (Extended Data Fig. 2, Supplementary Discussion)." },
    { pmid := 41501636, year := 2026, kind := .observational, polarity := .supports, note := "Genotype influences clinical presentation. For example, variants such as Large Deletions, p.Arg168* and p.Arg270* are usually severe whereas C-terminal deletions, p.Arg133Cys, p.Arg306Cys and p.Arg294* are generally milder [4]." },
    { pmid := 41621618, year := 2026, kind := .review, polarity := .supports, note := "For example, the R133C and R306C mutations, along with late truncating mutations, present with milder symptoms, while early truncating mutations, such as R168X and R255X, result in more severe phenotypes (Yamashita et al., 2001; Leonard et al., 2003; Bebbington et al., 2008; Renieri et al., 2009; Cuddapah et al., 2014)." },
    { pmid := 42304351, year := 2026, kind := .review, polarity := .supports, note := "Generally, large deletions or early-truncating MECP2 mutations cause more severe phenotypes than missense or late-truncating mutations that partially preserve MeCP2 protein function [23, 24]. For instance, in contrast to patients with RTT carrying early-truncating mutations, those with the missense R306C mutation typically begin regressing only after 30 months of age and do not need assistance with ambulation [23]." },
    { pmid := 42456200, year := 2026, kind := .observational, polarity := .supports, note := "RTT is a heterogeneous disorder, where truncating mutations in MECP2 are predictive of more severe phenotypes than milder missense variants." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_dysregulatedNeuronalGeneExpression : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_dysregulatedNeuronalGeneExpression"
  text := "loss of mecp2 epigenetic regulation raises dysregulated neuronal gene expression"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype s_dysregulatedNeuronalGeneExpression)
  evidence := [
    { pmid := 18511691, year := 2008, kind := .mechanistic, polarity := .supports, note := "To explore the molecular mechanism(s) underlying these disorders, we examined gene expression patterns in the hypothalamus of mice that either lack or overexpress MeCP2. In both models, MeCP2 dysfunction induced changes in the expression levels of thousands of genes, but unexpectedly the majority of genes (approximately 85%) appeared to be activated by MeCP2." },
    { pmid := 40943197, year := 2025, kind := .review, polarity := .supports, note := "Alterations in the global chromatin state caused by MECP2 deficiency affect the expression patterns of crucial neuron-specific genes." },
    { pmid := 41039661, year := 2025, kind := .review, polarity := .supports, note := "RNA sequencing and proteomics approaches have revealed novel deficits in the cortex of Mecp2-deficient mice, identifying 391 significant, differentially expressed genes with 132 genes showing increased expression and 259 showing decreased expression [97]." },
    { pmid := 41920049, year := 2026, kind := .review, polarity := .supports, note := "On the other hand, cell‐type‐specific studies reveal that Mecp2 deficiency alters diverse gene sets in different neuronal populations suggesting that Mecp2's molecular role is highly context‐dependent." },
    { pmid := 42268975, year := 2026, kind := .mechanistic, polarity := .supports, note := "Our snRNA-seq studies uncovered a particular subcluster of INs that displayed ~three to four times more significant transcriptional changes upon loss of Mecp2 compared to other IN populations." },
    { pmid := 42453989, year := 2026, kind := .review, polarity := .supports, note := "In stark contrast, the central nervous system is acutely vulnerable to its loss because mature neurons demand exceptionally high levels of MeCP2 for complex gene regulation (Chen et al., 2001). Consequently, Its deficiency does not kill neurons but rather disrupts the precise “fine-tuning” of gene expression required for synaptic maturation and plasticity (Chahrour and Zoghbi, 2007)." },
    { pmid := 42839907, year := 2026, kind := .review, polarity := .supports, note := "Using RNA immunoprecipitation sequencing (RIP-seq) in mouse primary cortical neurons, numerous miRNAs were identified. In the Mecp2 null mouse setting, these miRNAs demonstrated significant target gene downregulation, suggesting that MeCP2-miRNA binding may indirectly upregulate miRNA target gene expression (Khan et al., 2017)." },
    { pmid := 42882499, year := 2026, kind := .review, polarity := .supports, note := "Interestingly, a study found that the mRNA transcript and protein levels of KIRREL2, KIRREL3 and CNTN4 were increased in MeCP2-deficient olfactory sensory neurons (Table 2) [307]." },
    { pmid := 43075301, year := 2026, kind := .review, polarity := .supports, note := "MeCP2 is also required for synaptic scaling down: activity elevation normally raises MeCP2 and its binding at the GluR2 promoter, reducing GluR2 expression and mEPSC amplitude, and this was abolished by MeCP2 knockdown or deletion (Qiu et al., 2012)." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_nonCellAutonomousGlialInjuryOfNeurons : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_nonCellAutonomousGlialInjuryOfNeurons"
  text := "loss of mecp2 epigenetic regulation raises non-cell-autonomous glial injury of neurons"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype s_nonCellAutonomousGlialInjuryOfNeurons)
  evidence := [
    { pmid := 29046627, year := 2017, kind := .review, polarity := .supports, note := "MeCP2 deficiency in astrocytes impacts the expression of glial intermediate filament proteins such as fibrillary acidic protein (GFAP) and S100 and induces neuron toxicity by disturbing glutamate metabolism or enhancing microtubule instability." },
    { pmid := 40378493, year := 2025, kind := .review, polarity := .supports, note := "Studies reveal that MECP2 deficient astrocytes secrete abnormal factors that impair neuronal growth and synaptic function." },
    { pmid := 40427641, year := 2025, kind := .mechanistic, polarity := .supports, note := "However, in vitro evidence indicates that Mecp2 deficiency in glia may also contribute to brain dysfunction. Mecp2-deficient microglia cause dendritic and synaptic damage mediated by elevated glutamate (Glu) release [55]." },
    { pmid := 41039661, year := 2025, kind := .review, polarity := .supports, note := "When wild-type neurons were cultured with mitochondria from MeCP2-deficient astrocytes, they began to show the same deficiencies as the MeCP2-deficient neurons [88,89]." },
    { pmid := 42304351, year := 2026, kind := .review, polarity := .supports, note := "Finally, increased glutamate release by Mecp2−/y microglia has been shown to have dendritotoxic and synaptotoxic effects on wildtype neurons [48]." },
    { pmid := 42375118, year := 2026, kind := .inVitro, polarity := .supports, note := "Astrocyte conditioned media (ACM) from Mecp2‐null astrocytes leads to reduced neuronal size and complexity of both mouse and human‐derived neurons and alters synaptic development (Ballas et al. 2009; Caldwell et al. 2022; Williams et al. 2014), and Mecp2‐null astrocytes lead to distinct transcriptional changes in wildtype neurons (Albizzati et al. 2024)." },
    { pmid := 42882499, year := 2026, kind := .review, polarity := .supports, note := "Importantly, the expression of MeCP2 in glial cells, including astrocytes and microglia, is required for correct neuronal development and function [269,271,282]. Indeed, glial cells are recognized to contribute to the pathogenesis of Rett syndrome through causing neuronal dysfunction in a non-cell autonomous manner, as reviewed in [283]." }
  ]

def st_dysregulatedNeuronalGeneExpression_reducedSynapseAndDendriticSpineDensity : Statement where
  id := "st_dysregulatedNeuronalGeneExpression_reducedSynapseAndDendriticSpineDensity"
  text := "dysregulated neuronal gene expression raises reduced synapse and dendritic spine density"
  claim := .effect s_dysregulatedNeuronalGeneExpression .pos (.phenotype s_reducedSynapseAndDendriticSpineDensity)
  evidence := [
    { pmid := 40943197, year := 2025, kind := .review, polarity := .supports, note := "In both patients with Rett syndrome and Mecp2-deficient mice, FXYD1 is overexpressed in the prefrontal cortex, which reduced dendritic arborization and spine formation, decreased Na+-K+ ATPase activity, disrupted potassium homeostasis, and caused abnormal neuronal activity [149]." },
    { pmid := 42453989, year := 2026, kind := .review, polarity := .supports, note := "In RTT, this dynamic transactivation is uncoupled; mutant MeCP2 fails to respond to these physiological signals, leaving the Bdnf gene locked in a repressed state. In RTT, BDNF levels are consequently chronically low, leading to dendritic atrophy and reduced synaptic connectivity (Larimore et al., 2009)." },
    { pmid := 43027791, year := 2026, kind := .review, polarity := .supports, note := "Appropriate miR-34a activity contributes to neurite extension and neuronal maturation, whereas excessive expression can impair differentiation, reduce synaptic proteins, and decrease dendritic complexity [42,43,47,50]." }
  ]

def st_dysregulatedNeuronalGeneExpression_reducedNeuronalSomaSize : Statement where
  id := "st_dysregulatedNeuronalGeneExpression_reducedNeuronalSomaSize"
  text := "dysregulated neuronal gene expression raises reduced neuronal soma size"
  claim := .effect s_dysregulatedNeuronalGeneExpression .pos (.phenotype s_reducedNeuronalSomaSize)
  evidence := [
    { pmid := 16446138, year := 2006, kind := .mechanistic, polarity := .supports, note := "We examined Bdnf conditional mutant mice for RTT-relevant pathologies and observed that loss of BDNF caused smaller brain size, smaller CA2 neurons, smaller glomerulus size, and a characteristic hindlimb-clasping phenotype." },
    { pmid := 27781091, year := 2016, kind := .mechanistic, polarity := .supports, note := "Here we report that downregulation of rictor and alteration of the mTOR signaling pathway in the Mecp2 A140V brain represents a key element linking MeCP2 mutation to reduced neuronal size." }
  ]

def st_dysregulatedNeuronalGeneExpression_corticalExcitationInhibitionImbalance : Statement where
  id := "st_dysregulatedNeuronalGeneExpression_corticalExcitationInhibitionImbalance"
  text := "dysregulated neuronal gene expression raises cortical excitation/inhibition imbalance"
  claim := .effect s_dysregulatedNeuronalGeneExpression .pos (.phenotype s_corticalExcitationInhibitionImbalance)
  evidence := [
    { pmid := 41135097, year := 2026, kind := .review, polarity := .supports, note := "Mechanistic analyses reveal significantly decreased expression levels of rate-limiting enzymes for GABA synthesis (GAD1/GAD2), leading to impaired differentiation and reduced populations of GABAergic neurons. These developmental defects in inhibitory circuitry likely disrupt cortical excitation/inhibition (E/I) balance, forming the pathological basis of epileptiform network abnormalities." },
    { pmid := 41980938, year := 2026, kind := .inVitro, polarity := .supports, note := "Schematic of MeCP2[V247X] cortical organoids illustrating altered excitatory–inhibitory (E/I) balance and synaptic organization. Excitatory and inhibitory neurons form structured lattice-like networks along with dysregulation of neuroligin and neurexin and GABA receptor subunits at inhibitory synapses, leading to impaired inhibitory-to-excitatory (I → E) connectivity." },
    { pmid := 43121649, year := 2026, kind := .review, polarity := .supports, note := "Decreasing Syngap1 expression levels in mouse models reduces PVALB + cell innervations, and MGE-specific Syngap1 haploinsufficiency decreases GABAergic output to cortical pyramidal cells." },
    { pmid := 43147476, year := 2026, kind := .review, polarity := .supports, note := "HDAC-mediated deacetylation alters chromatin accessibility, suppressing transcription of genes involved in inhibitory, excitatory neurotransmission (GABA and glutamate receptor subunits and their transporters) and ion-channel regulatory mechanisms that can produce the excitation-inhibition (E/I) imbalance favouring hyperexcitability [18, 79] (Fig. 2)." }
  ]

def st_nonCellAutonomousGlialInjuryOfNeurons_reducedSynapseAndDendriticSpineDensity : Statement where
  id := "st_nonCellAutonomousGlialInjuryOfNeurons_reducedSynapseAndDendriticSpineDensity"
  text := "non-cell-autonomous glial injury of neurons raises reduced synapse and dendritic spine density"
  claim := .effect s_nonCellAutonomousGlialInjuryOfNeurons .pos (.phenotype s_reducedSynapseAndDendriticSpineDensity)
  evidence := [
    { pmid := 42375118, year := 2026, kind := .inVitro, polarity := .supports, note := "Astrocyte conditioned media (ACM) from Mecp2‐null astrocytes leads to reduced neuronal size and complexity of both mouse and human‐derived neurons and alters synaptic development (Ballas et al. 2009; Caldwell et al. 2022; Williams et al. 2014), and Mecp2‐null astrocytes lead to distinct transcriptional changes in wildtype neurons (Albizzati et al. 2024)." },
    { pmid := 42558002, year := 2026, kind := .review, polarity := .supports, note := "Primary WT neurons co‐cultured with Mecp2−/− astrocytes displayed reduced synaptic puncta, which interestingly affected cortical but not hippocampal or cerebellar astrocytes." }
  ]

-- st_corticalExcitationInhibitionImbalance_seizures: no sound quote, no statement.

def st_corticalExcitationInhibitionImbalance_gaitAbnormalities : Statement where
  id := "st_corticalExcitationInhibitionImbalance_gaitAbnormalities"
  text := "cortical excitation/inhibition imbalance raises gait disturbance"
  claim := .effect s_corticalExcitationInhibitionImbalance .pos (.phenotype p_gaitAbnormalities)
  evidence := [
    { pmid := 42349894, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, GABAergic changes within the thalamocortical circuit have been observed in PD, supporting the notion that impaired inhibitory control across distributed motor networks may contribute to gait and postural instability." }
  ]

def st_reducedSynapseAndDendriticSpineDensity_alteredNeuronalCalciumSignalingAndElectrophysiology : Statement where
  id := "st_reducedSynapseAndDendriticSpineDensity_alteredNeuronalCalciumSignalingAndElectrophysiology"
  text := "reduced synapse and dendritic spine density raises altered neuronal calcium signaling and electrophysiology"
  claim := .effect s_reducedSynapseAndDendriticSpineDensity .pos (.phenotype s_alteredNeuronalCalciumSignalingAndElectrophysiology)
  evidence := [
    { pmid := 42151442, year := 2026, kind := .mechanistic, polarity := .supports, note := "Although no glutamatergic genes (e.g., Grin1, Psd95) were significantly altered in our qPCR analysis, the shift toward smaller and more clustered sEPSCs in Msk1IV KO MSNs likely arises from postsynaptic morphological deficits, including reduced dendritic arborization and spine density (Fig. 2I,J)." }
  ]

-- st_reducedSynapseAndDendriticSpineDensity_developmentalRegression: no sound quote, no statement.

-- st_reducedSynapseAndDendriticSpineDensity_globalDevelopmentalDelay: no sound quote, no statement.

def st_reducedSynapseAndDendriticSpineDensity_intellectualDisability : Statement where
  id := "st_reducedSynapseAndDendriticSpineDensity_intellectualDisability"
  text := "reduced synapse and dendritic spine density raises intellectual disability"
  claim := .effect s_reducedSynapseAndDendriticSpineDensity .pos (.phenotype p_intellectualDisability)
  evidence := [
    { pmid := 41432124, year := 2026, kind := .review, polarity := .supports, note := "Cellular Phenotypes: Morphological and functional abnormalities in neurons (e.g., dendritic arborization issues, synaptic loss) and glia. Impaired Circuit Connectivity: Disruption in synaptic wiring and communication within cortical, limbic, and thalamic circuits. These combined disruptions ultimately result in clinical features such as intellectual disability, social deficits, repetitive behaviors, and psychosis." }
  ]

def st_reducedSynapseAndDendriticSpineDensity_autisticBehavior : Statement where
  id := "st_reducedSynapseAndDendriticSpineDensity_autisticBehavior"
  text := "reduced synapse and dendritic spine density raises autistic behavior"
  claim := .effect s_reducedSynapseAndDendriticSpineDensity .pos (.phenotype p_autisticBehavior)
  evidence := [
    { pmid := 33550075, year := 2021, kind := .mechanistic, polarity := .supports, note := "We found perinatal exposure to BDE-47 reduced dendritic length and complexity of branching pattern, and spine density in the offspring prefrontal cortex, which may contribute to autistic-like behaviors observed in the present study." },
    { pmid := 34781058, year := 2021, kind := .mechanistic, polarity := .supports, note := "Collectively, these results suggest that prenatal DEHP exposure induces Nischarin expression, causes dendritic spine loss, and finally leads to autism-like behavior in mouse offspring." }
  ]

def st_reducedNeuronalSomaSize_secondaryMicrocephaly : Statement where
  id := "st_reducedNeuronalSomaSize_secondaryMicrocephaly"
  text := "reduced neuronal soma size raises secondary microcephaly"
  claim := .effect s_reducedNeuronalSomaSize .pos (.phenotype p_secondaryMicrocephaly)
  evidence := [
    { pmid := 23659895, year := 2013, kind := .mechanistic, polarity := .supports, note := "As both reduced dendritic outgrowth and soma size are believed to contribute to RTT patient microcephaly and reduced soma size has been reported in RTT post-mortem tissue (Bauman et al., 1995), we also measured soma size in our Mecp2 mutation mice at both early- and late-symptomatic time points." }
  ]

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_seizures : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_seizures"
  text := "altered neuronal calcium signaling and electrophysiology raises seizure"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_seizures)
  evidence := [
    { pmid := 18784272, year := 2008, kind := .mechanistic, polarity := .supports, note := "In addition, network inhibition during the UP state was less synchronous, including a 14% decrease in synchrony in the gamma frequency range (30-80 Hz). These circuit changes may be involved in sensory stimulus hypersensitivity, epilepsy, and cognitive impairment associated with Fragile X and autism." },
    { pmid := 42938424, year := 2026, kind := .review, polarity := .supports, note := "Altered postsynaptic organization and receptor signaling, abnormal timing of excitatory-synapse maturation, defective presynaptic neurotransmitter release, and disrupted activity-dependent kinase signaling can all impair synaptic plasticity, excitation–inhibition regulation, and the developmental refinement of neural circuits [55,56,57,58,59,60,61]. These disturbances may simultaneously interfere with the circuit adaptations required for cognitive, behavioral, and social development and increase susceptibility to pathological network synchronization and seizures." }
  ]

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_gaitAbnormalities: no sound quote, no statement.

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_stereotypicalHandMovements : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_stereotypicalHandMovements"
  text := "altered neuronal calcium signaling and electrophysiology raises stereotypical hand wringing"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_stereotypicalHandMovements)
  evidence := [
    { pmid := 35250460, year := 2022, kind := .review, polarity := .supports, note := "E/I imbalance is recognized as the leading cellular and synaptic hallmark that is fundamental to diverse RTT neurological symptoms, including stereotypic hand movements, impaired motor coordination, breathing irregularities, seizures, and learning/memory dysfunctions." }
  ]

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_developmentalRegression : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_developmentalRegression"
  text := "altered neuronal calcium signaling and electrophysiology raises developmental regression"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_developmentalRegression)
  evidence := [
    { pmid := 15362175, year := 2004, kind := .review, polarity := .supports, note := "Studies have observed that MECP influences the expression of brain-derived neurotrophic factor and thus may influence synaptic plasticity. Abnormalities in synapse maintenance and modulation may contribute to regression in RTT and autism." }
  ]

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_lossOfSpokenLanguage : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_lossOfSpokenLanguage"
  text := "altered neuronal calcium signaling and electrophysiology raises absent speech"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_lossOfSpokenLanguage)
  evidence := [
    { pmid := 24605086, year := 2014, kind := .mechanistic, polarity := .supports, note := "In RS, an initially normal development for the first 6–18 months of life is followed by motor dysfunction, cognitive impairment, loss of speech, epilepsy, and severe breathing disturbances with intermittent systemic hypoxia (Hagberg et al., 1983; Julu et al., 2001; Steffenburg et al., 2001; Percy, 2002; Chahrour and Zoghbi, 2007; Stettner et al., 2008; Katz et al., 2009). These symptoms result from an impaired synaptic maturation and plasticity as well as a general dysfunction of MeCP2-deficient neuronal networks." }
  ]

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_bruxism : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_bruxism"
  text := "altered neuronal calcium signaling and electrophysiology raises bruxism"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_bruxism)
  evidence := [
    { pmid := 41884172, year := 2026, kind := .review, polarity := .supports, note := "Pathological conditions such as chronic stress and sodium channel dysfunction induce MTN hyperexcitability or irregular firing, contributing to bruxism, temporomandibular disorders, and feeding impairment in amyotrophic lateral sclerosis models." },
    { pmid := 42855873, year := 2026, kind := .observational, polarity := .supports, note := "Studies have shown that frontal lobe lesions, such as those occurring in frontotemporal dementia or Rett syndrome, can lead to reduced cortical inhibition, affecting the trigeminal motor nucleus located within the brainstem and potentially resulting in bruxism [17,18]." }
  ]

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_sleepDisturbance : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_sleepDisturbance"
  text := "altered neuronal calcium signaling and electrophysiology raises sleep disturbance"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_sleepDisturbance)
  evidence := [
    { pmid := 35329122, year := 2022, kind := .review, polarity := .supports, note := "Altered sleep-dependent plasticity in timing and space during brain development is proposed as a potential mechanism behind the disordered sleep in these neurodevelopmental disorders [69]." },
    { pmid := 37200906, year := 2023, kind := .review, polarity := .supports, note := "Mutations in the MECP2, VGAT and SLC6A1 genes can decrease GABA inhibition on neurons in the locus coeruleus, leading to hyperactivity of noradrenergic neurons and prolonged awakenings in children with ASD." }
  ]

def st_alteredNeuronalCalciumSignalingAndElectrophysiology_constipation : Statement where
  id := "st_alteredNeuronalCalciumSignalingAndElectrophysiology_constipation"
  text := "altered neuronal calcium signaling and electrophysiology raises constipation"
  claim := .effect s_alteredNeuronalCalciumSignalingAndElectrophysiology .pos (.phenotype p_constipation)
  evidence := [
    { pmid := 21181441, year := 2011, kind := .observational, polarity := .supports, note := "Suppression of secretomotor neuronal excitability is believed to be a mechanism by which opiates suppress neurogenic mucosal secretion and thereby promote a constipated state in humans and animal models." }
  ]

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_brainstemRespiratoryCircuitDysregulation: no sound quote, no statement.

def st_brainstemRespiratoryCircuitDysregulation_breathingAbnormalities : Statement where
  id := "st_brainstemRespiratoryCircuitDysregulation_breathingAbnormalities"
  text := "brainstem respiratory circuit dysregulation raises abnormal pattern of respiration"
  claim := .effect s_brainstemRespiratoryCircuitDysregulation .pos (.phenotype p_breathingAbnormalities)
  evidence := [
    { pmid := 18534925, year := 2008, kind := .review, polarity := .supports, note := "Several recent electrophysiological studies in Mecp2 null mice have begun to reveal specific functional alterations in the brainstem respiratory network that likely contribute to the abnormal breathing phenotype observed in intact animals." },
    { pmid := 24910619, year := 2014, kind := .review, polarity := .supports, note := "One of the most severe and life-threatening presentations of this syndrome is brainstem dysfunction, which results in autonomic disturbances such as breathing deficits, typified by episodes of breathing cessation intercalated with episodes of hyperventilation or irregular breathing." },
    { pmid := 26507912, year := 2016, kind := .mechanistic, polarity := .supports, note := "Our results show that reductions in synaptic inhibition within the KF induce rhythm irregularity whereas boosting GABA transmission reduces respiratory arrhythmia in a murine model of RTT." },
    { pmid := 26840837, year := 2016, kind := .mechanistic, polarity := .supports, note := "In addition, variability of respiration is linked to the postnatal maturation of the KFn (Dutschmann et al. 2008) and disrupting the maturation processes of the KFn can enhance respiratory variability and cause pathologic breathing irregularities observed in neurodevelopmental disorders such as Rett Syndrome (Stettner et al. 2007; Dhingra et al. 2013)." },
    { pmid := 34077559, year := 2021, kind := .mechanistic, polarity := .supports, note := "Thus, defective GABAergic inhibition among respiratory neurons is likely to play a role in the RTT-type hypoventilation, which can be effectively controlled with pharmacological agents." },
    { pmid := 42811632, year := 2026, kind := .observational, polarity := .supports, note := "Respiratory dysfunction is highly prevalent in RTT, affecting up to 93% of patients, and includes manifestations such as hyperventilation, apneas, breath‐holding spells, and aerophagia. These abnormalities are thought to reflect dysfunction of brainstem regulatory circuits." }
  ]

-- st_variantDependentClinicalSeverity_gaitAbnormalities: no sound quote, no statement.

def st_variantDependentClinicalSeverity_developmentalRegression : Statement where
  id := "st_variantDependentClinicalSeverity_developmentalRegression"
  text := "variant-dependent clinical severity raises developmental regression"
  claim := .effect s_variantDependentClinicalSeverity .pos (.phenotype p_developmentalRegression)
  evidence := [
    { pmid := 15057977, year := 2004, kind := .observational, polarity := .supports, note := "Analysis of specific mutation groups demonstrated a striking difference for patients with the R306C mutation including better overall score, later regression, and better language with less motoric impairment." },
    { pmid := 25071871, year := 2014, kind := .observational, polarity := .supports, note := "This study reinforced the concept that individuals with R133C, R294X, R306C, and 3' truncations acquire more gross motor skills and lose fewer skills, particularly in fine motor and expressive language." }
  ]

def st_variantDependentClinicalSeverity_scoliosis : Statement where
  id := "st_variantDependentClinicalSeverity_scoliosis"
  text := "variant-dependent clinical severity raises scoliosis"
  claim := .effect s_variantDependentClinicalSeverity .pos (.phenotype p_scoliosis)
  evidence := [
    { pmid := 12966523, year := 2003, kind := .observational, polarity := .supports, note := "The phenotype of the 'hotspot' deletions in the C terminal segment is predominantly characterized by rapid progressive neurogenic scoliosis." },
    { pmid := 16970893, year := 2006, kind := .observational, polarity := .supports, note := "When seven common point mutations and large genomic and C-terminal deletions were compared, the R294X mutation appeared to provide some protective effect against the development of scoliosis." },
    { pmid := 20032810, year := 2010, kind := .observational, polarity := .supports, note := "Two common methyl-CpG-binding protein 2 (MECP2) mutations, R294X and R306C, had reduced risk for scoliosis." },
    { pmid := 28347601, year := 2017, kind := .observational, polarity := .supports, note := "Severe MECP2 mutations (R106W, R168X, R255X, R270X, and large deletions) showed a higher proportion of scoliosis." },
    { pmid := 32005172, year := 2020, kind := .observational, polarity := .supports, note := "Moreover, subjects with Rett syndrome with more severe mutations present a higher prevalence of scoliosis (p < 0.05) and of inability to walk (p < 0.05)." },
    { pmid := 34205017, year := 2021, kind := .review, polarity := .supports, note := "In addition, phenotype–genotype correlations revealed a clear association between more severe MECP2 mutations (i.e., R106W, R168X, R255X, R270X, and large deletions) and the prevalence and progression of scoliosis [47,48]." },
    { pmid := 35994037, year := 2023, kind := .observational, polarity := .supports, note := "The most severe curves had mutations R168X and R270X nucleotides." },
    { pmid := 40734847, year := 2025, kind := .observational, polarity := .supports, note := "The MECP2 mutations R255X and R168X have been associated with a higher incidence of scoliosis, while R133X is associated with a lower incidence [28]." }
  ]

end BioLean.Diseases.RettSyndrome
