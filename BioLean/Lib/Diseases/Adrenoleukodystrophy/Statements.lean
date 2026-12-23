import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/adrenoleukodystrophy/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

def st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_veryLongChainFattyAcidAccumulation : Statement where
  id := "st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_veryLongChainFattyAcidAccumulation"
  text := "abcd1-mediated peroxisomal fatty acid transport defect raises very long-chain fatty acid accumulation"
  claim := .effect s_abcd1MediatedPeroxisomalFattyAcidTransportDefect .pos (.amount s_veryLongChainFattyAcidAccumulation)
  evidence := [
    { pmid := 20166112, year := 2010, kind := .inVitro, polarity := .supports, note := "Mutations in ALDP impair peroxisomal β-oxidation of very long-chain fatty acids (VLCFA) (Fourcade et al, 2009; Singh et al, 1984) resulting in elevated levels of VLCFA in plasma and tissues (Moser et al, 1999)." },
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "A defect in ALDP results in elevated levels of VLCFA in plasma and tissues." },
    { pmid := 41373793, year := 2025, kind := .review, polarity := .supports, note := "The major biochemical feature of X-ALD is an accumulation of very long-chain fatty acids (VLCFA) due to the dysfunction of ABCD1 protein." },
    { pmid := 41951494, year := 2026, kind := .mechanistic, polarity := .supports, note := "In ALD, mutations in the ABCD1 gene result in a defective transporter responsible for importing VLCFAs into peroxisomes, leading to impaired peroxisomal β-oxidation and the subsequent accumulation of saturated VLCFAs (mainly C26:0) in plasma and tissues." },
    { pmid := 42036046, year := 2026, kind := .mechanistic, polarity := .supports, note := "Genetic ablation of the transporter protein in this model results in the accumulation of VLCFAs, similar to humans with a deficiency of functional ALDP." },
    { pmid := 42103229, year := 2026, kind := .inVitro, polarity := .supports, note := "Deficiency in ABCD1 results in VLCFAs accumulation in many tissues, including the brain and spinal cord." },
    { pmid := 42112257, year := 2026, kind := .observational, polarity := .supports, note := "Pathogenic variant in the ABCD1 gene leads to dysfunctional ALDP, which in turn results in VLCFA accumulation and apoptosis in the nervous tissue, testes, and adrenal cortex, leading to nerve demyelination, PAI, and hypogonadism [4]." },
    { pmid := 42310927, year := 2026, kind := .observational, polarity := .supports, note := "Loss of ALDP function leads to systemic accumulation of VLCFAs, contributing to characteristic neuroendocrine manifestations such as primary adrenal insufficiency (PAI) and hypogonadism [4]." },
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
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "VLCFA-induced oxidative stress may contribute to axonal damage in the spinal cord of Abcd1 knock-out mice that develop an AMN-like phenotype [64,67]." },
    { pmid := 31909500, year := 2020, kind := .review, polarity := .supports, note := "The increased VLCFA in the myelin lipids of the AMN spinal cord cause oxidative stress and impaired mitochondrial function that contribute to the myeloneuropathy through a failure of ATP‐dependent axonal transport (Fourcade et al., 2008; Wanders, 2014). This leads to a distal dying‐back axonopathy." },
    { pmid := 42098404, year := 2026, kind := .mechanistic, polarity := .supports, note := "For AMN axonopathy, models highlight oxidative stress and mitochondrial dysfunction15, exacerbated by VLCFA cytotoxicity1, and proinflammatory monocytes4." }
  ]

def st_veryLongChainFattyAcidAccumulation_adrenocorticalDysfunction : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_adrenocorticalDysfunction"
  text := "very long-chain fatty acid accumulation raises adrenocortical dysfunction"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype s_adrenocorticalDysfunction)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "Excess of VLCFA in cultured cells decreases the ACTH-stimulated cortisol release by human adrenocortical cells [62] and causes cell death in astrocytes and oligodendrocytes [63]." },
    { pmid := 24316281, year := 2014, kind := .review, polarity := .supports, note := "This is in good agreement with the pathological findings of lamellae and lamellar–lipid profiles, which were shown to contain VLCFA esterified to cholesterol, in adrenocortical cells [90]. These saturated fatty acids were proposed to be toxic to the adrenal cortex resulting in apoptotic cell death [90]." },
    { pmid := 40693081, year := 2025, kind := .observational, polarity := .supports, note := "VLCFA accumulation also directly affects the adrenal glands leading to dysfunction of the adrenal cortex, particularly the zona reticularis and zona fasciculata [7]." },
    { pmid := 41853938, year := 2026, kind := .observational, polarity := .supports, note := "In addition, VLCFA accumulation in the adrenal cortex results in adrenal insufficiency (AI) in up to 60%–70% of affected males [8, 9], necessitating lifelong oral adrenal hormone replacement." },
    { pmid := 41871978, year := 2026, kind := .observational, polarity := .supports, note := "As a result, VLCFAs accumulate, causing demyelination and axonopathy in the white matter of the nervous system and affecting the adrenal glands." },
    { pmid := 42112257, year := 2026, kind := .observational, polarity := .supports, note := "Pathogenic variant in the ABCD1 gene leads to dysfunctional ALDP, which in turn results in VLCFA accumulation and apoptosis in the nervous tissue, testes, and adrenal cortex, leading to nerve demyelination, PAI, and hypogonadism [4]." },
    { pmid := 42469918, year := 2026, kind := .review, polarity := .supports, note := "In the adrenal gland, VLCFA accumulation in cholesterol ester-rich lipid droplets impairs ACTH receptor signaling and sequesters cholesterol from steroidogenic pathways." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "The mutations result in impaired production of the ALD protein (ALDP), leading to the accumulation of saturated very long-chain fatty acids (VLCFAs) in plasma and tissues, including white matter, the adrenal cortex, and testes. This results in progressive demyelination and dysfunction of the affected organs [12,20]." },
    { pmid := 43060807, year := 2027, kind := .observational, polarity := .supports, note := "These mutations result in the accumulation of very long-chain fatty acids (VLCFAs) in cells, which has a detrimental effect mostly on the central and peripheral nervous systems, adrenal glands, and testis [1, 2]." }
  ]

def st_veryLongChainFattyAcidAccumulation_gonadalDysfunction : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_gonadalDysfunction"
  text := "very long-chain fatty acid accumulation raises gonadal dysfunction"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype s_gonadalDysfunction)
  evidence := [
    { pmid := 24020038, year := 2013, kind := .observational, polarity := .supports, note := "X-linked adrenoleukodystrophy (ALD) is an inherited peroxisomal disorder caused by mutation of the ABCD1 gene that results in accumulation of saturated very long chain fatty acids (VLCFA) in plasma, the central and peripheral nervous systems, adrenal glands and testes, which leads to dysfunction of these organs and systems [1]." },
    { pmid := 35323197, year := 2022, kind := .review, polarity := .supports, note := "The mechanisms of testicular dysfunction are similar to those proposed for adrenal insufficiency. VLCFA are cytotoxic to Leydig cells and disrupt the androgen-receptor binding capabilities, leading to atrophy [52]." },
    { pmid := 38038998, year := 2024, kind := .review, polarity := .supports, note := "The proposed mechanism of testicular dysfunction is the cytotoxic effect of VLCFAs on the Leydig cells which can disrupt androgen-receptor binding capabilities, leading to testicular atrophy." },
    { pmid := 41097206, year := 2025, kind := .review, polarity := .supports, note := "VLCFA accumulation also affects the reproductive system: lipid inclusions have been observed in Leydig cells, with a potential detrimental impact on androgen production and male fertility [8,14]." },
    { pmid := 41480351, year := 2025, kind := .review, polarity := .supports, note := "Although rare, male patients with X-ALD may present with hypogonadism with normal or reduced testosterone and elevated luteinizing hormone (LH) levels, likely due to VLCFA toxicity on testicular Sertoli and Leydig cells and potential androgen receptor resistance (39–41)." },
    { pmid := 43082728, year := 2026, kind := .review, polarity := .supports, note := "VLCFA accumulation has been proposed to contribute to testicular dysfunction by affecting Leydig cells and androgen signaling, although the exact mechanisms remain poorly understood [287]." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "VLCFA accumulation has been observed in testicular Leydig cells and may contribute to impaired testosterone production [38]." },
    { pmid := 43060807, year := 2027, kind := .observational, polarity := .supports, note := "These mutations result in the accumulation of very long-chain fatty acids (VLCFAs) in cells, which has a detrimental effect mostly on the central and peripheral nervous systems, adrenal glands, and testis [1, 2]." }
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
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "VLCFA-induced oxidative stress may contribute to axonal damage in the spinal cord of Abcd1 knock-out mice that develop an AMN-like phenotype [64,67]." },
    { pmid := 24316281, year := 2014, kind := .review, polarity := .supports, note := "A similar mechanism could also contribute to mitochondrial damage and oxidative stress resulting in the dying-back axonopathy seen in AMN." },
    { pmid := 40693081, year := 2025, kind := .observational, polarity := .supports, note := "The accumulation of VCLFAs in the cytosol has been shown to lead to the death of microglia in the brain and the dysfunction of oligodendrocytes in the spinal cord. The dysfunction in these cells, in conjunction with oxidative stress and the release of pro-inflammatory cytokines, contributes to axonal degeneration in the central nervous system [6]." }
  ]

def st_astrocyteMetabolicAndInflammatoryDysfunction_bloodBrainBarrierDysfunction : Statement where
  id := "st_astrocyteMetabolicAndInflammatoryDysfunction_bloodBrainBarrierDysfunction"
  text := "astrocyte metabolic and inflammatory dysfunction raises blood-brain barrier dysfunction"
  claim := .effect s_astrocyteMetabolicAndInflammatoryDysfunction .pos (.phenotype s_bloodBrainBarrierDysfunction)
  evidence := [
    { pmid := 40428412, year := 2025, kind := .review, polarity := .supports, note := "In response to multiple environmental stimuli, including those produced by microglia, astrocytes release a broad range of pro-inflammatory molecules, including chemokines (e.g., CCL2, CXC3L1, CXCL1) and cytokines (e.g., interferon-gamma (IFN-γ), IL-12, TNF, IL-10, and TGF-β). Those molecules open the BBB [410], attract inflammatory cells [347,411], and support immune cell invasion into the CNS or entry of molecules that exert suppressive effects [411]." },
    { pmid := 41704776, year := 2026, kind := .review, polarity := .supports, note := "These molecular patterns cause astroglia proliferation, activation (astrogliosis), and dysfunction, leading to endothelial cell injury, BBB disruption, macrophage infiltration, and consequent neuronal death." },
    { pmid := 41778729, year := 2026, kind := .review, polarity := .supports, note := "Second, reactive astrocytes mediate secondary injury, which encompasses various pathological processes, including the activation of inflammatory responses, disruption of the BBB and blood-spinal cord barrier, excitotoxic injury, and tissue edema." },
    { pmid := 41898694, year := 2026, kind := .review, polarity := .supports, note := "Upon activation, astrocytes secrete a plethora of inflammatory mediators that severely disrupt the barrier function of the BBB." },
    { pmid := 41968392, year := 2026, kind := .review, polarity := .supports, note := "Post‐TBI, activated astrocytes and dysregulated crosstalk (e.g., aberrant cytokine release and loss of astrocytic endfeet coverage) exacerbates barrier permeability [40]." }
  ]

def st_bloodBrainBarrierDysfunction_microglialAndMacrophageActivation : Statement where
  id := "st_bloodBrainBarrierDysfunction_microglialAndMacrophageActivation"
  text := "blood-brain barrier dysfunction raises microglial and macrophage activation"
  claim := .effect s_bloodBrainBarrierDysfunction .pos (.phenotype s_microglialAndMacrophageActivation)
  evidence := [
    { pmid := 42253958, year := 2026, kind := .review, polarity := .supports, note := "Endothelial dysfunction and hemodynamic stress weaken tight-junction integrity, including claudin-5 and occludin, and promote blood–brain barrier leakage. Plasma-derived proteins such as fibrinogen may then contribute to microglial activation." }
  ]

def st_microglialAndMacrophageActivation_inflammatoryCerebralDemyelination : Statement where
  id := "st_microglialAndMacrophageActivation_inflammatoryCerebralDemyelination"
  text := "microglial and macrophage activation raises inflammatory cerebral demyelination"
  claim := .effect s_microglialAndMacrophageActivation .pos (.phenotype s_inflammatoryCerebralDemyelination)
  evidence := [
    { pmid := 42746370, year := 2026, kind := .mechanistic, polarity := .supports, note := "Several studies from CNS tissues of MS and experimental autoimmune encephalomyelitis, an animal model of MS, have suggested that proinflammatory cytokines, chemokines, nitric oxide, etc. released activated glial cells and macrophages create a conducive environment for demyelination and a hostile environment for remyelination in MS [2, 58–60]." },
    { pmid := 42769555, year := 2026, kind := .review, polarity := .supports, note := "Macrophages (M1 type) and microglia are overactivated, secreting ROS and proteases, directly damaging myelin [184]." }
  ]

-- st_inflammatoryCerebralDemyelination_cnsDemyelination: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_cerebralWhiteMatterLesions: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_csfChitotriosidaseActivity: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_progressiveSpasticParaplegiaAMN : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_progressiveSpasticParaplegiaAMN"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises progressive spastic paraplegia"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_progressiveSpasticParaplegiaAMN)
  evidence := [
    { pmid := 30050403, year := 2018, kind := .review, polarity := .supports, note := "Neurological symptoms include a progressive ataxic gait and spastic paraparesis and most probably reflect the degeneration of long spinal cord axons (Pujol et al., 2002)." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_bladderAndBowelDysfunctionAMN: no sound quote, no statement.

def st_adrenocorticalDysfunction_adrenalInsufficiency : Statement where
  id := "st_adrenocorticalDysfunction_adrenalInsufficiency"
  text := "adrenocortical dysfunction raises adrenal insufficiency"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_adrenalInsufficiency)
  evidence := [
    { pmid := 42112257, year := 2026, kind := .observational, polarity := .supports, note := "Pathogenic variant in the ABCD1 gene leads to dysfunctional ALDP, which in turn results in VLCFA accumulation and apoptosis in the nervous tissue, testes, and adrenal cortex, leading to nerve demyelination, PAI, and hypogonadism [4]." },
    { pmid := 42469918, year := 2026, kind := .review, polarity := .supports, note := "Together, these data suggest that VLCFA-mediated disruption of adrenocortical structure and function underlies the high prevalence of adrenal insufficiency in ALD." },
    { pmid := 42996728, year := 2026, kind := .review, polarity := .supports, note := "Etiologically, AI is classified into primary AI (PAI), resulting from intrinsic adrenal dysfunction, and secondary AI (SAI), arising from hypothalamic-pituitary impairment (1)." },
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
    { pmid := 41871978, year := 2026, kind := .observational, polarity := .supports, note := "Notably, most earlier reports involved male patients with earlier symptom onset and more frequent signs of adrenal insufficiency, such as alopecia and skin or mucosal hyperpigmentation." },
    { pmid := 42254097, year := 2026, kind := .observational, polarity := .supports, note := "In primary adrenal insufficiency (APS II), antibodies against 21-hydroxylase and CD8-positive T-cells destroy adrenal cortex zones fasciculata and reticularis, which halts cortisol synthesis[1,5]. The resultant elevation in corticotropin-releasing hormone drives pro-opiomelanocortin to melanocyte-stimulating hormone, causing hyperpigmentation[1]." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "Patients with adrenal insufficiency may present symptoms such as fatigue, anorexia, abdominal symptoms, nausea, vomiting, weight loss, muscle weakness, hypotension and hypoglycemia, and increased skin pigmentation can also be noticed [10]." }
  ]

def st_adrenocorticalDysfunction_weightLoss : Statement where
  id := "st_adrenocorticalDysfunction_weightLoss"
  text := "adrenocortical dysfunction raises weight loss"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_weightLoss)
  evidence := [
    { pmid := 40502453, year := 2025, kind := .review, polarity := .supports, note := "PAI results in a spectrum of clinical manifestations ranging from hyperpigmentation, hypotension, hypoglycemia, hyponatremia with or without hyperkaliemia to a more subtle presentation with anorexia, abdominal pain, lethargy, fatigue, salt craving and weight loss." },
    { pmid := 42564995, year := 2026, kind := .observational, polarity := .supports, note := "Chronic adrenocortical failure may present insidiously with fatigue, weight loss, anorexia, hyperpigmentation due to elevated adrenocorticotropic hormone (ACTH), and electrolyte abnormalities [2]." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "Patients with adrenal insufficiency may present symptoms such as fatigue, anorexia, abdominal symptoms, nausea, vomiting, weight loss, muscle weakness, hypotension and hypoglycemia, and increased skin pigmentation can also be noticed [10]." }
  ]

def st_adrenocorticalDysfunction_anorexia : Statement where
  id := "st_adrenocorticalDysfunction_anorexia"
  text := "adrenocortical dysfunction raises anorexia"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_anorexia)
  evidence := [
    { pmid := 39529100, year := 2024, kind := .review, polarity := .supports, note := "Primary adrenal insufficiency occurs in up to 86% of male patients with X-ALD, while female carriers are less commonly affected [40]. It presents with symptoms such as fatigue, anorexia, nausea, and increased skin pigmentation, and may also cause hair loss." },
    { pmid := 40502453, year := 2025, kind := .review, polarity := .supports, note := "PAI results in a spectrum of clinical manifestations ranging from hyperpigmentation, hypotension, hypoglycemia, hyponatremia with or without hyperkaliemia to a more subtle presentation with anorexia, abdominal pain, lethargy, fatigue, salt craving and weight loss." },
    { pmid := 42256043, year := 2026, kind := .observational, polarity := .supports, note := "Adrenal insufficiency commonly presents with nonspecific symptoms such as fatigue, anorexia, and weight loss, which often delay diagnosis." },
    { pmid := 43048033, year := 2026, kind := .observational, polarity := .supports, note := "Adrenal insufficiency (AI) can cause non-specific symptoms, such as fatigue, anorexia, significant weight loss, nausea, vomiting, diarrhea, salt craving, low blood pressure, postural dizziness, and pain in muscles and joints." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "Patients with adrenal insufficiency may present symptoms such as fatigue, anorexia, abdominal symptoms, nausea, vomiting, weight loss, muscle weakness, hypotension and hypoglycemia, and increased skin pigmentation can also be noticed [10]." }
  ]

def st_gonadalDysfunction_hypogonadism : Statement where
  id := "st_gonadalDysfunction_hypogonadism"
  text := "gonadal dysfunction raises hypogonadism"
  claim := .effect s_gonadalDysfunction .pos (.phenotype p_hypogonadism)
  evidence := [
    { pmid := 40747477, year := 2025, kind := .review, polarity := .supports, note := "Testosterone is most commonly administered as testosterone replacement therapy (TRT) in cases of pathological hypogonadism, which may result from testicular dysfunction leading to decreased testosterone production or from disorders affecting the hypothalamus or pituitary gland that impair the secretion of LH and FSH [11]." },
    { pmid := 41921012, year := 2026, kind := .review, polarity := .supports, note := "Hypogonadism is a frequent finding after cancer therapy and may result either from primary gonadal injury (premature ovarian insufficiency, POI) or from impaired gonadotropin secretion secondary to hypothalamic–pituitary damage." },
    { pmid := 42665423, year := 2026, kind := .mechanistic, polarity := .supports, note := "Background/aim Cisplatin is a widely used anti-cancer agent, but it can cause testicular dysfunction, leading to infertility and hypogonadism." }
  ]

end BioLean.Diseases.Adrenoleukodystrophy
