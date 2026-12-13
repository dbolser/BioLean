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
    { pmid := 38744846, year := 2024, kind := .mechanistic, polarity := .refutes, note := "Conditional knockout of Ndufs4 (subunit of mitochondrial complex I) failed to recapitulate the loss of dopaminergic neurons or the motor deficits throughout the lifespan of mice, suggesting that Complex I dysfunction may not universally lead to parkinsonian symptoms.258" },
    { pmid := 42004433, year := 2026, kind := .review, polarity := .supports, note := "In PD, mitochondrial dysfunction is an early and pivotal event driving dopaminergic neuronal loss." },
    { pmid := 43140329, year := 2026, kind := .inVitro, polarity := .supports, note := "The multifaceted nature of PD means that the death of dopaminergic neurons can be caused by several other processes, which include mitochondrial dysfunction [7]." }
  ]

-- st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction: no sound quote, no statement.

-- st_mapkDysregulation_alphaSynucleinAggregation: no sound quote, no statement.

-- st_reactiveAstrogliosis_dopaminergicNeuronLoss: no sound quote, no statement.

-- st_complementC3C3aRActivationInDepression_depression: no sound quote, no statement.

-- st_serotonergicRapheNeuronLoss_anxiety: no sound quote, no statement.

-- st_posteriorCorticalAndLimbicAtrophy_hallucinations: no sound quote, no statement.

-- st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction: no sound quote, no statement.

def st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction : Statement where
  id := "st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction"
  text := "gut microbiome dysbiosis raises intestinal inflammation and barrier dysfunction"
  claim := .effect gutMicrobiomeDysbiosis .pos (.phenotype intestinalInflammationAndBarrierDysfunction)
  evidence := [
    { pmid := 42883955, year := 2026, kind := .review, polarity := .supports, note := "Dysbiosis activates PRRs and promotes local inflammation, impairing gut barrier function [57]." },
    { pmid := 42903485, year := 2026, kind := .review, polarity := .supports, note := "Dysbiosis, by contrast, can shift the balance toward a pro-inflammatory state, increase zonulin release and weaken the barrier." },
    { pmid := 42943623, year := 2026, kind := .review, polarity := .supports, note := "Microbial imbalance can increase intestinal epithelial permeability, facilitating the translocation of bacterial products such as lipopolysaccharide (LPS) into the circulation, which in turn activates peripheral immune cells, including hepatic Kupffer cells, to release pro-inflammatory cytokines such as interleukin-1β (IL-1β), tumor necrosis factor-α (TNF-α), and IL-6 [35,36]." }
  ]

-- st_intestinalTightJunctionProteinLoss_intestinalInflammationAndBarrierDysfunction: no sound quote, no statement.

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

-- st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation: no sound quote, no statement.

-- st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation: no sound quote, no statement.

-- st_nigralCellularSenescence_neuroinflammation: no sound quote, no statement.

def st_oxidativeStress_dopaminergicNeuronLoss : Statement where
  id := "st_oxidativeStress_dopaminergicNeuronLoss"
  text := "oxidative stress raises dopaminergic neuron loss"
  claim := .effect oxidativeStress .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 19076434, year := 2008, kind := .mechanistic, polarity := .supports, note := "In the 1-methyl-4-phenyl-1,2,3,6-tetrahydropyridine (MPTP) mouse model of PD, time-course experiments suggest that oxidative stress is an early event that may directly kill some of the dopaminergic neurons." },
    { pmid := 24252804, year := 2013, kind := .review, polarity := .supports, note := "Oxidative stress plays an important role in the degeneration of dopaminergic neurons in Parkinson's disease (PD)." },
    { pmid := 26411690, year := 2015, kind := .mechanistic, polarity := .supports, note := "An acute oxidative stress was applied to mDA neurons by injecting 6-OHDA (a superoxide-producing drug specifically captured by mDA neurons) directly into the SNpc. This induced, within 6 hr, the loss of 35% of the TH+ neurons and the formation of multiple abnormal γ-H2AX foci in about 26% of the remaining ones (Figures 2A and 2B), only in the ipsilateral SNpc." },
    { pmid := 31432604, year := 2019, kind := .review, polarity := .supports, note := "Movement dysfunction in PD results from the progressive death of dopaminergic neurons in the substantia nigra pars compacta (SNc), and accumulating evidence implicates oxidative stress as a key driver of the complex degenerating cascade underlying dopaminergic neurodegeneration in all forms of PD (Blesa, Trigo‐Damas, Quiroga‐Varela, & Jackson‐Lewis, 2015; Dias, Junn, & Mouradian, 2013)." },
    { pmid := 37373023, year := 2023, kind := .mechanistic, polarity := .supports, note := "The persistent and prolonged activation of proinflammatory cytokines and excessive generation of free oxygen radicals by the microglia and astrocytes results in oxidative stress and neuroinflammation, the key pathogenic events that lead to the loss of dopaminergic neurons and the progression of symptoms of PD [9,10]." }
  ]

-- st_calciumDysregulation_dopaminergicNeuronLoss: no sound quote, no statement.

def st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction : Statement where
  id := "st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction"
  text := "endoplasmic reticulum stress lowers autophagy"
  claim := .effect endoplasmicReticulumStress .neg (.process autophagy)
  evidence := [
    { pmid := 42274487, year := 2026, kind := .review, polarity := .supports, note := "Excessive ERS can lead to apoptosis, inflammatory responses, Ca2+ homeostasis imbalance, oxidative stress, and autophagy inhibition, thereby contributing to the onset and progression of major depressive disorder (MDD) [5]." },
    { pmid := 43111542, year := 2026, kind := .inVitro, polarity := .supports, note := "Evidence from other systems shows that sustained ER stress can elevate lysosomal pH by downregulating V-ATPase assembly factors, and IRE1–TRAF2 signaling under prolonged stress has been shown to inhibit autophagic flux and significantly reduce lysosomal cathepsin activity [17, 18]." }
  ]

-- st_synapticDysfunction_dopaminergicNeuronLoss: no sound quote, no statement.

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
    { pmid := 42353342, year := 2026, kind := .review, polarity := .supports, note := "While MS was traditionally viewed as a primary autoimmune condition, recent research indicated that all three disorders involve a breakdown of the blood-brain barrier (BBB). This structural failure enables peripheral immune cells and cytokines to enter the brain, causing sustained neuroinflammation and accelerating disease progression." },
    { pmid := 42569353, year := 2026, kind := .review, polarity := .supports, note := "TBI frequently causes mechanical and biochemical damage to the cerebral microvasculature, leading to early disruption of blood brain barrier integrity (Rauchman et al., 2023; Yang et al., 2024b; Zhang et al., 2026) This disruption allows plasma proteins, immune cells, and inflammatory mediators to enter the brain parenchyma, thereby aggravating edema, neuroinflammation, and neuronal injury (Ghaith et al., 2022)." },
    { pmid := 42873088, year := 2026, kind := .mechanistic, polarity := .supports, note := "Neuroinflammation drives BBB disruption—degrading tight junction proteins, impairing endothelial function, and increasing vascular permeability. This, in turn, facilitates the infiltration of peripheral toxins and immune cells into the brain, further aggravating neuroinflammation and neuronal damage and ultimately forming a “neuroinflammation‐BBB breakdown‐seizure” vicious cycle." }
  ]

-- st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency: no sound quote, no statement.

-- st_pharyngealPeripheralNerveAlphaSynucleinPathology_dysphagia: no sound quote, no statement.

-- st_pontineTegmentalAlphaSynucleinPathology_lossOfDescendingDriveToInhibitoryPremotorNeurons: no sound quote, no statement.

def st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss : Statement where
  id := "st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss"
  text := "loss of descending drive to inhibitory premotor neurons raises rem sleep muscle atonia loss"
  claim := .effect lossOfDescendingDriveToInhibitoryPremotorNeurons .pos (.phenotype remSleepMuscleAtoniaLoss)
  evidence := [
    { pmid := 26074874, year := 2015, kind := .review, polarity := .supports, note := "Pharmacological activation of SubC cells can induce REM sleep motor atonia (6–13); whereas, SubC lesions can prevent REM sleep atonia and/or reduce REM sleep amounts (7, 8)." },
    { pmid := 37371392, year := 2023, kind := .review, polarity := .supports, note := "Within the REM phase, excitatory sublateral dorsal/subcoeruleus nucleus glutamatergic neurons augment spinal cord inhibitory interneurons to hyperpolarize and then prevent the spinal motoneuron pool, leading to REM sleep atonia, so sublateral dorsal/subcoeruleus nucleus lesions resulting from brain lesions in the dorsal pons cause REM sleep atonia loss and may lead to clinical RBD [24,157]." },
    { pmid := 42572736, year := 2026, kind := .review, polarity := .supports, note := "Experimental and clinicopathological studies suggest that REM atonia is generated by a distributed brainstem network involving the sublaterodorsal region of the pons and medullary inhibitory pathways projecting to spinal motoneurons. Disruption of these pathways may lead to loss of REM atonia and the emergence of dream-enacting behaviors." },
    { pmid := 42905881, year := 2026, kind := .mechanistic, polarity := .supports, note := "Animal studies provide additional mechanistic context: partial lesions of the sublaterodorsal nucleus (SLD), the corresponding REM‐atonia‐related region in rodents, can produce REM sleep and RBD‐like behaviors together with reduced and fragmented REM sleep, whereas more extensive SLD lesions can markedly suppress REM sleep and RBD‐like behaviors [14, 43]." },
    { pmid := 42921079, year := 2026, kind := .mechanistic, polarity := .supports, note := "For instance, targeted ablation of these Crhbp-positive SLD neurons markedly reduces REM sleep and impairs REM atonia in mice,15 and single-unit recordings have shown that medulla-projecting Crhbp-positive neurons are predominantly REM sleep-active, with firing rates that correlate negatively with EMG activity during REM sleep.48" }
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

def st_pontineTegmentalAlphaSynucleinPathology_remSleepMuscleAtoniaLoss : Statement where
  id := "st_pontineTegmentalAlphaSynucleinPathology_remSleepMuscleAtoniaLoss"
  text := "pontine tegmental alpha-synuclein pathology raises rem sleep muscle atonia loss"
  claim := .effect pontineTegmentalAlphaSynucleinPathology .pos (.phenotype remSleepMuscleAtoniaLoss)
  evidence := [
    { pmid := 33170925, year := 2020, kind := .mechanistic, polarity := .supports, note := "As a result, we recapitulated RBD-like behaviours in the mice and further showed that the α-synucleinopathy and neuron degeneration identified within the sublaterodorsal tegmental nucleus acted as the neuropathological substrates." },
    { pmid := 36362177, year := 2022, kind := .mechanistic, polarity := .supports, note := "A recent study has demonstrated that inoculation of α-syn PFFs into the sublaterodorsal (SLD) tegmental nucleus induced selective apoptosis of SLD neurons, leading to stationary RWA phenotypes during 3 mpi [13]." }
  ]

def st_serotonergicRapheNeuronLoss_serotonergicTransmission : Statement where
  id := "st_serotonergicRapheNeuronLoss_serotonergicTransmission"
  text := "serotonergic raphe neuron loss lowers serotonergic synaptic transmission"
  claim := .effect serotonergicRapheNeuronLoss .neg (.process serotonergicTransmission)
  evidence := [
    { pmid := 22033559, year := 2004, kind := .review, polarity := .supports, note := "Loss of 5-HT-producing nMR neurons leads to corresponding serotonergic denervation throughout the neuraxis, including cerebral cortex, basal ganglia, brain stem, and spinal cord.48" },
    { pmid := 40903701, year := 2025, kind := .mechanistic, polarity := .supports, note := "In alignment with the impact of 5-HT on impulsive action, rat studies demonstrated that 5,7-DHT lesions to the serotonergic dorsal and median raphe nuclei, which produced selective and substantial 5-HT depletion in the parietal cortex, hippocampus, amygdala, nucleus accumbens, and hypothalamus, induced a significant bias towards the immediate, smaller reward in the acquisition of a temporal discounting two-choice task [156]." }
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
