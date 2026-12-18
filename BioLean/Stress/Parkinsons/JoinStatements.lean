import BioLean
import BioLean.Stress.Parkinsons.JoinEntities
import BioLean.Stress.Parkinsons.StepEntities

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
    { pmid := 23455607, year := 2013, kind := .inVitro, polarity := .supports, note := "As both LRRK2 and α-syn are degraded by CMA, and pathogenic mutant forms of both impair CMA, we suggest that alterations in this autophagic pathway could play an important role in the pathogenesis of PD7, 8." },
    { pmid := 30983487, year := 2020, kind := .inVitro, polarity := .supports, note := "LRRK2 mutant MEFs exhibited lower lysosomal degradation than WT indicating lysosomal dysfunction." },
    { pmid := 32523507, year := 2020, kind := .review, polarity := .supports, note := "LRRK2-G2019S neurons had increased number yet smaller lysosomes that were mis-localised and had less acidic pH. This points to poor lysosomal activity and decreased autophagosome turnover in LRRK2-G2019S neurons and consequently, a significantly decreased autophagic flux." },
    { pmid := 40899651, year := 2025, kind := .inVitro, polarity := .supports, note := "This study provides the first evidence that inhibition of LRRK2 activity may increase GCase level and its translocation to lysosomes, thereby ameliorating lysosomal function." },
    { pmid := 42072709, year := 2026, kind := .review, polarity := .supports, note := "Hyperactive LRRK2 has been reported to disrupt autophagic flux, leading to accumulation of damaged organelles and protein aggregates; however, findings vary depending on experimental systems [18,19]." },
    { pmid := 42629126, year := 2026, kind := .review, polarity := .supports, note := "In astrocytes, LRRK2 mutations disrupt annexin A2-mediated phagocytosis, impair chaperone-mediated autophagy and lysosomal acidification, deplete membrane cholesterol through Rab8A/Rab10 hyperphosphorylation, compromise glutamate transporter surface expression, and promote the secretion of phospho-α-synuclein-enriched extracellular vesicles that are neurotoxic to co-cultured dopaminergic neurons." },
    { pmid := 42745943, year := 2026, kind := .review, polarity := .supports, note := "As further genetic evidence, LRRK2 familial PD mutations have been shown to cause defective autophagic vacuole acidification [103]." },
    { pmid := 43089116, year := 2026, kind := .review, polarity := .supports, note := "Another well-studied process affected in PD-linked LRRK2 mutations is the disruption of autophagic processes, which require lysosomal activity [52,91]." }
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

def gene_VPS35_autophagy : Statement where
  id := "gene_VPS35_autophagy"
  text := "VPS35 supports autophagy and lysosomal degradation"
  claim := .effect g_VPS35 .pos (.process autophagy)
  evidence := [
    { pmid := 24819384, year := 2014, kind := .inVitro, polarity := .supports, note := "Autophagy is impaired in cells expressing PD-mutant VPS35 or lacking WASH. The autophagy defects can be explained, at least in part, by abnormal trafficking of the autophagy protein ATG9A." },
    { pmid := 34459017, year := 2021, kind := .review, polarity := .supports, note := "Likewise, an autosomal‐dominant mutation affecting VPS35 curtails autophagy by altering ATG9 localization (Zavodszky et al, 2014)." },
    { pmid := 38368930, year := 2024, kind := .review, polarity := .supports, note := "As mentioned, VPS35 deficiency has been reported to increase α-synuclein accumulation via impaired lysosomal function [46,68,76]. VPS35 depletion can impair the lysosomal degradation of α-synuclein through the abnormal sorting of cathepsin D and DMT1, while overexpression of the D620N VPS35 mutant impairs CMA of α-synuclein by disrupting LAMP2a sorting [66,68,73,74]." },
    { pmid := 41919495, year := 2026, kind := .review, polarity := .supports, note := "Finally, defective lysosomal acidification caused by mutations in transmembrane protein 175 (TMEM175), a lysosomal potassium/proton channel that maintains luminal pH, and vacuolar protein sorting-associated protein 35 (VPS35), a core component of the retromer complex that mediates cargo recycling, further compromises hydrolase activity and enzyme trafficking (131–137)." },
    { pmid := 42745943, year := 2026, kind := .review, polarity := .supports, note := "Familial mutations in VPS35, which encodes a component of the retromer sorting complex, vacuolar protein sorting 35 (VPS35), are causal for late-onset PD and impair the recycling of the cation-independent MPR, leading to reduced delivery of lysosomal hydrolases, accumulation of αSyn, and dopaminergic neuron loss [242, 244]." }
  ]

def gene_ATP13A2_autophagy : Statement where
  id := "gene_ATP13A2_autophagy"
  text := "ATP13A2 supports autophagy and lysosomal degradation"
  claim := .effect g_ATP13A2 .pos (.process autophagy)
  evidence := [
    { pmid := 41520027, year := 2026, kind := .inVitro, polarity := .supports, note := "In α-Syn-SH cells with ATP13A2 KD, the levels of autophagy markers, such as LC3 and p62, were significantly elevated, indicating a reduction in autophagy capacity (Fig. 1F–1H)." },
    { pmid := 41935079, year := 2026, kind := .mechanistic, polarity := .supports, note := "The loss of function of ATP13A2 in this NHP model displays a synucleinopathy hallmark: the presence of phosphorylated α-syn in the SN. At an autophagic level, the accumulation of LC3- and LAMP2-positive vacuoles, respectively referring to autophagosome and lysosome-like vacuoles, in dopaminergic neurons confirms an ALP dysfunction." },
    { pmid := 42400323, year := 2026, kind := .inVitro, polarity := .supports, note := "PARK9 iPSC-derived neurons recapitulated lysosomal dysfunction-associated cellular phenotypes, including impaired lysosomal acidification, reduced mature cathepsin D levels, CD63-positive vesicle accumulation, LC3B-positive autophagosome accumulation, cytoplasmic pSer129 α-synuclein accumulation, and increased cleaved caspase-3 signals. These phenotypes were ameliorated in mutation-corrected neurons, supporting the contribution of ATP13A2 dysfunction to these abnormalities." },
    { pmid := 42610670, year := 2026, kind := .inVitro, polarity := .supports, note := "PARK9 neurons recapitulated disease-associated abnormalities: impaired lysosomal acidification, reduced mature cathepsin D, accumulation of CD63-positive endolysosomal vesicles, increased LC3B-positive autophagosomes and p62, cytoplasmic accumulation of phosphorylated α synuclein (pSer129), and elevated cleaved caspase 3, indicating increased vulnerability, whereas ATP13A2 correction largely ameliorated these phenotypes, confirming their dependence on ATP13A2 dysfunction." },
    { pmid := 42952843, year := 2026, kind := .mechanistic, polarity := .supports, note := "Beyond lysosomal failure, loss of Atp13a2 impairs intracellular metal ion homeostasis, triggering mitochondrial stress and compromising autophagic clearance of misfolded α-syn (Fujii et al., 2023)." },
    { pmid := 42979290, year := 2026, kind := .inVitro, polarity := .supports, note := "Loss of ATP13A2 impairs lysosomal function and promotes α-synuclein accumulation and toxicity in mouse primary cortical neurons.9,10" },
    { pmid := 43133572, year := 2026, kind := .inVitro, polarity := .supports, note := "↓ ATP13A2Lysosomal competence↓ CTSD and CTSB maturation↓ Lysosomal acidification↑ α-syn accumulation↑ MEF2D levels↑ Cell deathIn vitro: stable ATP13A2 KD human dopaminergic cells (ATP13A2 shRNA);SH-SY5Y cells transfected with ATP13A2 siRNASporadic PD patientsDirect dopaminergic/PD evidence[79, 80]" }
  ]

def gene_CHCHD2_oxPhos : Statement where
  id := "gene_CHCHD2_oxPhos"
  text := "CHCHD2 supports mitochondrial respiration"
  claim := .effect g_CHCHD2 .pos (.process oxPhos)
  evidence := [
    { pmid := 39966374, year := 2025, kind := .review, polarity := .supports, note := "Mutations in the mitochondrial inner membrane protein CHCHD2 result in severe mitochondrial damage and a subsequent metabolic shift towards glycolysis, leading to the destruction of DA neurons.387" },
    { pmid := 42651198, year := 2026, kind := .mechanistic, polarity := .supports, note := "Using MPP+-treated SH-SY5Y cells and an mPTP mouse model, Chen et al. [62] demonstrated that wild-type CHCHD2 promoted F1F0-ATPase assembly through direct interaction with the enzyme, compared to the pathogenic Thr61Ile mutation, which lost this ability. Expression of mutant CHCHD2 exacerbated mitochondrial dysfunction, behavioural deficits and dopaminergic neurodegeneration in vivo, suggesting that disruption of CX-V assembly may lead to PD-associated proteins impairing mitochondrial bioenergetics." },
    { pmid := 43015339, year := 2026, kind := .mechanistic, polarity := .supports, note := "Recent work using a CHCHD2 T61I knock-in mouse model has demonstrated pronounced mitochondrial abnormalities in substantia nigra DA neurons, including disrupted cristae structure, CHCHD2 aggregation, elevated mitochondrial ROS, impaired respiratory function, and progressive α-synuclein accumulation." }
  ]

def gene_FBXO7_oxPhos : Statement where
  id := "gene_FBXO7_oxPhos"
  text := "FBXO7 supports mitochondrial respiration"
  claim := .effect g_FBXO7 .pos (.process oxPhos)
  evidence := [
    { pmid := 36810524, year := 2023, kind := .review, polarity := .supports, note := "In addition, because FBXO7 is a stress-responsive protein, malfunction may lower complex-I’s activity in the electron transport chain, lowering mitochondrial membrane potential and ATP levels while raising cytoplasmic ROS." },
    { pmid := 40189860, year := 2025, kind := .inVitro, polarity := .supports, note := "The PD‐associated mutations in Fbxo7 also lead to reduced Δψm and increased ROS (Delgado‐Camprubi et al. 2017)." },
    { pmid := 40563328, year := 2025, kind := .review, polarity := .supports, note := "Mutations in the FBXO7 gene occur at an early onset, autosomal recessive familial PD, causing mitochondrial and proteasomal dysfunction by oxidative damage." },
    { pmid := 42088060, year := 2026, kind := .review, polarity := .supports, note := "In vitro studies reveal that FBXO7 mutations in SK-N-SH neuroblastoma cells cause cytoplasmic aggregation of both FBXO7 and Parkin. When exposed to oxidative stress, such as H2O2 treatment, mutant FBXO7 aggregation worsens in both mitochondrial and nuclear compartments, leading to impaired mitochondrial function, increased ROS levels, and decreased clearance of damaged mitochondria [104]." },
    { pmid := 42471341, year := 2026, kind := .inVitro, polarity := .refutes, note := "Furthermore, MitoSOX and JC-1 staining results showed that FBXO7 knockdown maintained mitochondrial membrane potential, but decreased mitochondrial ROS levels in HG-treated HK-2 cells (Fig. 6D)." },
    { pmid := 42824211, year := 2026, kind := .observational, polarity := .supports, note := "FBXO7 mutations contribute to PARK15 progression by inducing mitochondrial dysfunction, impaired mitophagy, and altered proteasomal activity (9, 12)." }
  ]

def gene_PLA2G6_oxPhos : Statement where
  id := "gene_PLA2G6_oxPhos"
  text := "PLA2G6 supports mitochondrial respiration"
  claim := .effect g_PLA2G6 .pos (.process oxPhos)
  evidence := [
    { pmid := 40717733, year := 2025, kind := .review, polarity := .supports, note := "Mitochondrial dysfunction and lipid peroxidation, consequences of PLA2G6 loss of function, may contribute to basal ganglia vulnerability and iron accumulation [5]." },
    { pmid := 41276763, year := 2025, kind := .review, polarity := .supports, note := "At the molecular level, PLA2G6 mutations lead to dysregulation of phospholipid metabolism, resulting in mitochondrial dysfunction, increased oxidative stress, and impaired autophagy. Studies on patient fibroblasts and animal models have shown mitochondrial swelling, loss of cristae structure, decreased mitochondrial membrane potential and elevated ROS production." },
    { pmid := 41857015, year := 2026, kind := .inVitro, polarity := .supports, note := "PLA2G6 deficiency disrupts this complex, leading to impaired mitochondrial Ca2+ import and reduced ATP production (Fig. 7)." },
    { pmid := 42196263, year := 2026, kind := .review, polarity := .supports, note := "Previous studies in Drosophila and patient fibroblasts have shown that loss of PLA2G6/iPLA2-VIA function impairs mitochondrial respiratory chain activity, reduces ATP synthesis, causes abnormal mitochondrial morphology, and elevates lipid peroxidation [31]." },
    { pmid := 42499636, year := 2026, kind := .review, polarity := .supports, note := "Such mutations reduce iPLA2β activity, resulting in lipid metabolism disruptions, oxidative stress, and impaired mitochondrial function, which contribute to neurodegeneration [161, 162]." }
  ]

def gene_DNAJC6_synapticVesicleCycle : Statement where
  id := "gene_DNAJC6_synapticVesicleCycle"
  text := "DNAJC6 (auxilin) supports the synaptic vesicle cycle"
  claim := .effect g_DNAJC6 .pos (.process synapticVesicleCycle)
  evidence := [
    { pmid := 41783689, year := 2026, kind := .review, polarity := .supports, note := "Auxilin (DNAJC6) is essential for clathrin-mediated endocytosis, where it recruits Hsc70 to clathrin-coated vesicles to promote uncoating and vesicle reuse." },
    { pmid := 41805115, year := 2026, kind := .mechanistic, polarity := .supports, note := "Knockout of auxilin results in disruption of CME in the central nervous system, leading to specific synaptic and dopaminergic deficits (Cheng et al., 2023; Vidyadhara et al., 2023; Yim et al., 2010)." },
    { pmid := 41823255, year := 2026, kind := .inVitro, polarity := .supports, note := "Patient-derived dopaminergic neurons carrying auxilin mutations demonstrate auxilin deficiency, leading to reduced SV numbers due to aberrant SV trafficking and CME, with bulk RNA sequencing revealing downregulation of genes encoding the presynaptic proteins VGLUT1, VGLUT2, and VMAT2." },
    { pmid := 41935042, year := 2026, kind := .review, polarity := .supports, note := "Mechanistic studies across cellular and animal models demonstrate that loss of auxilin impairs synaptic vesicle endocytosis, disrupts endolysosomal trafficking and autophagy, alters lipid homeostasis, and leads to dopaminergic neuron degeneration, while emerging glial data hint at oligodendrocyte contributions to disease pathogenesis." },
    { pmid := 43155055, year := 2026, kind := .review, polarity := .supports, note := "Synaptic vesicles are recycled via the endosomal compartment, and studies also showed that DNAJC6 mutants disrupted synaptic vesicle recycling and resulted in synaptic dysfunction [32]." }
  ]

def gene_SYNJ1_synapticVesicleCycle : Statement where
  id := "gene_SYNJ1_synapticVesicleCycle"
  text := "SYNJ1 (synaptojanin 1) supports the synaptic vesicle cycle"
  claim := .effect g_SYNJ1 .pos (.process synapticVesicleCycle)
  evidence := [
    { pmid := 38595283, year := 2024, kind := .review, polarity := .supports, note := "The cleavage of SJ1 at amino acid N599 by asparagine endopeptidase was shown to disrupt phosphoinositide homeostasis and lead to synaptic dysfunction in PD patients (Zou et al., 2021)." },
    { pmid := 42940111, year := 2026, kind := .review, polarity := .supports, note := "Loss-of-function mutations in SYNJ1, as a downstream substrate of LRRK2, disrupt the phosphoinositide homeostasis and lead to defects in vesicle recycling and early endosomal compartments [54]." }
  ]

def gene_VPS13C_autophagy : Statement where
  id := "gene_VPS13C_autophagy"
  text := "VPS13C supports autophagy and lysosomal function"
  claim := .effect g_VPS13C .pos (.process autophagy)
  evidence := [
    { pmid := 37001140, year := 2023, kind := .review, polarity := .supports, note := "Knockout of VPS13C in HeLa cells leads to cytosolic mtDNA release that is associated with defective lysosomes (4)." },
    { pmid := 40211074, year := 2025, kind := .inVitro, polarity := .supports, note := "Moreover, fluorescence intensity analysis of cells incubated with LysoView 633, a probe whose fluorescence correlates inversely with lysosomal pH, revealed decreased acidification in VPS13C-KO cells (Fig. 6b and Extended Data Fig. 9b)." },
    { pmid := 42393076, year := 2026, kind := .inVitro, polarity := .supports, note := "While our data do not provide ultimate proof that VPS13C is directly responsible for high-volume lipid transport to support lysosomal repair, they unequivocally demonstrate that VPS13C is indispensable for orchestrating a large-scale ER-to-lysosome lipid transfer and acts upstream of OSBP/ORP/ATG2A lipid transport proteins to help preserve lysosome integrity (Fig. 10f)." }
  ]

def gene_MAPT_nigralNeuronLoss : Statement where
  id := "gene_MAPT_nigralNeuronLoss"
  text := "MAPT (tau) raises loss of nigral dopaminergic neurons"
  claim := .effect g_MAPT .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 40221462, year := 2025, kind := .mechanistic, polarity := .supports, note := "We found that the distant injection of LB or AD-tau induced nigral TH neuronal loss of 26.5% and 38.4%, respectively." },
    { pmid := 42929880, year := 2026, kind := .mechanistic, polarity := .supports, note := "Tau transgenic mice carrying the P301S mutation (and G335D to a lesser extent) exhibit impairments to the nigrostriatal dopaminergic system, including degeneration of neurons in the substantia nigra, reduced striatal dopamine levels, and motor deficits." }
  ]

def drug_levodopa_dopaminergicTransmission : Statement where
  id := "drug_levodopa_dopaminergicTransmission"
  text := "levodopa raises dopaminergic transmission"
  claim := .effect levodopa .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 16929307, year := 2006, kind := .observational, polarity := .supports, note := "Here we show that, during instrumental learning, the magnitude of reward prediction error expressed in the striatum is modulated by the administration of drugs enhancing (3,4-dihydroxy-L-phenylalanine; L-DOPA) or reducing (haloperidol) dopaminergic function." },
    { pmid := 40966690, year := 2026, kind := .review, polarity := .supports, note := "L-DOPA, the immediate precursor of dopamine, is the mainstay of treatment for Parkinson’s disease, acting through supplementing deficient dopamine synthesis." },
    { pmid := 42427265, year := 2026, kind := .review, polarity := .supports, note := "Levodopa (L-DOPA) is a precursor of dopamine (DA) that can cross the blood-brain barrier and replenish dopamine levels in the brain." },
    { pmid := 42974025, year := 2026, kind := .review, polarity := .supports, note := "Levodopa, the metabolic precursor of dopamine capable of crossing the blood–brain barrier, remains the ultimate “gold standard” and most effective symptomatic therapy for PD, consistently demonstrating superior efficacy over other dopaminergic agents in controlling classic bradykinetic and motor features (10, 11). Upon administration, levodopa substitutes for depleted endogenous transmitter stores in central extrapyramidal dopaminergic pathways, significantly ameliorating motor symptoms, improving daily living activities, and enhancing overall quality of life and age-adjusted life expectancy (12, 13)." },
    { pmid := 43017371, year := 2026, kind := .review, polarity := .supports, note := "Levodopa, a dopamine precursor, is by far the most effective and widely incorporated symptomatic pharmacotherapy, often combined with peripheral DOPA decarboxylase inhibitors to prevent peripheral conversion and systemic side effects[81]." },
    { pmid := 43108848, year := 2026, kind := .review, polarity := .supports, note := "L‐Dopa crosses the blood–brain barrier and is converted to dopamine, which acts on dopamine receptors and is degraded by COMT and MAO‐B (monoamine oxidase type B) to 3‐MT (3‐methoxytyramine) and DOPAC (3,4‐dihydroxy‐phenylacetic acid), which are in turn converted to HVA (homovanillic acid), the final dopamine metabolite." }
  ]

def drug_apomorphine_dopaminergicTransmission : Statement where
  id := "drug_apomorphine_dopaminergicTransmission"
  text := "apomorphine raises dopaminergic transmission"
  claim := .effect apomorphine .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 7751951, year := 1995, kind := .mechanistic, polarity := .supports, note := "Systemic injections of low doses (chosen to be subthreshold for induction of rotation) of the mixed D1 and D2 receptor agonist apomorphine, the D1-selective agonist SKF 38393, and to a lesser extent also the D2-selective agonist quinpirole were effective in reversing these deficits." },
    { pmid := 39844472, year := 2025, kind := .mechanistic, polarity := .supports, note := "In the present sheep study, the mixed dopamine receptor agonist apomorphine, 0.25 mg/kg, and dopamine D2 agonist ropinirole, 0.16 mg/kg, were used to induce rotational behaviour and confirm dopamine depletion." },
    { pmid := 40617710, year := 2025, kind := .review, polarity := .supports, note := "Apomorphine, a potent dopamine receptor agonist administered subcutaneously-either as intermittent injections or continuous infusion-offers rapid and effective relief during these episodes." },
    { pmid := 41141087, year := 2025, kind := .review, polarity := .supports, note := "Apomorphine: Apomorphine is a short-acting D1- and D2-like receptor agonist, noted for its efficacy comparable to LD but with quicker onset and shorter duration of effect." },
    { pmid := 42412388, year := 2026, kind := .review, polarity := .supports, note := "Apomorphine is a dopamine receptor agonist that stimulates D1 and D2 receptors in the brain, thereby helping to improve motor function [6]." },
    { pmid := 42797274, year := 2026, kind := .review, polarity := .supports, note := "Intranasal apomorphine serves this role effectively, as it is a dopamine agonist that directly stimulates dopamine receptors, thereby offering rapid symptom improvement [6,7]." }
  ]

def drug_bromocriptine_dopaminergicTransmission : Statement where
  id := "drug_bromocriptine_dopaminergicTransmission"
  text := "bromocriptine raises dopaminergic transmission"
  claim := .effect bromocriptine .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 42404464, year := 2026, kind := .observational, polarity := .supports, note := "Bromocriptine, a DRD2 agonist, has very limited systemic side effects, and its over 40 years of use in the field of medicine has made it an attractive candidate for repurposing, especially in oncology.[41]" },
    { pmid := 42776350, year := 2026, kind := .review, polarity := .supports, note := "Bromocriptine, a DRD2 agonist, suppresses cAMP production through DRD2 and α2A-adrenergic receptor activation, thereby reducing insulin secretion and glucagon release [118]." },
    { pmid := 42962809, year := 2026, kind := .review, polarity := .supports, note := "BRC exerts its therapeutic effects primarily through stimulation of dopamine D2 receptors, thereby modulating dopaminergic signalling and reducing the functional consequences of dopamine depletion." }
  ]

def drug_cabergoline_dopaminergicTransmission : Statement where
  id := "drug_cabergoline_dopaminergicTransmission"
  text := "cabergoline raises dopaminergic transmission"
  claim := .effect cabergoline .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 41578631, year := 2026, kind := .inVitro, polarity := .supports, note := "In contrast, despite its strong D 2L R agonist activity, cabergoline, an ergot dopamine receptor agonist, significantly evoked PHVIC proliferation." },
    { pmid := 42255656, year := 2026, kind := .review, polarity := .supports, note := "Agonist ligands for the D2 receptor include, e.g., PD-128907 ((+)-PHNO), apomorphine (APO), N-n-propylnorapomorphine (NPA), 2-methoxy-N-n-propylnorapomorphine (MNPA), 7-OHDPAT, cabergoline, and bromocriptine." },
    { pmid := 43145831, year := 2026, kind := .review, polarity := .supports, note := "Cabergoline, a long-acting dopamine D2 receptor agonist used chronically in prolactinoma and Parkinson's disease, carries established valvulopathy risk and incompletely characterized hepatotoxic potential." }
  ]

def drug_pergolide_dopaminergicTransmission : Statement where
  id := "drug_pergolide_dopaminergicTransmission"
  text := "pergolide raises dopaminergic transmission"
  claim := .effect pergolide .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 34830246, year := 2021, kind := .review, polarity := .supports, note := "Similarly, the administration of pergolide, an agonist for both D1 and D2 family receptors, improved performances in working memory tasks [105]." },
    { pmid := 40678509, year := 2025, kind := .review, polarity := .supports, note := "PergolideDopamine D2, D3 receptor agonist" },
    { pmid := 41141087, year := 2025, kind := .review, polarity := .supports, note := "These agents mimic the effects of dopamine by directly stimulating dopamine receptors. They are divided into two main categories: ergot-derived and non-ergot-derived agonists [35]. The first-generation, ergot-derived drugs, such as bromocriptine, pergolide, and cabergoline, have been associated with adverse effects such as heart failure [36]." },
    { pmid := 42209433, year := 2026, kind := .review, polarity := .supports, note := "Pergolide and cabergoline are primarily characterized as dopamine D2 receptor agonists; however, both agents exhibit high potency, full agonism at 5‐HT2BRs." }
  ]

def drug_piribedil_dopaminergicTransmission : Statement where
  id := "drug_piribedil_dopaminergicTransmission"
  text := "piribedil raises dopaminergic transmission"
  claim := .effect piribedil .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 17021388, year := 2006, kind := .mechanistic, polarity := .supports, note := "The dopamine D2/D3 receptor agonist and alpha2 adrenergic receptor antagonist, piribedil, is used clinically as monotherapy and as an adjunct to L-3,4-dihydroxyphenylalanine in the treatment of Parkinson's disease." },
    { pmid := 27344665, year := 2016, kind := .review, polarity := .supports, note := "Piribedil acts as a non-ergot partial dopamine D2/D3-selective agonist, blocks alpha2-adrenoreceptors and has minimal effects on serotoninergic, cholinergic, and histaminergic receptors." },
    { pmid := 41465423, year := 2025, kind := .review, polarity := .supports, note := "Stimulation of D2/D3 receptors with another DA agonist, piribedil, effectively alleviated symptoms of depression and apathy, as demonstrated in a 12-week prospective, placebo-controlled, randomized, double-blind trial involving 37 patients with PD [155]." },
    { pmid := 42313174, year := 2026, kind := .review, polarity := .supports, note := "Dopamine agonists are substances that directly stimulate the postsynaptic dopamine receptors. At present, dopamine agonists with a long-lasting efficacy and non-ergot derivatives are mostly used, i.e. rotigotine patch, pramipexole and ropinirole extended release preparations and piribedil." },
    { pmid := 42445620, year := 2026, kind := .review, polarity := .supports, note := "Although dopaminergic stimulation may improve apathy in selected contexts, such as D2/D3 receptor stimulation with piribedil, this does not mean that dopaminergic treatment provides a general or reliable solution for PD-related apathy.17,227" }
  ]

def drug_pramipexole_dopaminergicTransmission : Statement where
  id := "drug_pramipexole_dopaminergicTransmission"
  text := "pramipexole raises dopaminergic transmission"
  claim := .effect pramipexole .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 29106542, year := 2017, kind := .review, polarity := .supports, note := "Another augmentation strategy consists of the use of pramipexole, a D2 subfamily receptor agonist in treatment-resistant patients (Cusin et al., 2013)." },
    { pmid := 35163773, year := 2022, kind := .review, polarity := .supports, note := "Dopaminergic agonists such as apomorphine hydrochloride, pergolide, pramipexole dihydrochloride, ropinirole hydrochloride, and rotigotine, which produce an identical effect to dopamine, are also available for the treatment of PD." },
    { pmid := 42532138, year := 2026, kind := .mechanistic, polarity := .supports, note := "Pramipexole (PPX), dopamine D2/D3 receptor agonist, exhibits neuroprotective effects in patients with restless legs syndrome and Parkinson's disease." },
    { pmid := 42775310, year := 2026, kind := .observational, polarity := .supports, note := "As a nonergot dopamine D2/D3 receptor agonist, pramipexole differs markedly from traditional dopamine receptor agonists. Stimulating dopamine receptors in the striatum effectively alleviates clinical symptoms [15]." }
  ]

def drug_ropinirole_dopaminergicTransmission : Statement where
  id := "drug_ropinirole_dopaminergicTransmission"
  text := "ropinirole raises dopaminergic transmission"
  claim := .effect ropinirole .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 23644052, year := 2013, kind := .review, polarity := .supports, note := "Therefore compounds that improve DA synthesis, or stimulate DA receptor signaling, such as ropinirole, could be beneficial in improving DA-mediated symptoms." },
    { pmid := 26464797, year := 2015, kind := .review, polarity := .supports, note := "The idea that Drd2 plays important roles in the modulation of neuroinflammation is supported by a recent study in which Drd2 activation by Drd2 agonists quinpirole and ropinirole reduces expression levels of IL-1β and monocyte chemoattractant protein-1 as well as microglia/macrophages activation in experimental intracerebral hemorrhage brain injury model [60]." },
    { pmid := 34797288, year := 2021, kind := .review, polarity := .supports, note := "Ropinirole is a non-ergot dopamine receptor agonist that is selective for D2 and D3 dopamine receptors." },
    { pmid := 35341012, year := 2022, kind := .observational, polarity := .supports, note := "Ropinirole hydrochloride tablets are prescriptions. It belongs to white to light yellow flakes. It is a dopamine receptor agonist that can enhance the effect of dopamine and correct the conduction elements of the central nervous system." },
    { pmid := 36684647, year := 2023, kind := .mechanistic, polarity := .supports, note := "The present study explored whether the dopamine 2-like receptor agonist, ropinirole, a drug used for treating Parkinson's disease, suppresses neutrophilic inflammation and alveolar bone loss in an experimental rat model of periodontitis." },
    { pmid := 36958527, year := 2023, kind := .review, polarity := .supports, note := "With L-DOPA, dopamine agonists such as pramipexole, ropinirole and rotigotine constitute key therapeutic options for the management of motor symptoms of Parkinson's disease. These compounds exert their beneficial effect on motor behaviours by activating dopamine D 2 -class receptors and thereby compensating for the declining dopaminergic transmission in the dorsal striatum." },
    { pmid := 40826812, year := 2025, kind := .inVitro, polarity := .supports, note := "Functional assays indicated that the activation of DRD2 signaling by ROPI resulted in decreased CREB phosphorylation in TARDBP M337V/+ ‐MNs (relative to the control: 0.42; p < 0.001 by paired t‐test, Figure 2G,H). In contrast, CREB phosphorylation was not decreased by ROPI treatment in TARDBP M337V/+ ; DRD2 −/−‐MNs (relative to the control: 1.16; p = 0.29 by paired t‐test, Figure 2G,H)." },
    { pmid := 41267559, year := 2025, kind := .review, polarity := .supports, note := "Ropinirole, an indole-based dopamine agonist with high affinity for D2, D3, and D4 receptors, is widely used for Parkinson's disease (PD) and restless legs syndrome (RLS) due to its neuroprotective effects and ability to mitigate levodopa-induced motor complications." },
    { pmid := 41542890, year := 2026, kind := .observational, polarity := .supports, note := "Ropinirole, a dopaminergic agonist of D2, D3 and D4, reduces PPI of eyeblink startle response in healthy male persons (Giakoumaki et al., 2007), while haloperidol, a dopaminergic D2 antagonist, fails to increase PPI in subjects with low levels of PPI but attenuates it in subjects with high PPI (Csomor et al., 2008)." },
    { pmid := 42289917, year := 2026, kind := .review, polarity := .supports, note := "In Parkinson's disease (PD), motor symptoms caused by the loss of dopaminergic neurons are treated with dopamine replacement therapy [2, 3]. Classically, this therapy consists of the dopamine precursor levodopa and/or dopamine receptor agonists like pramipexole, ropinirole and rotigotine." },
    { pmid := 42313174, year := 2026, kind := .review, polarity := .supports, note := "Dopamine agonists are substances that directly stimulate the postsynaptic dopamine receptors. At present, dopamine agonists with a long-lasting efficacy and non-ergot derivatives are mostly used, i.e. rotigotine patch, pramipexole and ropinirole extended release preparations and piribedil." },
    { pmid := 42427265, year := 2026, kind := .review, polarity := .supports, note := "DA agonists can provide CDD through extended-release (ER) oral tablets (pramipexole, ropinirole), transdermal delivery (rotigotine) or subcutaneous infusion (apomorphine). They are also believed to provide a less pulsatile dopaminergic stimulation even in their immediate release (IR) formulation due to their pharmacodynamic properties as compared to oral L-DOPA." },
    { pmid := 42853897, year := 2026, kind := .review, polarity := .supports, note := "Current therapeutic strategies primarily rely on dopaminergic agents, such as pramipexole, ropinirole, and rotigotine, which act as dopamine receptor agonists to alleviate symptoms." }
  ]

def drug_rotigotine_dopaminergicTransmission : Statement where
  id := "drug_rotigotine_dopaminergicTransmission"
  text := "rotigotine raises dopaminergic transmission"
  claim := .effect rotigotine .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 31637012, year := 2019, kind := .review, polarity := .supports, note := "The DA receptor agonist rotigotine is employed in the therapy of PD, but its low bioavailability limits its efficacy. Continuous stimulation of the dopaminergic system is an important strategy in the treatment of PD because pulsatile administration promotes motor complications (dyskinesia)." },
    { pmid := 35163773, year := 2022, kind := .review, polarity := .supports, note := "Dopaminergic agonists such as apomorphine hydrochloride, pergolide, pramipexole dihydrochloride, ropinirole hydrochloride, and rotigotine, which produce an identical effect to dopamine, are also available for the treatment of PD." },
    { pmid := 40966690, year := 2026, kind := .review, polarity := .supports, note := "Antipsychotic-induced parkinsonism can be treated with the dopamine agonist rotigotine or amantadine, which enhance dopamine synthesis and release.155-157" },
    { pmid := 42853897, year := 2026, kind := .review, polarity := .supports, note := "Clinically, rotigotine is administered via a transdermal delivery system, providing continuous dopaminergic stimulation and demonstrating efficacy in the management of RLS symptoms [7]." },
    { pmid := 42903465, year := 2026, kind := .review, polarity := .supports, note := "Rotigotine simultaneously agonizes dopamine D1, D2, D3, D4, and D5 receptor subtypes with a binding profile resembling endogenous dopamine (Scheller et al., 2005; Wood et al., 2015)." },
    { pmid := 42980954, year := 2026, kind := .mechanistic, polarity := .supports, note := "Rotigotine (Ro) is a dopamine agonist with high affinity for D3, D2, D1, D4, and D5 receptors [9] and has been shown to reduce pain hypersensitivity in patients with PD [10] as well as in experimental pain models [11, 12]." }
  ]

def drug_rasagiline_dopaminergicTransmission : Statement where
  id := "drug_rasagiline_dopaminergicTransmission"
  text := "rasagiline raises dopaminergic transmission"
  claim := .effect rasagiline .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 42514173, year := 2026, kind := .observational, polarity := .supports, note := "Beyond its primary role in stabilizing synaptic dopamine, rasagiline’s specific chemical structure exerts independent anti-apoptotic and neuroprotective effects by maintaining mitochondrial membrane potential and preserving complex I activity [10,11]." },
    { pmid := 43017371, year := 2026, kind := .review, polarity := .supports, note := "MAO-B inhibitors (selegiline, rasagiline, and safinamide) act by slowing dopamine catabolism, which, despite having a neuroprotective role, has shown conflicting results[81,83]." },
    { pmid := 43074047, year := 2026, kind := .observational, polarity := .supports, note := "As a selective irreversible MAO‑B inhibitor, rasagiline enhances dopaminergic transmission by reducing dopamine catabolism [5, 6]." }
  ]

def drug_selegiline_dopaminergicTransmission : Statement where
  id := "drug_selegiline_dopaminergicTransmission"
  text := "selegiline raises dopaminergic transmission"
  claim := .effect selegiline .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 37686140, year := 2023, kind := .mechanistic, polarity := .supports, note := "We found that selegiline possesses a dopaminergic enhancer effect: it stimulated the electrically induced [ 3 H]dopamine release without influencing the resting [ 3 H]dopamine release from rat striatal slices in 10 -10 -10 -9 mol/L concentrations." },
    { pmid := 39795182, year := 2024, kind := .review, polarity := .supports, note := "Selegiline inhibits irreversibly and selectively MAO-B, causing an increment in the level of biogenic amines, particularly dopamine, and so exhibiting an antidepressant effect [63]." },
    { pmid := 39941014, year := 2025, kind := .mechanistic, polarity := .supports, note := "As in the rotenone models, deprenyl exhibited the restoration of locomotor activity and an increase in the striatal DA level [184]." },
    { pmid := 41304909, year := 2025, kind := .review, polarity := .supports, note := "Selegiline is a selective monoamine oxidase B inhibitor that increases synaptic dopamine levels, particularly in the striatum and prefrontal cortex." },
    { pmid := 42973816, year := 2026, kind := .review, polarity := .supports, note := "A selective monoamine oxidase (MAO)-B inhibitor (selegiline), which prevents the breakdown of dopamine, has been added to levodopa therapy (or very rarely used as monotherapy) in more than 25 severely affected patients generally not tolerating higher doses of levodopa6, 8-10, 16, 20, 27, 35, 41, 44, 55, 92, 94-98)." },
    { pmid := 43017371, year := 2026, kind := .review, polarity := .supports, note := "MAO-B inhibitors (selegiline, rasagiline, and safinamide) act by slowing dopamine catabolism, which, despite having a neuroprotective role, has shown conflicting results[81,83]." }
  ]

def drug_safinamide_dopaminergicTransmission : Statement where
  id := "drug_safinamide_dopaminergicTransmission"
  text := "safinamide raises dopaminergic transmission"
  claim := .effect safinamide .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 40291755, year := 2025, kind := .review, polarity := .supports, note := "In addition to reversibility, safinamide is distinguished from other class members by having both a dopaminergic effect and an anti-glutamatergic effect, with animal model data showing it modulates excessive glutamate release, although the clinical relevance of the latter is unclear." },
    { pmid := 40734921, year := 2025, kind := .review, polarity := .supports, note := "One common strategy for managing complications is combining levodopa with drugs that increase dopamine availability in the striatum such as dopaminergic agonists, catechol-O-methyltransferase inhibitors (entacapone, tolcapone and opicapone), monoamine oxidase B (MAO-B) inhibitors (rasagiline and selegiline) and dual-action agents (safinamide).15" },
    { pmid := 41750227, year := 2026, kind := .review, polarity := .supports, note := "Safinamide is a small water-soluble molecule with two main defined mechanisms of action—it inhibits dopamine breakdown by inhibiting the MAO-B enzyme modulation of sodium and calcium channels and inhibiting glutamate [64]." },
    { pmid := 42318242, year := 2026, kind := .review, polarity := .supports, note := "The primary pharmacodynamic effect of safinamide is potent MAO-B inhibition, which enhances synaptic dopamine availability by reducing enzymatic dopamine degradation within the striatum." },
    { pmid := 42943266, year := 2026, kind := .review, polarity := .supports, note := "Medications like Safinamide, a highly selective, reversible MAO-B inhibitor, and rasagiline and selegiline, which are irreversible MAO-B inhibitors used in clinical settings, work by decreasing dopamine degradation, thereby enhancing its availability." }
  ]

def drug_amantadine_dopaminergicTransmission : Statement where
  id := "drug_amantadine_dopaminergicTransmission"
  text := "amantadine raises dopaminergic transmission"
  claim := .effect amantadine .pos (.process dopaminergicTransmission)
  evidence := [
    { pmid := 41304909, year := 2025, kind := .review, polarity := .supports, note := "Amantadine acts as an NMDA receptor antagonist and indirect dopamine agonist by promoting dopamine release and inhibiting its reuptake." },
    { pmid := 41893061, year := 2026, kind := .review, polarity := .supports, note := "As aforementioned, amantadine also acts a dopamine reuptake inhibitor from the synaptic cleft. Therefore, amantadine also only supports the concept of continuous dopaminergic stimulation similar to dopamine agonists, infusion of dopamine-substituting compounds, DBS, or therapeutic metabolism slowing of L-dopa and dopamine with enzyme inhibitors [77,79,108]." },
    { pmid := 41893446, year := 2026, kind := .observational, polarity := .supports, note := "Amantadine facilitates dopaminergic neurotransmission by increasing dopamine release and reducing reuptake in the CNS." },
    { pmid := 42158770, year := 2026, kind := .observational, polarity := .supports, note := "Amantadine's mechanism of action is not completely clear, though it involves increasing synaptic dopamine availability by increasing dopamine release and blocking dopamine reuptake, particularly in the prefrontal cortex and basal ganglia, which may enhance arousal, motivation, executive function, neuroplasticity, and cortical connectivity [1-3]." },
    { pmid := 42985541, year := 2026, kind := .review, polarity := .supports, note := "In contrast, amantadine acts as both an NMDA receptor antagonist and a dopaminergic agent, known to increase dopamine release and block dopamine reuptake, which may offer combined symptomatic and neuroprotective benefits 16 ." }
  ]

def drug_entacapone_levodopa : Statement where
  id := "drug_entacapone_levodopa"
  text := "entacapone raises the amount of levodopa"
  claim := .effect entacapone .pos (.amount levodopa)
  evidence := [
    { pmid := 41724884, year := 2026, kind := .review, polarity := .supports, note := "This is achieved by targeting the enzyme catechol-O-methyltransferase (COMT) with specific inhibitors such as entacapone and opicapone. By slowing levodopa degradation, COMT inhibitors increase levodopa bioavailability and therapeutic effect, making them valuable adjuncts to levodopa/carbidopa in the treatment of PD [36–39]." },
    { pmid := 42730819, year := 2026, kind := .observational, polarity := .supports, note := "In a pharmacokinetic study, the addition of opicapone or entacapone resulted in a significant increase in levodopa trough levels (Cmin) compared with placebo (Rocha et al. 2014)." },
    { pmid := 42730819, year := 2026, kind := .review, polarity := .refutes, note := "Systemic levodopa exposure (measured by the area under the concentration-time curve, AUC) increased significantly with opicapone compared to placebo; no significant difference was observed when comparing entacapone with placebo." },
    { pmid := 42974025, year := 2026, kind := .review, polarity := .supports, note := "COMT inhibitors, including entacapone, opicapone, and tolcapone, are likewise used mainly as adjuncts to levodopa because inhibition of levodopa methylation prolongs its systemic exposure (24, 26)." },
    { pmid := 43030098, year := 2026, kind := .review, polarity := .supports, note := "For this reason, COMT inhibitors, including entacapone, opicapone, and tolcapone, are widely used as adjunctive therapy in PD. By reducing peripheral LD methylation, these agents increase plasma LD concentrations, prolong its elimination half-life, decrease 3-OMD formation, and improve motor fluctuations, particularly “wearing-off” phenomena [33]." },
    { pmid := 43100784, year := 2026, kind := .review, polarity := .supports, note := "Moreover, by inhibiting peripheral COMT-mediated conversion of levodopa to 3-O-methyldopa, entacapone increases the fraction of administered levodopa available for central nervous system uptake, enabling comparable dopaminergic effect at a lower levodopa dose (28, 29)." },
    { pmid := 43111471, year := 2026, kind := .review, polarity := .supports, note := "A key distinction between opicapone and entacapone is the more pronounced and durable COMT inhibition: opicapone increases the minimum plasma concentration of levodopa 3.3‑fold, compared with a 1.7‑fold increase with entacapone [106]." }
  ]

def drug_opicapone_levodopa : Statement where
  id := "drug_opicapone_levodopa"
  text := "opicapone raises the amount of levodopa"
  claim := .effect opicapone .pos (.amount levodopa)
  evidence := [
    { pmid := 30210436, year := 2018, kind := .review, polarity := .supports, note := "Inhibition of COMT by tolcapone, entacapone (26) or by a newly available opicapone (27) leads to decreased plasma concentration of 3-O-methyldopa, increased uptake of levodopa, and increased concentrations of dopamine in the brain." },
    { pmid := 32761324, year := 2020, kind := .observational, polarity := .supports, note := "Once daily opicapone provided greater increases in levodopa trough levels, area under the concentration-time curve, and half-life, when compared with entacapone during coadministration with immediate release carbidopa-levodopa in healthy volunteers in a phase II randomized, parallel-group, double-blinded study [112]." },
    { pmid := 42133843, year := 2026, kind := .observational, polarity := .supports, note := "Adding opicapone to CD/LD-ER enhanced levodopa pharmacokinetics in healthy adults, by increasing levodopa trough levels." },
    { pmid := 42192857, year := 2026, kind := .observational, polarity := .supports, note := "Clinical trials in patients receiving oral levodopa have shown that opicapone increases levodopa exposure and significantly reduces OFF time, with a safety profile mainly characterized by dopaminergic adverse events, particularly dyskinesia [8]." },
    { pmid := 42473901, year := 2026, kind := .observational, polarity := .supports, note := "By inhibiting COMT peripherally, opicapone prolongs the elimination half‐life of levodopa, thereby extending its duration of action." },
    { pmid := 42730819, year := 2026, kind := .review, polarity := .supports, note := "A pharmacokinetic study demonstrated that opicapone, in particular, raises trough levodopa levels (Ferreira et al. 2022)." },
    { pmid := 42948611, year := 2026, kind := .observational, polarity := .supports, note := "Opicapone is a once-daily, peripherally selective COMT inhibitor that prolongs levodopa bioavailability and optimizes its delivery, thereby reducing end-of-dose deterioration (5)." },
    { pmid := 43111471, year := 2026, kind := .review, polarity := .supports, note := "Despite a lower total levodopa dose (400 mg vs 500 mg), opicapone increased levodopa bioavailability, with approximately doubled half-life and trough concentrations and a ~30% increase in overall exposure; peak concentrations remained similar, resulting in reduced peak‑to‑trough fluctuations." }
  ]

def drug_tolcapone_levodopa : Statement where
  id := "drug_tolcapone_levodopa"
  text := "tolcapone raises the amount of levodopa"
  claim := .effect tolcapone .pos (.amount levodopa)
  evidence := [
    { pmid := 11978145, year := 2002, kind := .review, polarity := .supports, note := "The COMT inhibitors entacapone and tolcapone dose-dependently inhibit the formation of the major metabolite of levodopa, 3-O-methyldopa, and improve the bioavailability and reduce the clearance of levodopa without significantly affecting its absorption." },
    { pmid := 30214392, year := 2018, kind := .review, polarity := .supports, note := "Moreover, several substances, such as entacapone and tolcapone that inhibit catechol-o-methyl transferase (COMT) are available as alternative PD medications. These two medications block the conversion of levodopa into methylated levodopa. Therefore, inhibition of COMT activity by these medications can extend the existence of functional levodopa preventing its degradation (Goldenberg, 2008)." },
    { pmid := 42175483, year := 2026, kind := .observational, polarity := .supports, note := "They demonstrated that tolcapone significantly increased plasma and platelet Levodopa levels while decreasing plasma and platelet 3-OMD levels, both in the short and long term." },
    { pmid := 42840879, year := 2026, kind := .review, polarity := .supports, note := "Catechol-O-methyltransferase (COMT) inhibitors such as entacapone and tolcapone reduce levodopa metabolism and can prolong its therapeutic effect; tolcapone also has central COMT activity (61, 62)." },
    { pmid := 42974025, year := 2026, kind := .review, polarity := .supports, note := "COMT inhibitors, including entacapone, opicapone, and tolcapone, are likewise used mainly as adjuncts to levodopa because inhibition of levodopa methylation prolongs its systemic exposure (24, 26)." }
  ]

def drug_carbidopa_levodopa : Statement where
  id := "drug_carbidopa_levodopa"
  text := "carbidopa raises the amount of levodopa"
  claim := .effect carbidopa .pos (.amount levodopa)
  evidence := [
    { pmid := 40808332, year := 2025, kind := .review, polarity := .supports, note := "Without enzyme inhibitors, most levodopa would be converted to dopamine in the gut and plasma, never reaching the brain; hence, carbidopa or benserazide is always co‐administered to ensure adequate central bioavailability [96]." },
    { pmid := 42175483, year := 2026, kind := .observational, polarity := .supports, note := "To enhance the bioavailability of levodopa and minimize its adverse effects, it is often co-administered with peripheral decarboxylase inhibitors such as carbidopa or benserazide." },
    { pmid := 42479139, year := 2026, kind := .observational, polarity := .supports, note := "Levodopa is routinely co-administered with an AADC inhibitor such as carbidopa to reduce peripheral conversion and increase the fraction available for transport to the brain." }
  ]

def drug_istradefylline_circuitDysfunction : Statement where
  id := "drug_istradefylline_circuitDysfunction"
  text := "istradefylline lowers basal ganglia circuit dysfunction"
  claim := .effect istradefylline .neg (.phenotype circuitDysfunction)
  evidence := [
    { pmid := 42368109, year := 2026, kind := .review, polarity := .supports, note := "In addition, the activation of A2AR in the basal ganglia reduces D2R recognition, coupling, and signaling, resulting in increased activity of GABA neurons (via the indirect pathway), thereby reducing motor and reward functions. Thus, A2AR antagonists could be used as part of anti-Parkinson therapy through the enhancement of striatal D2R signaling. This is exemplified by the FDA approved drug, istradefylline, an A2AR antagonist used in combination with levodopa/carbidopa for the treatment of off-episodes in Parkinson’s disease patients." },
    { pmid := 42445254, year := 2026, kind := .review, polarity := .supports, note := "Adenosine A2A receptor antagonism theoretically suppresses indirect pathway activity in the basal ganglia, thereby mitigating motor fluctuations (Mori et al., 2022; Isaacson and Jenner, 2025). To date, istradefylline remains the sole A2A antagonist approved for clinical use (Hauser et al., 2021); other candidates in this class have shown limited efficacy or were discontinued due to safety concerns." },
    { pmid := 42974025, year := 2026, kind := .review, polarity := .supports, note := "Finally, non-dopaminergic targeted agents, specifically adenosine A2A receptor antagonists like istradefylline, modulate GABAergic striatopallidal pathways to reduce “off” time, a pathway that exhibits potential competitive or synergistic interaction with dietary caffeine." }
  ]

def drug_trihexyphenidyl_restingTremor : Statement where
  id := "drug_trihexyphenidyl_restingTremor"
  text := "trihexyphenidyl lowers resting tremor"
  claim := .effect trihexyphenidyl .neg (.phenotype restingTremor)
  evidence := [
    { pmid := 23225012, year := 2012, kind := .review, polarity := .supports, note := "Centrally-acting anticholinergic medications (e.g. trihexyphenidyl and benztropine) can be effective at reducing tremor and dystonia, but generally do not improve kinesis." },
    { pmid := 39803037, year := 2024, kind := .review, polarity := .supports, note := "Therefore, administering anticholinergics can significantly reduce dyskinesia and tremors in patients with PD by acting on the M4 receptors [35, 36]. Anticholinergics such as trihexyphenidyl and benztropine are highly effective in treating PD symptoms and manifestations [37]." }
  ]

def drug_benztropine_restingTremor : Statement where
  id := "drug_benztropine_restingTremor"
  text := "benztropine lowers resting tremor"
  claim := .effect benztropine .neg (.phenotype restingTremor)
  evidence := [
    { pmid := 23225012, year := 2012, kind := .review, polarity := .supports, note := "Centrally-acting anticholinergic medications (e.g. trihexyphenidyl and benztropine) can be effective at reducing tremor and dystonia, but generally do not improve kinesis." },
    { pmid := 26154659, year := 2015, kind := .review, polarity := .supports, note := "Anticholinergic drugs such as amantadine, benztropine, biperiden, and procyclidene known to be the oldest and cheapest anti-parkinsonism drugs have been useful adjuvants to levodopa treatment that effectively ameliorates tremor and rigidity without alterations in bradykinesia [180]." },
    { pmid := 39557871, year := 2024, kind := .observational, polarity := .supports, note := "Anticholinergic agents (trihexyphenidyl, benztropine, biperiden, ethopropazine, etc) help reduce all symptoms of PD, but they have found special favour in reducing the severity of tremor46,54." },
    { pmid := 42764833, year := 2026, kind := .observational, polarity := .supports, note := "Benztropine was continued due to reported benefit for tremor." }
  ]

def drug_biperiden_restingTremor : Statement where
  id := "drug_biperiden_restingTremor"
  text := "biperiden lowers resting tremor"
  claim := .effect biperiden .neg (.phenotype restingTremor)
  evidence := [
    { pmid := 26154659, year := 2015, kind := .review, polarity := .supports, note := "Anticholinergic drugs such as amantadine, benztropine, biperiden, and procyclidene known to be the oldest and cheapest anti-parkinsonism drugs have been useful adjuvants to levodopa treatment that effectively ameliorates tremor and rigidity without alterations in bradykinesia [180]." },
    { pmid := 38752280, year := 2024, kind := .review, polarity := .supports, note := "Biperiden is an anti‐muscarinic drug that treats movement disorders such as rigidity and to a lesser extent tremor in PD, but not for tardive dyskinesia." },
    { pmid := 42394942, year := 2026, kind := .observational, polarity := .supports, note := "Stabilization of BD was ultimately achieved with lurasidone, quetiapine, and lamotrigine, while biperiden improved tremor." }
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

def gene_APOE_alphaSynucleinAggregation : Statement where
  id := "gene_APOE_alphaSynucleinAggregation"
  text := "APOE raises inclusion body assembly"
  claim := .effect g_apoe .pos (.process inclusionAssembly)
  evidence := [
    { pmid := 26921451, year := 2016, kind := .review, polarity := .supports, note := "At low concentrations of apoE (<15nM), all of the isoforms were able to increase the aggregation of α-synuclein (50μM), with apoE4 showing the greatest stimulatory effect." },
    { pmid := 31270237, year := 2019, kind := .review, polarity := .refutes, note := "To investigate whether the interaction between αSN and ApoE is direct or indirect, we analyzed kinetics of αSN fibril formation after addition of recombinant ApoE. We did not observe any significant changes in the aggregation profile of the recombinant αSN, suggesting indirect contact between these proteins (Fig. 1D)." },
    { pmid := 32024799, year := 2020, kind := .mechanistic, polarity := .supports, note := "Our results demonstrate that APOE genotype directly regulates αSyn pathology independent of its established effects on Aβ and tau, corroborate the finding that APOE ε4 exacerbates pathology, and suggest that APOE ε2 may protect against αSyn aggregation and neurodegeneration in synucleinopathies." },
    { pmid := 35955451, year := 2022, kind := .inVitro, polarity := .supports, note := "In ApoE KD SH-SY5Y cells, fewer aggregation puncta were observed (Figure 4B), which supports the results of the co-culture assay." },
    { pmid := 42118167, year := 2026, kind := .review, polarity := .supports, note := "Emerging evidence indicates that APOE genotype has an impact on aSyn pathology, with APOE4 exacerbating aggregation, enhancing seeding activity, and promoting neurotoxicity [10, 62]." },
    { pmid := 42421081, year := 2026, kind := .review, polarity := .supports, note := "While some effects may be mediated indirectly through AD co-pathology, converging evidence from animal models, human postmortem tissue, and stem cell systems support a direct role for APOE ε4 in promoting α-synuclein aggregation, spread, and neurotoxicity (Fig. 4)." },
    { pmid := 43007869, year := 2026, kind := .mechanistic, polarity := .supports, note := "Interestingly, APOE CC reduces formation and spread of α-syn aggregation in the brain, peripheral-to-spinal cord spread, and directly increases binding affinity to α-syn compared to APOE WT." },
    { pmid := 43023002, year := 2026, kind := .review, polarity := .refutes, note := "A thioflavin T fluorescence assay showed that apoE strongly inhibits αS fibril formation with decreased fibril production in an isoform-dependent manner in the order of apoE4 > apoE3 > apoE2." }
  ]

def gene_FYN_oxidativeStress : Statement where
  id := "gene_FYN_oxidativeStress"
  text := "FYN raises oxidative stress"
  claim := .effect g_fyn .pos (.phenotype oxidativeStress)
  evidence := [
    { pmid := 36538986, year := 2023, kind := .mechanistic, polarity := .supports, note := "Additionally, Fyn knockdown reduced the level of OS in HG-induced GMCs and kidneys of diabetic mice, thereby ameliorating diabetic renal fibrosis." },
    { pmid := 40864777, year := 2025, kind := .review, polarity := .supports, note := "Additionally, in macrophages, SFAs promote Fyn nuclear translocation, where it inhibits Nrf2 signaling, further aggravating oxidative stress in high-fat metabolic environments [95]." }
  ]

-- gene_GAK_synapticDysfunction: no sound quote, no statement.

def gene_RAB29_autophagyLysosomePathwayDysfunction : Statement where
  id := "gene_RAB29_autophagyLysosomePathwayDysfunction"
  text := "RAB29 raises autophagy-lysosome pathway function"
  claim := .effect g_rab29 .pos (.process autophagy)
  evidence := [
    { pmid := 29125462, year := 2017, kind := .mechanistic, polarity := .supports, note := "Rab29 localizes to the trans-Golgi network (TGN) and Rab29 knockout mice mimic a phenotype of LRRK2 knockouts – an age-associated lysosomal defect in the kidney (Baptista et al., 2013; International Parkinson’s Disease Genomics Consortium et al., 2014; Kuwahara et al., 2016)." },
    { pmid := 32709066, year := 2020, kind := .inVitro, polarity := .supports, note := "While knockdown of RAB29 was without effect on EGFR trafficking, RAB29 expression rescued the pathogenic LRRK2-mediated endolysosomal trafficking deficits." }
  ]

def gene_RIT2_mapkDysregulation : Statement where
  id := "gene_RIT2_mapkDysregulation"
  text := "RIT2 raises MAPK cascade activation"
  claim := .effect g_rit2 .pos (.phenotype mapkDysregulation)
  evidence := [
    { pmid := 30071902, year := 2018, kind := .review, polarity := .supports, note := "Both Rit-like GTPases (Rit and Rin) were shown to regulate p38 MAPK signaling in cells in response to oxidative stress [153] and Rin specifically activates neurotrophin-mediated p38α MAPK signaling [150]." },
    { pmid := 30137437, year := 2018, kind := .inVitro, polarity := .supports, note := "In RIT2-knockout cells, the phosphorylation of ERK was reduced, and dabrafenib treatment improved the ERK phosphorylation." },
    { pmid := 38395968, year := 2024, kind := .inVitro, polarity := .supports, note := "Rit2 is required for EGF- and NGF-mediated neurite outgrowth in cell culture models46, and is required for NGF-mediated ERK phosphorylation and cell viability13,14." }
  ]

def gene_SH3GL2_synapticDysfunction : Statement where
  id := "gene_SH3GL2_synapticDysfunction"
  text := "SH3GL2 raises synaptic vesicle cycle"
  claim := .effect g_sh3gl2 .pos (.process synapticVesicleCycle)
  evidence := [
    { pmid := 10677033, year := 1999, kind := .mechanistic, polarity := .supports, note := "We show here that antibody-mediated disruption of endophilin function in a tonically stimulated synapse leads to a block in the invagination of clathrin-coated pits adjacent to the active zone and therefore to a block of synaptic vesicle recycling." },
    { pmid := 26682072, year := 2015, kind := .inVitro, polarity := .supports, note := "Taken together, our results indicate that SV endocytosis is sustained by endophilin1 and endophilin2 isoforms, but not by endophilin3, in primary cultured hippocampal neurons." },
    { pmid := 41823255, year := 2026, kind := .review, polarity := .supports, note := "Membrane recruitment of dynamin-1 and synaptojanin-1 by endophilin A1 is crucial for ultrafast SV endocytosis, and for removing clathrin from SVs that bud off from endosomes to regenerate SVs.113,114" }
  ]

def gene_STK39_mapkDysregulation : Statement where
  id := "gene_STK39_mapkDysregulation"
  text := "STK39 raises MAPK cascade activation"
  claim := .effect g_stk39 .pos (.phenotype mapkDysregulation)
  evidence := [
    { pmid := 10980603, year := 2000, kind := .inVitro, polarity := .supports, note := "SPAK specifically activates the p38 pathway in cotransfection assays." },
    { pmid := 42600550, year := 2026, kind := .inVitro, polarity := .supports, note := "Mechanistically, STK39 interacted with MAPK14 to activate p38 MAPK signaling, promoting ELK1-mediated transcriptional upregulation of NLRP3 and subsequent pyroptotic cell death." }
  ]

def gene_GPNMB_mapkDysregulation : Statement where
  id := "gene_GPNMB_mapkDysregulation"
  text := "GPNMB lowers MAPK cascade activation"
  claim := .effect g_gpnmb .neg (.phenotype mapkDysregulation)
  evidence := [
    { pmid := 25010402, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Phosphorylation of extracellular signal-regulated kinase 1 and 2 (ERK1/2), and protein kinase B (Akt), were increased in the GPNMB Tg group according to Western blotting data." },
    { pmid := 27836549, year := 2016, kind := .inVitro, polarity := .refutes, note := "We showed that GPNMB interacts with Na + /K + -ATPase α subunits to activate PI3K/Akt and MEK/ERK pathways." },
    { pmid := 31347172, year := 2020, kind := .inVitro, polarity := .supports, note := "Taken together, our study revealed that CSE1L inhibition decreased MITF and suppressed GPNMB expression, thereby activating the PI3K/Akt/mTOR and MEK/ERK signaling pathway, ultimately inhibiting the tumor growth and metastasis in GC." },
    { pmid := 34639184, year := 2021, kind := .inVitro, polarity := .refutes, note := "Furthermore, the effect of rGPNMB was not altered by the knockdown of CD44, which is a well-known receptor of GPNMB, but accompanied by the suppressed phosphorylation of AKT but not ERK, p38, or JNK." },
    { pmid := 34966452, year := 2022, kind := .inVitro, polarity := .refutes, note := "In addition, the protein expression levels of phosphorylated ERK were lower in the GPNMB shRNA-transduced ACHN cells compared with those in the control cells." },
    { pmid := 36566014, year := 2023, kind := .inVitro, polarity := .refutes, note := "Mechanistically, Co-IP assay and siRNA or inhibitor intervention demonstrated that integrin αVβ1 receptor mediated GPNMB effect on AAFs, which also activated downstream Akt and Erk pathway in AAFs." },
    { pmid := 39643105, year := 2025, kind := .mechanistic, polarity := .supports, note := "Mechanistically, GPNMB positively modulated the PI3K/Akt/GSK3β pathway while negatively regulating p38 MAPK, JNK, and ERK activation." },
    { pmid := 41492208, year := 2026, kind := .inVitro, polarity := .supports, note := "In siGPNMB cells, basal phosphorylation levels of ERK and JNK were already elevated, suggesting that these pathways were in a ‘pre-activated state’ even before stimulation." },
    { pmid := 42970014, year := 2026, kind := .inVitro, polarity := .refutes, note := "Glycoprotein nonmetastatic melanoma protein B overexpression increased the expression of integrins, including integrin beta 1 (ITGB1) and integrin alpha 5 (ITGA5), and activated protein kinase B (AKT) and extracellular signal-regulated kinase (ERK) signaling, as evidenced by elevated phospho-AKT (Ser473) and phospho-ERK 1 and 2 (Thr202/204)." }
  ]

def gene_NR4A2_nigralNeuronLoss : Statement where
  id := "gene_NR4A2_nigralNeuronLoss"
  text := "NR4A2 lowers loss of nigral dopaminergic neurons"
  claim := .effect g_nr4a2 .neg (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 20012068, year := 2010, kind := .review, polarity := .supports, note := "Rare mutations in Nurr1 lead to familial Parkinson’s disease, and expression of Nurr1 in astrocytes suppresses production of potentially toxic molecules and protects against loss of dopaminergic neurons [203]." },
    { pmid := 25815475, year := 2015, kind := .mechanistic, polarity := .supports, note := "Conversely, overexpressing Nurr1 using a viral vector rescues a-synuclein mediated degeneration of dopaminergic neurons by restoring GDNF levels [16]." },
    { pmid := 36555826, year := 2022, kind := .review, polarity := .supports, note := "NURR1 protects dopaminergic neurons from inflammation-induced degeneration, specifically attenuating neuronal death by suppressing the expression of inflammatory genes in microglia and astrocytes." },
    { pmid := 40353414, year := 2026, kind := .review, polarity := .supports, note := "Nurr1 is necessary for the maturation of progenitors into completely post-mitotic dopaminergic neurons, the formation of ventral mesencephalic dopaminergic neurons, and the survival of these neurons." },
    { pmid := 41955024, year := 2026, kind := .review, polarity := .supports, note := "Nurr1 and Foxa2 are essential for mDA neuron survival and also mitigate glial inflammation (14–17, 59–62), yet are diminished in toxic PD environments (16–19)." }
  ]

def gene_TMEM175_autophagyLysosomePathwayDysfunction : Statement where
  id := "gene_TMEM175_autophagyLysosomePathwayDysfunction"
  text := "TMEM175 raises autophagy-lysosome pathway function"
  claim := .effect g_tmem175 .pos (.process autophagy)
  evidence := [
    { pmid := 28193887, year := 2017, kind := .inVitro, polarity := .supports, note := "Studies confirmed that TMEM175 deficiency results in unstable lysosomal pH, which led to decreased lysosomal catalytic activity, decreased glucocerebrosidase activity, impaired autophagosome clearance by the lysosome, and decreased mitochondrial respiration." },
    { pmid := 33990205, year := 2021, kind := .review, polarity := .supports, note := "Besides v-ATPase, knockout of the K+ channel, transmembrane protein 175 (TMEM175), elevated luminal pH in nutrient starvation [339], indicating a relationship between luminal K+ and H+." },
    { pmid := 35246670, year := 2022, kind := .review, polarity := .supports, note := "Although the function of transmembrane protein 175 (TMEM175) has been recently characterized in neurons, with TMEM175 deficiency decreasing GCase activity and impairing lysosome-dependent clearance of α-synuclein fibrils154, TMEM175 function in glial and immune cells is not well understood." },
    { pmid := 42612866, year := 2026, kind := .inVitro, polarity := .supports, note := "Under physiological conditions, genetic knockout of TMEM175 impaired mitochondrial respiration, reduced mitochondrial superoxide, and attenuated autophagic clearance." },
    { pmid := 42685610, year := 2026, kind := .review, polarity := .supports, note := "Consistent with TMEM175 contributing functionally to this feedback loop regardless of the precise ionic mechanism, mouse cells lacking TMEM175 develop hyper-acidic lysosomes (pH ∼4.0) and impaired degradation, phenotypes rescued by partial pH neutralization [35]." },
    { pmid := 42728995, year := 2026, kind := .inVitro, polarity := .supports, note := "Additionally, knocking out TMEM175 disrupts the fusion of lysosomes with autophagosomes." },
    { pmid := 42958598, year := 2026, kind := .review, polarity := .supports, note := "TMEM175 is a lysosomal K+ channel essential for maintaining lysosomal membrane potential and pH stability, and its dysfunction has been linked to impaired autophagic degradation and αSyn accumulation in PD [166, 223, 224]." },
    { pmid := 42958598, year := 2026, kind := .review, polarity := .refutes, note := "TMEM175-selective inhibitors, 2-phenylpyridin-4-ylamine and AP-6, have been shown to increase the level of lysosomal degradative activity [207]." },
    { pmid := 42969231, year := 2026, kind := .inVitro, polarity := .supports, note := "Genetic and pharmacological restoration of TMEM175 activity and lysosomal acidity in patient-derived cells fully rescued lysosome-dependent clearance of α-synuclein aggregates." }
  ]

def gene_CTSB_autophagyLysosomePathwayDysfunction : Statement where
  id := "gene_CTSB_autophagyLysosomePathwayDysfunction"
  text := "CTSB raises autophagy-lysosome pathway function"
  claim := .effect g_ctsb .pos (.process autophagy)
  evidence := [
    { pmid := 39587654, year := 2024, kind := .inVitro, polarity := .supports, note := "We find that catB inhibition impairs autophagy, reduces glucocerebrosidase (encoded by GBA1) activity, and leads to an accumulation of lysosomal content." },
    { pmid := 42797720, year := 2026, kind := .mechanistic, polarity := .supports, note := "Cathepsin D (CTSD), an aspartic protease, and cathepsin B (CTSB), a cysteine protease, are lysosomal acidic hydrolases that mediate the degradation of diverse substrates. Their deficiency can lead to disorders in lysosomal biosynthesis and abnormal lysosomal function, thereby contributing to various neurological diseases [39]." }
  ]

def gene_ITPKB_alphaSynucleinAggregation : Statement where
  id := "gene_ITPKB_alphaSynucleinAggregation"
  text := "ITPKB lowers alpha-synuclein aggregation"
  claim := .effect g_itpkb .neg (.process inclusionAssembly)
  evidence := [
    { pmid := 33443159, year := 2021, kind := .inVitro, polarity := .supports, note := "In primary neurons, knockdown or pharmacological inhibition of ITPKB increased levels of phosphorylated, insoluble α-synuclein pathology following treatment with α-synuclein preformed fibrils (PFFs)." },
    { pmid := 36768321, year := 2023, kind := .mechanistic, polarity := .supports, note := "In addition to this work, we also demonstrated in a recently characterized new C. elegans model for PD (erals1), which is engineered to express human α-synuclein, that the loss of function of Ife-2, the worm ortholog of ITPKB increases the formation of α-synuclein inclusions in the dendrites of adult animals [23]." }
  ]

def gene_CD38_neuroinflammation : Statement where
  id := "gene_CD38_neuroinflammation"
  text := "CD38 raises neuroinflammation"
  claim := .effect g_cd38 .pos (.process neuroinflammation)
  evidence := [
    { pmid := 40543993, year := 2025, kind := .mechanistic, polarity := .supports, note := "Notably, treatment with the selective CD38 inhibitor 78c (10 mg/kg, twice daily for 1 month) effectively mitigated these effects, reducing white matter damage, improving CBF, enhancing the expression of CEC tight junction proteins, and decreasing neuroinflammation and BBB disruption." },
    { pmid := 41892278, year := 2026, kind := .review, polarity := .supports, note := "CD38 inhibition reverses NAD+ loss, suppresses inflammatory responses, and impedes monocyte recruitment, thereby alleviating CNS inflammation [150]." },
    { pmid := 42614928, year := 2026, kind := .review, polarity := .supports, note := "Treatment with an anti-CD38 antibody in 5xFAD mice restored T cell glucose metabolism and mitochondrial mass, improved metabolic fitness and cognitive performance, and attenuated local neuroinflammation by dampening IL-1β-dependent TH17 pathogenic immunity." },
    { pmid := 42996606, year := 2026, kind := .mechanistic, polarity := .supports, note := "In mouse models of multiple sclerosis, CD38 KO improved outcomes and reduced neuroinflammation in experimental autoimmune encephalomyelitis and a model of demyelination, respectively (Herrmann et al., 2016; Roboon et al., 2019)." },
    { pmid := 43090433, year := 2026, kind := .review, polarity := .supports, note := "Likewise, pharmacologic inhibition of CD38 in APP/PS1 mice improved cerebral NAD+ metabolism, reduced amyloid pathology and neuroinflammation, and significantly improved cognitive performance." }
  ]

end BioLean.Stress.Parkinsons
