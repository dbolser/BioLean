import BioLean
import BioLean.Stress.Parkinsons.StepEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/parkinsons/steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Stress.Parkinsons

def st_mitochondrialDysfunction_dopaminergicNeuronLoss : Statement where
  id := "st_mitochondrialDysfunction_dopaminergicNeuronLoss"
  text := "oxidative phosphorylation lowers dopaminergic neuron loss"
  claim := .effect oxPhos .neg (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 16672980, year := 2006, kind := .mechanistic, polarity := .supports, note := "Here, we show that PINK1 mutants exhibit indirect flight muscle and dopaminergic neuronal degeneration accompanied by locomotive defects. Furthermore, transmission electron microscopy analysis and a rescue experiment with Drosophila Bcl-2 demonstrated that mitochondrial dysfunction accounts for the degenerative changes in all phenotypes of PINK1 mutants." },
    { pmid := 35848027, year := 2023, kind := .review, polarity := .supports, note := "From this, poor mitochondrial activity makes dopamine neurons more vulnerable to neurodegeneration owing to energy depletion and severe oxidative stress, which can lead to neuronal death." },
    { pmid := 38744846, year := 2024, kind := .review, polarity := .refutes, note := "Conditional knockout of Ndufs4 (subunit of mitochondrial complex I) failed to recapitulate the loss of dopaminergic neurons or the motor deficits throughout the lifespan of mice, suggesting that Complex I dysfunction may not universally lead to parkinsonian symptoms.258" },
    { pmid := 42004433, year := 2026, kind := .review, polarity := .supports, note := "In PD, mitochondrial dysfunction is an early and pivotal event driving dopaminergic neuronal loss." },
    { pmid := 43140329, year := 2026, kind := .inVitro, polarity := .supports, note := "The multifaceted nature of PD means that the death of dopaminergic neurons can be caused by several other processes, which include mitochondrial dysfunction [7]." }
  ]

def st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction : Statement where
  id := "st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction"
  text := "pgc-1alpha transcriptional program repression lowers oxidative phosphorylation"
  claim := .effect pgc1alphaTranscriptionalProgramRepression .neg (.process oxPhos)
  evidence := [
    { pmid := 41093942, year := 2025, kind := .mechanistic, polarity := .supports, note := "In PD models, PARIS accumulation due to Parkin deficiency leads to mitochondrial dysfunction and neurodegeneration through the suppression of PPARGC1a, which encodes PGC-1α, a master regulator of mitochondrial biogenesis and metabolism16,21." },
    { pmid := 42387999, year := 2026, kind := .inVitro, polarity := .supports, note := "PGC-1alpha activation restored mitochondrial respiration and reduced oxidative stress, whereas its deficiency aggravated mitochondrial collapse." },
    { pmid := 42816183, year := 2026, kind := .inVitro, polarity := .supports, note := "PGC-1α deficiency under diabetic conditions led to TCA cycle intermediate accumulation, which enhanced HIF-1α activity and disrupted mitochondrial metabolism." },
    { pmid := 43036675, year := 2026, kind := .review, polarity := .supports, note := "This miRNA was found to be significantly elevated in the spinal cord and microglia of SOD1 G93A transgenic mice, negatively regulating PGC-1α expression and leading to mitochondrial dysfunction and cellular metabolic dyshomeostasis." }
  ]

def st_mapkDysregulation_alphaSynucleinAggregation : Statement where
  id := "st_mapkDysregulation_alphaSynucleinAggregation"
  text := "mapk dysregulation raises alpha-synuclein aggregation"
  claim := .effect mapkDysregulation .pos (.process inclusionAssembly)
  evidence := [
    { pmid := 42320726, year := 2026, kind := .review, polarity := .supports, note := "This review explores the molecular landscape of MAPK signaling, detailing how its dysregulation promotes the accumulation of alpha-synuclein and the activation of microglia." },
    { pmid := 42378827, year := 2026, kind := .inVitro, polarity := .supports, note := "Importantly, pharmacological inhibition of p38 MAPK pathway can change consistent with altered autophagic degradation and reduce PFF-induced α-syn aggregation, which is exacerbated by the L444P GBA mutation." },
    { pmid := 42618838, year := 2026, kind := .review, polarity := .supports, note := "Secondly, these pathways directly undermine critical astrocytic homeostatic functions; JNK signaling can promote the internalization and degradation of the glutamate transporter EAAT2/GLT-1, leading to excitotoxic glutamate accumulation, while p38 activation disrupts astrocytic metabolism and antioxidant defense mechanisms, leaving neighboring neurons vulnerable to oxidative damage [105, 106]. Furthermore, emerging evidence implicates these kinases in directly exacerbating the α-syn pathology itself, by impairing astrocytic autophagy-lysosomal pathways, thereby allowing toxic aggregates to accumulate, and potentially by modulating the packaging of α-Syn into exosomes for export, thus facilitating the prion-like spread of pathology to healthy cells [107]." }
  ]

def st_reactiveAstrogliosis_dopaminergicNeuronLoss : Statement where
  id := "st_reactiveAstrogliosis_dopaminergicNeuronLoss"
  text := "reactive astrogliosis raises dopaminergic neuron loss"
  claim := .effect reactiveAstrogliosis .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 33239064, year := 2020, kind := .review, polarity := .supports, note := "NLY01, a glucagon-like peptide-1 receptor agonist, was protective against dopaminergic neuronal loss and abnormal behavioral function in a sporadic PD mouse model [109]. This neuroprotective effect was attributed to the inhibition of the conversion of astrocytes to the neurotoxic phenotype, which was mediated by microglia [109]." },
    { pmid := 42445617, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, the loss of AQP4 impairs astrocytic transforming growth factor-β1 (TGF-β1) secretion, decreases this anti-inflammatory cytokine, and further promotes excessive astrocytosis and microgliosis. This ultimately elevates midbrain pro-inflammatory IL-1β and TNF-α levels, aggravates neuroinflammation, and increases dopaminergic neuron loss.118" },
    { pmid := 42768228, year := 2026, kind := .review, polarity := .supports, note := "Early compensatory hypertrophy transiently boosts trophic factor and antioxidant output [165–167], but chronic α‑synuclein spread, escalating inflammation, and metabolic burden eventually force a switch to a neurotoxic reactive state in which GDNF, BDNF, and TGF‑β production plummets, Wnt/β‑catenin signaling is disrupted, and pro‑inflammatory mediators are released [164, 166–168]. This loss of trophic support dramatically accelerates nigrostriatal degeneration [169]." },
    { pmid := 42860897, year := 2026, kind := .review, polarity := .supports, note := "In PD mouse models, NLY01 prevents microglial‐mediated conversion of astrocytes to a neurotoxic phenotype [67]. Blockade of neurotoxic astrocyte conversion protects against dopaminergic neuronal loss and behavioral deficits characteristic of PD [67]." },
    { pmid := 43054204, year := 2026, kind := .mechanistic, polarity := .supports, note := "Autophagy dysfunction and astrocyte activation are considered important factors contributing to dopaminergic neuron death and the progression of Parkinson's disease." }
  ]

def st_complementC3C3aRActivationInDepression_depression : Statement where
  id := "st_complementC3C3aRActivationInDepression_depression"
  text := "complement c3-c3ar activation in depression raises depression"
  claim := .effect complementC3C3aRActivationInDepression .pos (.phenotype depression)
  evidence := [
    { pmid := 41942771, year := 2026, kind := .mechanistic, polarity := .supports, note := "Genetic ablation of C3 ameliorated chronic social defeat stress (CSDS)-induced increases in NAc BBB permeability and depressive-like behavior, and this amelioration was reversed upon re-expression of hepatic C3." },
    { pmid := 42263400, year := 2026, kind := .observational, polarity := .supports, note := "DPD exhibits distinct sex-specific immune signatures, with convergent complement pathway activation driving microglial synaptic pruning and depressive symptoms." },
    { pmid := 42558706, year := 2026, kind := .mechanistic, polarity := .supports, note := "Our study reveals that maternal stress increases susceptibility to adolescent social isolation in male-but not female-offspring, manifested as increased anxiety- and depressive-like behaviors. This vulnerability is mediated by the priming of hippocampal dentate gyrus microglia through the complement C3-C3aR signaling pathway, which promotes the aberrant phagocytosis of excitatory synapses and reduces glutamatergic neuronal activity." },
    { pmid := 43005581, year := 2026, kind := .review, polarity := .supports, note := "This results in an increased co-localization of complement C3 with synaptic structures within microglia. This promotes excessive engulfment of excitatory synapses by microglia, leading to synaptic dysfunction and reduced cortical functional connectivity in adulthood, thereby inducing depressive-like behaviors in mice (50)." }
  ]

def st_serotonergicRapheNeuronLoss_anxiety : Statement where
  id := "st_serotonergicRapheNeuronLoss_anxiety"
  text := "serotonergic raphe neuron loss raises anxiety"
  claim := .effect serotonergicRapheNeuronLoss .pos (.phenotype anxiety)
  evidence := [
    { pmid := 27538418, year := 2016, kind := .observational, polarity := .supports, note := "Regression analyses also revealed that the severity of apathy was moreover mainly related to specific serotonergic lesions within the right-sided anterior caudate nucleus and the orbitofrontal cortex, while the degree of both depression and anxiety was primarily linked to serotonergic disruption within the bilateral subgenual parts and/or the right dorsal part of the anterior cingulate cortex, without prominent role of the dopaminergic degeneration in the pathogenesis of these three non-motor signs. Altogether, these findings highlight a prominent role of the serotonergic degeneration in the expression of the neuropsychiatric symptoms occurring at the onset of Parkinson's disease." },
    { pmid := 41601546, year := 2025, kind := .observational, polarity := .supports, note := "Notably, depression and anxiety frequently coexist in Parkinson’s disease patients, with comorbidity rates as high as 14–50% (Landau et al., 2016; Dissanayaka et al., 2010), attributing to the same neurobiological substrate of serotonergic degeneration (Nuti et al., 2004)." },
    { pmid := 41752351, year := 2026, kind := .review, polarity := .supports, note := "PD is characterized by degeneration of dopaminergic neurons in the substantia nigra, but mood disorders in PD are also linked to degeneration in the mesocorticolimbic dopaminergic pathway, as well as serotonergic neurons in the raphe nuclei and noradrenergic neurons in the locus coeruleus. These changes disrupt mood regulation and contribute to depression and anxiety." },
    { pmid := 41922490, year := 2026, kind := .review, polarity := .supports, note := "Brainstem serotonin and norepinephrine producing nuclei (dorsal raphe nucleus and locus coeruleus, respectively) are vulnerable to cell loss, tau deposition and α-synuclein pathology early in normal aging, AD and PD [59, 60, 61] This early involvement of brainstem nuclei is thought to contribute to the high prevalence of depression, anxiety, and sleep disturbance, preceding cognitive decline and motor symptom onset [61–65]." },
    { pmid := 42348768, year := 2026, kind := .observational, polarity := .supports, note := "A number of studies have demonstrated that alterations in raphe nuclei are associated with the pathogenesis of depression and anxiety in PD patients." }
  ]

def st_posteriorCorticalAndLimbicAtrophy_hallucinations : Statement where
  id := "st_posteriorCorticalAndLimbicAtrophy_hallucinations"
  text := "posterior cortical and limbic atrophy raises hallucinations"
  claim := .effect posteriorCorticalAndLimbicAtrophy .pos (.phenotype hallucinations)
  evidence := [
    { pmid := 41822613, year := 2026, kind := .observational, polarity := .supports, note := "Previous studies have reported atrophy of the cuneus, lingual gyrus, fusiform gyrus, medial occipital cortex, and inferior parietal lobule in patients with PD who experienced visual hallucinations, suggesting that impairment of the visual information processing network connecting these regions contributes to the development of these hallucinations [6]." },
    { pmid := 42719585, year := 2026, kind := .observational, polarity := .supports, note := "Atrophy in visual association areas, widely reported in the literature on LBD,68,70 is consistent with the hypothesis that structural damage to these regions may represent a predisposing trait leading to their hyperexcitability67,68,71 in line with the deafferentation-hyperexcitability model of VH,5 and potentially defining the content of the conscious percepts that emerge as hallucinations." }
  ]

def st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction : Statement where
  id := "st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction"
  text := "lrrk2 gtpase domain dysregulation lowers autophagy"
  claim := .effect lrrk2GTPaseDomainDysregulation .neg (.process autophagy)
  evidence := [
    { pmid := 19640926, year := 2009, kind := .inVitro, polarity := .supports, note := "Expression of the common R1441C mutation from a genomic DNA construct caused impaired autophagic balance evident by the accumulation of MVBs and large AVs containing incompletely degraded material and increased levels of p62." },
    { pmid := 21494637, year := 2011, kind := .inVitro, polarity := .supports, note := "At least in vitro, alterations in autophagy have been reported to modulate G2019S LRRK2-induced neurite shortening and the expression of R1441G LRRK2 leads to the accumulation of autophagic vacuoles and multivesicular bodies [23], [46]." },
    { pmid := 36810524, year := 2023, kind := .review, polarity := .supports, note := "The most common variations of this mutation are G2019S, R1441C, R1441G, and R1441H, which can cause DA neurons to die and degenerate by interfering with a variety of physiological processes, including vesicle transport, cytoskeletal function, protein synthesis, and the lysosomal system." },
    { pmid := 40440058, year := 2025, kind := .inVitro, polarity := .supports, note := "Basal mitophagy is also decreased in LRRK2 R1441C rat primary cortical neurons and R1441C LRRK2 PD iPSC-derived DA neurons [91]." },
    { pmid := 40440058, year := 2025, kind := .inVitro, polarity := .refutes, note := "However, basal mitophagy was unchanged in R1441C iPSC-derived cortical neurons [91]." },
    { pmid := 42958598, year := 2026, kind := .review, polarity := .supports, note := "In PD, the LRRK2-R1441C mutation disrupts the LRRK2–ATP6V1A interaction, causing V-ATPase mislocalization, elevated lysosomal pH, and impaired autophagosome-lysosome fusion [202]." },
    { pmid := 43004376, year := 2026, kind := .review, polarity := .supports, note := "Both hyperactivation (R1441G, G2019S) and loss-of-function impair autophagic flux." }
  ]

def st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction : Statement where
  id := "st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction"
  text := "gut microbiome dysbiosis raises intestinal inflammation and barrier dysfunction"
  claim := .effect gutMicrobiomeDysbiosis .pos (.phenotype intestinalInflammationAndBarrierDysfunction)
  evidence := [
    { pmid := 42883955, year := 2026, kind := .review, polarity := .supports, note := "Dysbiosis activates PRRs and promotes local inflammation, impairing gut barrier function [57]." },
    { pmid := 42903485, year := 2026, kind := .review, polarity := .supports, note := "Dysbiosis, by contrast, can shift the balance toward a pro-inflammatory state, increase zonulin release and weaken the barrier." },
    { pmid := 42943623, year := 2026, kind := .review, polarity := .supports, note := "Microbial imbalance can increase intestinal epithelial permeability, facilitating the translocation of bacterial products such as lipopolysaccharide (LPS) into the circulation, which in turn activates peripheral immune cells, including hepatic Kupffer cells, to release pro-inflammatory cytokines such as interleukin-1β (IL-1β), tumor necrosis factor-α (TNF-α), and IL-6 [35,36]." }
  ]

def st_intestinalTightJunctionProteinLoss_intestinalInflammationAndBarrierDysfunction : Statement where
  id := "st_intestinalTightJunctionProteinLoss_intestinalInflammationAndBarrierDysfunction"
  text := "tight junction organization lowers intestinal inflammation and barrier dysfunction"
  claim := .effect intestinalTightJunctionProteinLoss .neg (.phenotype intestinalInflammationAndBarrierDysfunction)
  evidence := [
    { pmid := 42281745, year := 2026, kind := .review, polarity := .supports, note := "Paracellular permeability is altered by disruption of the tight junction (TJ)–dependent pore, leak, and unrestricted pathways, whereas transcellular permeability is enhanced through increased endocytosis and transcytosis of luminal antigens and macromolecules [10, 11]. As barrier dysfunction progresses, microbial products such as LPS can enter the circulation, thereby promoting local and systemic inflammation [12]." },
    { pmid := 42281745, year := 2026, kind := .mechanistic, polarity := .refutes, note := "However, occludin knockout cells can develop morphologically normal TJs [30], and occludin knockout mice show no defects in intestinal barrier function [31]." },
    { pmid := 42865601, year := 2026, kind := .review, polarity := .supports, note := "Abnormal tight junction structure is an important molecular basis of intestinal barrier dysfunction in UC (39)." },
    { pmid := 42992095, year := 2026, kind := .review, polarity := .supports, note := "Chronic stress, by elevating CRF levels, downregulates NR3C1, leading to decreased expression of tight junction proteins like claudin-1 and occludin while increasing claudin-2, thus enhancing intestinal permeability." },
    { pmid := 43092515, year := 2026, kind := .inVitro, polarity := .supports, note := "Together, these findings demonstrate that B. acidifaciens secretes serine proteases that contribute to epithelial barrier dysfunction by impairing tight junction integrity." },
    { pmid := 43151118, year := 2026, kind := .review, polarity := .supports, note := "Disruption of the mucus layer, loss of tight junction integrity, and excessive epithelial cell turnover collectively compromise the barrier, facilitating translocation of luminal antigens and exacerbating mucosal inflammation (5)." }
  ]

def st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding : Statement where
  id := "st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding"
  text := "intestinal inflammation and barrier dysfunction raises enteric alpha-synuclein seeding"
  claim := .effect intestinalInflammationAndBarrierDysfunction .pos (.phenotype entericAlphaSynucleinSeeding)
  evidence := [
    { pmid := 22145021, year := 2011, kind := .observational, polarity := .supports, note := "Thus, it is a reasonable and plausible hypothesis that ENS α-synuclein aggregates are the consequence of a local pro-inflammatory milieu." },
    { pmid := 31079293, year := 2019, kind := .mechanistic, polarity := .supports, note := "Levels of total and phosphorylated α-synuclein were elevated in enteric and brain neurons in DSS-treated PD mice, suggesting that mild gut inflammation accelerates α-synuclein pathology." },
    { pmid := 32674367, year := 2020, kind := .review, polarity := .supports, note := "A possible scenario is that chronic inflammation in the olfactory tract and/or the enteric system due to environmental and pathogen exposure throughout life and/or alterations in gut microbiota favors α-Syn aggregation and spreading to the brain, further aggravating inflammatory responses that contribute to neurodegeneration." },
    { pmid := 42045285, year := 2026, kind := .observational, polarity := .supports, note := "In this scenario, enteric inflammation is thought to increase intestinal permeability, providing access to the nearby enteric neurons and triggering alpha-synuclein pathology." },
    { pmid := 43081068, year := 2026, kind := .review, polarity := .supports, note := "Dysbiosis-associated depletion of short-chain fatty acid (SCFA)-producing bacteria, enrichment of lipopolysaccharide-producing taxa, and loss of gut barrier integrity activate toll-like receptor 4 (TLR4)/nuclear factor kappa B (NF-κB) signaling, prime microglia towards a disease-linked phenotype, and promote the misfolding of α-synuclein and its propagation from the enteric to the central nervous system." },
    { pmid := 43091756, year := 2026, kind := .review, polarity := .supports, note := "Moreover, local intestinal inflammation can cause tissue hypoxia, which not only exacerbates barrier damage but also directly drives phosphorylation and abnormal aggregation of α-Syn in the gut [91]." }
  ]

def st_entericAlphaSynucleinSeeding_constipation : Statement where
  id := "st_entericAlphaSynucleinSeeding_constipation"
  text := "enteric alpha-synuclein seeding raises constipation"
  claim := .effect entericAlphaSynucleinSeeding .pos (.phenotype constipation)
  evidence := [
    { pmid := 35897024, year := 2022, kind := .review, polarity := .supports, note := "Intriguingly, in some patients, Lewy body pathology was first detected outside the brain, starting from neurons in Auerbach’s and Meissner’s plexuses of the gut enteric nervous system (ENS), as well as the olfactory bulbs [5]. This distribution of alpha-synuclein pathology could explain early non-motor symptoms of PD, especially constipation, which can precede motor symptoms by decades [6]." },
    { pmid := 42627490, year := 2026, kind := .review, polarity := .supports, note := "As a result, early accumulation of phosphorylated alpha-syn aggregates in the enteric and central nervous system leads to impairment of oral, pharyngeal and esophageal phases of swallowing as well as disturbed gastric motility and colon peristalsis, altered ininal permeability and constipation caused by additional autonomic dysfunction of the colon (Warnecke et al. 2022; Beach et al. 2020; Braak et al. 2003; Leta et al. 2023; Spencer and Hu 2020)." },
    { pmid := 43030098, year := 2026, kind := .review, polarity := .supports, note := "In PD, constipation is believed to result from a multifactorial process that includes α-synuclein-related pathology within the enteric nervous system, autonomic dysfunction, impaired colonic motility, and alterations in the gut microbiota [52]." }
  ]

def st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation : Statement where
  id := "st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation"
  text := "vagal-brainstem alpha-synuclein propagation raises alpha-synuclein aggregation"
  claim := .effect vagalBrainstemAlphaSynucleinPropagation .pos (.process inclusionAssembly)
  evidence := [
    { pmid := 31255487, year := 2019, kind := .mechanistic, polarity := .supports, note := "Truncal vagotomy and α-syn deficiency prevented the gut-to-brain spread of α-synucleinopathy and associated neurodegeneration and behavioral deficits." },
    { pmid := 39241780, year := 2024, kind := .mechanistic, polarity := .supports, note := "Gut pathology was initially observed, and α-Syn or Tau pathology was subsequently propagated into the DMV or NTS and then to other brain regions." },
    { pmid := 40974538, year := 2026, kind := .mechanistic, polarity := .supports, note := "Vagal afferent degeneration reduces α-Syn accumulation in the dorsal motor nucleus of the vagus and SN while improving motor impairments, highlighting their role in α-Syn transmission and PD pathogenesis." },
    { pmid := 42921324, year := 2026, kind := .mechanistic, polarity := .supports, note := "Aggregation was not observed in the dorsal motor nucleus of the vagus when vagotomy was performed prior to injecting preformed fibrils." },
    { pmid := 42940062, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, DSV-induced impairment of the intestinal barrier, or “leaky gut,” allows α-syn aggregates and bacterial products to enter the systemic circulation or the vagal pathway, where they may eventually seed further aggregation in the brain and trigger a vicious circle of neuroinflammation [5,50]." }
  ]

def st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation : Statement where
  id := "st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation"
  text := "central alpha-synuclein initiation raises alpha-synuclein aggregation"
  claim := .effect centralAlphaSynucleinInitiation .pos (.process inclusionAssembly)
  evidence := [
    { pmid := 22508839, year := 2012, kind := .mechanistic, polarity := .supports, note := "We show here that in young asymptomatic α-Syn transgenic (Tg) mice, intracerebral injections of brain homogenates derived from older Tg mice exhibiting α-Syn pathology accelerate both the formation of intracellular LB/LN-like inclusions and the onset of neurological symptoms in recipient animals. Pathological α-Syn propagated along major central nervous system (CNS) pathways to regions far beyond injection sites and reduced survival with a highly reproducible interval from injection to death in inoculated animals." },
    { pmid := 23161999, year := 2012, kind := .mechanistic, polarity := .supports, note := "Here, we found that in wild-type nontransgenic mice, a single intrastriatal inoculation of synthetic α-Syn fibrils led to the cell-to-cell transmission of pathologic α-Syn and Parkinson's-like Lewy pathology in anatomically interconnected regions." },
    { pmid := 24108358, year := 2013, kind := .review, polarity := .supports, note := "In addition, Lewy bodies and Lewy neurites have been shown to spread from the brain of patients developing Parkinson’s disease to grafted neuronal cells2122 and the intracerebral injection of brain homogenates within the brain of recipient animals has been shown to lead to insoluble α-syn deposits in the CNS and motor symptoms including bradykinesia and rigidity2324." },
    { pmid := 41750582, year := 2026, kind := .review, polarity := .supports, note := "The spread of misfolded αSyn to other regions of the nervous system would occur over time following a mechanism similar to that of prions, by which pathological conformers of αSyn act as self-propagating templates that induce misfolding, aggregation, and fibrillation of native, soluble αSyn in recipient neurons, leading to progressive amplification of toxic species and anatomically ordered propagation along vulnerable neuronal networks." },
    { pmid := 42459575, year := 2026, kind := .mechanistic, polarity := .supports, note := "Furthermore, in vivo studies have shown that inoculating seeding-competent alpha-synuclein fibrils into the brain accelerates the spread of pathology and neuronal death.22,23" },
    { pmid := 42817633, year := 2026, kind := .mechanistic, polarity := .supports, note := "In one study, injection of α-synuclein preformed fibrils into mice with already abundant amyloid-β plaques accelerated local synuclein pathology and spread throughout the brain, also inducing hyperphosphorylated tau [32]." },
    { pmid := 43050164, year := 2027, kind := .mechanistic, polarity := .supports, note := "Here, we describe a protocol for generating a nonhuman primate model of αS propagation by intracerebral injection of synthetic αS preformed fibrils (PFFs) into the common marmose (Callithrix jacchus). This protocol allows phosphorylated αS pathology and its propagation to be detected at 3 months post-injection, providing a valuable nonhuman primate model for studying synucleinopathies." }
  ]

def st_nigralCellularSenescence_neuroinflammation : Statement where
  id := "st_nigralCellularSenescence_neuroinflammation"
  text := "nigral cellular senescence raises neuroinflammation"
  claim := .effect nigralCellularSenescence .pos (.process neuroinflammation)
  evidence := [
    { pmid := 40584008, year := 2025, kind := .review, polarity := .supports, note := "Senescent cells accumulate with age in the brain, secreting pro-inflammatory factors that promote neuroinflammation, which has been linked to disorders like Alzheimer's and Parkinson's." },
    { pmid := 41591255, year := 2026, kind := .review, polarity := .supports, note := "Senescent astrocytes release a senescence‐associated secretory phenotype enriched in pro‐inflammatory mediators such as TNF, IL‐6, and IL‐1β, amplifying neuroinflammation and disrupting glial–neuronal communication." },
    { pmid := 42072300, year := 2026, kind := .review, polarity := .supports, note := "In PD, senescence predominantly affects dopaminergic neurons and astrocytes within the substantia nigra, where it facilitates α-synuclein aggregation and propagation, exacerbates oxidative stress, and amplifies neuroinflammatory cascades that drive progressive dopaminergic cell loss [80,81]." },
    { pmid := 42609608, year := 2026, kind := .review, polarity := .supports, note := "Senescent cells accumulate in multiple brain cell populations and secrete the senescence-associated secretory phenotype (SASP), promoting chronic neuroinflammation, mitochondrial dysfunction, blood-brain barrier disruption, and progressive neuronal damage." },
    { pmid := 42639431, year := 2026, kind := .review, polarity := .supports, note := "In this review, we will discuss evidence that cellular senescence in TBI, where damaged cells enter a state of permanent cell-cycle arrest and release pro-inflammatory factors, is a component of the secondary injury cascade, which contributes to both chronic neuroinflammation and long-term neurodegeneration after TBI." },
    { pmid := 43009540, year := 2026, kind := .review, polarity := .supports, note := "These differences are important for understanding how the senescence-driven SASP contributes to chronic neuroinflammation in ageing brains." },
    { pmid := 43090433, year := 2026, kind := .review, polarity := .supports, note := "Through SASP signaling and other paracrine mechanisms, senescent neural and vascular cells promote chronic neuroinflammation, impair neuronal metabolic support, alter extracellular matrix composition, and increase the vulnerability of neighboring cells." },
    { pmid := 43136623, year := 2026, kind := .inVitro, polarity := .supports, note := "Cellular senescence is increasingly recognized as a key driver of neuroinflammation and neurodegeneration in Alzheimer's disease (AD)." }
  ]

def st_oxidativeStress_dopaminergicNeuronLoss : Statement where
  id := "st_oxidativeStress_dopaminergicNeuronLoss"
  text := "oxidative stress raises dopaminergic neuron loss"
  claim := .effect oxidativeStress .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 19076434, year := 2008, kind := .review, polarity := .supports, note := "In the 1-methyl-4-phenyl-1,2,3,6-tetrahydropyridine (MPTP) mouse model of PD, time-course experiments suggest that oxidative stress is an early event that may directly kill some of the dopaminergic neurons." },
    { pmid := 24252804, year := 2013, kind := .review, polarity := .supports, note := "Oxidative stress plays an important role in the degeneration of dopaminergic neurons in Parkinson's disease (PD)." },
    { pmid := 26411690, year := 2015, kind := .mechanistic, polarity := .supports, note := "An acute oxidative stress was applied to mDA neurons by injecting 6-OHDA (a superoxide-producing drug specifically captured by mDA neurons) directly into the SNpc. This induced, within 6 hr, the loss of 35% of the TH+ neurons and the formation of multiple abnormal γ-H2AX foci in about 26% of the remaining ones (Figures 2A and 2B), only in the ipsilateral SNpc." },
    { pmid := 31432604, year := 2019, kind := .review, polarity := .supports, note := "Movement dysfunction in PD results from the progressive death of dopaminergic neurons in the substantia nigra pars compacta (SNc), and accumulating evidence implicates oxidative stress as a key driver of the complex degenerating cascade underlying dopaminergic neurodegeneration in all forms of PD (Blesa, Trigo‐Damas, Quiroga‐Varela, & Jackson‐Lewis, 2015; Dias, Junn, & Mouradian, 2013)." },
    { pmid := 37373023, year := 2023, kind := .mechanistic, polarity := .supports, note := "The persistent and prolonged activation of proinflammatory cytokines and excessive generation of free oxygen radicals by the microglia and astrocytes results in oxidative stress and neuroinflammation, the key pathogenic events that lead to the loss of dopaminergic neurons and the progression of symptoms of PD [9,10]." }
  ]

def st_calciumDysregulation_dopaminergicNeuronLoss : Statement where
  id := "st_calciumDysregulation_dopaminergicNeuronLoss"
  text := "calcium dysregulation raises dopaminergic neuron loss"
  claim := .effect calciumDysregulation .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 24503004, year := 2014, kind := .review, polarity := .supports, note := "However, in juvenile neurons this activity is maintained by sodium channels and a reversion to juvenile forms of activity can be induced in adult neurons by blockage of the calcium channels by Isradipine. Interestingly, this reversion also protects the SN neurons against treatment with the mitochondrial toxin rotenone, known to cause specific SN neuronal loss and PD-like symptoms in model systems (Chan et al., 2007)." },
    { pmid := 41507136, year := 2026, kind := .mechanistic, polarity := .supports, note := "For instance, pacemaking activity in DA neurons leads to sustained Ca2+ influx through CaV1.3, an L-type voltage-dependent Ca2+ channel, which renders neurons vulnerable to stress [4]. Blocking CaV1.3 by isradipine, a dihydropyridine blocker approved for hypertension treatment, had a protective effect in animal models of PD, although it failed in a clinical trial [5]." },
    { pmid := 41791389, year := 2026, kind := .inVitro, polarity := .supports, note := "Ca v 1.3 inhibitors including isradipine and cp-PYT significantly reduced apoptosis and improved mDAN survival in both interferon gamma (IFN-γ)- and tumor necrosis factor alpha (TNF-α)-induced inflammatory models, as well as in the 6-OHDA-induced toxic model in vitro." },
    { pmid := 42109848, year := 2026, kind := .mechanistic, polarity := .supports, note := "Genetic and pharmacological inhibition of store-operated calcium entry (SOCE) via the Orai channel, as well as blockade of ryanodine receptors, improved stress-induced phenotypes, restored calcium balance, and preserved DAergic neuron integrity." },
    { pmid := 42449370, year := 2026, kind := .review, polarity := .supports, note := "Detailed anatomical and physiological studies show that these neurons possess remarkably broad axonal arborizations, maintain autonomous pacemaking driven by L-type calcium channels, and exhibit constant oxidative phosphorylation demand [26]. This combination produces chronic mitochondrial and calcium stress, rendering nigral neurons uniquely vulnerable within the broader connectome." },
    { pmid := 42491041, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, the pacemaking activity of SNc dopaminergic neurons, especially those in the ventral tier, is accompanied by calcium influx through L-type calcium channels CaV1.3, which increases intracellular calcium concentration and may exacerbate the cell death process (Verma and Ravindranath, 2019)." },
    { pmid := 43017371, year := 2026, kind := .review, polarity := .supports, note := "A recent study by Rademacher et al further confirmed that chronically elevated calcium levels cause a sustained state of overactivity of DA neurons that resulted in prolonged increases in locomotor activity and preferential degeneration of SNc projections[7]." },
    { pmid := 43023247, year := 2027, kind := .review, polarity := .supports, note := "PINK1 deficiency dysregulates IP3R-mediated Ca2+ release, leading to mitochondrial calcium overload, opening of the mitochondrial permeability transition pore and activation of apoptotic signaling. Collectively, these alterations exacerbate cellular stress and sensitize dopaminergic neurons to degeneration." }
  ]

def st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction : Statement where
  id := "st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction"
  text := "endoplasmic reticulum stress lowers autophagy"
  claim := .effect endoplasmicReticulumStress .neg (.process autophagy)
  evidence := [
    { pmid := 42274487, year := 2026, kind := .review, polarity := .supports, note := "Excessive ERS can lead to apoptosis, inflammatory responses, Ca2+ homeostasis imbalance, oxidative stress, and autophagy inhibition, thereby contributing to the onset and progression of major depressive disorder (MDD) [5]." },
    { pmid := 43111542, year := 2026, kind := .inVitro, polarity := .supports, note := "Evidence from other systems shows that sustained ER stress can elevate lysosomal pH by downregulating V-ATPase assembly factors, and IRE1–TRAF2 signaling under prolonged stress has been shown to inhibit autophagic flux and significantly reduce lysosomal cathepsin activity [17, 18]." }
  ]

def st_synapticDysfunction_dopaminergicNeuronLoss : Statement where
  id := "st_synapticDysfunction_dopaminergicNeuronLoss"
  text := "synaptic vesicle cycle lowers dopaminergic neuron loss"
  claim := .effect synapticVesicleCycle .neg (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 38595283, year := 2024, kind := .review, polarity := .supports, note := "This suggests that impaired synaptic vesicle recycling might represent an early feature of Parkinson's disease, followed by axonal degeneration and the eventual loss of dopamine cell bodies in the midbrain via a 'dying back' mechanism." },
    { pmid := 41148193, year := 2025, kind := .review, polarity := .supports, note := "Thus, dysfunctional LRRK2-mediated synaptic disturbance may trigger a cascade of events that leads to dopaminergic neurodegeneration through multiple, non-mutually exclusive mechanisms." },
    { pmid := 41935042, year := 2026, kind := .review, polarity := .supports, note := "Mechanistic studies across cellular and animal models demonstrate that loss of auxilin impairs synaptic vesicle endocytosis, disrupts endolysosomal trafficking and autophagy, alters lipid homeostasis, and leads to dopaminergic neuron degeneration, while emerging glial data hint at oligodendrocyte contributions to disease pathogenesis." }
  ]

def st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss : Statement where
  id := "st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss"
  text := "iron accumulation and ferroptosis raises dopaminergic neuron loss"
  claim := .effect ironAccumulationAndFerroptosis .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 42934350, year := 2026, kind := .mechanistic, polarity := .supports, note := "Pharmacological inhibition of LCN2-SLC22A17 axis or ferroptosis alleviated dopaminergic neuron loss and PD-like symptoms caused by microglial NgBR deficiency in vitro and in vivo." },
    { pmid := 43017090, year := 2026, kind := .review, polarity := .supports, note := "At this stage, ferroptosis functions as the terminal executioner of dopaminergic neuron death. However, because iron deposition and lipid peroxidation precede overt neuronal loss in rotenone models, ferroptosis is not merely a downstream epiphenomenon; once engaged, it becomes a driver of degeneration." }
  ]

def st_bloodBrainBarrierDysfunction_neuroinflammation : Statement where
  id := "st_bloodBrainBarrierDysfunction_neuroinflammation"
  text := "blood-brain barrier dysfunction raises neuroinflammation"
  claim := .effect bloodBrainBarrierDysfunction .pos (.process neuroinflammation)
  evidence := [
    { pmid := 28223486, year := 2017, kind := .mechanistic, polarity := .supports, note := "In conclusion, acute pulmonary exposure to MWCNTs causes neuroinflammatory responses that are dependent on the disruption of BBB integrity." },
    { pmid := 42353342, year := 2026, kind := .other, polarity := .supports, note := "While MS was traditionally viewed as a primary autoimmune condition, recent research indicated that all three disorders involve a breakdown of the blood-brain barrier (BBB). This structural failure enables peripheral immune cells and cytokines to enter the brain, causing sustained neuroinflammation and accelerating disease progression." },
    { pmid := 42569353, year := 2026, kind := .review, polarity := .supports, note := "TBI frequently causes mechanical and biochemical damage to the cerebral microvasculature, leading to early disruption of blood brain barrier integrity (Rauchman et al., 2023; Yang et al., 2024b; Zhang et al., 2026) This disruption allows plasma proteins, immune cells, and inflammatory mediators to enter the brain parenchyma, thereby aggravating edema, neuroinflammation, and neuronal injury (Ghaith et al., 2022)." },
    { pmid := 42873088, year := 2026, kind := .mechanistic, polarity := .supports, note := "Neuroinflammation drives BBB disruption—degrading tight junction proteins, impairing endothelial function, and increasing vascular permeability. This, in turn, facilitates the infiltration of peripheral toxins and immune cells into the brain, further aggravating neuroinflammation and neuronal damage and ultimately forming a “neuroinflammation‐BBB breakdown‐seizure” vicious cycle." }
  ]

def st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency : Statement where
  id := "st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency"
  text := "protein serine/threonine phosphatase activity raises striatal dopaminergic transmission"
  claim := .effect pp2aPhosphataseActivationFailure .pos (.process striatalDopamine)
  evidence := [
    { pmid := 36073231, year := 2023, kind := .mechanistic, polarity := .supports, note := "PTPA orthologue knock-down in Drosophila neurons induced a significant impairment of locomotion in the climbing test. This defect was age-dependent and fully reversed by L-DOPA treatment." },
    { pmid := 40057928, year := 2025, kind := .mechanistic, polarity := .supports, note := "The combination of BBR and CAF significantly elevated PP2A levels, resulting in marked reduction of α-syn accumulation as well as motor deficits in ROT-induced mice." },
    { pmid := 41784673, year := 2026, kind := .review, polarity := .refutes, note := "This data suggests that PKA and PP2A are key proteins in maintaining dopamine homeostasis, while PKCδ indirectly contributes to methamphetamine-induced decreases in dopamine levels and tyrosine hydroxylase phosphorylation by lowering PKA activity and increasing PP2A activity [97–100]." }
  ]

def st_pharyngealPeripheralNerveAlphaSynucleinPathology_dysphagia : Statement where
  id := "st_pharyngealPeripheralNerveAlphaSynucleinPathology_dysphagia"
  text := "pharyngeal peripheral nerve alpha-synuclein pathology raises dysphagia"
  claim := .effect pharyngealPeripheralNerveAlphaSynucleinPathology .pos (.phenotype dysphagia)
  evidence := [
    { pmid := 23334595, year := 2013, kind := .observational, polarity := .supports, note := "Notably, PD patients who have had dysphagia had a higher density of α-synuclein aggregates in the pharyngeal nerves than those without dysphagia. These findings indicate that motor involvement of the pharynx in PD is one of the factors leading to oropharyngeal dysphagia commonly seen in PD patients." },
    { pmid := 41002778, year := 2025, kind := .review, polarity := .supports, note := "In addition, post-mortem studies have shown alpha-synuclein also deposits in pharyngeal nerves and muscles, also indicating a peripheral component in PD dysphagia [46,47]." },
    { pmid := 40847092, year := 2026, kind := .observational, polarity := .supports, note := "Notably, PD patients with dysphagia had higher density of PAS lesions in the pharyngeal nerves as compared with those without dysphagia. These findings suggest that PAS pathology in the PNS controlling the upper aerodigestive tract contributes, at least in part, to SSV disorders in PD." }
  ]

-- st_pontineTegmentalAlphaSynucleinPathology_lossOfDescendingDriveToInhibitoryPremotorNeurons: no sound quote, no statement.

def st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss : Statement where
  id := "st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss"
  text := "loss of descending drive to inhibitory premotor neurons raises rem sleep muscle atonia loss"
  claim := .effect lossOfDescendingDriveToInhibitoryPremotorNeurons .pos (.phenotype remSleepMuscleAtoniaLoss)
  evidence := [
    { pmid := 26074874, year := 2015, kind := .review, polarity := .supports, note := "Pharmacological activation of SubC cells can induce REM sleep motor atonia (6–13); whereas, SubC lesions can prevent REM sleep atonia and/or reduce REM sleep amounts (7, 8)." },
    { pmid := 37371392, year := 2023, kind := .review, polarity := .supports, note := "Within the REM phase, excitatory sublateral dorsal/subcoeruleus nucleus glutamatergic neurons augment spinal cord inhibitory interneurons to hyperpolarize and then prevent the spinal motoneuron pool, leading to REM sleep atonia, so sublateral dorsal/subcoeruleus nucleus lesions resulting from brain lesions in the dorsal pons cause REM sleep atonia loss and may lead to clinical RBD [24,157]." },
    { pmid := 42572736, year := 2026, kind := .observational, polarity := .supports, note := "Experimental and clinicopathological studies suggest that REM atonia is generated by a distributed brainstem network involving the sublaterodorsal region of the pons and medullary inhibitory pathways projecting to spinal motoneurons. Disruption of these pathways may lead to loss of REM atonia and the emergence of dream-enacting behaviors." },
    { pmid := 42905881, year := 2026, kind := .observational, polarity := .supports, note := "Animal studies provide additional mechanistic context: partial lesions of the sublaterodorsal nucleus (SLD), the corresponding REM‐atonia‐related region in rodents, can produce REM sleep and RBD‐like behaviors together with reduced and fragmented REM sleep, whereas more extensive SLD lesions can markedly suppress REM sleep and RBD‐like behaviors [14, 43]." },
    { pmid := 42921079, year := 2026, kind := .observational, polarity := .supports, note := "For instance, targeted ablation of these Crhbp-positive SLD neurons markedly reduces REM sleep and impairs REM atonia in mice,15 and single-unit recordings have shown that medulla-projecting Crhbp-positive neurons are predominantly REM sleep-active, with firing rates that correlate negatively with EMG activity during REM sleep.48" }
  ]

def st_cardiacAndVascularSympatheticNoradrenergicDenervation_deficientNorepinephrineReleaseOnStanding : Statement where
  id := "st_cardiacAndVascularSympatheticNoradrenergicDenervation_deficientNorepinephrineReleaseOnStanding"
  text := "cardiac and vascular sympathetic noradrenergic denervation lowers norepinephrine secretion"
  claim := .effect cardiacAndVascularSympatheticNoradrenergicDenervation .neg (.process deficientNorepinephrineReleaseOnStanding)
  evidence := [
    { pmid := 39355336, year := 2024, kind := .review, polarity := .supports, note := "In addition, sympathetic denervation to the extracardiac blood vessels occurs, affecting both noradrenaline release and vasoconstriction during standing (258). Normally, the noradrenaline level is doubled during standing after almost 5 min; however, this level appears to be decreased in patients with PD-OH than in those without OH (166,261)." },
    { pmid := 40851689, year := 2025, kind := .review, polarity := .supports, note := "Neurogenic orthostatic hypotension is due to a deficiency of norepinephrine release due to damage to sympathetic nerves, often occurring in synucleinopathies such as PD, multiple system atrophy, and pure autonomic failure (PAF) [38,61]." },
    { pmid := 40969775, year := 2025, kind := .review, polarity := .supports, note := "nOH is a disorder with reduced NE release from postganglionic sympathetic neurons innervating the peripheral vasculature. Synucleinopathies are associated with postganglionic patterns of neuronal cell loss in PD or preganglionic and postganglionic damage in the case of multiple system atrophy. Regardless of where the lesion is located, patients with synucleinopathies may have impaired NE release, leading to insufficient vasoconstriction and a drop in blood pressure upon standing." },
    { pmid := 42991361, year := 2026, kind := .review, polarity := .supports, note := "The pathophysiology of nOH involves inadequate sympathetic noradrenergic activation during standing. Both baroreflex dysfunction and peripheral sympathetic denervation may contribute." }
  ]

-- st_intermediolateralNucleusPreganglionicNeuronLoss_deficientNorepinephrineReleaseOnStanding: no sound quote, no statement.

def st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction : Statement where
  id := "st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction"
  text := "norepinephrine secretion raises vasoconstriction of artery involved in baroreceptor response to lowering of systemic arterial blood pressure"
  claim := .effect deficientNorepinephrineReleaseOnStanding .pos (.process failureOfBaroreflexMediatedVasoconstriction)
  evidence := [
    { pmid := 28050656, year := 2017, kind := .review, polarity := .supports, note := "In addition to meeting the definition for OH, patients with nOH have impairment of the autonomic nervous system that is characterized by failure to provide adequate autonomic postural responses, most prominently systemic vasoconstriction and a compensatory increase in heart rate sufficient to maintain blood pressure. This deficit is, in large part, attributed to insufficient norepinephrine release from sympathetic nerves [9]." },
    { pmid := 40851689, year := 2025, kind := .review, polarity := .supports, note := "The degeneration of these particular neurons results in inadequate release of norepinephrine in diseases such as PD. Consequently, this impedes the essential vasoconstriction upon standing, leading to a decrease in BP called OH [174]." }
  ]

def st_neuroinflammation_complementC3C3aRActivationInDepression : Statement where
  id := "st_neuroinflammation_complementC3C3aRActivationInDepression"
  text := "neuroinflammation raises complement c3-c3ar activation in depression"
  claim := .effect neuroinflammation .pos (.phenotype complementC3C3aRActivationInDepression)
  evidence := [
    { pmid := 41324729, year := 2025, kind := .mechanistic, polarity := .supports, note := "In the context of PD, Kir6.1 KO astrocytes promote the activation of astrocytic NF-κB, resulting in the release of extracellular C3." },
    { pmid := 41594697, year := 2026, kind := .review, polarity := .supports, note := "TLR2 activation in both neurons and astrocytes suppresses autophagy and reduces α-synuclein clearance, promoting A1-like neurotoxic reactivity marked by the upregulation of SerpinG1, complement component C3, proteasome subunit beta type-8 (PSMB8), and guanylate-binding protein 2 (GBP2) [70]." },
    { pmid := 42608731, year := 2026, kind := .review, polarity := .supports, note := "In the pathological microenvironment of PD, activated astrocytes, in addition to microglia, secrete complement C3 [100]." }
  ]

def st_striatalDopamineDeficiency_gutMicrobiomeDysbiosis : Statement where
  id := "st_striatalDopamineDeficiency_gutMicrobiomeDysbiosis"
  text := "striatal dopaminergic transmission lowers gut microbiome dysbiosis"
  claim := .effect striatalDopamine .neg (.phenotype gutMicrobiomeDysbiosis)
  evidence := [
    { pmid := 35257836, year := 2022, kind := .mechanistic, polarity := .supports, note := "Mesencephalic DA neuron degeneration also caused the gut microbiota dysbiosis." },
    { pmid := 42732868, year := 2027, kind := .mechanistic, polarity := .supports, note := "Together, these findings demonstrate that neurotrauma in the DA system can compromise gut integrity and microbial composition, supporting a brain-to-gut axis in PD pathophysiology and identifying gut barrier protection as a potential therapeutic target." }
  ]

def st_striatalDopamineDeficiency_intestinalTightJunctionProteinLoss : Statement where
  id := "st_striatalDopamineDeficiency_intestinalTightJunctionProteinLoss"
  text := "striatal dopaminergic transmission raises tight junction organization"
  claim := .effect striatalDopamine .pos (.process intestinalTightJunctionProteinLoss)
  evidence := [
    { pmid := 37271045, year := 2023, kind := .mechanistic, polarity := .supports, note := "Here, 6-OHDA was administered unilaterally either to the rat medial forebrain bundle (MFB) or striatum. Increased levels of glial fibrillary acidic protein in the ileum and colon were detected at 5 weeks postlesion. 6-OHDA decreased the Zonula occludens protein 1 barrier integrity score, suggesting increased colonic permeability." },
    { pmid := 42732868, year := 2027, kind := .mechanistic, polarity := .supports, note := "However, the tight junction protein zona occludens-1 (ZO-1) had marked reductions in both the ileum and more profoundly in the colon, indicating regional vulnerability. 6-OHDA-lesioned rats also exhibited alterations in specific gram-negative bacterial classes and reduced short-chain fatty acid levels (SCFAs). Together, these findings demonstrate that neurotrauma in the DA system can compromise gut integrity and microbial composition, supporting a brain-to-gut axis in PD pathophysiology and identifying gut barrier protection as a potential therapeutic target." }
  ]

def st_entericAlphaSynucleinSeeding_vagalBrainstemAlphaSynucleinPropagation : Statement where
  id := "st_entericAlphaSynucleinSeeding_vagalBrainstemAlphaSynucleinPropagation"
  text := "enteric alpha-synuclein seeding raises vagal-brainstem alpha-synuclein propagation"
  claim := .effect entericAlphaSynucleinSeeding .pos (.phenotype vagalBrainstemAlphaSynucleinPropagation)
  evidence := [
    { pmid := 31255487, year := 2019, kind := .mechanistic, polarity := .supports, note := "Truncal vagotomy and α-syn deficiency prevented the gut-to-brain spread of α-synucleinopathy and associated neurodegeneration and behavioral deficits." },
    { pmid := 39241780, year := 2024, kind := .mechanistic, polarity := .supports, note := "Gut pathology was initially observed, and α-Syn or Tau pathology was subsequently propagated into the DMV or NTS and then to other brain regions." },
    { pmid := 40362234, year := 2025, kind := .review, polarity := .supports, note := "The initial report on the inoculation of different forms of aSyn, that is, monomer, oligomer, and fibrillar species, into the rat intestine showed that they were transported via the vagus nerve to the DMV in a time-dependent manner [31]." },
    { pmid := 41143245, year := 2025, kind := .review, polarity := .supports, note := "Mice injected in the intestine with PD brain lysates containing α-Syn aggregates showed a time-dependent transport along the vagus nerve, ultimately reaching the brainstem (Holmqvist et al., 2014)." },
    { pmid := 41488327, year := 2025, kind := .mechanistic, polarity := .supports, note := "In mice that underwent vagotomy, aggregates were not observed in the brain implying that α-syn aggregates were transported to the brain from the intestine via the vagus nerve." },
    { pmid := 42782818, year := 2026, kind := .review, polarity := .supports, note := "Injection of α-Syn preformed fibrils into the gastrointestinal tract of mice induced progressive brain α-Syn pathology that was prevented by truncal vagotomy, supporting the possibility of vagus-mediated gut-to-brain propagation [12]." },
    { pmid := 42819344, year := 2026, kind := .review, polarity := .supports, note := "Experimental studies have demonstrated that pathological α-synuclein introduced into the gastrointestinal wall can propagate from the enteric nervous system to anatomically connected brain regions via the vagus nerve, with subsequent dopaminergic neurodegeneration and motor and non-motor abnormalities." },
    { pmid := 42860646, year := 2026, kind := .review, polarity := .supports, note := "Pathological α-synuclein fibrils injected into the duodenal muscularis propagate trans-synaptically along the vagus nerve to the brainstem and beyond in rodent models, and truncal vagotomy abolishes this spread [12]." },
    { pmid := 42942875, year := 2026, kind := .review, polarity := .supports, note := "In mice, injection of α-synuclein preformed fibrils into the pyloric and duodenal muscularis produced sequential, vagus-dependent propagation of phosphorylated α-synuclein pathology to the brain, followed by neurodegeneration and behavioral deficits [4]." },
    { pmid := 43081068, year := 2026, kind := .review, polarity := .supports, note := "Preclinical support for this gut-first (referred to as ‘body-first’) model comes from transgenic mouse models in which enteric overexpression of α-synuclein produced time-dependent aggregate formation within enteric neurons, propagation to the brainstem through the vagus nerve, and gastrointestinal (GI) dysmotility." },
    { pmid := 43081068, year := 2026, kind := .review, polarity := .refutes, note := "Following enteric α-synuclein induction in one study, minor rat brainstem pathology detected after preformed-fibril injection was then absent at later time points, and no brain pathology was detected in non-human primates at 12 months in spite of persistent enteric pathology (136)." }
  ]

def st_vagalBrainstemAlphaSynucleinPropagation_pontineTegmentalAlphaSynucleinPathology : Statement where
  id := "st_vagalBrainstemAlphaSynucleinPropagation_pontineTegmentalAlphaSynucleinPathology"
  text := "vagal-brainstem alpha-synuclein propagation raises pontine tegmental alpha-synuclein pathology"
  claim := .effect vagalBrainstemAlphaSynucleinPropagation .pos (.phenotype pontineTegmentalAlphaSynucleinPathology)
  evidence := [
    { pmid := 33880502, year := 2021, kind := .mechanistic, polarity := .supports, note := "The templating pathology propagates retrogradely along the parasympathetic pathway to the DMV (stage 1) in aged but not in young rats, and subsequent caudo-rostral propagation is seen in the brainstem with involvement of the locus coeruleus (stage 2) and substantia nigra pars reticulata (stage 3)." },
    { pmid := 35897024, year := 2022, kind := .review, polarity := .supports, note := "Supporting these findings from human PD patients, data from rodent and non-human primate models have shown that intra-intestinal injection of alpha-synuclein fibrils triggers aggregation of phosphorylated alpha-synuclein at the dorsal motor nucleus of the vagus nerve, followed by the locus coeruleus and substantia nigra via the vagus nerve in a longitudinal follow-up [32, 46, 47]." },
    { pmid := 37108366, year := 2023, kind := .review, polarity := .supports, note := "Following gastrointestinal PFF injection, phosphorylated α-synuclein in the CNS was first detected in the DMN of the vagus and then in the locus coeruleus, amygdala, substantia nigra, and eventually the prefrontal cortex, closely mirroring the Braak staging scheme for PD." },
    { pmid := 37147392, year := 2023, kind := .review, polarity := .supports, note := "Braak et al. examined the appearance of Lewy bodies in PD patients without cognitive symptoms and healthy participants and observed that the distribution of Lewy bodies ascended from the dorsal vagal nucleus to the locus coeruleus and substantia nigra4." },
    { pmid := 38203531, year := 2023, kind := .review, polarity := .supports, note := "The vagus-dependent spread of pathology has also been confirmed in a mouse model. αSyn PFFs inoculation into the stomach and duodenum of the WT mouse resulted in the development of pS129-αSyn inclusions, first in the dorsal motor nucleus of the vagus nerve, then in the locus coeruleus, amygdala, SN, and finally in the prefrontal cortex, reflecting the Braak staging of PD." },
    { pmid := 40334069, year := 2025, kind := .review, polarity := .supports, note := "In terms of imaging, techniques such as MRI and PET have been applied to study changes in brain structure and function in PD patients, revealing microstructural changes in brain regions associated with α-syn aggregation, such as the substantia nigra and striatum, which correlate with the severity of clinical symptoms. − α-syn pathology follows a caudo-rostral gradient per Braak staging: initial aggregation in the dorsal motor nucleus of the vagus (Stage 1) progresses to locus coeruleus (Stage 2), substantia nigra (Stage 3), limbic cortex (Stage 4), and ultimately neocortex (Stages 5 and 6)." },
    { pmid := 40399949, year := 2025, kind := .review, polarity := .supports, note := "[107]Injection of α-synuclein preformed fibrils into the duodenum of bacterial artificial genome rats2–4 months post-injection α-synuclein propagated from duodenum to dorsal motor nucleus of the vagus to the LC to SN in the midbrain." },
    { pmid := 41479772, year := 2025, kind := .review, polarity := .supports, note := "10 , 112 The propagation of neuroinflammation occurs through dual routes: (1) a systemic pathway where gut‐derived inflammatory mediators (e.g., LPS, proinflammatory cytokines) enhance BBB permeability, activating microglial responses 58 , 83 and (2) a vagal route through which α‐synuclein fibrils spread in a prion‐like manner via Lymphocyte‐Activation Gene 3 (LAG3)/neurexin1β receptors, first accumulating in the dorsal motor nucleus of the vagus nerve before spreading to the locus coeruleus and substantia nigra pars compacta." },
    { pmid := 42845985, year := 2026, kind := .review, polarity := .supports, note := "Perhaps most directly relevant to the gut-to-brain propagation hypothesis, a transneuronal transmission model demonstrated that injection of pathologic α-synuclein preformed fibrils into the gut wall of wild-type mice produces progressive α-synuclein pathology that ascends via the vagus nerve — first appearing in the dorsal motor nucleus of the vagus and subsequently in the locus coeruleus and substantia nigra pars compacta, in a pattern consistent with Braak’s staging scheme — and that this spread is prevented by vagotomy or by genetic α-synuclein knockout (6)." }
  ]

def st_alphaSynucleinAggregation_nigralCellularSenescence : Statement where
  id := "st_alphaSynucleinAggregation_nigralCellularSenescence"
  text := "alpha-synuclein aggregation raises nigral cellular senescence"
  claim := .effect inclusionAssembly .pos (.process nigralCellularSenescence)
  evidence := [
    { pmid := 34359864, year := 2021, kind := .mechanistic, polarity := .supports, note := "Our results demonstrate that α-syn PFF-induced toxicity reduces the levels of Lamin B1 and HMGB1, both established markers of cellular senescence, in correlation with an increase in the levels of p21, a cell cycle-arrester and senescence marker, in both reactive astrocytes and microglia in mouse brains." },
    { pmid := 35136202, year := 2022, kind := .mechanistic, polarity := .supports, note := "Here, we showed that the overexpression of α-synuclein leads to cellular senescence and impaired DDRs in both in vitro and in vivo models of synucleinopathy." },
    { pmid := 37047285, year := 2023, kind := .review, polarity := .supports, note := "Recent evidence also shows that pathogenic α-synuclein is sufficient to induce DNA damage and cellular senescence in several brain cell types [71,121,122]." },
    { pmid := 38566081, year := 2024, kind := .inVitro, polarity := .supports, note := "To define it, we treated the astrocytes with α-Syn PFF, a pathological marker of PD, to induce premature senescence of astrocytes. α-Syn PFF significantly increased the expression of senescence marker p16INK4a in astrocytes." },
    { pmid := 39033779, year := 2024, kind := .review, polarity := .supports, note := "In line with this, the artificial induction of the aggregation of a-SYN has been shown to be sufficient to drive neuronal senescence [15]." },
    { pmid := 40723779, year := 2025, kind := .mechanistic, polarity := .supports, note := "Our analysis revealed a significant upregulation of Cdkn1a and Cdkn2a mRNA levels in α-synuclein-treated mice compared to WT controls, reinforcing the idea that α-synuclein accumulation promotes a senescent phenotype in midbrain cells." },
    { pmid := 41496593, year := 2026, kind := .mechanistic, polarity := .supports, note := "These findings suggest that Snca enhancer deletion attenuates PFF-induced microglial senescence." },
    { pmid := 41766856, year := 2026, kind := .review, polarity := .supports, note := "Specifically, α-synuclein preformed fibrils (PFFs) have been demonstrated to directly induce cellular senescence in both astrocytes and microglia, as evidenced by a decline in lamin B1 and HMGB1, coupled with an increase in p21 expression-well-characterized biomarkers of cellular senescence (36)." },
    { pmid := 42445617, year := 2026, kind := .review, polarity := .supports, note := "Together, this suppresses glutamate uptake, disrupts homeostasis, and exacerbates excitotoxic damage.52,58 Meanwhile, α-Syn disrupts mitochondrial respiratory chain coupling and oxidative phosphorylation, elevating astrocytic ROS and oxidative stress.48 Notably, α-Syn pathology directly induces astrocyte senescence, and interventions inhibiting aggregation or clearing senescent astrocytes improve degenerative state in midbrain organoid models.59,60" }
  ]

def st_reactiveAstrogliosis_bloodBrainBarrierDysfunction : Statement where
  id := "st_reactiveAstrogliosis_bloodBrainBarrierDysfunction"
  text := "reactive astrogliosis raises blood-brain barrier dysfunction"
  claim := .effect reactiveAstrogliosis .pos (.phenotype bloodBrainBarrierDysfunction)
  evidence := [
    { pmid := 37830550, year := 2023, kind := .review, polarity := .supports, note := "However, in PD, reactive astrocytes have been shown to significantly reduce their expression of growth factors [113] and thus, decrease the production of TJ proteins, leading to BBB leakage." },
    { pmid := 39030617, year := 2024, kind := .review, polarity := .supports, note := "Activated astrocytes secrete VEGFA and NO, causing downregulation of TJs. αSyn PFFs activate pericytes, microglia, and astrocytes, promoting the release of cytokines (IL-1-α, IL-1-β, IL-6, TNF-α, IFN-γ), MMP-9, and ROS, triggering inflammatory reactions and cellular degeneration in ECs, thereby increasing BBB permeability." },
    { pmid := 39574123, year := 2024, kind := .review, polarity := .supports, note := "Triggered by pathophysiological conditions, activated astrocytes disrupt the BBB components by secreting matrix metalloproteinases 9 (MMP-9) and proinflammatory cytokines such as IL-1β, IL-6, and tumor necrosis factor-α (TNFα), which leads to BBB leakage due to exacerbated inflammation [67, 68]." },
    { pmid := 40538417, year := 2025, kind := .review, polarity := .supports, note := "However, in PD, reactive astrocytes have been shown to significantly reduce the expression of growth factors, which in turn decreases the production of tight junction proteins and leads to loss of BBB integrity." },
    { pmid := 41078309, year := 2025, kind := .review, polarity := .supports, note := "A1‐reactive astrocytes release inflammatory factors, which can cause damage to the blood–brain barrier [63]." },
    { pmid := 42445617, year := 2026, kind := .review, polarity := .supports, note := "These molecules stabilize endothelial tight junctions and maintain BBB integrity.151 They can also modulate cerebral microvascular permeability through astrocyte-endothelial communication.152 Additionally, astrocytes can produce vascular endothelial growth factor-A,153 a critical regulator of BBB permeability, which then activates endothelial nitric oxide synthase in endothelial cells and downregulates the expression of occludin and claudin 5.154 Reactive astrocytes can compromise the BBB and facilitate infiltration of peripheral immune cells, which further exacerbates chronic neuroinflammation and PD pathology.144,155 Hence, astrocytes function as “gatekeepers” to prevent peripheral immune cell infiltration into brain." },
    { pmid := 42557483, year := 2026, kind := .review, polarity := .supports, note := "M1 microglia and A1 astrocytes release pro-inflammatory cytokines, which increase BBB permeability, promoting the infiltration of peripheral T cells and monocytes across the BBB and aggravating the neurodegeneration of dopaminergic neurons." },
    { pmid := 43033470, year := 2026, kind := .review, polarity := .supports, note := "Aberrant Ca2+ signaling in reactive astrocytes amplifies cytokine release, alters gliotransmission, and compromises blood-brain barrier integrity, contributing to the progression of disorders such as multiple sclerosis, Alzheimer’s disease, Parkinson’s disease, epilepsy, and chronic pain (Figure 2)." }
  ]

def st_alphaSynucleinAggregation_cardiacAndVascularSympatheticNoradrenergicDenervation : Statement where
  id := "st_alphaSynucleinAggregation_cardiacAndVascularSympatheticNoradrenergicDenervation"
  text := "alpha-synuclein aggregation raises cardiac and vascular sympathetic noradrenergic denervation"
  claim := .effect inclusionAssembly .pos (.phenotype cardiacAndVascularSympatheticNoradrenergicDenervation)
  evidence := [
    { pmid := 18079166, year := 2008, kind := .observational, polarity := .supports, note := "These findings indicate that accumulation of alpha-synuclein aggregates in the distal axons of the cardiac sympathetic nervous system precedes that of neuronal somata or neurites in the paravertebral sympathetic ganglia and that heralds centripetal degeneration of the cardiac sympathetic nerve in PD, which sharply contrasts with slight changes in MSA." },
    { pmid := 36711204, year := 2022, kind := .observational, polarity := .supports, note := "Degeneration of the cardiac sympathetic system due to abnormal aggregation of α-synuclein has been used to diagnose PD by means of metaiodobenzylguanidine (MIBG) scintigraphy (Orimo et al., 2008)." },
    { pmid := 37993489, year := 2023, kind := .observational, polarity := .supports, note := "For the effect of PD on the increased incidence of CAD, we believe that the following mechanisms exist: First, PD is a Lewy body diseases, and excessive deposition of Lewy bodies in PD patients was clarified and reported in 1997, and excessive deposition of Lewy bodies leads to cardiac sympathetic denervation29." },
    { pmid := 39120295, year := 2024, kind := .review, polarity := .supports, note := "The loss of myocardial noradrenergic innervation together with the loss of myocardial norepinephrine caused by Lewy body deposition are responsible for orthostatic hypotension with substantial drop in systolic and diastolic blood pressure of at least 20 mmHg and 10 mmHg, respectively [273]." },
    { pmid := 40362234, year := 2025, kind := .review, polarity := .supports, note := "Uchihara claimed that retrograde degeneration in hyperbranching axons due to aSyn aggregate accumulation in distal axons, as observed in nigral dopaminergic neurons and cardiac sympathetic neurons, is a typical neurodegenerative process in Lewy body disease, consistent with multifocal aSyn seed generation in distal axons [38]." },
    { pmid := 42564339, year := 2026, kind := .observational, polarity := .supports, note := "A hallmark extracerebral feature of PD is postganglionic cardiac sympathetic denervation, resulting from the pathological deposition of alpha-synuclein within the paravertebral ganglia and myocardial nerve terminals." },
    { pmid := 42998901, year := 2026, kind := .observational, polarity := .supports, note := "In contrast, the mechanism for Parkinson's disease is degeneration of the cardiac sympathetic neurons and brainstem autonomic neurons due to abnormal accumulations of alpha‐synuclein proteins." }
  ]

def st_pontineTegmentalAlphaSynucleinPathology_remSleepMuscleAtoniaLoss : Statement where
  id := "st_pontineTegmentalAlphaSynucleinPathology_remSleepMuscleAtoniaLoss"
  text := "pontine tegmental alpha-synuclein pathology raises rem sleep muscle atonia loss"
  claim := .effect pontineTegmentalAlphaSynucleinPathology .pos (.phenotype remSleepMuscleAtoniaLoss)
  evidence := [
    { pmid := 33170925, year := 2020, kind := .mechanistic, polarity := .supports, note := "As a result, we recapitulated RBD-like behaviours in the mice and further showed that the α-synucleinopathy and neuron degeneration identified within the sublaterodorsal tegmental nucleus acted as the neuropathological substrates." },
    { pmid := 36362177, year := 2022, kind := .mechanistic, polarity := .supports, note := "A recent study has demonstrated that inoculation of α-syn PFFs into the sublaterodorsal (SLD) tegmental nucleus induced selective apoptosis of SLD neurons, leading to stationary RWA phenotypes during 3 mpi [13]." },
    { pmid := 41548850, year := 2026, kind := .mechanistic, polarity := .supports, note := "We microinjected G51D mutant α-syn fibrils into the pontine tegmental area of the brainstem in mice, a region critically involved in REM sleep regulation, and evaluated the effects on sleep architecture, pathologic progression, and motor function. Our results revealed that microinjection of G51D fibrils into the brainstem induces more extensive pathologic changes compared with wild-type fibrils and leads to the sequential emergence of RBD-like behaviors, motor deficits, and dopaminergic neuronal loss." }
  ]

def st_serotonergicRapheNeuronLoss_serotonergicTransmission : Statement where
  id := "st_serotonergicRapheNeuronLoss_serotonergicTransmission"
  text := "serotonergic raphe neuron loss lowers serotonergic synaptic transmission"
  claim := .effect serotonergicRapheNeuronLoss .neg (.process serotonergicTransmission)
  evidence := [
    { pmid := 22033559, year := 2004, kind := .review, polarity := .supports, note := "Loss of 5-HT-producing nMR neurons leads to corresponding serotonergic denervation throughout the neuraxis, including cerebral cortex, basal ganglia, brain stem, and spinal cord.48" },
    { pmid := 40903701, year := 2025, kind := .review, polarity := .supports, note := "In alignment with the impact of 5-HT on impulsive action, rat studies demonstrated that 5,7-DHT lesions to the serotonergic dorsal and median raphe nuclei, which produced selective and substantial 5-HT depletion in the parietal cortex, hippocampus, amygdala, nucleus accumbens, and hypothalamus, induced a significant bias towards the immediate, smaller reward in the acquisition of a temporal discounting two-choice task [156]." }
  ]

def st_remSleepMuscleAtoniaLoss_sleepDisturbance : Statement where
  id := "st_remSleepMuscleAtoniaLoss_sleepDisturbance"
  text := "rem sleep muscle atonia loss raises sleep disturbance"
  claim := .effect remSleepMuscleAtoniaLoss .pos (.phenotype sleepDisturbance)
  evidence := [
    { pmid := 30323786, year := 2018, kind := .review, polarity := .supports, note := "Idiopathic REM sleep behavior disorder (iRBD) is a parasomnia characterized by the lack of normal skeletal muscle atonia during REM sleep, resulting in dream-enacting behaviors often associated with violent or aggressive dreams (16)." },
    { pmid := 42165013, year := 2026, kind := .review, polarity := .supports, note := "Rapid eye movement (REM) sleep behavior disorder (RBD) is a parasomnia characterized by the loss of physiological muscle atonia during REM sleep, resulting in complex motor behaviors that often mirror the content of vivid dreams." },
    { pmid := 42314103, year := 2026, kind := .observational, polarity := .supports, note := "REM sleep behavior disorder (RBD) is characterized by loss of REM sleep atonia leading to dream enactment behavior." },
    { pmid := 42984845, year := 2026, kind := .review, polarity := .supports, note := "RBD is characterized by the loss of physiological REM sleep atonia, resulting in abnormal motor behaviors that reflect the enactment of dream content (Boeve et al., 2007; Peever and Fuller, 2017; Dauvilliers et al., 2018)." },
    { pmid := 42997636, year := 2026, kind := .review, polarity := .supports, note := "Rapid eye movement (REM) sleep behavior disorder (RBD) is a parasomnia in which patients physically act out their dreams due to loss of the normal muscle paralysis that occurs during REM sleep." },
    { pmid := 43045430, year := 2027, kind := .review, polarity := .supports, note := "Rapid eye movement (REM) sleep behavior disorder (RBD) is a parasomnia characterized by dream enactment behaviors resulting from loss of normal REM sleep atonia." }
  ]

-- st_entericAlphaSynucleinSeeding_chronicConstipation: no sound quote, no statement.

def st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction : Statement where
  id := "st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction"
  text := "vasoconstriction of artery involved in baroreceptor response to lowering of systemic arterial blood pressure lowers abnormal autonomic nervous system physiology"
  claim := .effect failureOfBaroreflexMediatedVasoconstriction .neg (.phenotype autonomicDysfunction)
  evidence := [
    { pmid := 22094370, year := 2012, kind := .review, polarity := .supports, note := "PD+OH patients have failure of both the parasympathetic and sympathetic components of the arterial baroreflex. OH in PD therefore seems to reflect a 'triple whammy' of cardiac and extra-cardiac noradrenergic denervation and baroreflex failure." },
    { pmid := 22678960, year := 2012, kind := .review, polarity := .supports, note := "Indeed, patients with ineffective sympathetic adrenergic vasoconstriction rapidly develop orthostatic hypotension, prohibiting effective upright activities." },
    { pmid := 30190008, year := 2018, kind := .review, polarity := .supports, note := "Neurogenic orthostatic hypotension is a highly prevalent and disabling feature of autonomic failure due to both peripheral and central neurodegenerative diseases. Community-based epidemiological studies have demonstrated a high morbidity and mortality associated with neurogenic orthostatic hypotension. It is due to impairment of baroreflex-mediated vasoconstriction of the skeletal muscle and splanchnic circulation and is caused by damage or dysfunction at central and/or peripheral sites in the baroreflex efferent pathway." },
    { pmid := 43173692, year := 2026, kind := .review, polarity := .supports, note := "Orthostatic hypotension, which is present in a substantial proportion of PwP even during the prodromal stage [40], is another manifestation of impaired sympathetic vasoconstrictor responses in PD." }
  ]

end BioLean.Stress.Parkinsons
