import BioLean
import BioLean.Stress.Parkinsons.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/parkinsons/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Stress.Parkinsons

def circuit_parkinsonism : Statement where
  id := "circuit_parkinsonism"
  text := "basal ganglia circuit dysfunction raises parkinsonism"
  claim := .effect circuitDysfunction .pos (.phenotype parkinsonism)
  evidence := [
    { pmid := 20613723, year := 2010, kind := .mechanistic, polarity := .supports, note := "Bilateral excitation of indirect-pathway MSNs elicited a parkinsonian state, distinguished by increased freezing, bradykinesia and decreased locomotor initiations." },
    { pmid := 42192116, year := 2026, kind := .observational, polarity := .supports, note := "In PD, dopaminergic neuron loss upsets this balance, leading to excessive inhibition of the thalamus and reduced cortical activation, manifesting as bradykinesia12." },
    { pmid := 42422531, year := 2026, kind := .observational, polarity := .supports, note := "impaired beta desynchronization functionally represents excessive net inhibitory output from the basal ganglia to cortical motor areas. This excessive inhibition could manifest clinically as akinesia, bradykinesia and rigidity.14,17" },
    { pmid := 42614481, year := 2026, kind := .review, polarity := .supports, note := "Motor impairment in PD arises from dysfunction of basal ganglia–thalamocortical circuits that normally integrate excitatory glutamatergic and inhibitory GABAergic signaling under DA modulation [13]." },
    { pmid := 43048387, year := 2026, kind := .review, polarity := .supports, note := "Denervation of the nigrostriatal pathway and subsequent dopamine depletion within the striatum, consequent to the loss of nigral dopaminergic neurons, are posited to perturb the equilibrium between the direct and indirect basal ganglia pathways. This cascade ultimately manifests as the characteristic motor symptoms, including bradykinesia, rigidity, and resting tremor." }
  ]

def circuit_dystonia : Statement where
  id := "circuit_dystonia"
  text := "basal ganglia circuit dysfunction raises dystonia"
  claim := .effect circuitDysfunction .pos (.phenotype dystonia)
  evidence := [
    { pmid := 41004649, year := 2025, kind := .review, polarity := .supports, note := "Dystonia is likely mediated by central processing abnormalities in areas such as the basal ganglia, cerebellum, supplementary motor areas and sensorimotor cortex, leading to an abnormal balance between motor activation and inhibition, abnormal plasticity and sensorimotor dysfunction." },
    { pmid := 42581342, year := 2026, kind := .review, polarity := .supports, note := "Its primary pathophysiological cause is dysfunction of the basal ganglia, specifically in circuits that mediate inhibitory control of motor output, such as those involving the putamen, globus pallidus, and supplementary motor areas. When this regulatory system becomes disinhibited, aberrant firing patterns emerge, leading to excessive muscle contractions characteristic of dystonia." }
  ]

def circuit_anyTremor : Statement where
  id := "circuit_anyTremor"
  text := "basal ganglia circuit dysfunction raises tremor"
  claim := .effect circuitDysfunction .pos (.phenotype tremor)
  evidence := [
    { pmid := 40867132, year := 2025, kind := .review, polarity := .supports, note := "Specifically, the “dimmer-switch” model posits that the basal ganglia initiate tremor episodes, while the cerebellum circuit sustains them [22]." },
    { pmid := 42097154, year := 2026, kind := .review, polarity := .supports, note := "Parkinson's disease tremor typically presents as a unilateral 4 to 6 Hz rest tremor, with re-emergent postural components or pure postural in some, driven by abnormal pallido-thalamo-cortical (PTC) oscillations and modulated by cerebellar inputs." },
    { pmid := 42255498, year := 2026, kind := .review, polarity := .supports, note := "Parkinson tremor is produced by increased pallidal and subthalamic oscillation combined with thalamocortical resonance in response to a loss of dopaminergic modulation." },
    { pmid := 42656305, year := 2026, kind := .observational, polarity := .supports, note := "The pathophysiology of tremor in PD is complex and attributed to abnormal high-power oscillations in the cortical-basal ganglia and cerebello-thalamo-cortical circuits (19). An interaction of these circuits has been proposed in the “dimmer-switch model,” where the basal ganglia trigger tremor episodes, and the cerebello-thalamo-cortical circuit controls its amplitude (19)." }
  ]

def circuit_dysarthria : Statement where
  id := "circuit_dysarthria"
  text := "basal ganglia circuit dysfunction raises dysarthria"
  claim := .effect circuitDysfunction .pos (.phenotype dysarthria)
  evidence := [
    { pmid := 42185736, year := 2026, kind := .review, polarity := .supports, note := "Hypokinetic dysarthria (HKD), the characteristic motor speech impairment in PD, primarily arises from basal ganglia dysfunction. Loss of dopamine in the substantia nigra degenerates the nigrostriatal pathway, disrupting striatal input to the basal ganglia motor circuit and dysregulating the initiation, amplitude, and speed of speech movements.3,28" },
    { pmid := 43088368, year := 2026, kind := .review, polarity := .supports, note := "Dysarthria in patients with PD stems from the dysfunction of the basal ganglia, which results in abnormal muscle tone of the muscles related to articulation and phonation, making it impossible to precisely regulate sensorimotor function." }
  ]

def circuit_gaitDisturbance : Statement where
  id := "circuit_gaitDisturbance"
  text := "basal ganglia circuit dysfunction raises gait disturbance"
  claim := .effect circuitDysfunction .pos (.phenotype gaitDisturbance)
  evidence := [
    { pmid := 18930430, year := 2009, kind := .review, polarity := .supports, note := "In patients with PD, the loss of striatal dopamine coupled with the limited repertoire of the output nuclei within these pathways allows for an element of 'cross-talk' between competing inputs, which in turn could lead to a paroxysmal excessive inhibition of the thalamus and pedunculopontine nucleus triggering freezing of gait." },
    { pmid := 42403079, year := 2026, kind := .review, polarity := .supports, note := "This insightful description points to what is now referred to as the interference model, which indicates that dopaminergic loss creates a vulnerable context in which cognitive overload of inputs to the basal ganglia disrupts information processing, leading to crosstalk between normally segregated motor and cognitive circuits and increased inhibitory output from the basal ganglia, culminating in FOG (Lewis and Barker 2009; Nieuwboer and Giladi 2013)." },
    { pmid := 42430674, year := 2026, kind := .observational, polarity := .supports, note := "These findings support a dual-pathway model of gait regulation in patients with de novo PD, where striatal dopaminergic denervation directly affects gait rhythmicity, whereas limbic system atrophy affects gait through direct and cognition-mediated pathways." },
    { pmid := 42968793, year := 2026, kind := .review, polarity := .supports, note := "In PD, loss of dopamine leads to overactivity of the STN due to disinhibition from the external pallidus, which in turn overdrives the SNr.40 Pathologically, hyperactive SNr neurons send excessive inhibition to the PPN and other brainstem locomotor centres. This overinhibition of the PPN is thought to underlie gait freezing and other axial motor deficits in PD.41" }
  ]

def circuit_hypomimicFace : Statement where
  id := "circuit_hypomimicFace"
  text := "basal ganglia circuit dysfunction raises hypomimic face"
  claim := .effect circuitDysfunction .pos (.phenotype hypomimicFace)
  evidence := [
    { pmid := 42955392, year := 2026, kind := .observational, polarity := .supports, note := "Parkinson disease (PD) causes hypomimia, an early manifestation driven by motor, limbic and basal ganglia dysfunction that impairs nonverbal communication." }
  ]

def circuit_shufflingGait : Statement where
  id := "circuit_shufflingGait"
  text := "basal ganglia circuit dysfunction raises shuffling gait"
  claim := .effect circuitDysfunction .pos (.phenotype shufflingGait)
  evidence := [
    { pmid := 42873566, year := 2026, kind := .review, polarity := .supports, note := "In Parkinsonism, loss of SNc dopaminergic neurons shifts the striatal output toward activation of the indirect pathway, classically presenting with a shuffling, rigid gait." }
  ]

def circuit_akinesia : Statement where
  id := "circuit_akinesia"
  text := "basal ganglia circuit dysfunction raises akinesia"
  claim := .effect circuitDysfunction .pos (.phenotype akinesia)
  evidence := [
    { pmid := 23404337, year := 2013, kind := .review, polarity := .supports, note := "Because the supplementary motor cortex is a critical component in effectively initiating movements, and particularly for those that are internally generated (Deiberet al., 1991, 1996;Playfordet al., 1992;Jahanshahiet al., 1995;Jenkinset al., 2000;Tanji and Hoshi, 2001), an impaired striato-thalamo-cortical pathway secondary to dopamine depletion is likely to be an important explanation underlying akinesia in Parkinson’s disease." },
    { pmid := 36949935, year := 2023, kind := .observational, polarity := .supports, note := "The present findings showing abnormal coupling between the STN and motor cortices during rest-state but not during motor-task imply that the coupling underlies pathophysiology of akinesia or poverty of spontaneous movement and rigidity rather than bradykinesia or slowness of a performed movement." },
    { pmid := 41631726, year := 2026, kind := .review, polarity := .supports, note := "Taken together, deficiency of dopamine transmission causes loss of striatal excitation, which in turn causes disinhibition of GPi and STN. As these structures deliver inhibitory signals to the thalamus, the result is an overall decrease in the activity of thalamo‐cortical transmission leading to akinesia and rigidity." }
  ]

def circuit_hypokinesia : Statement where
  id := "circuit_hypokinesia"
  text := "basal ganglia circuit dysfunction raises hypokinesia"
  claim := .effect circuitDysfunction .pos (.phenotype hypokinesia)
  evidence := [
    { pmid := 39626697, year := 2024, kind := .mechanistic, polarity := .supports, note := "In PD, the degeneration of midbrain dopaminergic nigrostriatal neurons (Volpicelli‐Daley et al., 2011) leads to progressive dopamine depletion in the striatum (Jeong et al., 2023), causing the cardinal motor deficits, often referred to as parkinsonism (tremor, rigidity and brady−/hypokinesia) (Hayes, 2019; McGregor & Nelson, 2019)." },
    { pmid := 40808403, year := 2026, kind := .review, polarity := .supports, note := "Selective activation of D1-expressing direct pathway MSNs enhances movement, whereas stimulation of D2-expressing indirect pathway MSNs induces hypokinesia (Kravitz et al., 2010)." },
    { pmid := 42059057, year := 2026, kind := .observational, polarity := .supports, note := "The overactivation of this indirect pathway in PD thus results in excessive inhibitory outflow from the basal ganglia to sensorimotor cortex, suppressing the movement." }
  ]

-- circuit_pillRollingTremor: no sound quote, no statement.

def circuit_monotonicSpeech : Statement where
  id := "circuit_monotonicSpeech"
  text := "basal ganglia circuit dysfunction raises monotonic speech"
  claim := .effect circuitDysfunction .pos (.phenotype monotonicSpeech)
  evidence := [
    { pmid := 41682687, year := 2026, kind := .observational, polarity := .supports, note := "The speech disorder most often associated with PD is hypokinetic dysarthria, caused by basal ganglia dysfunction and affecting respiration, phonation, articulation, and prosody [7,8,9]. Typical features include reduced loudness, monopitch, imprecise consonants, and variable speech rate [7]." },
    { pmid := 43088368, year := 2026, kind := .review, polarity := .supports, note := "Dysarthria in patients with PD stems from the dysfunction of the basal ganglia, which results in abnormal muscle tone of the muscles related to articulation and phonation, making it impossible to precisely regulate sensorimotor function. In PD patients, it is manifested as weak articulation, abnormal prosody, reduced loudness, and a monotonic pitch [36]." }
  ]

def circuit_micrographia : Statement where
  id := "circuit_micrographia"
  text := "basal ganglia circuit dysfunction raises micrographia"
  claim := .effect circuitDysfunction .pos (.phenotype micrographia)
  evidence := [
    { pmid := 26525918, year := 2016, kind := .observational, polarity := .supports, note := "Our findings suggest that consistent micrographia is related to dysfunction of the basal ganglia motor circuit; while dysfunction of the basal ganglia motor circuit and disconnection between the rostral supplementary motor area, rostral cingulate motor area and cerebellum likely contributes to progressive micrographia." },
    { pmid := 40622366, year := 2025, kind := .observational, polarity := .supports, note := "Although previous studies have explored the potential contributions of peripheral nerve impairment, 51 , 52 muscle fibers alterations, 53 and joint abnormalities, 54 compelling evidence suggests that micrographia would reflect functional changes in the cortico‐basal ganglia‐thalamo‐cortical circuit." },
    { pmid := 42312129, year := 2026, kind := .observational, polarity := .supports, note := "Bradykinesia—reduced movement velocity and amplitude scaling due to basal ganglia output circuit dysfunction, resulting in progressive micrographia and variable stroke pressure;" }
  ]

def circuit_freezingOfGait : Statement where
  id := "circuit_freezingOfGait"
  text := "basal ganglia circuit dysfunction raises freezing of gait"
  claim := .effect circuitDysfunction .pos (.phenotype freezingOfGait)
  evidence := [
    { pmid := 42445620, year := 2026, kind := .review, polarity := .supports, note := "A defining pathological feature of PD is the progressive loss of dopaminergic neurons in the SNc, leading to marked dopamine depletion in the dorsal striatum, which directly impairs the release of motor programmes and contributes to bradykinesia, akinesia, and freezing of gait.7" },
    { pmid := 42483310, year := 2026, kind := .review, polarity := .supports, note := "The cross‐talk model proposes that FOG arises from excessive interaction between normally segregated basal ganglia circuits, resulting in information overload within the striatum and overstimulation of basal ganglia output nuclei [28, 29]." }
  ]

-- circuit_stoopedPosture: no sound quote, no statement.

-- circuit_maskLikeFacies: no sound quote, no statement.

def circuit_weakVoice : Statement where
  id := "circuit_weakVoice"
  text := "basal ganglia circuit dysfunction raises weak voice"
  claim := .effect circuitDysfunction .pos (.phenotype weakVoice)
  evidence := [
    { pmid := 41682687, year := 2026, kind := .observational, polarity := .supports, note := "The speech disorder most often associated with PD is hypokinetic dysarthria, caused by basal ganglia dysfunction and affecting respiration, phonation, articulation, and prosody [7,8,9]. Typical features include reduced loudness, monopitch, imprecise consonants, and variable speech rate [7]." },
    { pmid := 42875899, year := 2026, kind := .observational, polarity := .supports, note := "For instance, altered functional connectivity between the basal ganglia and periaqueductal gray regions, which is critical for motor‐sensory integration, may underlie the reduced voice loudness observed in IwPD (Rektorova et al. 2012)." },
    { pmid := 43088368, year := 2026, kind := .review, polarity := .supports, note := "Dysarthria in patients with PD stems from the dysfunction of the basal ganglia, which results in abnormal muscle tone of the muscles related to articulation and phonation, making it impossible to precisely regulate sensorimotor function. In PD patients, it is manifested as weak articulation, abnormal prosody, reduced loudness, and a monotonic pitch [36]." }
  ]

-- circuit_cogwheelRigidity: no sound quote, no statement.

-- dopamine_dopaResponsiveParkinsonism: no sound quote, no statement.

def dopamine_apathy : Statement where
  id := "dopamine_apathy"
  text := "striatal dopamine signalling lowers apathy"
  claim := .effect striatalDopamine .neg (.phenotype apathy)
  evidence := [
    { pmid := 40966690, year := 2026, kind := .review, polarity := .supports, note := "Additionally, reduced dorsal striatal DAT binding, indicative of presynaptic neuronal death, is related to anhedonia and apathy.120,212" },
    { pmid := 42000098, year := 2026, kind := .review, polarity := .supports, note := "This finding aligns with earlier reports that striatal DAT levels are reduced in PD patients experiencing self-reported apathy within two years of diagnosis. However, it contrasts with other evidence that found no significant differences in DAT binding in PD patients with self-rated apathy (Chung et al., 2016)." },
    { pmid := 42185338, year := 2026, kind := .observational, polarity := .refutes, note := "Contrary to previous literature29,43 and our expectations, we found no correlation between DAT binding and self-reported apathy or anhedonia." }
  ]

def dopamine_urinaryUrgency : Statement where
  id := "dopamine_urinaryUrgency"
  text := "striatal dopamine signalling lowers urinary urgency"
  claim := .effect striatalDopamine .neg (.phenotype urinaryUrgency)
  evidence := [
    { pmid := 41459336, year := 2025, kind := .observational, polarity := .supports, note := "Although the exact pathophysiology remains unclear, evidence has suggested that degeneration of the nigrostriatal dopaminergic system impairs the inhibitory control of the micturition reflex, resulting in detrusor overactivity (Sakakibara et al., 2014; Qin et al., 2021)." },
    { pmid := 41947851, year := 2026, kind := .review, polarity := .supports, note := "In untreated patients with early-stage Parkinson's disease (PD), lower urinary tract symptoms are closely associated with dopaminergic degeneration in the substantia nigra-striatal pathway, thus indicating that dysfunction of the DA system can translate into a phenotype of detrusor overactivity and urgency/urge incontinence via the descending CPA pathway." }
  ]

def aggregation_lewyBodies : Statement where
  id := "aggregation_lewyBodies"
  text := "alpha-synuclein aggregation raises lewy bodies"
  claim := .effect inclusionAssembly .pos (.phenotype lewyBodies)
  evidence := [
    { pmid := 21982369, year := 2011, kind := .inVitro, polarity := .supports, note := "Here, we demonstrate that preformed fibrils generated from full-length and truncated recombinant α-syn enter primary neurons, probably by adsorptive-mediated endocytosis, and promote recruitment of soluble endogenous α-syn into insoluble PD-like LBs and LNs." },
    { pmid := 26093169, year := 2015, kind := .mechanistic, polarity := .supports, note := "Previous studies demonstrate that intrastriatal injections of fibrillar alpha-synuclein (α-syn) into mice induce Parkinson's disease (PD)-like Lewy body (LB) pathology formed by aggregated α-syn in anatomically interconnected regions and significant nigrostriatal degeneration." },
    { pmid := 40253030, year := 2025, kind := .review, polarity := .supports, note := "Lewy Bodies are predominantly composed of α-synuclein amyloid fibrils." },
    { pmid := 41882374, year := 2026, kind := .review, polarity := .supports, note := "Parkinson's disease (PD) is a prevalent, age-associated neurodegenerative disorder characterized by the loss of dopaminergic neurons and the accumulation of intracellular Lewy bodies, primarily composed of aggregated α-synuclein protein." }
  ]

def aggregation_dementia : Statement where
  id := "aggregation_dementia"
  text := "alpha-synuclein aggregation raises dementia"
  claim := .effect inclusionAssembly .pos (.phenotype dementia)
  evidence := [
    { pmid := 26721587, year := 2016, kind := .observational, polarity := .supports, note := "The cluster with occipital LRP was associated with non-AD type dementia clinical diagnosis in the Dem-AD-LB group and a faster progression to dementia in the PD groups." },
    { pmid := 33272323, year := 2020, kind := .observational, polarity := .supports, note := "Digital quantification after immunohistochemical staining showed a significant increase in the severity of α-synuclein pathology in the hippocampus, entorhinal and occipitotemporal cortex of PDD compared to PDND cases." },
    { pmid := 41889331, year := 2026, kind := .observational, polarity := .supports, note := "High Lewy pathology stages, increased cortical Lewy burden and advancing Alzheimer’s disease (AD) co-pathology are associated with higher dementia risk.3,4" }
  ]

def aggregation_hallucinations : Statement where
  id := "aggregation_hallucinations"
  text := "alpha-synuclein aggregation raises hallucinations"
  claim := .effect inclusionAssembly .pos (.phenotype hallucinations)
  evidence := [
    { pmid := 42477717, year := 2026, kind := .observational, polarity := .supports, note := "However, pS129-aSyn pathology and LB density in the basal and cortical nucleus, and LB density in the PHA correlated positively with the presence of hallucinations (r ≥ 0.37, FDR-corrected p = 0.008 to p = 0.094)." }
  ]

def aggregation_visualHallucination : Statement where
  id := "aggregation_visualHallucination"
  text := "alpha-synuclein aggregation raises visual hallucination"
  claim := .effect inclusionAssembly .pos (.phenotype visualHallucination)
  evidence := [
    { pmid := 20563819, year := 2010, kind := .review, polarity := .refutes, note := "Most studies failed to correlate Lewy body density with disease duration, early onset, different symptoms at onset, presence or absence of cognitive fluctuations, visual hallucinations, delusions, recurrent falls, severity of parkinsonism or cognitive decline [43–45, 94, 144]." },
    { pmid := 42477717, year := 2026, kind := .observational, polarity := .supports, note := "Harding and colleagues also showed a positive association between LB density in the basal nucleus and the experience of visual hallucinations in PD patients [22]." },
    { pmid := 42741404, year := 2026, kind := .observational, polarity := .supports, note := "Clinicopathological studies have revealed correlations between visual hallucinations and Lewy body pathology in neocortical and limbic regions of PD patients and the presence of Alzheimer's disease pathology further increased the risk of visual hallucinations in PD (Jacobson et al., 2014)." },
    { pmid := 43136440, year := 2026, kind := .observational, polarity := .supports, note := "Component 3 showed a neuropsychiatric-Lewy Body profile, linking sleep disturbances and visual hallucinations with Lewy Body pathology and substantia nigra neuron loss." }
  ]

def aggregation_cognitiveImpairment : Statement where
  id := "aggregation_cognitiveImpairment"
  text := "alpha-synuclein aggregation raises cognitive impairment"
  claim := .effect inclusionAssembly .pos (.phenotype cognitiveImpairment)
  evidence := [
    { pmid := 23900411, year := 2013, kind := .review, polarity := .supports, note := "The spread of fibrillar α-synuclein (α-syn) pathology from the brainstem to limbic and neocortical structures seems to be the strongest neuropathological correlate of emerging dementia in PD." },
    { pmid := 28257128, year := 2017, kind := .review, polarity := .supports, note := "In addition to limbic and cortical spread of Lewy pathology, several other mechanisms are likely to contribute to cognitive decline in PD, and a variety of biomarker studies, some using novel structural and functional imaging techniques, have documented in vivo brain changes associated with cognitive impairment." },
    { pmid := 42992306, year := 2026, kind := .observational, polarity := .supports, note := "Lewy pathology is present in many regions outside the substantia nigra, and cortical Lewy pathology is the best correlate of cognitive decline in individuals who develop dementia." },
    { pmid := 43070417, year := 2026, kind := .review, polarity := .supports, note := "Post-mortem and CSF biomarker studies support the hypothesis that this accelerated cognitive deterioration in PD GBA1 is primarily driven by a greater burden of cortical α-synuclein pathology." }
  ]

def aggregation_mentalDeterioration : Statement where
  id := "aggregation_mentalDeterioration"
  text := "alpha-synuclein aggregation raises mental deterioration"
  claim := .effect inclusionAssembly .pos (.phenotype mentalDeterioration)
  evidence := [
    { pmid := 28257128, year := 2017, kind := .review, polarity := .supports, note := "In addition to limbic and cortical spread of Lewy pathology, several other mechanisms are likely to contribute to cognitive decline in PD, and a variety of biomarker studies, some using novel structural and functional imaging techniques, have documented in vivo brain changes associated with cognitive impairment." },
    { pmid := 42028419, year := 2026, kind := .review, polarity := .supports, note := "Additionally, the aggregation of α‐synuclein protein in Lewy bodies contributes to cognitive decline by disrupting synaptic function and promoting neuroinflammation." },
    { pmid := 42485748, year := 2026, kind := .review, polarity := .supports, note := "This evolution reflects the diffuse, preclinical propagation of pathological α-synuclein, encoded by SNCA, from presynaptic terminals to limbic and neocortical regions, where its accumulation drives cognitive decline and dementia [9,34,45,57]." }
  ]

def aggregation_hyposmia : Statement where
  id := "aggregation_hyposmia"
  text := "alpha-synuclein aggregation raises hyposmia"
  claim := .effect inclusionAssembly .pos (.phenotype hyposmia)
  evidence := [
    { pmid := 28282814, year := 2017, kind := .review, polarity := .supports, note := "Constipation, hyposmia, depression and rapid eye movement behaviour disorder can precede motor symptoms by many years [135], something Parkinson had already noticed [1]. Their appearance correlates with the systemic distribution of Lewy pathology [136]." },
    { pmid := 42513284, year := 2026, kind := .observational, polarity := .supports, note := "Among these markers, REM sleep behavior disorder (RBD), hyposmia, and orthostatic hypotension (OH), especially in combination, are among the strongest clinical indicators of phenoconversion to α-synucleinopathy [4,5]. Early involvement of brainstem, olfactory, and limbic circuits with widespread α-synuclein pathology provides a biological rationale for these prodromal features [1,6]." },
    { pmid := 42911254, year := 2026, kind := .observational, polarity := .supports, note := "Hyposmia also affects the majority of patients with Parkinson's disease (PD) where it is caused by α-synuclein (aSyn) pathology in the olfactory system, and aSyn-seeding-activity can be detected in the OM using aSyn-seeding-amplification-assays (aSyn-SAA)." }
  ]

-- aggregation_anosmia: no sound quote, no statement.

-- aggregation_constipation: no sound quote, no statement.

def aggregation_dysphagia : Statement where
  id := "aggregation_dysphagia"
  text := "alpha-synuclein aggregation raises dysphagia"
  claim := .effect inclusionAssembly .pos (.phenotype dysphagia)
  evidence := [
    { pmid := 40847092, year := 2026, kind := .observational, polarity := .supports, note := "Notably, PD patients with dysphagia had higher density of PAS lesions in the pharyngeal nerves as compared with those without dysphagia. These findings suggest that PAS pathology in the PNS controlling the upper aerodigestive tract contributes, at least in part, to SSV disorders in PD." }
  ]

-- aggregation_autonomicDysfunction: no sound quote, no statement.

def inflammation_nigralGliosis : Statement where
  id := "inflammation_nigralGliosis"
  text := "neuroinflammation raises substantia nigra gliosis"
  claim := .effect neuroinflammation .pos (.phenotype nigralGliosis)
  evidence := [
    { pmid := 39833644, year := 2025, kind := .mechanistic, polarity := .supports, note := "Chronic IL-1β expression in Wistar-rat substantia nigra induced progressive neurodegeneration, microgliosis, and motor disabilities (Ferrari et al. 2006)." },
    { pmid := 40725128, year := 2025, kind := .review, polarity := .supports, note := "Notably, TNFα overexpression in SN leads to progressive neurodegeneration, with motor signs and microgliosis, demonstrating the pivotal role of this cytokine in DA loss [67]." },
    { pmid := 41981587, year := 2026, kind := .review, polarity := .supports, note := "Chronic IL-1β expression within the SNpc results in microgliosis, inflammatory infiltration, and progressive neuronal loss [184]." },
    { pmid := 42485748, year := 2026, kind := .review, polarity := .supports, note := "Since the SN contains the highest density of microglial cells, their subsequent over-activation generates an excessive level of OS, reinforcing astrogliosis and promoting a vicious cycle that contributes to the progression of neurodegeneration [23,109]" }
  ]

-- inflammation_depression: no sound quote, no statement.

def serotonin_depression : Statement where
  id := "serotonin_depression"
  text := "serotonergic synaptic transmission lowers depression"
  claim := .effect serotonergicTransmission .neg (.phenotype depression)
  evidence := [
    { pmid := 19909911, year := 2009, kind := .review, polarity := .supports, note := "Apathy, anxiety, and depression are the main psychiatric manifestations in untreated PD, which might be caused by ventral striatum dopaminergic deficit and depletion of serotonin and norepinephrine." },
    { pmid := 41606302, year := 2026, kind := .observational, polarity := .refutes, note := "Notably, within this overall picture of degeneration, we observed that higher burdens of non-motor symptoms and greater severity of depressive symptoms, measured using the NMSS and the BDI-II scales, respectively, were paradoxically associated with higher [11C]DASB binding in several subcortical regions." },
    { pmid := 41922490, year := 2026, kind := .review, polarity := .supports, note := "Brainstem serotonin and norepinephrine producing nuclei (dorsal raphe nucleus and locus coeruleus, respectively) are vulnerable to cell loss, tau deposition and α-synuclein pathology early in normal aging, AD and PD [59, 60, 61] This early involvement of brainstem nuclei is thought to contribute to the high prevalence of depression, anxiety, and sleep disturbance, preceding cognitive decline and motor symptom onset [61–65]." },
    { pmid := 42064680, year := 2026, kind := .review, polarity := .supports, note := "Additionally, double-tracer PET studies assessing both DAT and SERT have highlighted the significant contribution of SERT dysfunction within the limbic system to the development of apathy, depression, and anxiety in de novo and moderate-to-advanced PD (Maillet et al., 2016, 2021)." },
    { pmid := 42194091, year := 2026, kind := .mechanistic, polarity := .supports, note := "Regarding dysfunction in the serotonergic system, PD patients with depression had greater neuronal loss in the dorsal raphe nuclei (DRN) than non-depressed PD patients [14]." },
    { pmid := 42244206, year := 2026, kind := .review, polarity := .refutes, note := "Decreased serotonin uptake is associated with tremors, fatigue and apathy, whereas increased SERT binding is linked with severe depressive symptomatology." },
    { pmid := 42348768, year := 2026, kind := .mechanistic, polarity := .supports, note := "The loss of serotonergic neurons prior to the dopaminergic might explains, in part, the occurrence of depression in the premotor phase of DP." },
    { pmid := 42587556, year := 2026, kind := .observational, polarity := .supports, note := "In PD, neuropathological and molecular imaging studies have demonstrated degeneration of serotonergic neurons within the raphe nuclei and abnormalities of serotonin transporter availability, suggesting that disruption of serotonergic pathways may contribute to depressive symptoms [8,9]." },
    { pmid := 42646502, year := 2026, kind := .review, polarity := .supports, note := "Besides the loss of dopaminergic neurons, noradrenergic and serotonergic neurons also decline [188], disrupting reward and mood regulation and possibly causing depression." }
  ]

def aggregation_sleepDisturbance : Statement where
  id := "aggregation_sleepDisturbance"
  text := "alpha-synuclein aggregation raises sleep disturbance"
  claim := .effect inclusionAssembly .pos (.phenotype sleepDisturbance)
  evidence := [
    { pmid := 7723959, year := 1995, kind := .observational, polarity := .supports, note := "These histologic findings represent the first documented evidence of a loss of brainstem monoaminergic neurons in clinically idiopathic RBD and suggest that Lewy body disease might provide an explanation for idiopathic RBD in the aged." },
    { pmid := 17157062, year := 2007, kind := .observational, polarity := .supports, note := "Conclusions This case represents another example of Lewy body disease associated with RBD." },
    { pmid := 41548850, year := 2026, kind := .mechanistic, polarity := .supports, note := "We microinjected G51D mutant α-syn fibrils into the pontine tegmental area of the brainstem in mice, a region critically involved in REM sleep regulation, and evaluated the effects on sleep architecture, pathologic progression, and motor function. Our results revealed that microinjection of G51D fibrils into the brainstem induces more extensive pathologic changes compared with wild-type fibrils and leads to the sequential emergence of RBD-like behaviors, motor deficits, and dopaminergic neuronal loss." },
    { pmid := 42997636, year := 2026, kind := .mechanistic, polarity := .supports, note := "A recently developed G51D alpha-synuclein fibril mouse model demonstrates that alpha-synuclein pathology within pontine REM-regulatory nuclei produces early REM sleep without atonia prior to motor decline, closely paralleling the temporal pattern seen in prodromal iRBD [13]." }
  ]

def serotonin_anxiety : Statement where
  id := "serotonin_anxiety"
  text := "serotonergic synaptic transmission lowers anxiety"
  claim := .effect serotonergicTransmission .neg (.phenotype anxiety)
  evidence := [
    { pmid := 41618568, year := 2026, kind := .observational, polarity := .supports, note := "Results Cross-sectionally, depression was associated with reduced ventral striatum (VS) binding at 2- and 4-year and dorsal raphe (DRN) at 4-year follow-up (P FWE < 0.05); trait anxiety was associated with reduced DRN binding at 4-year follow-up (P FWE < 0.05)." },
    { pmid := 41904982, year := 2026, kind := .observational, polarity := .supports, note := "In de novo PD patients, serotonergic dysfunction, not dopaminergic degeneration, was found to be the primary determinant of apathy, depression, and anxiety." },
    { pmid := 42064680, year := 2026, kind := .review, polarity := .supports, note := "Additionally, double-tracer PET studies assessing both DAT and SERT have highlighted the significant contribution of SERT dysfunction within the limbic system to the development of apathy, depression, and anxiety in de novo and moderate-to-advanced PD (Maillet et al., 2016, 2021)." }
  ]

def serotonin_fatigue : Statement where
  id := "serotonin_fatigue"
  text := "serotonergic synaptic transmission lowers fatigue"
  claim := .effect serotonergicTransmission .neg (.phenotype fatigue)
  evidence := [
    { pmid := 40493307, year := 2025, kind := .observational, polarity := .supports, note := "The authors concluded that PD-related fatigue is associated with a decrease in serotonergic function within the basal ganglia and limbic structures." },
    { pmid := 40652712, year := 2025, kind := .review, polarity := .supports, note := "Generally, lower SERT levels negatively correlate with tremors and fatigue, as well as with mental activity behavior and mood in patients with PD." },
    { pmid := 41904982, year := 2026, kind := .review, polarity := .refutes, note := "Reduced raphe SERT availability was correlated with the severity of resting tremor but not with nonmotor symptoms such as fatigue, depression, or sleep disturbances." }
  ]

def levodopa_dyskinesia : Statement where
  id := "levodopa_dyskinesia"
  text := "levodopa raises dyskinesia"
  claim := .effect levodopa .pos (.phenotype dyskinesia)
  evidence := [
    { pmid := 23630119, year := 2013, kind := .observational, polarity := .supports, note := "The risk of developing dyskinesia and wearing-off increased in an l-dopa dose-dependent manner (P<0.001 for both)." },
    { pmid := 40439072, year := 2025, kind := .observational, polarity := .supports, note := "Prolonged use of levodopa (l‐dopa), the most effective drug in the treatment of Parkinson's disease (PD), can lead to complications, mainly motor/nonmotor fluctuations and dyskinesia, which are one of the main causes of disability among patients." },
    { pmid := 41790955, year := 2026, kind := .observational, polarity := .supports, note := "It is believed that LID results from fluctuations in dopamine levels in the brain due to pulsatile stimulation from levodopa therapy (Hansen et al., 2022)." },
    { pmid := 41893061, year := 2026, kind := .review, polarity := .supports, note := "It is known that young, so-called “early-onset” PD patients with longer L-dopa lifetime exposure and/or higher oral L-dopa dosing obviously develop dyskinesia more frequently." },
    { pmid := 42318242, year := 2026, kind := .review, polarity := .supports, note := "In clinical practice, this presents a therapeutic dilemma when patients experience wearing-off but further escalation of levodopa therapy would likely worsen dyskinesia." },
    { pmid := 42455901, year := 2026, kind := .mechanistic, polarity := .supports, note := "For Parkinson's disease (PD), l-3,4-dihydroxyphenylalanine (l-dopa) is the most effective treatment available, but chronic use is associated with periods of reduced efficacy (motor fluctuations) and the debilitating on-target side effect of l-dopa-induced dyskinesia." },
    { pmid := 42571824, year := 2026, kind := .mechanistic, polarity := .supports, note := "Chronic L-3,4-dihydroxyphenylalanine (L-DOPA) administration in patients with Parkinson's disease (PD) inevitably leads to L-DOPA-induced dyskinesia (LID), which can be more disabling than PD itself." },
    { pmid := 42822679, year := 2026, kind := .mechanistic, polarity := .supports, note := "L-DOPA remains the most effective therapy for Parkinson's disease (PD), yet its chronic use often induces involuntary movements known as L-DOPA-induced dyskinesia (LID)." },
    { pmid := 43020057, year := 2026, kind := .mechanistic, polarity := .supports, note := "Levodopa (L-DOPA) is the standard treatment, but its effectiveness wanes over time and prolonged use can cause L-DOPA-induced dyskinesia (LID)." }
  ]

-- circuit_falls: no sound quote, no statement.

-- circuit_axialDystonia: no sound quote, no statement.

-- circuit_limbDystonia: no sound quote, no statement.

-- circuit_legDystonia: no sound quote, no statement.

def circuit_hypometricSaccades : Statement where
  id := "circuit_hypometricSaccades"
  text := "basal ganglia circuit dysfunction raises hypometric saccades"
  claim := .effect circuitDysfunction .pos (.phenotype hypometricSaccades)
  evidence := [
    { pmid := 42278915, year := 2026, kind := .observational, polarity := .supports, note := "In PD, dysfunction within basal ganglia circuits is thought to impair the initiation and scaling of voluntary saccades, leading to hypometria." }
  ]

-- dopamine_urinaryIncontinence: no sound quote, no statement.

-- dopamine_nocturia: no sound quote, no statement.

def dopamine_neurogenicBladder : Statement where
  id := "dopamine_neurogenicBladder"
  text := "striatal dopamine signalling lowers neurogenic bladder"
  claim := .effect striatalDopamine .neg (.phenotype neurogenicBladder)
  evidence := [
    { pmid := 41459336, year := 2025, kind := .observational, polarity := .supports, note := "Although the exact pathophysiology remains unclear, evidence has suggested that degeneration of the nigrostriatal dopaminergic system impairs the inhibitory control of the micturition reflex, resulting in detrusor overactivity (Sakakibara et al., 2014; Qin et al., 2021). Functional neuroimaging studies have demonstrated reduced dopamine transporter activity in patients with PD who have lower urinary tract symptoms, further supporting this mechanism (Qin et al., 2021)." }
  ]

def dopamine_hyperactiveBladder : Statement where
  id := "dopamine_hyperactiveBladder"
  text := "striatal dopamine signalling lowers spastic/hyperactive bladder"
  claim := .effect striatalDopamine .neg (.phenotype hyperactiveBladder)
  evidence := [
    { pmid := 40783248, year := 2025, kind := .observational, polarity := .supports, note := "The hypothesis most widely proposed to explain neurogenic bladder symptoms in PD is that cell loss in the substantia nigra may cause detrusor hyperactivity due to a loss in the D1 receptor-mediated tonic inhibition of the micturition reflex, although other causes including anti-parkinsonian medication cortical effects have been considered.1" },
    { pmid := 41459336, year := 2025, kind := .observational, polarity := .supports, note := "Although the exact pathophysiology remains unclear, evidence has suggested that degeneration of the nigrostriatal dopaminergic system impairs the inhibitory control of the micturition reflex, resulting in detrusor overactivity (Sakakibara et al., 2014; Qin et al., 2021)." }
  ]

-- circuit_gaitImbalance: no sound quote, no statement.

def circuit_posturalTremor : Statement where
  id := "circuit_posturalTremor"
  text := "basal ganglia circuit dysfunction raises postural tremor"
  claim := .effect circuitDysfunction .pos (.phenotype posturalTremor)
  evidence := [
    { pmid := 22382359, year := 2012, kind := .review, polarity := .supports, note := "We have suggested a new ‘dimmer-switch model’ of parkinsonian tremor (Helmich et al., 2011b): depletion of pallidal dopamine (and possibly serotonin) causes pathological activity in the striato-pallidal circuit that triggers—through the motor cortex—tremor-related activity in the cerebello-thalamo-cortical circuit. This striato-pallidal activity can only emerge under motorically static conditions when the basal ganglia are not involved in voluntary motor behaviour, explaining why classical Parkinson's disease tremor is seen both at rest and during fixed postural holding (re-emergent tremor)." },
    { pmid := 42097154, year := 2026, kind := .review, polarity := .supports, note := "Parkinson's disease tremor typically presents as a unilateral 4 to 6 Hz rest tremor, with re-emergent postural components or pure postural in some, driven by abnormal pallido-thalamo-cortical (PTC) oscillations and modulated by cerebellar inputs." }
  ]

-- circuit_focalDystonia: no sound quote, no statement.

def aggregation_neuronLossCNS : Statement where
  id := "aggregation_neuronLossCNS"
  text := "alpha-synuclein aggregation raises neuronal loss in central nervous system"
  claim := .effect inclusionAssembly .pos (.phenotype neuronLossCNS)
  evidence := [
    { pmid := 15791003, year := 2005, kind := .inVitro, polarity := .supports, note := "The results demonstrated that in a primary mesencephalic neuron-glia culture system, extracellular aggregated human alpha-synuclein indeed activated microglia; microglial activation enhanced dopaminergic neurodegeneration induced by aggregated alpha-synuclein." },
    { pmid := 23161999, year := 2012, kind := .mechanistic, polarity := .supports, note := "Lewy pathology accumulation resulted in progressive loss of dopamine neurons in the substantia nigra pars compacta, but not in the adjacent ventral tegmental area, and was accompanied by reduced dopamine levels culminating in motor deficits." },
    { pmid := 41507136, year := 2026, kind := .mechanistic, polarity := .supports, note := "As a pathological hallmark of Parkinson's disease (PD), a-synucleinopathy induces various cellular damages, including calcium overload, mitochondrial and autophagic dysfunction, ultimately resulting in dopaminergic neuron death." },
    { pmid := 42459575, year := 2026, kind := .mechanistic, polarity := .supports, note := "Furthermore, in vivo studies have shown that inoculating seeding-competent alpha-synuclein fibrils into the brain accelerates the spread of pathology and neuronal death." }
  ]

def aggregation_corticalAtrophy : Statement where
  id := "aggregation_corticalAtrophy"
  text := "alpha-synuclein aggregation raises cerebral cortical atrophy"
  claim := .effect inclusionAssembly .pos (.phenotype corticalAtrophy)
  evidence := [
    { pmid := 41484352, year := 2026, kind := .observational, polarity := .supports, note := "We find that those with evidence of aggregated alpha-synuclein experienced pronounced neurodegeneration and increased cortical thinning, possibly defining another aggressive PD subtype." }
  ]

-- aggregation_globalBrainAtrophy: no sound quote, no statement.

def instability_frequentFalls : Statement where
  id := "instability_frequentFalls"
  text := "postural instability raises frequent falls"
  claim := .effect posturalInstability .pos (.phenotype frequentFalls)
  evidence := [
    { pmid := 42723749, year := 2026, kind := .observational, polarity := .supports, note := "PD patients are particularly prone to recurrent falls due to postural instability and impaired motor control (13–15)." }
  ]

def instability_lossOfAmbulation : Statement where
  id := "instability_lossOfAmbulation"
  text := "postural instability raises loss of ambulation"
  claim := .effect posturalInstability .pos (.phenotype lossOfAmbulation)
  evidence := [
    { pmid := 36287105, year := 2022, kind := .review, polarity := .supports, note := "Predictors of permanent confinement to a wheelchair or bed were advanced age, postural instability, and institutionalisation." }
  ]

def levodopa_myoclonus : Statement where
  id := "levodopa_myoclonus"
  text := "levodopa raises myoclonus"
  claim := .effect levodopa .pos (.phenotype myoclonus)
  evidence := [
    { pmid := 1079721, year := 1975, kind := .observational, polarity := .supports, note := "Although directly related to daily dosage of levodopa, the myoclonus was specifically blocked by the serotonin antagonist, methysergide." },
    { pmid := 77316, year := 1978, kind := .observational, polarity := .supports, note := "It is proposed that these myoclonic phenomena are the expression of the hypersensitivity of denervated catecholamine receptors in the brainstem to the stimulation of L-Dopa and Bromocryptin." },
    { pmid := 8301877, year := 1993, kind := .observational, polarity := .supports, note := "Myoclonus was induced and enhanced by L-dopa, developing into generalized seizures." },
    { pmid := 17216651, year := 2007, kind := .observational, polarity := .refutes, note := "As she had some features of parkinsonism, she was treated with carbidopa/levodopa and her myoclonus dramatically improved." }
  ]

-- circuit_diplopia: no sound quote, no statement.

def circuit_impairedConvergence : Statement where
  id := "circuit_impairedConvergence"
  text := "basal ganglia circuit dysfunction raises impaired convergence"
  claim := .effect circuitDysfunction .pos (.phenotype impairedConvergence)
  evidence := [
    { pmid := 41750213, year := 2026, kind := .observational, polarity := .supports, note := "Vergence deficits in PD are well described in the literature [7,12,13,20]; central to this process is dopamine depletion, causing disinhibition and subsequent hyperactivity of the subthalamic nucleus, causing indirect inhibition of the supra oculomotor area of the midbrain [10,43]." },
    { pmid := 41924697, year := 2026, kind := .review, polarity := .supports, note := "In Parkinson's disease, impaired saccadic initiation, hypometric saccades, and convergence abnormalities reflect basal ganglia dysfunction, while pupil irregularities suggest underlying autonomic imbalance." }
  ]

def convergence_diplopia : Statement where
  id := "convergence_diplopia"
  text := "impaired convergence raises diplopia"
  claim := .effect impairedConvergence .pos (.phenotype diplopia)
  evidence := [
    { pmid := 27412389, year := 2016, kind := .review, polarity := .supports, note := "In addition, patients with Parkinson’s disease commonly show convergence insufficiency, that impacts on near activities and may lead to double vision on reading (Almer et al., 2012; Nowacka et al., 2014)." },
    { pmid := 38541012, year := 2024, kind := .review, polarity := .supports, note := "In 29 out of 44 PD patients with diplopia, diplopia could be attributed exclusively to convergence insufficiency in a study by Lepore F. [15]." },
    { pmid := 42383162, year := 2026, kind := .review, polarity := .supports, note := "Vergence dysfunction, particularly convergence insufficiency, is also more prevalent and clinically significant, often contributing to symptoms such as diplopia and reading difficulty." }
  ]

def bradykinesia_hypomimicFace : Statement where
  id := "bradykinesia_hypomimicFace"
  text := "bradykinesia raises hypomimic face"
  claim := .effect bradykinesia .pos (.phenotype hypomimicFace)
  evidence := [
    { pmid := 23236012, year := 2013, kind := .review, polarity := .supports, note := "Clinical observation suggests that reduced spontaneous and emotional facial expressions are features of facial bradykinesia in PD and atypical parkinsonism." },
    { pmid := 42170062, year := 2026, kind := .review, polarity := .supports, note := "A common motor feature of PD is hypomimia, or facial masking, due to facial muscle bradykinesia." },
    { pmid := 42393353, year := 2026, kind := .observational, polarity := .supports, note := "Hypomimia, also known as “facial bradykinesia”, is one of the most characteristic motor symptoms of Parkinson’s disease (PD) (Bologna et al. 2013). It is characterized by reduced and slowed mobility of facial muscles and, consequently, diminished spontaneous and emotional expressiveness, resulting in the typical “masked” appearance that affects patients’ communication (Bologna et al. 2013, Gunnery et al. 2016)." }
  ]

def bradykinesia_maskLikeFacies : Statement where
  id := "bradykinesia_maskLikeFacies"
  text := "bradykinesia raises mask-like facies"
  claim := .effect bradykinesia .pos (.phenotype maskLikeFacies)
  evidence := [
    { pmid := 42170062, year := 2026, kind := .review, polarity := .supports, note := "A common motor feature of PD is hypomimia, or facial masking, due to facial muscle bradykinesia." },
    { pmid := 42393353, year := 2026, kind := .observational, polarity := .supports, note := "Hypomimia, also known as “facial bradykinesia”, is one of the most characteristic motor symptoms of Parkinson’s disease (PD) (Bologna et al. 2013). It is characterized by reduced and slowed mobility of facial muscles and, consequently, diminished spontaneous and emotional expressiveness, resulting in the typical “masked” appearance that affects patients’ communication (Bologna et al. 2013, Gunnery et al. 2016)." }
  ]

-- bradykinesia_shufflingGait: no sound quote, no statement.

-- hypokinesia_shufflingGait: no sound quote, no statement.

def rigidity_cogwheelRigidity : Statement where
  id := "rigidity_cogwheelRigidity"
  text := "rigidity raises cogwheel rigidity"
  claim := .effect rigidity .pos (.phenotype cogwheelRigidity)
  evidence := [
    { pmid := 33923397, year := 2021, kind := .review, polarity := .supports, note := "Hypertonicity in PD was also noted to be regularly interrupted as a ‘cogwheel phenomenon’ at a 6–9 Hz frequency, that is higher than the frequency of rest tremor (4–5 Hz) and postural tremor (5–6 Hz) [45,46]." }
  ]

def tremor_cogwheelRigidity : Statement where
  id := "tremor_cogwheelRigidity"
  text := "tremor raises cogwheel rigidity"
  claim := .effect tremor .pos (.phenotype cogwheelRigidity)
  evidence := [
    { pmid := 7276968, year := 1981, kind := .observational, polarity := .supports, note := "On the basis of wave form and frequency similarities postural tremor, the low frequency type of active or passive cogwheeling, intention tremor and clonus possibly involve a common spinal mechanism." },
    { pmid := 27366343, year := 2016, kind := .review, polarity := .supports, note := "Cogwheel phenomenon is the result of coexisting rigidity and tremor [82]." },
    { pmid := 33923397, year := 2021, kind := .review, polarity := .supports, note := "As per recent consensus, superimposed tremor, or “an underlying, not yet visible, tremor” [47] results in intermittent increase in tone during the passive movement of a joint and gives rise to ‘cog wheel’ rigidity in PD [48]." },
    { pmid := 41038844, year := 2025, kind := .observational, polarity := .supports, note := "Additionally, it has been hypothesized that the cogwheel phenomenon in rigidity may reflect subclinical tremor56." }
  ]

-- instability_gaitImbalance: no sound quote, no statement.

def freezing_frequentFalls : Statement where
  id := "freezing_frequentFalls"
  text := "freezing of gait raises frequent falls"
  claim := .effect freezingOfGait .pos (.phenotype frequentFalls)
  evidence := [
    { pmid := 23533953, year := 2013, kind := .review, polarity := .supports, note := "In particular, freezing of gait as measured by the UPDRS item 14 was associated with increased risk of recurrent falls [23]." },
    { pmid := 41772259, year := 2026, kind := .observational, polarity := .supports, note := "FOG leads to frequent falls [3] and heavily impacts quality of life [4]." }
  ]

def aggregation_myoclonus : Statement where
  id := "aggregation_myoclonus"
  text := "alpha-synuclein aggregation raises myoclonus"
  claim := .effect inclusionAssembly .pos (.phenotype myoclonus)
  evidence := [
    { pmid := 41792827, year := 2026, kind := .observational, polarity := .supports, note := "In such cases, Lewy body (LB) pathology was associated with a higher frequency of classical clinical features, such as parkinsonism and visual hallucinations, as well as with atypical signs like myoclonus [21, 23–24]." },
    { pmid := 41987879, year := 2026, kind := .review, polarity := .supports, note := "The high frequency of myoclonus in DLB may relate to the prominent involvement of brainstem and cortical motor circuits by alpha-synuclein pathology (Caviness et al., 2010)." }
  ]

def dopamine_personalityChanges : Statement where
  id := "dopamine_personalityChanges"
  text := "striatal dopamine signalling lowers personality changes"
  claim := .effect striatalDopamine .neg (.phenotype personalityChanges)
  evidence := [
    { pmid := 33654110, year := 2021, kind := .review, polarity := .supports, note := "Changes in personality and motivational tendencies often precede the clinical motor symptoms of PD and are thought to be partially mediated by dopaminergic striatal deficits25 and are therefore known as hypo-dopaminergic behavioral patterns." },
    { pmid := 36314596, year := 2022, kind := .observational, polarity := .supports, note := "Specific personality traits may influence the type of coping behavior used to overcome sudden troubles and tolerate, reduce, or minimize stressful events.47 However, given the fact that PD is characterized by the degeneration of the dopaminergic pathways, the personality traits may be interpreted as a consequence of decreased dopaminergic transmission in the striatal regions as previously reported.48,49" }
  ]

end BioLean.Stress.Parkinsons
