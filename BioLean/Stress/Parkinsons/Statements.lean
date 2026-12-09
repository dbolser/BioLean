import BioLean
import BioLean.Stress.Parkinsons.Entities

/-! Rendered from `data/stress/12/chain/marks.tsv` and `data/stress/12/e1/marks.tsv` by
`scripts/stress/parkinsons_render.py`. Do not edit by hand. Only quotes marked sound are
used; each note is the quote, found in the cited paper. -/

namespace BioLean.Stress.Parkinsons

def trafficking_autophagy : Statement where
  id := "trafficking_autophagy"
  text := "vesicle trafficking supports autophagy"
  claim := .effect vesicleTransport .pos (.process autophagy)
  evidence := [
    { pmid := 24819384, year := 2014, kind := .inVitro, polarity := .supports, note := "Autophagy is impaired in cells expressing PD-mutant VPS35 or lacking WASH. The autophagy defects can be explained, at least in part, by abnormal trafficking of the autophagy protein ATG9A." },
    { pmid := 25107340, year := 2014, kind := .inVitro, polarity := .supports, note := "Here we showed that retromer depletion increases the lysosomal turnover of the mannose 6-phosphate receptor, thereby affecting the trafficking of cathepsin D (CTSD), a lysosome protease involved in α-synuclein (αSYN) degradation. VPS35 knockdown perturbed the maturation step of CTSD in parallel with the accumulation of αSYN in the lysosomes." },
    { pmid := 42166327, year := 2026, kind := .inVitro, polarity := .supports, note := "Here, we show that knockout of the LRRK2-counteracting RAB phosphatase PPM1H causes a gene-dose-dependent disruption of the axonal transport of autophagosomes, leading to impaired degradation of axonal alpha-synuclein (aSyn), a key protein in PD pathophysiology." }
  ]

def autophagy_aggregation : Statement where
  id := "autophagy_aggregation"
  text := "autophagy lowers alpha-synuclein aggregation"
  claim := .effect autophagy .neg (.process inclusionAssembly)
  evidence := [
    { pmid := 18566453, year := 2008, kind := .inVitro, polarity := .supports, note := "CMA inhibition leads to an accumulation of soluble high molecular weight and detergent-insoluble species of ASYN, suggesting that CMA dysfunction may play a role in the generation of such aberrant species in PD." },
    { pmid := 21700325, year := 2011, kind := .inVitro, polarity := .supports, note := "Here, we show that functional loss of GD-linked glucocerebrosidase (GCase) in primary cultures or human iPS neurons compromises lysosomal protein degradation, causes accumulation of α-synuclein (α-syn), and results in neurotoxicity through aggregation-dependent mechanisms." },
    { pmid := 25813221, year := 2015, kind := .inVitro, polarity := .supports, note := "These results demonstrate that loss of GCase 1 activity is sufficient to cause lysosomal dysfunction and accumulation of α-synuclein aggregates." },
    { pmid := 31385687, year := 2019, kind := .review, polarity := .supports, note := "Any aberration in constitutive autophagy activity results in the aggregation of misfolded α-syn, which, in turn, may further inhibit their own degradation-leading to a vicious cycle of neuronal death." },
    { pmid := 31899072, year := 2020, kind := .mechanistic, polarity := .refutes, note := "We find that reduced GCase activity does not result in aggregation of α-synuclein. However, in the context of extant misfolded α-synuclein, GCase activity modulates neuronal susceptibility to pathology." }
  ]

def aggregation_inflammation : Statement where
  id := "aggregation_inflammation"
  text := "alpha-synuclein aggregation raises neuroinflammation"
  claim := .effect inclusionAssembly .pos (.process neuroinflammation)
  evidence := [
    { pmid := 15791003, year := 2005, kind := .inVitro, polarity := .supports, note := "The results demonstrated that in a primary mesencephalic neuron-glia culture system, extracellular aggregated human alpha-synuclein indeed activated microglia; microglial activation enhanced dopaminergic neurodegeneration induced by aggregated alpha-synuclein." },
    { pmid := 23383169, year := 2013, kind := .inVitro, polarity := .supports, note := "Taken together, our data support the notion that fibrillar αSyn, likely released by neuronal degeneration, acts as an endogenous trigger inducing a strong inflammatory response in PD." },
    { pmid := 25969543, year := 2015, kind := .inVitro, polarity := .supports, note := "We found that higher-ordered oligomeric α-synuclein induced a proinflammatory microglial phenotype by directly engaging the heterodimer TLR1/2 (Toll-like receptor 1 and 2) at the cell membrane, leading to the nuclear translocation of NF-κB (nuclear factor κB) and the increased production of the proinflammatory cytokines TNF-α (tumor necrosis factor-α) and IL-1β (interleukin-1β) in a MyD88-dependent manner." },
    { pmid := 32581765, year := 2020, kind := .review, polarity := .supports, note := "α-synuclein fibrillization and aggregation activate microglia and contribute to disease onset and progression." },
    { pmid := 36598534, year := 2023, kind := .review, polarity := .supports, note := "α-Syn is a crucial marker of PD, and its accumulation leads to microglia M1-like phenotype polarization, activation of NLRP3 inflammasomes, and impaired autophagy and phagocytosis in microglia." },
    { pmid := 42990413, year := 2026, kind := .mechanistic, polarity := .supports, note := "The spreading of αSyn pSer129 pathology rapidly induces microglial reactivity, which is prominent at the 1- and 2-month time points." }
  ]

def inflammation_neuronLoss : Statement where
  id := "inflammation_neuronLoss"
  text := "neuroinflammation raises dopaminergic neuron loss"
  claim := .effect neuroinflammation .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 10799760, year := 2000, kind := .mechanistic, polarity := .supports, note := "Thus, local inflammation induces and the opioid antagonist naloxone prevents the death of dopaminergic substantia nigra neurons in adult rats." },
    { pmid := 15668962, year := 2005, kind := .observational, polarity := .supports, note := "In vivo demonstration of parallel changes in microglial activation and corresponding dopaminergic terminal loss in the affected nigrostriatal pathway in early PD supports that neuroinflammatory responses by intrinsic microglia contribute significantly to the progressive degeneration process of the disease" },
    { pmid := 24027110, year := 2013, kind := .mechanistic, polarity := .refutes, note := "There was also marked microglial activation in pink(-/-) larvae, but depletion of microglia failed to rescue the dopaminergic neuron loss, arguing against microglial activation being a key factor in the pathogenesis." },
    { pmid := 28566949, year := 2017, kind := .review, polarity := .supports, note := "Lipopolysaccharide activation of microglia in the proximity of dopaminergic neurons in the substantia nigra causes their degeneration, and this appears to be a selective vulnerability of dopaminergic neurons to inflammation." },
    { pmid := 30455692, year := 2018, kind := .mechanistic, polarity := .supports, note := "Neuroinflammation induced by over-activation of microglia leads to the death of dopaminergic neurons in the pathogenesis of PD." }
  ]

def neuronLoss_dopamine : Statement where
  id := "neuronLoss_dopamine"
  text := "dopaminergic neuron loss lowers striatal dopamine signalling"
  claim := .effect nigralNeuronLoss .neg (.process striatalDopamine)
  evidence := [
    { pmid := 9626667, year := 1998, kind := .review, polarity := .supports, note := "A consistent neurochemical abnormality in Parkinson's disease (PD) is degeneration of dopaminergic neurons in substantia nigra, leading to a reduction of striatal dopamine (DA) levels." },
    { pmid := 23872414, year := 2013, kind := .review, polarity := .supports, note := "One important pathological process in the brain of Parkinson disease (PD) patients is the degeneration of the dopaminergic neurons in the substantia nigra, which leads to a decline in striatal dopamine levels and motor dysfunction." },
    { pmid := 24155314, year := 2013, kind := .mechanistic, polarity := .supports, note := "We find that loss of 90% of SNc dopaminergic neurons and consequent depletion of >95% of striatal dopamine does not result in changes in motor behavior in young-adult or aged mice as evaluated by an extensive array of motor behavior tests." },
    { pmid := 27038906, year := 2016, kind := .mechanistic, polarity := .supports, note := "The cause of the motor symptoms is the loss of dopaminergic neurons in the substantia nigra with consequent depletion of dopamine in the striatum." },
    { pmid := 28332488, year := 2017, kind := .review, polarity := .supports, note := "Neuronal loss in the substantia nigra, which causes striatal dopamine deficiency, and intracellular inclusions containing aggregates of α-synuclein are the neuropathological hallmarks of Parkinson disease." },
    { pmid := 30161282, year := 2019, kind := .mechanistic, polarity := .supports, note := "Parkinson's disease is caused by dopamine deficiency in the striatum, which is a result of loss of dopamine neurons from the substantia nigra pars compacta." },
    { pmid := 33219714, year := 2021, kind := .review, polarity := .supports, note := "Parkinson's disease (PD) is a progressive neurodegenerative disease where dopaminergic neurons in the substantia nigra are lost, resulting in a decrease in striatal dopamine and, consequently, motor control." },
    { pmid := 33994934, year := 2021, kind := .review, polarity := .supports, note := "The severe loss of dopaminergic neurons in the substantia nigra pars compacta causes striatal dopamine deficiency and the presence of Lewy bodies indicates a pathological hallmark of PD." },
    { pmid := 38852753, year := 2024, kind := .mechanistic, polarity := .supports, note := "Parkinson's disease is caused by a selective vulnerability and cell loss of dopaminergic neurons of the Substantia Nigra pars compacta and, consequently, striatal dopamine depletion." }
  ]

def dopamine_circuit : Statement where
  id := "dopamine_circuit"
  text := "striatal dopamine signalling prevents basal ganglia circuit dysfunction"
  claim := .effect striatalDopamine .neg (.phenotype circuitDysfunction)
  evidence := [
    { pmid := 9014419, year := 1997, kind := .review, polarity := .supports, note := "Dopamine depletion in parkinsonian patients causes an increase in neuronal activities in the globus pallidus internal segment and the substantia nigra pars reticulata, resulting in an inhibition of neurons in the thalamus and pedunculopontine nucleus, and developing akinesia and rigidity." },
    { pmid := 18781672, year := 2008, kind := .review, polarity := .supports, note := "Dopaminergic depletion in Parkinson's disease disrupts the corticostriatal balance leading to increased activity the indirect circuit and reduced activity in the direct circuit." },
    { pmid := 19535481, year := 2009, kind := .mechanistic, polarity := .supports, note := "Dopamine depletion led to decreases in the firing rates of GPe neurons and increases in synchronized network oscillations in the beta frequency (13-30 Hz) band." },
    { pmid := 23938762, year := 2013, kind := .mechanistic, polarity := .supports, note := "Dopamine (DA) depletion in the nigrostriatal system leads to basal ganglia dysfunction both in Parkinson's disease (PD) and in 6-hydroxy dopamine (6-OHDA)-lesioned rats with neuronal hyperactivity in the subthalamic nucleus (STN), i.e. increased firing rate and burst activity, together with enhanced beta oscillatory activity." },
    { pmid := 24723855, year := 2014, kind := .mechanistic, polarity := .supports, note := "Dorsal striatal (caudoputamen, CPu) dopamine depletion by 6-hydroxydopamine resulted in reduced activity of the CPu, globus pallidus externa (GPe), and STN but increased activity of the GPi, SNr, and putative layer V neurons in the motor cortex." },
    { pmid := 28847810, year := 2017, kind := .mechanistic, polarity := .supports, note := "Dopamine depletion escalated striatal net output but had contrasting effects on 'direct pathway' SPNs (dSPNs) and 'indirect pathway' SPNs (iSPNs); their firing rates became imbalanced, and they disparately engaged in network oscillations." },
    { pmid := 28601961, year := 2018, kind := .review, polarity := .supports, note := "In parkinsonism, the loss of striatal dopamine results in the emergence of oscillatory burst patterns of firing of basal ganglia output neurons, increased synchrony of the discharge of neighboring basal ganglia neurons, and an overall increase in basal ganglia output." },
    { pmid := 36403747, year := 2023, kind := .mechanistic, polarity := .supports, note := "In Parkinson's disease (PD), a decrease in dopamine levels in the striatum causes abnormal circuit activity in the basal ganglia, resulting in increased output via the substantia nigra pars reticulata (SNr)." }
  ]

def circuit_bradykinesia : Statement where
  id := "circuit_bradykinesia"
  text := "basal ganglia circuit dysfunction raises bradykinesia"
  claim := .effect circuitDysfunction .pos (.phenotype bradykinesia)
  evidence := [
    { pmid := 11673316, year := 2001, kind := .review, polarity := .supports, note := "We argue that bradykinesia results from a failure of basal ganglia output to reinforce the cortical mechanisms that prepare and execute the commands to move." },
    { pmid := 17335810, year := 2007, kind := .observational, polarity := .supports, note := "The current data provide proof of the principle that excessive beta synchrony within the basal ganglia-cortical loop may contribute to the slowing of movements in Parkinson's disease." },
    { pmid := 20613723, year := 2010, kind := .mechanistic, polarity := .supports, note := "Bilateral excitation of indirect-pathway MSNs elicited a parkinsonian state, distinguished by increased freezing, bradykinesia and decreased locomotor initiations." }
  ]

def circuit_rigidity : Statement where
  id := "circuit_rigidity"
  text := "basal ganglia circuit dysfunction raises rigidity"
  claim := .effect circuitDysfunction .pos (.phenotype rigidity)
  evidence := [
    { pmid := 1490318, year := 1992, kind := .observational, polarity := .supports, note := "This case suggests that excessive output from the subthalamic nucleus to the internal segment of globus pallidus plays a critical role in the pathophysiology of parkinsonian rigidity." },
    { pmid := 9014419, year := 1997, kind := .review, polarity := .supports, note := "Dopamine depletion in parkinsonian patients causes an increase in neuronal activities in the globus pallidus internal segment and the substantia nigra pars reticulata, resulting in an inhibition of neurons in the thalamus and pedunculopontine nucleus, and developing akinesia and rigidity." },
    { pmid := 12846970, year := 2003, kind := .review, polarity := .supports, note := "In nonhuman parkinsonian primate models, the disturbance in neurons in basal ganglia output structures include increased firing, bursting, an augmented synchrony, correlated activity, and a tendency towards loss of specificity in their receptive fields. This abnormal neuronal behavior, transmitted to the thalamus, cortex and brainstem, is thought to disrupt the functioning of the motor system and underlie the major motor manifestations of PD-tremor, rigidity, akinesia, gait, and postural disturbances." },
    { pmid := 19494773, year := 2009, kind := .review, polarity := .supports, note := "The abnormal basal ganglia output leads to akinesia and rigidity." }
  ]

def circuit_tremor : Statement where
  id := "circuit_tremor"
  text := "basal ganglia circuit dysfunction raises resting tremor"
  claim := .effect circuitDysfunction .pos (.phenotype restingTremor)
  evidence := [
    { pmid := 18037629, year := 2008, kind := .observational, polarity := .refutes, note := "We discuss the implications of these findings and argue that resting tremor in PD is generated in the cortico-ZI-VL-thalamocortical loop rather than in the cortico-basal-ganglia-thalamocortical loop." },
    { pmid := 21387372, year := 2011, kind := .observational, polarity := .supports, note := "This may explain why basal ganglia dysfunction is required for developing resting tremor, although a cerebellothalamic circuit produces it." },
    { pmid := 26459110, year := 2016, kind := .review, polarity := .supports, note := "Accordingly, the current paper proposes that PD tremor is induced by abnormal basal ganglia activity; it is generated by the thalamus, and modulated or reinforced by the cerebellum." },
    { pmid := 42255498, year := 2026, kind := .review, polarity := .supports, note := "Parkinson tremor is produced by increased pallidal and subthalamic oscillation combined with thalamocortical resonance in response to a loss of dopaminergic modulation." }
  ]

def circuit_instability : Statement where
  id := "circuit_instability"
  text := "basal ganglia circuit dysfunction raises postural instability"
  claim := .effect circuitDysfunction .pos (.phenotype posturalInstability)
  evidence := [
    { pmid := 15869953, year := 2005, kind := .observational, polarity := .supports, note := "Thus, PD patients have directionally specific postural instability due to an ineffective stiffening response and inability to modify their postural responses for changing postural demands related to direction of perturbation and initial stance posture. These results suggest that the basal ganglia, in addition to regulating muscle tone and energizing postural muscle activation, also are critical for adapting postural response patterns for specific biomechanical conditions." },
    { pmid := 19656636, year := 2010, kind := .review, polarity := .supports, note := "While rigidity, bradykinesia and postural instability can be explained with changes in neurotransmitter concentrations and neuronal activity in basal ganglia, the pathogenesis of parkinsonian tremor is not fully understood." },
    { pmid := 22396783, year := 2012, kind := .observational, polarity := .supports, note := "Parkinson's disease (PD) and basal ganglia dysfunction impair movement timing, which leads to gait instability and falls." },
    { pmid := 24805070, year := 2014, kind := .review, polarity := .supports, note := "Dysregulation of dorsomedial striatal circuitry is an essential, albeit not exclusive, mediator of falls in this dual-system model." }
  ]

def stress_mitochondria : Statement where
  id := "stress_mitochondria"
  text := "oxidative stress lowers mitochondrial respiration"
  claim := .effect oxidativeStress .neg (.process oxPhos)
  evidence := [
    { pmid := 10461904, year := 1999, kind := .inVitro, polarity := .supports, note := "These findings suggest that mitochondrial dysfunction induced by products of dopamine oxidation may be involved in neurodegenerative conditions such as Parkinson's disease and methamphetamine-induced neurotoxicity." },
    { pmid := 10846169, year := 2000, kind := .inVitro, polarity := .supports, note := "Down-regulation of glutamyl-cysteine synthetase results in reduction in mitochondrial GSH levels, increased oxidative stress, and decreased mitochondrial function. Interestingly, decreases in mitochondrial activities in GSH-depleted PC12 cells appears to be because of a selective inhibition of complex I activity as a result of thiol oxidation." },
    { pmid := 16687518, year := 2006, kind := .observational, polarity := .refutes, note := "Reduced complex I function in PD brain mitochondria appears to arise from oxidation of its catalytic subunits from internal processes, not from external oxidative stress, and correlates with complex I misassembly." },
    { pmid := 18094238, year := 2007, kind := .mechanistic, polarity := .supports, note := "Dopaminergic glutathione depletion was found to result in a selective reversible thiol-oxidation-dependent mitochondrial complex I inhibition, followed by an age-related nigrostriatal neurodegeneration." }
  ]

def mitochondria_vesicles : Statement where
  id := "mitochondria_vesicles"
  text := "mitochondrial respiration supports the synaptic vesicle cycle"
  claim := .effect oxPhos .pos (.process synapticVesicleCycle)
  evidence := [
    { pmid := 16055061, year := 2005, kind := .mechanistic, polarity := .supports, note := "Using a variety of drugs, we provide evidence that reserve pool recruitment depends on mitochondrial ATP production downstream of PKA signaling and that mitochondrial ATP limits myosin-propelled mobilization of reserve pool vesicles." },
    { pmid := 26126824, year := 2015, kind := .inVitro, polarity := .supports, note := "Finally, we show that loss of a key respiratory subunit implicated in Leigh disease markedly decreases mitochondrially derived ATP levels in axons, thus inhibiting synaptic vesicle cycling." },
    { pmid := 29661379, year := 2018, kind := .mechanistic, polarity := .supports, note := "Volatile anaesthetics directly inhibit mitochondrial complex I as a primary target, limiting synaptic ATP production, and excitatory vesicle endocytosis and exocytosis." },
    { pmid := 41663815, year := 2026, kind := .review, polarity := .supports, note := "These changes are driven by interconnected aging mechanisms, wherein impaired proteostasis promotes the accumulation of dysfunctional synaptic proteins, mitochondrial dysfunction limits ATP availability for vesicle mobilisation, and persistent neuroinflammation heightens synaptic vulnerability." }
  ]

end BioLean.Stress.Parkinsons
