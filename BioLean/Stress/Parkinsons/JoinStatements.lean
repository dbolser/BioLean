import BioLean
import BioLean.Stress.Parkinsons.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/parkinsons/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Stress.Parkinsons

def gene_SNCA_inclusionAssembly : Statement where
  id := "gene_SNCA_inclusionAssembly"
  text := "SNCA raises alpha-synuclein aggregation"
  claim := .effect g_SNCA .pos (.process inclusionAssembly)
  evidence := [
    { pmid := 42297199, year := 2026, kind := .inVitro, polarity := .supports, note := "Treatment with PFFs produced a greater increase in pS129-syn aggregates in iPSC DNs derived from a PD patient with a triplication in the SNCA gene, which encodes the α-syn protein and which elevates total α-syn levels, relative to DNs from an isogenic iPSC line from the same individual, in which the SNCA gene mutation had been corrected by CRISPR/Cas9." },
    { pmid := 42577161, year := 2026, kind := .review, polarity := .supports, note := "Within this framework, increased α-syn levels arising from SNCA copy-number multiplication or impaired proteostasis may shift the conformational distribution toward oligomeric species with greater pathogenic potential (8)." },
    { pmid := 42774389, year := 2026, kind := .review, polarity := .supports, note := "The SNCA A53T mutation, the first identified cause of familial PD, enhances α-syn aggregation propensity and promotes β-sheet formation, leading to accelerated fibril assembly in vitro and early disease onset in carriers (Conway et al., 1998; Greenbaum et al., 2005)." },
    { pmid := 42967208, year := 2026, kind := .review, polarity := .supports, note := "Genetic mutations in the SNCA gene, including A53T, A30P, E46K, H50Q, G51D, or A53E, also promote SNCA aggregation and accelerate disease onset when inherited from a parent or in combination with gene duplication or triplication events [26-30]." }
  ]

def gene_GBA1_autophagy : Statement where
  id := "gene_GBA1_autophagy"
  text := "GBA1 supports autophagy and lysosomal degradation"
  claim := .effect g_GBA1 .pos (.process autophagy)
  evidence := [
    { pmid := 36831289, year := 2023, kind := .mechanistic, polarity := .supports, note := "GBA-deficient mice also showed impairment of their autophagic pathway, as evidenced by reductions in both LC3-I and LC3-II fragmentation [93]. These studies demonstrate that astrocytic GCase plays a role in autophagy, and its functional deficiency due to mutations can result in the accumulation of toxic proteins in astrocytes, thus indirectly causing neurotoxicity." },
    { pmid := 43133572, year := 2026, kind := .review, polarity := .supports, note := "Mutations in GBA1 disrupt several steps of the autophagy-lysosomal pathway by impairing autophagic lysosome reformation and reducing mitophagy efficiency." }
  ]

def gene_LRRK2_autophagy : Statement where
  id := "gene_LRRK2_autophagy"
  text := "LRRK2 kinase activity lowers autophagy and lysosomal function"
  claim := .effect g_LRRK2 .neg (.process autophagy)
  evidence := [
    { pmid := 42745943, year := 2026, kind := .review, polarity := .supports, note := "As further genetic evidence, LRRK2 familial PD mutations have been shown to cause defective autophagic vacuole acidification [103]." },
    { pmid := 43133572, year := 2026, kind := .review, polarity := .supports, note := "Among these, the LRRK2 G2019S gain-of-function mutation enhances kinase activity and alters autophagic vesicle dynamics and maturation while impairing axonal transport in primary G2019S knock-in (KI) neurons and in human iPSC-derived neurons gene edited to express the G2019S mutation [64]." }
  ]

def gene_PINK1_oxPhos : Statement where
  id := "gene_PINK1_oxPhos"
  text := "PINK1 supports mitochondrial respiration"
  claim := .effect g_PINK1 .pos (.process oxPhos)
  evidence := [
    { pmid := 19029340, year := 2008, kind := .inVitro, polarity := .supports, note := "Knockdown of Pink1 leads to reduced HeLa cell mitochondrial membrane potential (Exner et al., 2007), which suggests that Parkin could maintain fidelity of mitochondria by activating the autophagy of dysfunctional mitochondria resulting from Pink1 loss." },
    { pmid := 20126261, year := 2010, kind := .mechanistic, polarity := .supports, note := "Additionally, mice null for either Parkin or PINK1 exhibit increased oxidative damage and decreased mitochondrial function in the striatium (which receives projections from dopaminergic neurons) [16],[17]; and primary cells from patients with loss-of-function mutations in Parkin or PINK1 have similar abnormalities [18]–[20]." },
    { pmid := 42707090, year := 2026, kind := .review, polarity := .supports, note := "In multiple model systems, PINK1 deficiency leads to fragmented mitochondrial networks, reduced membrane potential, and impaired respiratory chain function—particularly complex I activity—as well as increased susceptibility to energy failure under high-demand conditions (Morais et al., 2009)." },
    { pmid := 42967168, year := 2026, kind := .review, polarity := .supports, note := "Mutations in PINK1 (eg, p.G309D, p.Q456X) in PD impair its stabilization on depolarized mitochondria, disrupting phosphorylation of ubiquitin and Parkin activation.69,70 This blocks mitophagy, leading to accumulation of mitochondria with fragmented morphology and reduced membrane potential (Δψm 30–50%).169 PINK1 mutations are associated with early-onset PD, often presenting with rigidity and bradykinesia, and are linked to systemic Complex I deficiency.69,70" }
  ]

def gene_PRKN_oxPhos : Statement where
  id := "gene_PRKN_oxPhos"
  text := "PRKN (parkin) supports mitochondrial respiration"
  claim := .effect g_PRKN .pos (.process oxPhos)
  evidence := [
    { pmid := 20126261, year := 2010, kind := .mechanistic, polarity := .supports, note := "Additionally, mice null for either Parkin or PINK1 exhibit increased oxidative damage and decreased mitochondrial function in the striatium (which receives projections from dopaminergic neurons) [16],[17]; and primary cells from patients with loss-of-function mutations in Parkin or PINK1 have similar abnormalities [18]–[20]." },
    { pmid := 42707090, year := 2026, kind := .inVitro, polarity := .supports, note := "In multiple cellular models, loss of either parkin or PINK1 increases susceptibility to mitochondrial stress, reduces the capacity to maintain membrane potential, and impairs recovery after toxic injury (Barodia et al., 2017)." },
    { pmid := 43084927, year := 2026, kind := .mechanistic, polarity := .supports, note := "In contrast, mice with knockdown of endogenous Prkn or Tomm22 displayed enhanced fibrosis compared to controls (Fig. 7, Fig. S5), exhibiting more severe fibrotic lesions, mitochondrial structural abnormalities, and impaired mitochondrial respiration, further supporting the anti-fibrotic role of the PRKN-TOMM22 axis." }
  ]

def gene_PARK7_oxidativeStress : Statement where
  id := "gene_PARK7_oxidativeStress"
  text := "PARK7 (DJ-1) lowers oxidative stress"
  claim := .effect g_PARK7 .neg (.phenotype oxidativeStress)
  evidence := [
    { pmid := 21068725, year := 2010, kind := .mechanistic, polarity := .supports, note := "Knocking out DJ-1 (also known as PARK7 in humans and Park7 in mice), which is a gene associated with an early-onset form of Parkinson's disease, downregulated the expression of two uncoupling proteins (UCP4 (SLC25A27) and UCP5 (SLC25A14)), compromised calcium-induced uncoupling and increased oxidation of matrix proteins specifically in SNc dopaminergic neurons." },
    { pmid := 41622502, year := 2026, kind := .inVitro, polarity := .supports, note := "Research by Nottia et al. demonstrated that DJ‐1‐deficient fibroblasts exhibited a significant 53% reduction in ATP synthesis capacity when utilizing mitochondrial complex I substrates as an energy source. Under basal conditions, ROS levels in these cells were already markedly elevated, exceeding those of normal cells by 64%; under H2O2‐induced oxidative stress, ROS levels increased significantly." },
    { pmid := 41950330, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mechanistically, loss of DJ-1 increases reactive oxygen species (ROS) in macrophages, activating NF-κB/STAT3 signaling to promote differentiation into Cxcl9 + immune-stimulatory phenotypes while reducing immune-suppressive Spp1 + macrophages." },
    { pmid := 42178902, year := 2026, kind := .review, polarity := .supports, note := "Oxidation of its cysteine-106 residue enables DJ-1 to stabilize mitochondrial function, suppress reactive oxygen species, and activate Nrf2-dependent antioxidant defenses." },
    { pmid := 42707090, year := 2026, kind := .review, polarity := .supports, note := "Dysfunction of PINK1, PRKN/Parkin, or DJ-1 impairs mitochondrial quality control, leading to damaged mitochondria accumulation, fragmentation, ATP depletion, oxidative stress, and mitochondrial DNA release." }
  ]

def gene_SYNJ1_synapticVesicleCycle : Statement where
  id := "gene_SYNJ1_synapticVesicleCycle"
  text := "SYNJ1 (synaptojanin 1) supports the synaptic vesicle cycle"
  claim := .effect g_SYNJ1 .pos (.process synapticVesicleCycle)
  evidence := [
    { pmid := 38595283, year := 2024, kind := .review, polarity := .supports, note := "The cleavage of SJ1 at amino acid N599 by asparagine endopeptidase was shown to disrupt phosphoinositide homeostasis and lead to synaptic dysfunction in PD patients (Zou et al., 2021)." },
    { pmid := 42940111, year := 2026, kind := .review, polarity := .supports, note := "Loss-of-function mutations in SYNJ1, as a downstream substrate of LRRK2, disrupt the phosphoinositide homeostasis and lead to defects in vesicle recycling and early endosomal compartments [54]." }
  ]

-- drug_istradefylline_circuitDysfunction: no sound quote, no statement.

-- drug_trihexyphenidyl_restingTremor: no sound quote, no statement.

-- drug_benztropine_restingTremor: no sound quote, no statement.

def drug_biperiden_restingTremor : Statement where
  id := "drug_biperiden_restingTremor"
  text := "biperiden lowers resting tremor"
  claim := .effect biperiden .neg (.phenotype restingTremor)
  evidence := [
    { pmid := 26154659, year := 2015, kind := .review, polarity := .supports, note := "Anticholinergic drugs such as amantadine, benztropine, biperiden, and procyclidene known to be the oldest and cheapest anti-parkinsonism drugs have been useful adjuvants to levodopa treatment that effectively ameliorates tremor and rigidity without alterations in bradykinesia [180]." }
  ]

def drug_pimavanserin_hallucinations : Statement where
  id := "drug_pimavanserin_hallucinations"
  text := "pimavanserin lowers hallucinations"
  claim := .effect pimavanserin .neg (.phenotype hallucinations)
  evidence := [
    { pmid := 19907417, year := 2010, kind := .observational, polarity := .supports, note := "However, the pimavanserin-treated patients showed significantly greater improvement in some but not all measures of psychosis, including SAPS global measures of hallucinations and delusions, persecutory delusions, and the UPDRS measure of delusions and hallucinations." },
    { pmid := 30298184, year := 2018, kind := .observational, polarity := .supports, note := "This study demonstrated clinically and statistically significant superiority of pimavanserin 34 mg over placebo in treatment of hallucinations and delusions in patients with PDP." },
    { pmid := 30653247, year := 2019, kind := .review, polarity := .supports, note := "Therefore, pimavanserin is considered “efficacious” over the short term of 6 weeks for the treatment of psychosis in PD." },
    { pmid := 38587586, year := 2024, kind := .review, polarity := .supports, note := "We recommend treating all patients experiencing bothersome or distressing PDP-associated hallucinations or delusions with first-line pimavanserin (Fig. 2b), considering its demonstrated efficacy in managing PDP symptoms without negatively affecting motor function [70]." },
    { pmid := 41143566, year := 2025, kind := .review, polarity := .supports, note := "PIM demonstrated significant efficacy in reducing the frequency and severity of psychotic symptoms compared with placebo in randomized controlled clinical trials (RCTs) [1,2], with long-term safety and efficacy demonstrated in open-label extensions trials [3,4]." },
    { pmid := 42717152, year := 2026, kind := .observational, polarity := .supports, note := "A large multicenter, double-blind, placebo-controlled randomized trial of pimavanserin in 199 patients with PDP showed statistically significant improvement in the Scale for the Assessment of Positive Symptoms for Parkinson’s Disease (SAPS-PD, a scale specifically designed to assess psychosis symptoms in PD) score favoring pimavanserin after 6 weeks of treatment, as well as improvements in nighttime sleep and daytime sleepiness with good motor tolerability." },
    { pmid := 42725013, year := 2026, kind := .review, polarity := .supports, note := "As a selective 5-HT2A inverse agonist, Pimavanserin represents an important advance in treatment of PDP, improving hallucinations and delusions without dopaminergic blockade and, therefore, without worsening motor symptoms.36" },
    { pmid := 42729706, year := 2026, kind := .observational, polarity := .refutes, note := "His psychosis failed to respond to therapeutic trials of quetiapine, brexpiprazole, and pimavanserin." },
    { pmid := 42846838, year := 2026, kind := .review, polarity := .supports, note := "Pimavanserin, a selective 5-HT2A receptor inverse agonist with negligible affinity for dopamine D2 receptors, was initially approved for the treatment of hallucinations and delusions associated with Parkinson’s disease psychosis (75)." }
  ]

def drug_rivastigmine_dementia : Statement where
  id := "drug_rivastigmine_dementia"
  text := "rivastigmine lowers dementia"
  claim := .effect rivastigmine .neg (.phenotype dementia)
  evidence := [
    { pmid := 28458525, year := 2017, kind := .review, polarity := .supports, note := "Studies have shown that rivastigmine provides significant benefits on cognition, particularly in executive function and attention, ADL, and neuropsychiatric symptoms, especially hallucinations and delusions, in patients with PDD." },
    { pmid := 30653247, year := 2019, kind := .review, polarity := .supports, note := "Although rivastigmine is “clinically useful” for the treatment of PDD, the other ChEIs are “possibly useful.”" },
    { pmid := 42195382, year := 2026, kind := .review, polarity := .supports, note := "Rivastigmine is the only cholinesterase inhibitor with consistent positive outcomes in randomized controlled trials for PDD (FDA/EMA-approved), demonstrating 2.80-point improvement on ADAS-Cog and 2.50-point improvement on ADCS-ADL compared to placebo [6,9,10]." },
    { pmid := 42813094, year := 2026, kind := .review, polarity := .supports, note := "According to the 2019 MDS non-motor guidelines, rivastigmine is rated ‘clinically useful’ for Parkinson’s disease dementia, while donepezil and galantamine are considered ‘possibly useful’." }
  ]

end BioLean.Stress.Parkinsons
