import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/adrenoleukodystrophy/opus/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

def st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_veryLongChainFattyAcidAccumulation : Statement where
  id := "st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_veryLongChainFattyAcidAccumulation"
  text := "abcd1-mediated peroxisomal fatty acid transport defect raises very long-chain fatty acid accumulation"
  claim := .effect s_abcd1MediatedPeroxisomalFattyAcidTransportDefect .pos (.amount s_veryLongChainFattyAcidAccumulation)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "ALDP deficiency leads to impaired VLCFA beta-oxidation (about 30% of normal) and the accumulation of VLCFA-CoA esters in cells." },
    { pmid := 41373793, year := 2025, kind := .review, polarity := .supports, note := "The major biochemical feature of X-ALD is an accumulation of very long-chain fatty acids (VLCFA) due to the dysfunction of ABCD1 protein." },
    { pmid := 41951494, year := 2026, kind := .mechanistic, polarity := .supports, note := "In ALD, mutations in the ABCD1 gene result in a defective transporter responsible for importing VLCFAs into peroxisomes, leading to impaired peroxisomal β-oxidation and the subsequent accumulation of saturated VLCFAs (mainly C26:0) in plasma and tissues." },
    { pmid := 42103229, year := 2026, kind := .inVitro, polarity := .supports, note := "Deficiency in ABCD1 results in VLCFAs accumulation in many tissues, including the brain and spinal cord." },
    { pmid := 42112257, year := 2026, kind := .observational, polarity := .supports, note := "Pathogenic variant in the ABCD1 gene leads to dysfunctional ALDP, which in turn results in VLCFA accumulation and apoptosis in the nervous tissue, testes, and adrenal cortex, leading to nerve demyelination, PAI, and hypogonadism [4]." },
    { pmid := 42469918, year := 2026, kind := .review, polarity := .supports, note := "ABCD1 deficiency leads to VLCFA accumulation in plasma and tissues." }
  ]

def st_veryLongChainFattyAcidAccumulation_oxidativeStress : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_oxidativeStress"
  text := "very long-chain fatty acid accumulation raises oxidative stress"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.process s_oxidativeStress)
  evidence := [
    { pmid := 35463999, year := 2022, kind := .review, polarity := .supports, note := "The pathophysiological mechanisms of ALD remain unclear, but some in vitro/in vivo research showed that VLCFA could induce oxidative stress and inflammation, leading to damage." }
  ]

def st_veryLongChainFattyAcidAccumulation_inflammatoryCerebralDemyelination : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_inflammatoryCerebralDemyelination"
  text := "very long-chain fatty acid accumulation raises inflammatory cerebral demyelination"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype s_inflammatoryCerebralDemyelination)
  evidence := [
    { pmid := 38956688, year := 2024, kind := .observational, polarity := .supports, note := "The excessive VLCFA leading to the production of reactive oxygen species (ROS) and redox imbalance. In turn, these two effects can lead to oxidative stress, inflammation, and finally manifested as progressive inflammatory demyelination of the brain, axonal degeneration, and adrenal insufficiency [7–10]." }
  ]

def st_veryLongChainFattyAcidAccumulation_adrenomyeloneuropathySpinalCordAxonopathy : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_adrenomyeloneuropathySpinalCordAxonopathy"
  text := "very long-chain fatty acid accumulation raises adrenomyeloneuropathy spinal cord axonopathy"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype s_adrenomyeloneuropathySpinalCordAxonopathy)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "The neuropathological hallmark of AMN is an axonopathy with microgliosis but without significant myelin changes. It is therefore likely that the primary consequence of VLCFA accumulation impairs the capacity of oligodendrocytes and Schwann cells to sustain axonal integrity, resulting in axonal damage." },
    { pmid := 31909500, year := 2020, kind := .review, polarity := .supports, note := "The increased VLCFA in the myelin lipids of the AMN spinal cord cause oxidative stress and impaired mitochondrial function that contribute to the myeloneuropathy through a failure of ATP‐dependent axonal transport (Fourcade et al., 2008; Wanders, 2014). This leads to a distal dying‐back axonopathy." }
  ]

def st_veryLongChainFattyAcidAccumulation_adrenocorticalDysfunction : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_adrenocorticalDysfunction"
  text := "very long-chain fatty acid accumulation raises adrenocortical dysfunction"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype s_adrenocorticalDysfunction)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "Excess of VLCFA in cultured cells decreases the ACTH-stimulated cortisol release by human adrenocortical cells [62] and causes cell death in astrocytes and oligodendrocytes [63]." },
    { pmid := 40693081, year := 2025, kind := .observational, polarity := .supports, note := "VLCFA accumulation also directly affects the adrenal glands leading to dysfunction of the adrenal cortex, particularly the zona reticularis and zona fasciculata [7]." },
    { pmid := 41853938, year := 2026, kind := .observational, polarity := .supports, note := "In addition, VLCFA accumulation in the adrenal cortex results in adrenal insufficiency (AI) in up to 60%–70% of affected males [8, 9], necessitating lifelong oral adrenal hormone replacement." },
    { pmid := 42112257, year := 2026, kind := .observational, polarity := .supports, note := "Pathogenic variant in the ABCD1 gene leads to dysfunctional ALDP, which in turn results in VLCFA accumulation and apoptosis in the nervous tissue, testes, and adrenal cortex, leading to nerve demyelination, PAI, and hypogonadism [4]." },
    { pmid := 42469918, year := 2026, kind := .review, polarity := .supports, note := "In the adrenal gland, VLCFA accumulation in cholesterol ester-rich lipid droplets impairs ACTH receptor signaling and sequesters cholesterol from steroidogenic pathways." }
  ]

def st_veryLongChainFattyAcidAccumulation_gonadalDysfunction : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_gonadalDysfunction"
  text := "very long-chain fatty acid accumulation raises gonadal dysfunction"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype s_gonadalDysfunction)
  evidence := [
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "VLCFA accumulation has been observed in testicular Leydig cells and may contribute to impaired testosterone production [38]." }
  ]

def st_oxidativeStress_astrocyteMetabolicAndInflammatoryDysfunction : Statement where
  id := "st_oxidativeStress_astrocyteMetabolicAndInflammatoryDysfunction"
  text := "oxidative stress raises astrocyte metabolic and inflammatory dysfunction"
  claim := .effect s_oxidativeStress .pos (.process s_astrocyteMetabolicAndInflammatoryDysfunction)
  evidence := [
    { pmid := 42445617, year := 2026, kind := .review, polarity := .supports, note := "In early PD, astrocytes exert neuroprotective effects; with disease progression, persistent pathological stimuli-including aggregated α-Syn, chronic neuroinflammation, mitochondrial dysfunction, oxidative stress, and iron dyshomeostasis-drive astrocytes into a reactive, neurotoxic state." }
  ]

def st_oxidativeStress_adrenomyeloneuropathySpinalCordAxonopathy : Statement where
  id := "st_oxidativeStress_adrenomyeloneuropathySpinalCordAxonopathy"
  text := "oxidative stress raises adrenomyeloneuropathy spinal cord axonopathy"
  claim := .effect s_oxidativeStress .pos (.phenotype s_adrenomyeloneuropathySpinalCordAxonopathy)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "VLCFA-induced oxidative stress may contribute to axonal damage in the spinal cord of Abcd1 knock-out mice that develop an AMN-like phenotype [64,67]." }
  ]

def st_astrocyteMetabolicAndInflammatoryDysfunction_bloodBrainBarrierDysfunction : Statement where
  id := "st_astrocyteMetabolicAndInflammatoryDysfunction_bloodBrainBarrierDysfunction"
  text := "astrocyte metabolic and inflammatory dysfunction raises blood-brain barrier dysfunction"
  claim := .effect s_astrocyteMetabolicAndInflammatoryDysfunction .pos (.phenotype s_bloodBrainBarrierDysfunction)
  evidence := [
    { pmid := 40428412, year := 2025, kind := .review, polarity := .supports, note := "In response to multiple environmental stimuli, including those produced by microglia, astrocytes release a broad range of pro-inflammatory molecules, including chemokines (e.g., CCL2, CXC3L1, CXCL1) and cytokines (e.g., interferon-gamma (IFN-γ), IL-12, TNF, IL-10, and TGF-β). Those molecules open the BBB [410], attract inflammatory cells [347,411], and support immune cell invasion into the CNS or entry of molecules that exert suppressive effects [411]." },
    { pmid := 41704776, year := 2026, kind := .review, polarity := .supports, note := "These molecular patterns cause astroglia proliferation, activation (astrogliosis), and dysfunction, leading to endothelial cell injury, BBB disruption, macrophage infiltration, and consequent neuronal death." },
    { pmid := 41898694, year := 2026, kind := .review, polarity := .supports, note := "Upon activation, astrocytes secrete a plethora of inflammatory mediators that severely disrupt the barrier function of the BBB." },
    { pmid := 41968392, year := 2026, kind := .review, polarity := .supports, note := "Post‐TBI, activated astrocytes and dysregulated crosstalk (e.g., aberrant cytokine release and loss of astrocytic endfeet coverage) exacerbates barrier permeability [40]." }
  ]

-- st_bloodBrainBarrierDysfunction_microglialAndMacrophageActivation: no sound quote, no statement.

def st_microglialAndMacrophageActivation_inflammatoryCerebralDemyelination : Statement where
  id := "st_microglialAndMacrophageActivation_inflammatoryCerebralDemyelination"
  text := "microglial and macrophage activation raises inflammatory cerebral demyelination"
  claim := .effect s_microglialAndMacrophageActivation .pos (.phenotype s_inflammatoryCerebralDemyelination)
  evidence := [
    { pmid := 42769555, year := 2026, kind := .review, polarity := .supports, note := "Macrophages (M1 type) and microglia are overactivated, secreting ROS and proteases, directly damaging myelin [184]." }
  ]

-- st_inflammatoryCerebralDemyelination_cnsDemyelination: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_cerebralWhiteMatterLesions: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_csfChitotriosidaseActivity: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_progressiveSpasticParaplegiaAMN: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_bladderAndBowelDysfunctionAMN: no sound quote, no statement.

def st_adrenocorticalDysfunction_adrenalInsufficiency : Statement where
  id := "st_adrenocorticalDysfunction_adrenalInsufficiency"
  text := "adrenocortical dysfunction raises adrenal insufficiency"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_adrenalInsufficiency)
  evidence := [
    { pmid := 42469918, year := 2026, kind := .review, polarity := .supports, note := "Together, these data suggest that VLCFA-mediated disruption of adrenocortical structure and function underlies the high prevalence of adrenal insufficiency in ALD." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "In certain leukodystrophies, involvement of the adrenal cortex may lead to the development of primary adrenal insufficiency and consequent cortisol deficiency." }
  ]

def st_adrenocorticalDysfunction_cortisol : Statement where
  id := "st_adrenocorticalDysfunction_cortisol"
  text := "adrenocortical dysfunction lowers cortisol"
  claim := .effect s_adrenocorticalDysfunction .neg (.amount o_cortisol)
  evidence := [
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "In certain leukodystrophies, involvement of the adrenal cortex may lead to the development of primary adrenal insufficiency and consequent cortisol deficiency." }
  ]

-- st_adrenocorticalDysfunction_acth: no sound quote, no statement.

def st_adrenocorticalDysfunction_hyperpigmentationOfTheSkin : Statement where
  id := "st_adrenocorticalDysfunction_hyperpigmentationOfTheSkin"
  text := "adrenocortical dysfunction raises hyperpigmentation of the skin"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_hyperpigmentationOfTheSkin)
  evidence := [
    { pmid := 42254097, year := 2026, kind := .observational, polarity := .supports, note := "In primary adrenal insufficiency (APS II), antibodies against 21-hydroxylase and CD8-positive T-cells destroy adrenal cortex zones fasciculata and reticularis, which halts cortisol synthesis[1,5]. The resultant elevation in corticotropin-releasing hormone drives pro-opiomelanocortin to melanocyte-stimulating hormone, causing hyperpigmentation[1]." }
  ]

def st_adrenocorticalDysfunction_weightLoss : Statement where
  id := "st_adrenocorticalDysfunction_weightLoss"
  text := "adrenocortical dysfunction raises weight loss"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_weightLoss)
  evidence := [
    { pmid := 40502453, year := 2025, kind := .review, polarity := .supports, note := "PAI results in a spectrum of clinical manifestations ranging from hyperpigmentation, hypotension, hypoglycemia, hyponatremia with or without hyperkaliemia to a more subtle presentation with anorexia, abdominal pain, lethargy, fatigue, salt craving and weight loss." }
  ]

def st_adrenocorticalDysfunction_anorexia : Statement where
  id := "st_adrenocorticalDysfunction_anorexia"
  text := "adrenocortical dysfunction raises anorexia"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_anorexia)
  evidence := [
    { pmid := 40502453, year := 2025, kind := .review, polarity := .supports, note := "PAI results in a spectrum of clinical manifestations ranging from hyperpigmentation, hypotension, hypoglycemia, hyponatremia with or without hyperkaliemia to a more subtle presentation with anorexia, abdominal pain, lethargy, fatigue, salt craving and weight loss." },
    { pmid := 43048033, year := 2026, kind := .observational, polarity := .supports, note := "Adrenal insufficiency (AI) can cause non-specific symptoms, such as fatigue, anorexia, significant weight loss, nausea, vomiting, diarrhea, salt craving, low blood pressure, postural dizziness, and pain in muscles and joints." }
  ]

-- st_gonadalDysfunction_hypogonadism: no sound quote, no statement.

end BioLean.Diseases.Adrenoleukodystrophy
