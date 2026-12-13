import BioLean
import BioLean.Lib.Diseases.Type2Diabetes.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_2_diabetes/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type2Diabetes

def drug_glipizide_insulinSecretion : Statement where
  id := "drug_glipizide_insulinSecretion"
  text := "glipizide raises insulin secretion by beta cells"
  claim := .effect glipizide .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 2454858, year := 1988, kind := .review, polarity := .supports, note := "The most potent second-generation drugs, glyburide and glipizide, bind to the receptor and trigger insulin release at nanomolar concentrations." }
  ]

-- drug_glimepiride_insulinSecretion: no sound quote, no statement.

def drug_glyburide_insulinSecretion : Statement where
  id := "drug_glyburide_insulinSecretion"
  text := "glyburide raises insulin secretion by beta cells"
  claim := .effect glyburide .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 28954268, year := 2017, kind := .inVitro, polarity := .supports, note := "Sulfonylureas, such as glibenclamide, are antidiabetic drugs that stimulate beta-cell insulin secretion by binding to the sulfonylureas receptors (SURs) of adenosine triphosphate-sensitive potassium channels (KATP)." },
    { pmid := 39666394, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Chronic pharmacological inhibition of KATP channel activity by slow release of glibenclamide in pellet-implanted mice causes a very similar crossover to glucose intolerance and impaired insulin secretion seen in Sur1 KO animals." },
    { pmid := 42969985, year := 2026, kind := .mechanistic, polarity := .supports, note := "The mechanism of glyburide action goes beyond the effect on pancreatic beta cells. Besides the stimulatory effect on insulin secretion, it increases peripheral insulin sensitivity, especially in muscle and adipose tissue.[910111213]" }
  ]

def drug_repaglinide_insulinSecretion : Statement where
  id := "drug_repaglinide_insulinSecretion"
  text := "repaglinide raises insulin secretion by beta cells"
  claim := .effect repaglinide .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 21437123, year := 2009, kind := .review, polarity := .supports, note := "It appears that repaglinide stimulates insulin secretion, in the presence of glucose, by binding to sites on ATP-dependent potassium channels in the beta cell, resulting in closure of the potassium channels, beta cell depolarization, opening of calcium channels, increased calcium ion flux and upregulation of insulin secretion (Figure 1)." },
    { pmid := 41011221, year := 2025, kind := .review, polarity := .supports, note := "Mechanistically, repaglinide stimulates insulin secretion by binding to and inhibiting ATP-sensitive potassium channels on the pancreatic β-cell membrane [142]." }
  ]

def drug_nateglinide_insulinSecretion : Statement where
  id := "drug_nateglinide_insulinSecretion"
  text := "nateglinide raises insulin secretion by beta cells"
  claim := .effect nateglinide .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 20865534, year := 2010, kind := .review, polarity := .supports, note := "Nateglinide and Glimepiride are a class of insulin secretagog agents that lowers blood glucose levels by stimulating insulin secretion from the pancreas." },
    { pmid := 23926410, year := 2012, kind := .observational, polarity := .supports, note := "Nateglinide is a D-phenylalanine derivative antihyperglycemic drug that stimulates early insulin secretion, and it has a shorter duration of action than sulfonylurea." },
    { pmid := 41011221, year := 2025, kind := .review, polarity := .supports, note := "As previously described for this drug class, nateglinide promotes glucose-dependent insulin secretion by targeting ATP-sensitive potassium channels on pancreatic β-cells via interaction with the SUR1 subunit [144]." }
  ]

def drug_albiglutide_glp1Receptor : Statement where
  id := "drug_albiglutide_glp1Receptor"
  text := "albiglutide raises GLP-1 receptor activity"
  claim := .effect albiglutide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 42490806, year := 2026, kind := .observational, polarity := .supports, note := "Our data suggest that albiglutide increases the force of contraction via stimulation of GLP-1R and cAMP-dependent phosphorylation in HAP." },
    { pmid := 42941702, year := 2026, kind := .review, polarity := .supports, note := "Selective GLP-1RAs, including liraglutide, semaglutide, dulaglutide, exenatide, lixisenatide, albiglutide, and efpeglenatide, primarily activate the GLP-1 receptor." }
  ]

def drug_dulaglutide_glp1Receptor : Statement where
  id := "drug_dulaglutide_glp1Receptor"
  text := "dulaglutide raises GLP-1 receptor activity"
  claim := .effect dulaglutide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 42941702, year := 2026, kind := .review, polarity := .supports, note := "Selective GLP-1RAs, including liraglutide, semaglutide, dulaglutide, exenatide, lixisenatide, albiglutide, and efpeglenatide, primarily activate the GLP-1 receptor." },
    { pmid := 42959452, year := 2026, kind := .mechanistic, polarity := .supports, note := "Dulaglutide, a blood-brain barrier (BBB)-permeant glucagon-like peptide-1 (GLP-1) receptor agonist, enhances phosphoinositide 3-kinase (PI3K)/Akt and cAMP response element-binding protein (CREB) signaling, while buntanetap reduces translation of aggregation-prone proteins such as amyloid precursor protein (APP), tau, α-synuclein, and transactive response DNA-binding protein of 43 kDa." },
    { pmid := 43142442, year := 2026, kind := .review, polarity := .supports, note := "Once-weekly agents, including Semaglutide, Tirzepatide, and Dulaglutide, achieve near-continuous GLP-1R engagement through highly optimised protraction strategies: high-affinity albumin binding, DPP-4 resistance via N-terminal Aib substitution, and in the case of Dulaglutide, Fc-mediated recycling." }
  ]

def drug_lixisenatide_glp1Receptor : Statement where
  id := "drug_lixisenatide_glp1Receptor"
  text := "lixisenatide raises GLP-1 receptor activity"
  claim := .effect lixisenatide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 42941702, year := 2026, kind := .review, polarity := .supports, note := "Selective GLP-1RAs, including liraglutide, semaglutide, dulaglutide, exenatide, lixisenatide, albiglutide, and efpeglenatide, primarily activate the GLP-1 receptor." },
    { pmid := 43116094, year := 2026, kind := .review, polarity := .supports, note := "GLP-1R activation by lixisenatide increased mitochondrial membrane potential and ATP production in a dose-dependent manner." }
  ]

def drug_semaglutide_glp1Receptor : Statement where
  id := "drug_semaglutide_glp1Receptor"
  text := "semaglutide raises GLP-1 receptor activity"
  claim := .effect semaglutide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 42792729, year := 2026, kind := .inVitro, polarity := .supports, note := "Semaglutide induced cAMP accumulation in M0- and M1-like macrophages derived from both cell lines. This response was significantly attenuated by GLP-1R antagonist exendin(9-39), supporting the presence of functional GLP-1R signaling." },
    { pmid := 42794805, year := 2026, kind := .mechanistic, polarity := .supports, note := "Semaglutide improved steatosis, fibrosis, and immune remodeling in mouse models resistant to GLP-1RA-induced weight loss, whereas endothelial Glp1r deletion or hepatic endothelial Glp1r knockdown substantially attenuated these hepatic benefits despite preserved systemic weight reduction." },
    { pmid := 42941702, year := 2026, kind := .review, polarity := .supports, note := "More recently, ex vivo experiments using isolated human ventricular cardiomyocytes reported that semaglutide reduced late sodium current and diastolic sarcoplasmic reticulum calcium leak while improving calcium transients and contractility. These effects were attenuated by GLP-1R antagonism, providing experimental evidence for a direct myocardial action, although such findings should not be interpreted as resolving the broader controversy surrounding GLP-1R localization in human ventricular tissue [63]." },
    { pmid := 43009698, year := 2026, kind := .review, polarity := .supports, note := "Although exenatide, liraglutide, dulaglutide, and semaglutide all engage the canonical GLP-1R–Gαs–cAMP–PKA/Epac pathway, differences in ligand architecture, binding kinetics, β-arrestin recruitment, receptor trafficking, and signal persistence may produce distinct patterns of desensitisation and downstream biological activity [219, 220]." }
  ]

def drug_liraglutide_glp1Receptor : Statement where
  id := "drug_liraglutide_glp1Receptor"
  text := "liraglutide raises GLP-1 receptor activity"
  claim := .effect liraglutide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 31767182, year := 2019, kind := .mechanistic, polarity := .supports, note := "In mice, liraglutide blunts hypertension induced by angiotensin II (Ang-II), an effect that is absent in GLP-1R KO mice, and is also attenuated upon pretreatment of WT mice with exendin (9–39) [640]." }
  ]

def drug_exenatide_glp1Receptor : Statement where
  id := "drug_exenatide_glp1Receptor"
  text := "exenatide raises GLP-1 receptor activity"
  claim := .effect exenatide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 43009698, year := 2026, kind := .review, polarity := .supports, note := "Although exenatide, liraglutide, dulaglutide, and semaglutide all engage the canonical GLP-1R–Gαs–cAMP–PKA/Epac pathway, differences in ligand architecture, binding kinetics, β-arrestin recruitment, receptor trafficking, and signal persistence may produce distinct patterns of desensitisation and downstream biological activity [219, 220]." }
  ]

def drug_tirzepatide_glp1Receptor : Statement where
  id := "drug_tirzepatide_glp1Receptor"
  text := "tirzepatide raises GLP-1 receptor activity"
  claim := .effect tirzepatide .pos (.activity s_glp1ReceptorEngagementIncretinMimeticTarget)
  evidence := [
    { pmid := 42794619, year := 2026, kind := .review, polarity := .supports, note := "Tirzepatide is a long-acting peptide engineered from the GIP sequence to activate both GIPR and GLP-1R." },
    { pmid := 43142442, year := 2026, kind := .review, polarity := .supports, note := "Tirzepatide is a dual agonist acting on both GLP-1 and GIP receptors, producing additive effects on insulin secretion and potentially greater glycaemic and weight outcomes." }
  ]

def drug_sitagliptin_incretinAxis : Statement where
  id := "drug_sitagliptin_incretinAxis"
  text := "sitagliptin lowers incretin axis dysfunction"
  claim := .effect sitagliptin .neg (.phenotype s_incretinAxisDysfunction)
  evidence := [
    { pmid := 42157346, year := 2026, kind := .observational, polarity := .supports, note := "DPP-4 inhibitors, including sitagliptin, vildagliptin, saxagliptin, and linagliptin, function by inhibiting the degradation of incretin hormones, particularly glucagon-like peptide-1 (GLP-1) and glucose-dependent insulinotropic polypeptide (GIP) [4]." },
    { pmid := 43093461, year := 2026, kind := .review, polarity := .supports, note := "Sitagliptin particularly inhibited hDPP-4, although microbial DPP-4 would keep breaking down incretins." }
  ]

def drug_vildagliptin_incretinAxis : Statement where
  id := "drug_vildagliptin_incretinAxis"
  text := "vildagliptin lowers incretin axis dysfunction"
  claim := .effect vildagliptin .neg (.phenotype s_incretinAxisDysfunction)
  evidence := [
    { pmid := 42157346, year := 2026, kind := .observational, polarity := .supports, note := "DPP-4 inhibitors, including sitagliptin, vildagliptin, saxagliptin, and linagliptin, function by inhibiting the degradation of incretin hormones, particularly glucagon-like peptide-1 (GLP-1) and glucose-dependent insulinotropic polypeptide (GIP) [4]." },
    { pmid := 43084057, year := 2026, kind := .mechanistic, polarity := .supports, note := "Vildagliptin achieved a systemically measurable reduction in serum DPP4 activity (p = 0.0111)." }
  ]

def drug_linagliptin_incretinAxis : Statement where
  id := "drug_linagliptin_incretinAxis"
  text := "linagliptin lowers incretin axis dysfunction"
  claim := .effect linagliptin .neg (.phenotype s_incretinAxisDysfunction)
  evidence := [
    { pmid := 43036638, year := 2026, kind := .review, polarity := .supports, note := "The antihyperglycemic activity of linagliptin results from highly selective inhibition of the DPP-4 enzyme, which prevents the rapid degradation of the endogenous incretin hormones glucagon-like peptide-1 (GLP-1) and glucose-dependent insulinotropic polypeptide (GIP)." }
  ]

def drug_alogliptin_incretinAxis : Statement where
  id := "drug_alogliptin_incretinAxis"
  text := "alogliptin lowers incretin axis dysfunction"
  claim := .effect alogliptin .neg (.phenotype s_incretinAxisDysfunction)
  evidence := [
    { pmid := 41355613, year := 2025, kind := .review, polarity := .supports, note := "The gut releases GLP‐1 into the bloodstream, but it is quickly deactivated by the enzyme DPP‐4. Medications like sitagliptin, vildagliptin, saxagliptin, and alogliptin inhibit this enzyme, thereby increasing the levels of active GLP‐1 in circulation." },
    { pmid := 43093461, year := 2026, kind := .inVitro, polarity := .supports, note := "According to both fluorescence imaging and flow cytometry, DBX-AP effectively recognized endogenous DPP-4 activity in HT-29 cells, and treatment with alogliptin (10 μM) markedly inhibited DPP-4 (Figure 13)." }
  ]

-- drug_saxagliptin_incretinAxis: no sound quote, no statement.

def drug_ertugliflozin_glucoseHomeostasis : Statement where
  id := "drug_ertugliflozin_glucoseHomeostasis"
  text := "ertugliflozin improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect ertugliflozin .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 42597194, year := 2026, kind := .observational, polarity := .supports, note := "Consistent with current clinical management guidelines for Alström syndrome, ertugliflozin demonstrated clinically meaningful reductions in fasting and postprandial glucose concentrations in two patients with AS, as documented in this longitudinal case report." }
  ]

def drug_bexagliflozin_glucoseHomeostasis : Statement where
  id := "drug_bexagliflozin_glucoseHomeostasis"
  text := "bexagliflozin improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect bexagliflozin .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 41908952, year := 2026, kind := .mechanistic, polarity := .supports, note := "Bexagliflozin induces glucosuria via SGLT2i, and available feline data suggest that the magnitude of glucosuria may increase with higher doses, with the labeled regimen (15 mg/cat) having been developed to improve glycemic control in diabetic cats (15)." },
    { pmid := 42211460, year := 2026, kind := .review, polarity := .supports, note := "Bexagliflozin significantly reduced HbA1c, fasting plasma glucose (FPG), body weight, systolic blood pressure (SBP) and diastolic blood pressure (DBP) compared with placebo." },
    { pmid := 42975136, year := 2026, kind := .review, polarity := .supports, note := "Bexagliflozin reduced glycated hemoglobin (HbA 1c ), body weight, and systolic blood pressure vs. placebo and was noninferior to sitagliptin, glimepiride, and, in one 24-week trial, dapagliflozin for HbA 1c ." }
  ]

def drug_canagliflozin_glucoseHomeostasis : Statement where
  id := "drug_canagliflozin_glucoseHomeostasis"
  text := "canagliflozin improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect canagliflozin .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 42199152, year := 2026, kind := .mechanistic, polarity := .supports, note := "Canagliflozin significantly reduced fasting blood glucose levels, increased body weight (Figure S2E,F), improved UACR (Figure 1H), creatinine and blood urea nitrogen (BUN) (Figure S2G,H), and attenuated glomerular hypertrophy, mesangial matrix deposition, and basement membrane thickening (Figure 1I)." },
    { pmid := 43093440, year := 2026, kind := .mechanistic, polarity := .supports, note := "Notably, canagliflozin exerted a rapid, robust, and sustained antihyperglycemic activity, significantly reducing blood glucose levels from the week 1 to 4, reaching similar values to the HM control (Figure 8E)." }
  ]

def drug_empagliflozin_glucoseHomeostasis : Statement where
  id := "drug_empagliflozin_glucoseHomeostasis"
  text := "empagliflozin improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect empagliflozin .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 41525167, year := 2026, kind := .observational, polarity := .supports, note := "Compared with placebo, empagliflozin lowered the mean glucose level 2.3 mmol/L (95% CI 1.3 to 3.3; P = 0.0001)." },
    { pmid := 42736822, year := 2026, kind := .observational, polarity := .supports, note := "Empagliflozin significantly reduced SUA and improved fasting plasma glucose, with a potential trend toward favorable cardiovascular outcomes." },
    { pmid := 43051472, year := 2026, kind := .observational, polarity := .supports, note := "Furthermore, empagliflozin significantly reduced body weight (P < 0.001) and HbA1c levels (P = 0.004)." }
  ]

def drug_dapagliflozin_glucoseHomeostasis : Statement where
  id := "drug_dapagliflozin_glucoseHomeostasis"
  text := "dapagliflozin improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect dapagliflozin .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 42700538, year := 2026, kind := .observational, polarity := .supports, note := "Dapagliflozin, as the first approved SGLT2i in China, inhibits the reabsorption of glucose in renal tubules and facilitates glucose excretion through urine, thereby reducing blood glucose levels continuously, stably and effectively over a long period of time in a non-insulin-dependent manner." }
  ]

def drug_sotagliflozin_glucoseHomeostasis : Statement where
  id := "drug_sotagliflozin_glucoseHomeostasis"
  text := "sotagliflozin improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect sotagliflozin .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 41551500, year := 2025, kind := .review, polarity := .supports, note := "Studies have shown that sotagliflozin, with its dual SGLT1/2 inhibition, reduces glucose in a dose-dependent manner." }
  ]

def drug_acarbose_glucoseHomeostasis : Statement where
  id := "drug_acarbose_glucoseHomeostasis"
  text := "acarbose improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect acarbose .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 42654410, year := 2026, kind := .review, polarity := .supports, note := "Acarbose is a pseudotetrasaccharide that competitively inhibits intestinal alpha-glucosidase and alpha-amylase enzymes in the brush border of the small intestinal epithelium, delaying the digestion and absorption of complex carbohydrates and disaccharides [42]." },
    { pmid := 43093440, year := 2026, kind := .mechanistic, polarity := .supports, note := "Regarding the control drugs, acarbose (Figure 8D) and pioglitazone (Figure 8F) effectively delayed the progressive elevation of blood glucose, showing significant values compared to the T2DM control group at weeks 3 and 4." }
  ]

def drug_miglitol_glucoseHomeostasis : Statement where
  id := "drug_miglitol_glucoseHomeostasis"
  text := "miglitol improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect miglitol .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 26964835, year := 2016, kind := .review, polarity := .supports, note := "A-glucosidase inhibitors, such as acarbose, miglitol and voglibose, not only decelerate the breakdown of starch into glucose in the small intestine but also decrease its bioavailability, resulting in reduced levels of glucose entering the blood stream and hence attenuated postprandial glucose excursions.365, 366, 367, 368, 369, 370" },
    { pmid := 39751859, year := 2024, kind := .review, polarity := .supports, note := "Miglitol significantly reduced daily blood glucose levels in elderly patients with T2DM [37]." },
    { pmid := 41471118, year := 2025, kind := .review, polarity := .supports, note := "Alpha-glucosidase inhibitors, such as miglitol and voglibose, act locally in the gut to delay carbohydrate absorption and are either minimally absorbed (voglibose) or absorbed and excreted unchanged (miglitol)." },
    { pmid := 42220599, year := 2026, kind := .observational, polarity := .supports, note := "Acarbose was trialed but discontinued due to gastrointestinal intolerance; miglitol 25 mg 3 times daily modestly reduced postprandial glucose excursions despite mild gastrointestinal side effects." },
    { pmid := 43042177, year := 2026, kind := .observational, polarity := .supports, note := "In July 2011, the medication was changed to miglitol (150 mg/day)—which suppresses early postprandial blood glucose spikes more effectively than voglibose—because prehemodialysis blood glucose levels over the preceding 12 months had averaged 209 ± 22.3 mg/dL (range: 160–226 mg/dL), hovering at the upper limit of the target range (< 180–200 mg/dL)." }
  ]

-- drug_insulinGlargine_insulinSignalling: no sound quote, no statement.

-- drug_insulinHuman_insulinSignalling: no sound quote, no statement.

-- drug_insulinDetemir_insulinSignalling: no sound quote, no statement.

def drug_insulinIcodec_insulinSignalling : Statement where
  id := "drug_insulinIcodec_insulinSignalling"
  text := "insulin icodec raises insulin receptor signalling"
  claim := .effect insulinIcodec .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 34413118, year := 2021, kind := .inVitro, polarity := .supports, note := "In vitro cell-based studies showed that insulin icodec activates the same dose-dependent IR-mediated signaling and metabolic responses as native human insulin (HI)." },
    { pmid := 37308751, year := 2023, kind := .observational, polarity := .supports, note := "Activation of insulin receptor-mediated signalling by icodec and the subsequent metabolic response is similar to that of native human insulin [10]." },
    { pmid := 38224978, year := 2024, kind := .inVitro, polarity := .supports, note := "In cell-based assays, icodec was a full agonist for the IR with a balanced mitogenic-to-metabolic potency ratio comparable to insulin as monitored by signaling (phosphorylation of IR, AKT/PKB, extracellular signal-regulated kinase), metabolic activity (lipogenesis and glycogen synthesis), and mitogenic activity (DNA synthesis)." }
  ]

def drug_rosiglitazone_insulinSignalling : Statement where
  id := "drug_rosiglitazone_insulinSignalling"
  text := "rosiglitazone raises insulin receptor signalling"
  claim := .effect rosiglitazone .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 42279645, year := 2026, kind := .inVitro, polarity := .supports, note := "Rosiglitazone (RGZ), a PPARγ agonist known to improve adipocyte insulin responsiveness through enhanced insulin signaling and glucose transporter type 4 (GLUT4)-mediated glucose transport [30], was used as a positive control." },
    { pmid := 42582192, year := 2026, kind := .mechanistic, polarity := .supports, note := "As a full PPARγ agonist, rosiglitazone improves insulin resistance through mechanisms involving the regulation of lipid metabolism and adiponectin secretion (21, 22); however, whether the lipid metabolism-improving effect of Sti also involves PPARγ-mediated modulation of adiponectin secretion remains to be clarified in future studies." },
    { pmid := 43092856, year := 2026, kind := .mechanistic, polarity := .supports, note := "Rosiglitazone improved insulin sensitivity without a detectable cognitive benefit." }
  ]

def drug_pioglitazone_insulinSignalling : Statement where
  id := "drug_pioglitazone_insulinSignalling"
  text := "pioglitazone raises insulin receptor signalling"
  claim := .effect pioglitazone .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 43122082, year := 2026, kind := .review, polarity := .supports, note := "Pioglitazone, a peroxisome proliferator-activated receptor gamma (PPAR-γ) agonist, improves insulin sensitivity and promotes the redistribution of ectopic fat from visceral and non-adipose tissues to subcutaneous adipose tissue." },
    { pmid := 43155985, year := 2026, kind := .review, polarity := .supports, note := "Thiazolidinediones, particularly pioglitazone, are established glucose‐lowering agents for T2D that act as selective agonists of peroxisome proliferator‐activated receptor‐γ (PPAR‐γ), thereby improving insulin sensitivity in adipose tissue, skeletal muscle, and liver and promoting a more favorable redistribution of lipid stores [71]." }
  ]

def drug_metformin_gluconeogenesis : Statement where
  id := "drug_metformin_gluconeogenesis"
  text := "metformin lowers hepatic gluconeogenesis"
  claim := .effect metformin .neg (.process s_hepaticGlucoseOverproduction)
  evidence := [
    { pmid := 11602624, year := 2001, kind := .inVitro, polarity := .supports, note := "Using a novel AMPK inhibitor, we find that AMPK activation is required for metformin's inhibitory effect on glucose production by hepatocytes." },
    { pmid := 41943980, year := 2026, kind := .review, polarity := .supports, note := "At clinically relevant doses, metformin decreases hepatic glucose production and intestinal glucose absorption while enhancing insulin sensitivity by increasing peripheral glucose uptake and utilization [7–9]." },
    { pmid := 42545322, year := 2026, kind := .review, polarity := .supports, note := "Metformin, a biguanide antidiabetic agent, exerts its primary therapeutic effect by suppressing hepatic gluconeogenesis, thereby reducing endogenous glucose production in type 2 diabetes mellitus (T2DM) [36]." },
    { pmid := 42864845, year := 2026, kind := .review, polarity := .supports, note := "Metformin acts on a number of complementary pathways, the primary one being the suppression of hepatic glucose production." },
    { pmid := 42875657, year := 2026, kind := .observational, polarity := .refutes, note := "Glucose clearance was increased with metformin in individuals with moderately controlled type 2 diabetes whereas endogenous glucose production remained unchanged." }
  ]

def drug_bromocriptine_glucoseHomeostasis : Statement where
  id := "drug_bromocriptine_glucoseHomeostasis"
  text := "bromocriptine improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect bromocriptine .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 37415177, year := 2023, kind := .review, polarity := .supports, note := "The studies demonstrated that patients who took bromocriptine treatment had significantly reduced blood glucose and BMI, which is the main cardiovascular risk factor in T2DM patients." },
    { pmid := 38863918, year := 2024, kind := .review, polarity := .supports, note := "Administration of bromocriptine-QR at a dose range of 1.6 to 4.8 mg/day as an adjunctive therapy reduced HbA1c and FBG in patients with uncontrolled type 2 diabetes mellitus (T2DM)." }
  ]

def drug_colesevelam_glucoseHomeostasis : Statement where
  id := "drug_colesevelam_glucoseHomeostasis"
  text := "colesevelam improves glucose homeostasis (lowers chronic hyperglycaemia)"
  claim := .effect colesevelam .pos (.process s_chronicHyperglycemia)
  evidence := [
    { pmid := 38551029, year := 2024, kind := .observational, polarity := .supports, note := "Colesevelam, a bile acid sequestrant approved for the treatment of hypercholesterolaemia, improves glycaemic control in type 2 diabetes." },
    { pmid := 40662045, year := 2025, kind := .review, polarity := .supports, note := "Colesevelam is a bile acid sequestrant that has dual benefits in improving lipid and glycemic control. It lowers LDL cholesterol and modestly reduces hemoglobin A1c in type 2 diabetes patients." }
  ]

def gene_GCK_insulinSecretion : Statement where
  id := "gene_GCK_insulinSecretion"
  text := "GCK raises insulin secretion by beta cells"
  claim := .effect g_gck .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 42290839, year := 2026, kind := .observational, polarity := .supports, note := "GCK is a key glucose-sensing enzyme in pancreatic beta-cells that is responsible for glucose-mediated insulin secretion. Heterozygous inactivating mutations cause a mild, lifelong hyperglycemia by raising the glucose threshold for insulin secretion, typically resulting in fasting plasma glucose levels of 99–144 mg/dL (5.5–8.0 mmol/L)." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "GCK variants shift the sigmoidal glucose-insulin secretion curve by altering glucokinase kinetics; LoF raises the glucose threshold, GoF lowers it" }
  ]

end BioLean.Diseases.Type2Diabetes
