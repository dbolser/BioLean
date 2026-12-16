import BioLean
import BioLean.Lib.Diseases.Type2Diabetes

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_2_diabetes/steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type2Diabetes

def st_whiteAdiposeTissueInflammation_insulinResistance : Statement where
  id := "st_whiteAdiposeTissueInflammation_insulinResistance"
  text := "white adipose tissue inflammation lowers insulin receptor signaling pathway"
  claim := .effect s_whiteAdiposeTissueInflammation .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 14679177, year := 2003, kind := .mechanistic, polarity := .supports, note := "These data suggest that macrophages in WAT play an active role in morbid obesity and that macrophage-related inflammatory activities may contribute to the pathogenesis of obesity-induced insulin resistance." },
    { pmid := 19276393, year := 2009, kind := .mechanistic, polarity := .supports, note := "Adipose tissue inflammation causes metabolic disturbances, including insulin resistance and hepatic steatosis." },
    { pmid := 26075638, year := 2015, kind := .mechanistic, polarity := .supports, note := "Insulin resistance in obesity is believed to be propagated by adipose tissue and liver inflammation." },
    { pmid := 42751295, year := 2026, kind := .review, polarity := .supports, note := "Early studies established a causal link between chronic adipose tissue inflammation and insulin resistance, while more recent work has shown that this process is driven by the interplay of multiple inflammatory and metabolic pathways and is profoundly influenced by local lipid burden and tissue remodeling status." }
  ]

def st_whiteAdiposeTissueInflammation_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1 : Statement where
  id := "st_whiteAdiposeTissueInflammation_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1"
  text := "white adipose tissue inflammation lowers Insulin-Stimulated Adipocyte Fatty Acid Uptake via FATP1"
  claim := .effect s_whiteAdiposeTissueInflammation .neg (.phenotype s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1)
  evidence := [
    { pmid := 11970897, year := 2002, kind := .inVitro, polarity := .supports, note := "In contrast, treatment with TNF-alpha inhibited basal and insulin-induced LCFA uptake and reduced FATP1 and -4 levels." },
    { pmid := 35583196, year := 2022, kind := .review, polarity := .supports, note := "Moreover, TNF-α, which induces insulin resistance via tyrosine hypophosphorylation of insulin receptor [182], has been shown to inhibit adipocyte expression of FATP1 and FATP4 [183] and attenuate insulin-induced long-chain FA uptake in adipocytes [184]." }
  ]

def st_impairedGLUT4MediatedGlucoseUptake_insulinResistance : Statement where
  id := "st_impairedGLUT4MediatedGlucoseUptake_insulinResistance"
  text := "impaired glut4-mediated glucose uptake lowers insulin receptor signaling pathway"
  claim := .effect s_impairedGLUT4MediatedGlucoseUptake .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 11217863, year := 2001, kind := .mechanistic, polarity := .supports, note := "Thus, downregulation of GLUT4 and glucose transport selectively in adipose tissue can cause insulin resistance and thereby increase the risk of developing diabetes." },
    { pmid := 42450147, year := 2026, kind := .review, polarity := .supports, note := "It was later clarified that ‘peripheral’ IR primarily reflects impaired insulin action in skeletal muscles and adipose tissue resulting from defects in glucose transport (GLUT4), reduced activity of the IRS-PI3K-Akt pathway, intracellular lipid accumulation, or low-grade inflammation [26]." },
    { pmid := 42991988, year := 2026, kind := .review, polarity := .supports, note := "Skeletal muscle is similarly compromised: accumulation of diacylglycerols and ceramides disrupts IRS-1 function, attenuates GLUT4 translocation, and diminishes glucose uptake, establishing profound peripheral insulin resistance [52]." },
    { pmid := 43064716, year := 2026, kind := .inVitro, polarity := .supports, note := "Previous research has demonstrated that decreased expression of glucose transporter type 4 (GLUT4) impairs cellular glucose uptake, exacerbating insulin resistance and promoting the onset and progression of T2DM [13, 14]." }
  ]

def st_insulinResistance_betaCellDysfunction : Statement where
  id := "st_insulinResistance_betaCellDysfunction"
  text := "insulin receptor signaling pathway raises insulin secretion"
  claim := .effect s_insulinResistance .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 35163806, year := 2022, kind := .review, polarity := .supports, note := "Insulin resistance leads to increasing insulin secretion, leading to beta-cell exhaustion or burnout." },
    { pmid := 42883919, year := 2026, kind := .observational, polarity := .supports, note := "In T2DM, insulin resistance occurs when the body’s cells do not respond properly to insulin, prompting the pancreas to produce more insulin [49]. Over time, this increased demand can lead to beta-cell dysfunction, resulting in insufficient insulin production and persistently elevated blood glucose levels [50]." }
  ]

def st_insulinResistance_hepaticGlucoseOverproduction : Statement where
  id := "st_insulinResistance_hepaticGlucoseOverproduction"
  text := "insulin receptor signaling pathway lowers hepatic glucose overproduction"
  claim := .effect s_insulinResistance .neg (.process s_hepaticGlucoseOverproduction)
  evidence := [
    { pmid := 32872570, year := 2020, kind := .review, polarity := .supports, note := "In the case of the liver, FFA accumulation results in impaired insulin signaling that promotes hepatic gluconeogenesis and impairs the glucose-stimulated insulin response, inducing T2DM development." },
    { pmid := 36091076, year := 2022, kind := .review, polarity := .supports, note := "In case of hormone dysregulation, for instance, insulin resistance in human or animals with type 2 diabetes leads to the failure of FOXO1 degradation, causing hyperglycemia via abnormal gluconeogenesis (16, 19)." },
    { pmid := 42072734, year := 2026, kind := .review, polarity := .supports, note := "However, when hepatic insulin resistance occurs, the PI3K-AKT-FOXO1 pathway is damaged, making it hard to fully inhibit glycogenesis, resulting in excessive liver glucose output and hyperglycemia." },
    { pmid := 42322377, year := 2026, kind := .review, polarity := .supports, note := "Most individuals with MASLD display fasting hyperglycaemia [12, 21, 22], which primarily reflects excessive hepatic glucose production (HGP) owing to hepatic insulin resistance." },
    { pmid := 42656283, year := 2026, kind := .review, polarity := .supports, note := "Hepatic insulin resistance is a central pathogenic lesion because it permits persistent gluconeogenesis while maintaining or amplifying de novo lipogenesis, thereby linking adipose tissue dysfunction, lipotoxic hepatocyte stress, innate immune activation, endothelial injury, and fibrogenesis." },
    { pmid := 43081294, year := 2026, kind := .review, polarity := .supports, note := "Hepatic insulin resistance impairs the regulation of gluconeogenesis and glycogen synthesis, leading to excessive hepatic glucose production." },
    { pmid := 42803809, year := 2027, kind := .review, polarity := .supports, note := "Insulin resistance is a complex condition characterised by impaired insulin signalling in different organs, including the liver, muscle and adipose tissue, leading to reduced glucose uptake, increased hepatic glucose production and metabolic dysfunction." }
  ]

def st_betaCellDysfunction_hyperglycemia : Statement where
  id := "st_betaCellDysfunction_hyperglycemia"
  text := "insulin secretion lowers hyperglycemia"
  claim := .effect s_betaCellDysfunction .neg (.phenotype p_hyperglycemia)
  evidence := [
    { pmid := 32158768, year := 2020, kind := .review, polarity := .supports, note := "If the pancreatic beta cells are unable to secrete sufficient insulin to compensate for the reduced insulin sensitivity (termed beta cell dysfunction), hyperglycemia will ensue, leading to glucose intolerance and eventually T2DM (366)." },
    { pmid := 42714681, year := 2026, kind := .review, polarity := .supports, note := "Pancreatic β-cells fail to adequately respond to elevated blood glucose levels, driving persistent postprandial and fasting hyperglycemia (Portha et al. 2001)." }
  ]

def st_hepaticGlucoseOverproduction_hyperglycemia : Statement where
  id := "st_hepaticGlucoseOverproduction_hyperglycemia"
  text := "hepatic glucose overproduction raises hyperglycemia"
  claim := .effect s_hepaticGlucoseOverproduction .pos (.phenotype p_hyperglycemia)
  evidence := [
    { pmid := 3056758, year := 1988, kind := .review, polarity := .supports, note := "Because these events take place in individuals who are quite resistant to insulin-stimulated glucose uptake, it is apparent that even small increases in hepatic glucose production are likely to lead to significant fasting hyperglycemia under these conditions." },
    { pmid := 42559717, year := 2026, kind := .review, polarity := .supports, note := "Type 2 diabetes mellitus (T2DM) affects over 415 million individuals globally, with excessive hepatic glucose production representing a primary contributor to hyperglycaemia." },
    { pmid := 42706267, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mechanistically, hepatocytes lacking Rab4b exhibit an increased capacity to produce glucose independently of gluconeogenesis by depleting their glycogen stores. This is driven by enhanced glycophagy, leading to excessive glucose release and fasting hyperglycemia." },
    { pmid := 42752965, year := 2026, kind := .mechanistic, polarity := .supports, note := "Excessive hepatic glucose production (HGP) is a primary driver of the hyperglycaemia that characterises type 2 diabetes [4, 5]." },
    { pmid := 43081294, year := 2026, kind := .review, polarity := .supports, note := "Because insulin normally suppresses gluconeogenesis, hepatic insulin resistance results in increased hepatic glucose production, contributing to hyperglycemia and compensatory hyperinsulinemia, thereby promoting chronic metabolic dysfunction." },
    { pmid := 42852497, year := 2027, kind := .mechanistic, polarity := .supports, note := "Because excessive HGP is a major contributor to fasting hyperglycemia [76], pathways that regulate Foxo1 protein abundance and Foxo1‐dependent gluconeogenic programmes may influence disease progression or therapeutic response." }
  ]

def st_ceramideAccumulation_insulinResistance : Statement where
  id := "st_ceramideAccumulation_insulinResistance"
  text := "ceramide accumulation lowers insulin receptor signaling pathway"
  claim := .effect s_ceramideAccumulation .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 12525490, year := 2003, kind := .inVitro, polarity := .supports, note := "Collectively these results identify ceramide as a necessary and sufficient intermediate linking saturated fats to the inhibition of insulin signaling." },
    { pmid := 14693694, year := 2004, kind := .observational, polarity := .supports, note := "Ceramides, either generated via activation of sphingomyelinase or produced by de novo synthesis, induce insulin resistance in cultured cells by inhibitory effects on insulin signaling." },
    { pmid := 21490391, year := 2011, kind := .mechanistic, polarity := .supports, note := "Importantly, increased ceramide production was not required for TLR4-dependent induction of inflammatory cytokines, but it was essential for TLR4-dependent insulin resistance." },
    { pmid := 42514310, year := 2026, kind := .review, polarity := .supports, note := "Experimental evidence indicates that myocardial ceramide accumulation contributes directly to insulin resistance, mitochondrial dysfunction, oxidative stress, and apoptosis." },
    { pmid := 42549109, year := 2026, kind := .review, polarity := .supports, note := "Among the most potent lipotoxic molecules are ceramides, sphingolipids that act as central mediators of both IR and β‐cell apoptosis." },
    { pmid := 42615071, year := 2026, kind := .review, polarity := .supports, note := "Experimental evidence indicates that ceramides impair insulin signaling and mitochondrial function in skeletal muscle, thereby contributing to metabolic inflexibility and reduced exercise capacity." },
    { pmid := 42941815, year := 2026, kind := .review, polarity := .supports, note := "Overnutrition and Western-style diets rich in saturated fatty acids and industrial trans fats drive ceramide accumulation that promotes insulin resistance, pancreatic β-cell dysfunction, and cardiovascular and microvascular complications." },
    { pmid := 42989274, year := 2026, kind := .review, polarity := .supports, note := "Ceramide accumulation disrupts insulin signaling via dual converging kinase-phosphatase networks." },
    { pmid := 43027009, year := 2026, kind := .review, polarity := .supports, note := "Excess C18:0-CoA condenses with sphingosine via ceramide synthase 4 (CerS4) to generate C18:0-ceramide. This ceramide directly inhibits hepatic insulin signaling through the protein phosphatase 2A inhibitor-2 (I2PP2A)-protein phosphatase 2A (PP2A)-protein kinase B (Akt) pathway [5]." }
  ]

def st_ceramideAccumulation_betaCellDysfunction : Statement where
  id := "st_ceramideAccumulation_betaCellDysfunction"
  text := "ceramide accumulation lowers insulin secretion"
  claim := .effect s_ceramideAccumulation .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 9482914, year := 1998, kind := .mechanistic, polarity := .supports, note := "In ZDF obesity, beta cell apoptosis is induced by increased FFA via de novo ceramide formation and increased NO production." },
    { pmid := 23835113, year := 2013, kind := .review, polarity := .supports, note := "Ceramide induces β-cell apoptosis by multiple mechanisms namely; activation of extrinsic apoptotic pathway, increasing cytochrome c release, free radical generation, induction of endoplasmic reticulum stress and inhibition of Akt." },
    { pmid := 41891159, year := 2026, kind := .observational, polarity := .supports, note := "In particular, ceramide appears to exert diabetogenic effects through three main mechanisms, namely, induction of beta‐cell apoptosis, increase in insulin resistance, and reduction of insulin gene expression [8]." },
    { pmid := 42941815, year := 2026, kind := .review, polarity := .supports, note := "Preclinical studies, mainly in cultured cells and rodent models, indicate that overnutrition with excess take of saturated and industrial trans fats promotes ceramide accumulation, which impairs AKT/AMPK signaling, enhancing hepatic gluconeogenesis and β-cell dysfunction, whereas S1P exerts protective metabolic and vascular effects." }
  ]

def st_diacylglycerolAccumulation_insulinResistance : Statement where
  id := "st_diacylglycerolAccumulation_insulinResistance"
  text := "diacylglycerol accumulation lowers insulin receptor signaling pathway"
  claim := .effect s_diacylglycerolAccumulation .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 22385956, year := 2012, kind := .review, polarity := .supports, note := "Ultimately, these cellular changes may converge to promote the accumulation of specific lipid metabolites (diacylglycerols and/or ceramides) in liver and skeletal muscle, a common final pathway leading to impaired insulin signaling and insulin resistance." },
    { pmid := 41979916, year := 2026, kind := .review, polarity := .supports, note := "Chronic high-fat diets lead to elevated levels of circulating free fatty acids and the accumulation of DG in skeletal muscle, promoting PKCθ activation [120–122]. Once activated, PKCθ phosphorylates insulin receptor substrate-1 (IRS-1) at Ser1101, inhibiting its tyrosine phosphorylation in response to insulin receptor activation and thereby disrupting downstream signaling through the PI3K/Akt pathway [123]. This impairs key insulin-dependent processes such as glucose uptake and glycogen synthesis, contributing to insulin resistance [124]." },
    { pmid := 42322377, year := 2026, kind := .review, polarity := .supports, note := "Accumulation of DAGs within hepatocytes activates novel protein kinase C (PKC) isoforms, particularly PKCε, which interfere with insulin receptor signalling and downstream Akt activation [38]." },
    { pmid := 42549109, year := 2026, kind := .review, polarity := .supports, note := "In the liver and muscle, DAG‐mediated activation of PKCε leads to the serine phosphorylation of the insulin receptor substrate (IRS) proteins, with evidence showing this pathway is modulated by mitochondrial fat oxidation [115]. This phosphorylation event blocks insulin signal transduction." },
    { pmid := 42903342, year := 2026, kind := .review, polarity := .supports, note := "Ectopic accumulation of specific DAG species, generated as a byproduct of incomplete fatty acid oxidation and lipid overflow into the liver, activates the novel protein kinase C isoform PKCϵ, which binds and phosphorylates the insulin receptor at a regulatory threonine residue (Thr1160 in the kinase activation loop), directly reducing insulin receptor tyrosine kinase activity (17, 18)." },
    { pmid := 43054313, year := 2026, kind := .review, polarity := .supports, note := "Hepatic diacylglycerol accumulation activates protein kinase C epsilon, which directly impairs insulin receptor signaling, thereby mechanistically linking steatosis to IR, not merely statistically (35)." },
    { pmid := 43090374, year := 2026, kind := .inVitro, polarity := .supports, note := "As an important lipid second messenger, excessive accumulation of DAG activates classic PKC isoforms (e.g., PKCβII, PKCδ, and PKCε), which induce serine-307 phosphorylation of IRS-1 (Ser307). This event competitively inhibits tyrosine phosphorylation of IRS-1, blocks PI3K/Akt signal transduction, and ultimately leads to IR [28,29]." },
    { pmid := 43090392, year := 2026, kind := .review, polarity := .supports, note := "Diacylglycerol activates PKC, which phosphorylates numerous cellular substrates, including IRS-1, calcium channels, and NF-κB subunits, inducing local insulin resistance, inflammation, oxidative stress, and calcium overload, contributing to hypertrophy and cardiac dysfunction; ceramides, for their part, induce insulin resistance by inhibiting the Akt pathway and activate the mitochondrial apoptotic pathway by increasing membrane permeability [61,62,63]." },
    { pmid := 43103987, year := 2026, kind := .review, polarity := .supports, note := "DAG accumulation represents another pathway contributing to IR by activating protein kinase C (PKC) (Fig. 2)." },
    { pmid := 43121899, year := 2026, kind := .review, polarity := .supports, note := "Diacylglycerol accumulation activates novel PKC isoforms, including hepatic PKCϵ and skeletal-muscle PKCθ, thereby inhibiting proximal insulin signaling (2, 5, 56, 57)." }
  ]

def st_isletAmyloidPolypeptideOligomerProteotoxicity_betaCellDysfunction : Statement where
  id := "st_isletAmyloidPolypeptideOligomerProteotoxicity_betaCellDysfunction"
  text := "islet amyloid polypeptide oligomer proteotoxicity lowers insulin secretion"
  claim := .effect s_isletAmyloidPolypeptideOligomerProteotoxicity .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 41428168, year := 2025, kind := .review, polarity := .supports, note := "The misfolding and aggregation of IAPP are central to pancreatic β-cell dysfunction in T2DM." },
    { pmid := 41423547, year := 2026, kind := .mechanistic, polarity := .supports, note := "Islet amyloid, formed by the aggregation of the beta cell peptide hormone islet amyloid polypeptide (IAPP), is a strong proinflammatory stimulus, triggering islet inflammation and contributing to beta cell dysfunction [11–15]." },
    { pmid := 41977193, year := 2026, kind := .review, polarity := .supports, note := "Islet amyloid polypeptide (IAPP) aggregation can induce significant proteotoxic stress in pancreatic beta cells, which can lead to beta cell apoptosis and ultimately diabetes." },
    { pmid := 42557048, year := 2026, kind := .review, polarity := .supports, note := "Further, at least under certain conditions, aggregating amylin exerts a strong pathophysiological impact on the destruction of pancreatic beta-cells in Type 2 diabetes mellitus (T2D), providing a plausible explanation for why a T2D-like disease entity is only observed in a few mammalian species." },
    { pmid := 42561020, year := 2026, kind := .inVitro, polarity := .supports, note := "Aggregation of islet amyloid polypeptide (IAPP) to form amyloid contributes to β-cell dysfunction in type 2 diabetes, yet the identity and temporal persistence of the toxic species is unresolved." },
    { pmid := 42807762, year := 2027, kind := .observational, polarity := .supports, note := "Amylin misfolding due to overproduction in diabetes produces toxic oligomers and amyloid plaques within pancreatic islets, inducing beta-cell apoptosis and decreasing insulin secretion (18, 19)." }
  ]

def st_incretinAxisDysfunction_betaCellDysfunction : Statement where
  id := "st_incretinAxisDysfunction_betaCellDysfunction"
  text := "incretin axis dysfunction lowers insulin secretion"
  claim := .effect s_incretinAxisDysfunction .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 42165732, year := 2026, kind := .review, polarity := .supports, note := "However, in T2DM, this incretin effect is diminished—particularly due to GIP resistance—leading to inadequate insulin response and hyperglycaemia." },
    { pmid := 42850024, year := 2026, kind := .observational, polarity := .supports, note := "Indeed, compromised incretin action plays a role in the development of beta-cell dysfunction and type 2 diabetes.45" }
  ]

def st_chronicHyperglycemia_diabeticRetinopathy : Statement where
  id := "st_chronicHyperglycemia_diabeticRetinopathy"
  text := "chronic hyperglycemia raises retinopathy"
  claim := .effect s_chronicHyperglycemia .pos (.phenotype p_diabeticRetinopathy)
  evidence := [
    { pmid := 29301251, year := 2018, kind := .review, polarity := .supports, note := "The trigger for developing diabetic retinopathy is diabetes-induced hyperglycemia, accompanied by leukostasis and vascular leakages." },
    { pmid := 33248932, year := 2020, kind := .review, polarity := .supports, note := "The main pathophysiology of DR is various changes caused by hyperglycemia, including the thickening of retinal capillary basement membrane, increased retinal vascular permeability, tissue ischemia, and the release of various vasoactive substances, leading to neovascularization." },
    { pmid := 42405673, year := 2026, kind := .review, polarity := .supports, note := "In the neurovascular unit, chronic hyperglycemia routes the same network into a metabolic-epigenetic amplification loop that sustains diabetic retinopathy." },
    { pmid := 42614615, year := 2026, kind := .review, polarity := .supports, note := "Chronic hyperglycemia is the initiating factor in diabetic retinopathy (DR), and its pathological effects are primarily mediated through the overactivation of four interconnected classical biochemical pathways: the polyol pathway, the hexosamine pathway, the protein kinase C (PKC) pathway, and the formation of advanced glycation end-products (AGEs) (Hussain et al., 2023; Mahajan et al., 2019) (Table 1; Figure 1, created using Gemini Nano Banana Pro)." },
    { pmid := 42669554, year := 2026, kind := .review, polarity := .supports, note := "Diabetic retinopathy (DR) remains one of the leading causes of vision loss. Its development is driven by complex interconnected pathophysiological mechanisms triggered by chronic hyperglycemia." }
  ]

def st_chronicHyperglycemia_peripheralNeuropathy : Statement where
  id := "st_chronicHyperglycemia_peripheralNeuropathy"
  text := "chronic hyperglycemia raises peripheral neuropathy"
  claim := .effect s_chronicHyperglycemia .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 20876709, year := 2010, kind := .review, polarity := .supports, note := "DSPN is a symmetrical, length-dependent sensorimotor polyneuropathy attributableto metabolic and microvessel alterations as a result of chronic hyperglycemia exposure (diabetes) and cardiovascular risk covariates." },
    { pmid := 24843457, year := 2011, kind := .review, polarity := .supports, note := "As a consequence of longstanding hyperglycemia, a downstream metabolic cascade leads to peripheral nerve injury through an increased flux of the polyol pathway, enhanced advanced glycation end-products formation, excessive release of cytokines, activation of protein kinase C and exaggerated oxidative stress, as well as other confounding factors." },
    { pmid := 42515756, year := 2026, kind := .mechanistic, polarity := .supports, note := "Persistent hyperglycemia initiates a complex cascade of metabolic and vascular abnormalities, including oxidative stress, mitochondrial dysfunction, advanced glycation end-product accumulation, and microvascular impairment, all of which contribute to peripheral nerve injury [4]." },
    { pmid := 42942085, year := 2026, kind := .review, polarity := .supports, note := "Chronic hyperglycemia is a major contributor to the pathogenesis of diabetic neuropathy by promoting oxidative stress and inflammation." }
  ]

end BioLean.Diseases.Type2Diabetes
