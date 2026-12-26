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
    { pmid := 20865534, year := 2010, kind := .other, polarity := .supports, note := "Nateglinide and Glimepiride are a class of insulin secretagog agents that lowers blood glucose levels by stimulating insulin secretion from the pancreas." },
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
    { pmid := 42794805, year := 2026, kind := .review, polarity := .supports, note := "Semaglutide improved steatosis, fibrosis, and immune remodeling in mouse models resistant to GLP-1RA-induced weight loss, whereas endothelial Glp1r deletion or hepatic endothelial Glp1r knockdown substantially attenuated these hepatic benefits despite preserved systemic weight reduction." },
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
  text := "ertugliflozin lowers chronic hyperglycemia"
  claim := .effect ertugliflozin .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 42597194, year := 2026, kind := .observational, polarity := .supports, note := "Consistent with current clinical management guidelines for Alström syndrome, ertugliflozin demonstrated clinically meaningful reductions in fasting and postprandial glucose concentrations in two patients with AS, as documented in this longitudinal case report." }
  ]

def drug_bexagliflozin_glucoseHomeostasis : Statement where
  id := "drug_bexagliflozin_glucoseHomeostasis"
  text := "bexagliflozin lowers chronic hyperglycemia"
  claim := .effect bexagliflozin .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 41908952, year := 2026, kind := .mechanistic, polarity := .supports, note := "Bexagliflozin induces glucosuria via SGLT2i, and available feline data suggest that the magnitude of glucosuria may increase with higher doses, with the labeled regimen (15 mg/cat) having been developed to improve glycemic control in diabetic cats (15)." },
    { pmid := 42211460, year := 2026, kind := .review, polarity := .supports, note := "Bexagliflozin significantly reduced HbA1c, fasting plasma glucose (FPG), body weight, systolic blood pressure (SBP) and diastolic blood pressure (DBP) compared with placebo." },
    { pmid := 42975136, year := 2026, kind := .review, polarity := .supports, note := "Bexagliflozin reduced glycated hemoglobin (HbA 1c ), body weight, and systolic blood pressure vs. placebo and was noninferior to sitagliptin, glimepiride, and, in one 24-week trial, dapagliflozin for HbA 1c ." }
  ]

def drug_canagliflozin_glucoseHomeostasis : Statement where
  id := "drug_canagliflozin_glucoseHomeostasis"
  text := "canagliflozin lowers chronic hyperglycemia"
  claim := .effect canagliflozin .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 42199152, year := 2026, kind := .mechanistic, polarity := .supports, note := "Canagliflozin significantly reduced fasting blood glucose levels, increased body weight (Figure S2E,F), improved UACR (Figure 1H), creatinine and blood urea nitrogen (BUN) (Figure S2G,H), and attenuated glomerular hypertrophy, mesangial matrix deposition, and basement membrane thickening (Figure 1I)." },
    { pmid := 43093440, year := 2026, kind := .mechanistic, polarity := .supports, note := "Notably, canagliflozin exerted a rapid, robust, and sustained antihyperglycemic activity, significantly reducing blood glucose levels from the week 1 to 4, reaching similar values to the HM control (Figure 8E)." }
  ]

def drug_empagliflozin_glucoseHomeostasis : Statement where
  id := "drug_empagliflozin_glucoseHomeostasis"
  text := "empagliflozin lowers chronic hyperglycemia"
  claim := .effect empagliflozin .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 41525167, year := 2026, kind := .observational, polarity := .supports, note := "Compared with placebo, empagliflozin lowered the mean glucose level 2.3 mmol/L (95% CI 1.3 to 3.3; P = 0.0001)." },
    { pmid := 42736822, year := 2026, kind := .observational, polarity := .supports, note := "Empagliflozin significantly reduced SUA and improved fasting plasma glucose, with a potential trend toward favorable cardiovascular outcomes." },
    { pmid := 43051472, year := 2026, kind := .observational, polarity := .supports, note := "Furthermore, empagliflozin significantly reduced body weight (P < 0.001) and HbA1c levels (P = 0.004)." }
  ]

def drug_dapagliflozin_glucoseHomeostasis : Statement where
  id := "drug_dapagliflozin_glucoseHomeostasis"
  text := "dapagliflozin lowers chronic hyperglycemia"
  claim := .effect dapagliflozin .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 42700538, year := 2026, kind := .observational, polarity := .supports, note := "Dapagliflozin, as the first approved SGLT2i in China, inhibits the reabsorption of glucose in renal tubules and facilitates glucose excretion through urine, thereby reducing blood glucose levels continuously, stably and effectively over a long period of time in a non-insulin-dependent manner." }
  ]

def drug_sotagliflozin_glucoseHomeostasis : Statement where
  id := "drug_sotagliflozin_glucoseHomeostasis"
  text := "sotagliflozin lowers chronic hyperglycemia"
  claim := .effect sotagliflozin .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 41551500, year := 2025, kind := .review, polarity := .supports, note := "Studies have shown that sotagliflozin, with its dual SGLT1/2 inhibition, reduces glucose in a dose-dependent manner." }
  ]

def drug_acarbose_glucoseHomeostasis : Statement where
  id := "drug_acarbose_glucoseHomeostasis"
  text := "acarbose lowers chronic hyperglycemia"
  claim := .effect acarbose .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 42654410, year := 2026, kind := .review, polarity := .supports, note := "Acarbose is a pseudotetrasaccharide that competitively inhibits intestinal alpha-glucosidase and alpha-amylase enzymes in the brush border of the small intestinal epithelium, delaying the digestion and absorption of complex carbohydrates and disaccharides [42]." },
    { pmid := 43093440, year := 2026, kind := .mechanistic, polarity := .supports, note := "Regarding the control drugs, acarbose (Figure 8D) and pioglitazone (Figure 8F) effectively delayed the progressive elevation of blood glucose, showing significant values compared to the T2DM control group at weeks 3 and 4." }
  ]

def drug_miglitol_glucoseHomeostasis : Statement where
  id := "drug_miglitol_glucoseHomeostasis"
  text := "miglitol lowers chronic hyperglycemia"
  claim := .effect miglitol .neg (.phenotype s_chronicHyperglycemia)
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
    { pmid := 38224978, year := 2024, kind := .review, polarity := .supports, note := "In cell-based assays, icodec was a full agonist for the IR with a balanced mitogenic-to-metabolic potency ratio comparable to insulin as monitored by signaling (phosphorylation of IR, AKT/PKB, extracellular signal-regulated kinase), metabolic activity (lipogenesis and glycogen synthesis), and mitogenic activity (DNA synthesis)." }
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
  text := "bromocriptine lowers chronic hyperglycemia"
  claim := .effect bromocriptine .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 37415177, year := 2023, kind := .review, polarity := .supports, note := "The studies demonstrated that patients who took bromocriptine treatment had significantly reduced blood glucose and BMI, which is the main cardiovascular risk factor in T2DM patients." },
    { pmid := 38863918, year := 2024, kind := .review, polarity := .supports, note := "Administration of bromocriptine-QR at a dose range of 1.6 to 4.8 mg/day as an adjunctive therapy reduced HbA1c and FBG in patients with uncontrolled type 2 diabetes mellitus (T2DM)." }
  ]

def drug_colesevelam_glucoseHomeostasis : Statement where
  id := "drug_colesevelam_glucoseHomeostasis"
  text := "colesevelam lowers chronic hyperglycemia"
  claim := .effect colesevelam .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 38551029, year := 2024, kind := .observational, polarity := .supports, note := "Colesevelam, a bile acid sequestrant approved for the treatment of hypercholesterolaemia, improves glycaemic control in type 2 diabetes." },
    { pmid := 38551029, year := 2024, kind := .observational, polarity := .refutes, note := "Single-dose colesevelam had no effect on postprandial concentrations of glucose (P = .786), C-peptide (P = .440), or GLP-1 (P = .729), and exendin(9-39)NH2 administration revealed no GLP-1-mediated effects of colesevelam." },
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

def gene_ABCC8_insulinSecretion : Statement where
  id := "gene_ABCC8_insulinSecretion"
  text := "ABCC8 lowers insulin secretion by beta cells"
  claim := .effect g_abcc8 .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 42220599, year := 2026, kind := .observational, polarity := .supports, note := "Inactivating (loss-of-function) variants in ABCC8 (often biallelic) are a leading cause of neonatal-onset hyperinsulinemic hypoglycemia [3]. Conversely, activating (gain-of-function) ABCC8 variants impair insulin secretion and can cause diabetes, including neonatal or young-onset monogenic diabetes [2]." },
    { pmid := 42784030, year := 2026, kind := .observational, polarity := .supports, note := "Loss-of-function mutations in ABCC8 disrupt this regulatory pathway by two principal mechanisms. One mechanism involves impaired SUR1 synthesis, maturation, or trafficking, leading to reduced K-ATP channel surface expression. The second results from disruption in MgADP-dependent channel activation, causing an inappropriate closure of the K-ATP channel despite low glucose levels and consequently unregulated insulin secretion." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "ABCC8 GoF prevents ATP-induced KATP closure, abolishing depolarisation; LoF causes persistent KATP closure and constitutive secretion (congenital HI); distinct from neonatal DM mechanism93,138" },
    { pmid := 43027385, year := 2026, kind := .review, polarity := .supports, note := "In contrast to gain-of-function variants that cause neonatal diabetes, loss-of-function variants in ABCC8 or KCNJ11 result in inactivation of the β-cell KATP channel, preventing normal channel opening during hypoglycaemia [11,12,13]. The consequent reduction in potassium efflux leads to persistent β-cell membrane depolarization, constitutive activation of voltage-dependent calcium channels, sustained intracellular calcium influx, and inappropriate insulin secretion despite low plasma glucose concentrations [11,12]." }
  ]

def gene_ACSL1_adipocyteFattyAcidUptake : Statement where
  id := "gene_ACSL1_adipocyteFattyAcidUptake"
  text := "ACSL1 raises fatty acid uptake into adipocytes"
  claim := .effect g_acsl1 .pos (.phenotype s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1)
  evidence := [
    { pmid := 23024797, year := 2012, kind := .inVitro, polarity := .refutes, note := "Knockdown of ACSL1 in 3T3-L1 adipocytes did not effect fatty acid uptake rate, but increased basal lipolysis [27], while adipocyte-specific knock-out of ACSL1 reduced beta-oxidation rates [28]." }
  ]

def gene_ADCY5_insulinSecretion : Statement where
  id := "gene_ADCY5_insulinSecretion"
  text := "ADCY5 raises insulin secretion by beta cells"
  claim := .effect g_adcy5 .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 24740569, year := 2014, kind := .inVitro, polarity := .supports, note := "Next, we demonstrate that ADCY5 is indispensable for coupling glucose, but not GLP-1, to insulin secretion in human islets." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "ADCY5 variants reduce cAMP generation in β-cells downstream of GLP-1R and glucose sensing, attenuating PKA-mediated amplification of insulin exocytosis" }
  ]

def gene_AKT2_insulinSignalling : Statement where
  id := "gene_AKT2_insulinSignalling"
  text := "AKT2 raises insulin receptor signalling"
  claim := .effect g_akt2 .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 28431241, year := 2017, kind := .review, polarity := .supports, note := "With some partial redundancy from AKT1, AKT2 appears to be the dominant functional isoform in these tissues for the response to insulin. As such, Akt2 knockout mice exhibit insulin resistance and glucose intolerance and have type-2 diabetes (Cho et al., 2001a; Garofalo et al., 2003)." },
    { pmid := 42273841, year := 2026, kind := .review, polarity := .supports, note := "Loss of Akt2 impairs insulin‐stimulated glucose uptake in skeletal muscle and adipose tissue, leading to systemic insulin intolerance." },
    { pmid := 42417559, year := 2026, kind := .mechanistic, polarity := .supports, note := "Loss of AKT2 in adipose tissue impaired insulin signalling, including reduced pAS160 Thr649 , and markedly decreased insulin-stimulated glucose uptake (~2-3 fold reduction in F-AKT2KO vs F-Control, p < 0.001, n = 7-11), resulting in systemic insulin resistance." }
  ]

def gene_ENPP1_insulinSignalling : Statement where
  id := "gene_ENPP1_insulinSignalling"
  text := "ENPP1 lowers insulin receptor signalling"
  claim := .effect g_enpp1 .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 7830796, year := 1995, kind := .inVitro, polarity := .supports, note := "In addition, overexpression of PC-1 in transfected cultured cells reduces insulin-stimulated tyrosine kinase activity." },
    { pmid := 17849011, year := 2007, kind := .inVitro, polarity := .supports, note := "As expected, insulin receptor phosphorylation was significantly decreased in the cells over-expressing human ENPP1 (Figure 4, Panel A)." }
  ]

def gene_FBXW7_mitochondrialDysfunction : Statement where
  id := "gene_FBXW7_mitochondrialDysfunction"
  text := "FBXW7 lowers mitochondrial dysfunction"
  claim := .effect g_fbxw7 .neg (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)
  evidence := [
    { pmid := 36427396, year := 2022, kind := .inVitro, polarity := .supports, note := "Furthermore, FBXW7 rescued downregulated NAD+ levels and ameliorated mitochondrial dysfunction, thereby reducing superoxide production under hyperglycemic conditions." },
    { pmid := 40239332, year := 2025, kind := .inVitro, polarity := .supports, note := "However, overexpression of FBXW7 can activate mitophagy, improve autophagic flux, and alleviate ferroptosis." }
  ]

def gene_FGFR4_glucoseHomeostasis : Statement where
  id := "gene_FGFR4_glucoseHomeostasis"
  text := "FGFR4 lowers chronic hyperglycemia"
  claim := .effect g_fgfr4 .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 17664243, year := 2007, kind := .mechanistic, polarity := .supports, note := "Results FGFR4-deficient mice on a normal diet exhibited features of metabolic syndrome that include increased mass of white adipose tissue, hyperlipidemia, glucose intolerance, and insulin resistance, in addition to hypercholesterolemia." },
    { pmid := 17664243, year := 2007, kind := .mechanistic, polarity := .refutes, note := "Restoration of FGFR4, specifically in hepatocytes of FGFR4-deficient mice, decreased plasma lipid levels and restored the high-fat diet-induced fatty liver but failed to restore glucose tolerance and sensitivity to insulin." },
    { pmid := 20157585, year := 2009, kind := .review, polarity := .supports, note := "For example, FGFR4-deficient mice that were fed a regular diet displayed hyper-lipidemia, glucose intolerance and insulin resistance as well as increased weight gain compared with wild type litter mates." },
    { pmid := 20157585, year := 2009, kind := .review, polarity := .refutes, note := "However, the ability to reduce plasma glucose levels and to improve glucose tolerance has been lost with FGF19dCTD, suggesting a limited contribution from direct activation of FGFR4 toward glucose regulation." },
    { pmid := 25204652, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Here, we show that FGFR4 deficiency in mice leads to improvement in glucose metabolism, insulin sensitivity, and reduction in body weight under high fat conditions." }
  ]

def gene_GCKR_glucoseHomeostasis : Statement where
  id := "gene_GCKR_glucoseHomeostasis"
  text := "GCKR raises chronic hyperglycemia"
  claim := .effect g_gckr .pos (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 41150798, year := 2025, kind := .review, polarity := .supports, note := "Under fasting or hypoglycemic conditions, GKRP binds GCK and sequesters it in the nucleus, limiting the conversion of glucose to glucose-6-phosphate and thereby increasing blood glucose levels." },
    { pmid := 42309256, year := 2026, kind := .mechanistic, polarity := .supports, note := "Recently, the Agius lab generated a germline knock-in mouse model expressing the murine equivalent of the human GKRP P446L variant [24]. These mice exhibit reduced postprandial blood glucose and insulin levels, along with elevated serum cholesterol and hepatic TAG content." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "The GCKR locus harbours a common variant (Pro446Leu) that simultaneously lowers fasting glucose and raises plasma triglycerides through allele-specific effects on glucokinase nuclear retention and hepatic de novo lipogenesis73–77." }
  ]

def gene_GRB10_insulinSignalling : Statement where
  id := "gene_GRB10_insulinSignalling"
  text := "GRB10 lowers insulin receptor signalling"
  claim := .effect g_grb10 .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 41705230, year := 2025, kind := .review, polarity := .supports, note := "Grb10 is an intracellular adaptor protein that can directly bind to multiple growth factor receptors, including the insulin receptor and the insulin-like growth factor-1 (IGF-1) receptor, and negatively regulate their actions (92)." },
    { pmid := 42589246, year := 2026, kind := .review, polarity := .supports, note := "Moreover, Grb10, a protein stabilized by mTORC1, further impairs signaling by blocking the IR–IRS-1 interaction in vitro, exacerbating insulin resistance [113,114]." }
  ]

def gene_GRB14_insulinSignalling : Statement where
  id := "gene_GRB14_insulinSignalling"
  text := "GRB14 lowers insulin receptor signalling"
  claim := .effect g_grb14 .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 38202781, year := 2023, kind := .other, polarity := .supports, note := "The Grb14 gene displays significant variations in T2DM, and its gene product is known to inhibit the function of the insulin receptor (IR) by directly binding to the tyrosine kinase domain." },
    { pmid := 39343875, year := 2024, kind := .mechanistic, polarity := .supports, note := "Each can interact with the insulin receptor and other receptor tyrosine kinases, where Grb10 and Grb14 inhibit insulin receptor activity." },
    { pmid := 40141412, year := 2025, kind := .review, polarity := .supports, note := "It has been reported that Grb10 and Grb14 inhibit IR and IGF1R activity and restrict substrate availability to active receptors [102,103]." }
  ]

def gene_HNF1A_insulinSecretion : Statement where
  id := "gene_HNF1A_insulinSecretion"
  text := "HNF1A raises insulin secretion by beta cells"
  claim := .effect g_hnf1a .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 35328643, year := 2022, kind := .review, polarity := .supports, note := "Hnf1a-null mice showed impaired insulin secretion and subsequent hyperglycemia, suggesting that HNF1A was involved in insulin secretion in mouse beta cells [42,60]." },
    { pmid := 42100870, year := 2026, kind := .mechanistic, polarity := .supports, note := "In contrast to the insulin response observed during oral challenge, intraperitoneal stimulation revealed a significant defect in acute insulin secretion at 15 minutes in Hnf1a+/Δe4-10 mice compared with controls (Figure 4E)." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "HNF1A haploinsufficiency impairs β-cell identity gene transcription including FXYD2, reducing electrophysiological competence and insulin exocytosis" }
  ]

def gene_HNF4A_insulinSecretion : Statement where
  id := "gene_HNF4A_insulinSecretion"
  text := "HNF4A raises insulin secretion by beta cells"
  claim := .effect g_hnf4a .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 12235114, year := 2002, kind := .observational, polarity := .supports, note := "Mutations in the genes encoding hepatocyte nuclear factor 4alpha (HNF-4alpha) and HNF-1alpha impair insulin secretion and cause maturity onset diabetes of the young (MODY)." },
    { pmid := 37711893, year := 2023, kind := .mechanistic, polarity := .supports, note := "Previous studies found that complete deletion of HNF4A in mice leads to early embryonic death, and specific deletion of HNF4A in mouse pancreatic β cells does not cause diabetes phenotype, despite impaired glucose-stimulated insulin secretion (GSIS) (27, 28)." },
    { pmid := 40954556, year := 2025, kind := .observational, polarity := .supports, note := "Mutations in hepatic nuclear factor 4A (HNF4A), the gene encoding this protein, result in reduced insulin secretory responses to glucose at glucose levels above 7mmol/L and the absence of the priming effect of glucose on insulin secretion." }
  ]

def gene_IGF1R_insulinSignalling : Statement where
  id := "gene_IGF1R_insulinSignalling"
  text := "IGF1R lowers insulin receptor signalling"
  claim := .effect g_igf1r .neg (.process s_insulinResistance)
  evidence := [
    { pmid := 11872675, year := 2002, kind := .inVitro, polarity := .supports, note := "Upon insulin stimulation, tyrosine phosphorylation of (insulin receptor substrate-1) IRS-1 was much higher in IGF-IR(-/-) brown adipocytes, although IRS-1 protein content was reduced." },
    { pmid := 21677284, year := 2011, kind := .inVitro, polarity := .supports, note := "Complementary studies in human umbilical vein EC in which IGF-1R was reduced using siRNA confirmed that reducing IGF-1R has favorable effects on NO bioavailability and EC insulin sensitivity." },
    { pmid := 41402425, year := 2025, kind := .mechanistic, polarity := .refutes, note := "worsened glucose tolerance and insulin resistance emerges in older Igf1r+/− mice" },
    { pmid := 41767371, year := 2026, kind := .review, polarity := .refutes, note := "Mechanistically, teprotumumab-induced IGF-1R blockade disrupts glucose homeostasis by enhancing growth hormone-mediated insulin resistance and impairing insulin signaling through internalization of IGF-1R/insulin receptor hybrid complexes." }
  ]

-- gene_IL12B_adiposeInflammation: no sound quote, no statement.

def gene_INHBB_insulinSecretion : Statement where
  id := "gene_INHBB_insulinSecretion"
  text := "INHBB lowers insulin secretion by beta cells"
  claim := .effect g_inhbb .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 19273500, year := 2009, kind := .review, polarity := .supports, note := "Moreover, activin B KO mice have hyperinsulinemia consistent with activin B negatively regulating insulin production and secretion in β-cells (Bertolino et al. 2008)." },
    { pmid := 25161195, year := 2014, kind := .mechanistic, polarity := .supports, note := "Pancreatic islets from Alk7 knock-out mice show enhanced glucose-stimulated insulin secretion (Bertolino et al., 2008), a phenotype that is also present in islets from mutant mice lacking the ALK7 ligand activin B (Wu et al., 2014)." },
    { pmid := 40208114, year := 2025, kind := .review, polarity := .supports, note := "It is, therefore, notable that activin B-deficient mice (Inhbb KOs) also show hyperinsulinemia (38), at least on some genetic backgrounds (39). Thus, activin B signaling via ALK7 in the pancreas may be important for inhibiting basal and glucose-dependent insulin secretion (40)." },
    { pmid := 40246973, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Activin B increases insulin secretion despite enhancing insulin sensitivity." }
  ]

def gene_INS_insulinSignalling : Statement where
  id := "gene_INS_insulinSignalling"
  text := "INS raises insulin receptor signalling"
  claim := .effect g_ins .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 42844349, year := 2026, kind := .review, polarity := .supports, note := "At the plasma membrane, insulin binds to and activates IR, triggering two major signaling pathways: the PI3K–AKT pathway and the MAPK–ERK pathway, which regulate metabolism as well as cell growth and proliferation." },
    { pmid := 42991033, year := 2026, kind := .review, polarity := .supports, note := "The process is initiated when insulin binds to its receptor, a transmembrane tyrosine kinase, leading to receptor autophosphorylation and activation of downstream signaling pathways (12)." }
  ]

def gene_IRS1_insulinSignalling : Statement where
  id := "gene_IRS1_insulinSignalling"
  text := "IRS1 raises insulin receptor signalling"
  claim := .effect g_irs1 .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 28431241, year := 2017, kind := .review, polarity := .supports, note := "Much of this regulation has been attributed to mTORC1-dependent degradation of the insulin receptor substrates (IRS) IRS1 and IRS2, which serve as scaffolding adaptors linking the insulin and IGF1 receptors to PI3K-AKT activation." },
    { pmid := 30065258, year := 2018, kind := .review, polarity := .supports, note := "In particular, TNF receptor superfamily member 1A and Toll-like receptor 4 block insulin signalling through Janus kinase activation, which causes serine phosphorylation of insulin receptor substrate 1 and 2, contributing to insulin resistance281–283." },
    { pmid := 42838449, year := 2026, kind := .inVitro, polarity := .supports, note := "In Irs1YnF MEFs, activating phosphorylation of AKT by insulin (both S473 and T308) was significantly reduced (Supplemental Fig. 4D–F)." },
    { pmid := 42941233, year := 2026, kind := .review, polarity := .supports, note := "The downstream kinase cascade serine-phosphorylates IRS-1, producing the insulin resistance that drives theca-cell androgen excess" },
    { pmid := 43054313, year := 2026, kind := .review, polarity := .supports, note := "Critically, these four modules do not act as independent, parallel insults: they converge on a shared final pathway, inhibitory serine phosphorylation of IRS-1 and IRS-2 (e.g., at Ser307, Ser312), which uncouples IRS from the insulin receptor and from PI3K regardless of which upstream module initiated the phosphorylation event (22)." }
  ]

def gene_IRS2_insulinSignalling : Statement where
  id := "gene_IRS2_insulinSignalling"
  text := "IRS2 raises insulin receptor signalling"
  claim := .effect g_irs2 .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 9495343, year := 1998, kind := .mechanistic, polarity := .supports, note := "Here we show that disruption of IRS-2 impairs both peripheral insulin signalling and pancreatic beta-cell function." },
    { pmid := 35021057, year := 2022, kind := .review, polarity := .supports, note := "Neutrophil elastase can be released and taken up into hepatocytes (Talukdar et al., 2012), promoting intracellular degradation of insulin receptor substrate 2 (IRS-2) and thus potentiating hepatocyte IR." },
    { pmid := 42838449, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mice lacking IRS2:PI3K binding were insulin resistant and severely glucose intolerant due to β-cell failure." }
  ]

def gene_KCNJ11_insulinSecretion : Statement where
  id := "gene_KCNJ11_insulinSecretion"
  text := "KCNJ11 lowers insulin secretion by beta cells"
  claim := .effect g_kcnj11 .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 41189737, year := 2025, kind := .inVitro, polarity := .supports, note := "For example, the E23K variant in human KCNJ11, which causes an even smaller shift in ATP sensitivity than that observed here, is associated with an increased risk of T2D (Gloyn et al., 2003). Mice carrying the K variant at residue 23 also show impaired glucose-stimulated insulin secretion, particularly at threshold levels of glucose (5–7 mmol/L) (Sachse et al., 2021)." },
    { pmid := 42159583, year := 2026, kind := .mechanistic, polarity := .supports, note := "Conversely, GOF mutations in Kir6.2 and SUR1 channels cause neonatal diabetes mellitus (NDM) (Koster et al., 2000; Gloyn et al., 2004; Gloyn et al., 2006; Babenko et al., 2006; Vaxillaire et al., 2007; Remedi et al., 2009) as a result of pancreatic KATP channel overactivity and suppression of insulin secretion, but in severe cases (termed DEND), Neonatal Diabetes is associated with Developmental delay and Epilepsy, which can include profound muscle weakness (Gloyn et al., 2004)." },
    { pmid := 42220860, year := 2026, kind := .observational, polarity := .supports, note := "The KCNJ11 gene encodes the Kir6.2 pore-forming subunit of the KATP​ channel [4]. These variants lead to persistent opening of the KATP​ channel in pancreatic β-cells, preventing membrane depolarization and inhibiting insulin secretion [13]." },
    { pmid := 42487939, year := 2026, kind := .observational, polarity := .supports, note := "Mechanistically, the E23K variant is associated with decreased ATP sensitivity of the Kir6.2 subunit, leading to altered KATP gating and, consequently, impaired glucose-stimulated insulin secretion (17, 18)." },
    { pmid := 43027385, year := 2026, kind := .review, polarity := .supports, note := "In contrast to gain-of-function variants that cause neonatal diabetes, loss-of-function variants in ABCC8 or KCNJ11 result in inactivation of the β-cell KATP channel, preventing normal channel opening during hypoglycaemia [11,12,13]. The consequent reduction in potassium efflux leads to persistent β-cell membrane depolarization, constitutive activation of voltage-dependent calcium channels, sustained intracellular calcium influx, and inappropriate insulin secretion despite low plasma glucose concentrations [11,12]." }
  ]

def gene_LEPR_glucoseHomeostasis : Statement where
  id := "gene_LEPR_glucoseHomeostasis"
  text := "LEPR lowers chronic hyperglycemia"
  claim := .effect g_lepr .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 18258679, year := 2008, kind := .mechanistic, polarity := .supports, note := "Lepr KO(VMH) mice were hyperinsulinemic from the age of weaning and eventually developed overt glucose intolerance." },
    { pmid := 43025603, year := 2026, kind := .mechanistic, polarity := .supports, note := "To address this, we analyzed heterozygous leptin receptor mutant (db/+) mice at 6 and 12 months of age using metabolic, behavioral, biochemical, neuropathological, and transcriptomic approaches. Young db/+ mice were comparable to controls, whereas aged db/+ mice developed obesity, impaired glucose tolerance, and insulin resistance, accompanied by deficits in spatial learning and motor coordination." }
  ]

-- gene_LPL_adiposeInflammation: no sound quote, no statement.

def gene_MTNR1B_insulinSecretion : Statement where
  id := "gene_MTNR1B_insulinSecretion"
  text := "MTNR1B lowers insulin secretion by beta cells"
  claim := .effect g_mtnr1b .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 19060908, year := 2009, kind := .observational, polarity := .supports, note := "Thus, in a situation where expression of MTNR1B is increased, it could be anticipated that cellular cAMP levels will be lower. Hence, the potentiating effect that this nucleotide exerts on insulin secretion, via both protein kinase A-dependent and -independent mechanisms, would be diminished, leading to impaired insulin secretion." },
    { pmid := 27185156, year := 2016, kind := .observational, polarity := .supports, note := "Here, we demonstrate increased MTNR1B expression in human islets from risk G-allele carriers, which likely leads to a reduction in insulin release, increasing T2D risk." }
  ]

def gene_NKX61_glucoseHomeostasis : Statement where
  id := "gene_NKX61_glucoseHomeostasis"
  text := "NKX6-1 lowers chronic hyperglycemia"
  claim := .effect g_nkx61 .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 15883383, year := 2005, kind := .inVitro, polarity := .supports, note := "RNAi-mediated suppression of Nkx6.1 expression in class 3 cells also caused a decrease in GSIS from 13.9- to 3.7-fold, whereas suppression of Pdx1 reduced absolute amounts of insulin secretion without affecting fold response." },
    { pmid := 18347054, year := 2008, kind := .inVitro, polarity := .supports, note := "Overexpression of Nkx6.1 in rat islets caused a clear enhancement of glucose-stimulated insulin secretion (GSIS), whereas overexpression of Nkx6.1 in human islets caused an increase in the level of [(3)H]thymidine incorporation that was twice the control level, along with complete retention of GSIS." },
    { pmid := 24706823, year := 2014, kind := .inVitro, polarity := .supports, note := "We have previously reported that overexpression of the homeodomain transcription factor NK6 homeobox 1 (Nkx6.1) in rat pancreatic islets induces β-cell proliferation and enhances glucose-stimulated insulin secretion, but the pathway by which Nkx6.1 activates β-cell expansion has not been defined." },
    { pmid := 33711989, year := 2021, kind := .observational, polarity := .supports, note := "The gene regulatory network controlled by transcription factor NKX6.1 is also necessary to maintain the function and identity of mature β cells [10, 11], and the overexpression of Nkx6.1 in adult mouse β cells of mice resulted in elevated glucose stimulated insulin secretion (GSIS) [10], yet the inactivation of Nkx6.1 could lead to a decrease in insulin secretion, causing diabetes [11]." },
    { pmid := 36639413, year := 2023, kind := .inVitro, polarity := .refutes, note := "INS-1E Nkx6.1-/- cells exhibited unchanged glucose-stimulated insulin secretion (GSIS), moderately decreased phosphorylating/non-phosphorylating respiration ratios at high glucose; unchanged but delayed ATP-elevation responses to glucose; delayed uptake of fluorescent glucose analog, but slightly improved cytosolic Ca 2+ -oscillations, induced by glucose; despite approximately halved Glut2, Pcx, Ero1lb, and Slc30a8 expression, and reduced nuclear receptors Nr4a1 and Nr4a3." }
  ]

-- gene_PDE3A_incretinAxis: no sound quote, no statement.

-- gene_PGM1_gluconeogenesis: no sound quote, no statement.

def gene_PIM3_insulinSecretion : Statement where
  id := "gene_PIM3_insulinSecretion"
  text := "PIM3 lowers insulin secretion by beta cells"
  claim := .effect g_pim3 .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 21099329, year := 2010, kind := .inVitro, polarity := .supports, note := "Perturbation of Pim3 function resulted in enhanced glucose-stimulated insulin secretion, both in MIN6 cells and in isolated islets from Pim3-/- mice, where the augmentation was specifically seen in the second phase of secretion." },
    { pmid := 37162190, year := 2023, kind := .mechanistic, polarity := .supports, note := "Pim3 encodes a kinase that is a negative regulator of insulin secretion (Vlacich et al., 2010)." }
  ]

-- gene_PNPLA3_adiposeInflammation: no sound quote, no statement.

def gene_PPARG_glucoseHomeostasis : Statement where
  id := "gene_PPARG_glucoseHomeostasis"
  text := "PPARG lowers chronic hyperglycemia"
  claim := .effect g_pparg .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 10622252, year := 1999, kind := .observational, polarity := .supports, note := "Our findings represent the first germline loss-of-function mutations in PPARgamma and provide compelling genetic evidence that this receptor is important in the control of insulin sensitivity, glucose homeostasis and blood pressure in man." },
    { pmid := 23652116, year := 2013, kind := .review, polarity := .supports, note := "However, results from in vivo studies have been conflicting, with one study showing alterations in beta-cell mass but no change in glucose homeostasis in mice lacking PPARγ in their beta cells and a more recent study showing that loss of PPARγ in the whole pancreas results in hyperglycemia with impaired GSIS60,61." },
    { pmid := 39676812, year := 2024, kind := .observational, polarity := .supports, note := "Pioglitazone, a PPARG agonist, effectively improved the patient’s glycemic and blood pressure control." },
    { pmid := 43080420, year := 2026, kind := .other, polarity := .supports, note := "Peroxisome proliferator-activated receptor γ (PPARγ) agonists are capable of lowering blood glucose through diverse signaling pathways, while also ameliorating insulin resistance in T2DM and maintaining glucolipid metabolic homeostasis." }
  ]

-- gene_PTPN22_adiposeInflammation: no sound quote, no statement.

def gene_RFX6_insulinSecretion : Statement where
  id := "gene_RFX6_insulinSecretion"
  text := "RFX6 raises insulin secretion by beta cells"
  claim := .effect g_rfx6 .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 25497100, year := 2014, kind := .inVitro, polarity := .supports, note := "Knockdown of RFX6 causes downregulation of Ca(2+)-channel genes resulting in the reduction in L-type Ca(2+)-channel activity that leads to suppression of depolarization-evoked insulin exocytosis." },
    { pmid := 41422049, year := 2025, kind := .review, polarity := .supports, note := "Piccand et al. suggested that RFX6 deficiency in adult β-cells causes glucose intolerance, impaired β-cell glucose sensing, and defective insulin secretion [15]." }
  ]

def gene_SLC30A8_insulinSecretion : Statement where
  id := "gene_SLC30A8_insulinSecretion"
  text := "SLC30A8 raises insulin secretion by beta cells"
  claim := .effect g_slc30a8 .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 16984975, year := 2006, kind := .inVitro, polarity := .supports, note := "Furthermore, ZnT-8-overexpressing cells display enhanced glucose-stimulated insulin secretion compared with control cells, only for a high glucose challenge, i.e. >10 mM glucose." },
    { pmid := 42033606, year := 2026, kind := .review, polarity := .supports, note := "ZnT8 loss of function impairs insulin crystallization and secretion and increases hepatic insulin clearance by reducing Zn-mediated inhibition of insulin degradation." },
    { pmid := 42553224, year := 2026, kind := .review, polarity := .supports, note := "There is an inverse relationship between ZnT8 and ZnT3 expression: increased ZnT3 levels are associated with decreased ZnT8 expression, resulting in reduced insulin synthesis and secretion, and vice versa (59)." }
  ]

def gene_TCF7L2_insulinSecretion : Statement where
  id := "gene_TCF7L2_insulinSecretion"
  text := "TCF7L2 raises insulin secretion by beta cells"
  claim := .effect g_tcf7l2 .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 17671651, year := 2007, kind := .inVitro, polarity := .refutes, note := "Overexpression of TCF7L2 in human islets reduced glucose-stimulated insulin secretion." },
    { pmid := 19386626, year := 2009, kind := .inVitro, polarity := .supports, note := "Also, insulin secretion stimulated by glucose, GLP-1 and GIP, but not KCl or cyclic adenosine monophosphate (cAMP) was impaired in siTCF7L2-treated isolated human islets." },
    { pmid := 42091853, year := 2026, kind := .review, polarity := .supports, note := "Experimental knockdown of TCF7L2 in human islets results in downregulation of GLP-1R and GIP-R; this knockdown also impairs insulin secretion in response to GLP-1 or GIP stimulation, although basal and non-incretin-stimulated secretion remains intact [72]." },
    { pmid := 42223623, year := 2026, kind := .review, polarity := .supports, note := "TCF7L2 risk alleles reduce incretin potentiation of insulin secretion after oral nutrient exposure, which blunts early postprandial insulin release." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "Reduced insulin exocytosis in human pancreatic beta-cells from donors with T2D-associated gene variants in TCF7L2, ADRA2A, KCNJ11, and KCNQ1 was demonstrated by electrophysiological characterisation of 14 susceptibility loci, with TCF7L2 variants specifically reducing depolarisation-evoked exocytosis via downregulation of vesicle fusion machinery including Munc18-1 and ZnT869,70." }
  ]

def gene_VPS13C_mitochondrialDysfunction : Statement where
  id := "gene_VPS13C_mitochondrialDysfunction"
  text := "VPS13C lowers mitochondrial dysfunction"
  claim := .effect g_vps13c .neg (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)
  evidence := [
    { pmid := 35657605, year := 2022, kind := .inVitro, polarity := .supports, note := "Such studies reported the presence of VPS13C in mitochondria-associated membrane fractions and showed that VPS13C knockdown causes mitochondrial dysfunction (Lesage et al., 2016)." },
    { pmid := 42607138, year := 2026, kind := .inVitro, polarity := .supports, note := "Mitochondrial dysfunction may contribute to PD pathogenesis and depletion of vacuolar protein sorting 13 homolog C (VPS13C) leads to mitochondrial dysfunction." }
  ]

def gene_WFS1_glucoseHomeostasis : Statement where
  id := "gene_WFS1_glucoseHomeostasis"
  text := "WFS1 lowers chronic hyperglycemia"
  claim := .effect g_wfs1 .neg (.phenotype s_chronicHyperglycemia)
  evidence := [
    { pmid := 15056606, year := 2004, kind := .mechanistic, polarity := .supports, note := "These results strongly suggest that WFS1 protein plays an important role in both stimulus-secretion coupling for insulin exocytosis and maintenance of beta-cell mass, deterioration of which leads to impaired glucose homeostasis." },
    { pmid := 28860598, year := 2017, kind := .mechanistic, polarity := .supports, note := "Mice with beta cell-specific disruption of Wfs1 also show impaired glucose-induced insulin secretion and progressive glucose intolerance10." },
    { pmid := 30266217, year := 2019, kind := .mechanistic, polarity := .supports, note := "Objectives Similar to patients with Wolfram syndrome and to heterozygous Wolframin1 (Wfs1) mutation carriers, Wfs1-deficient mice exhibit impaired glucose tolerance and lower plasma insulin levels." }
  ]

def gene_WIPI1_mitochondrialDysfunction : Statement where
  id := "gene_WIPI1_mitochondrialDysfunction"
  text := "WIPI1 lowers mitochondrial dysfunction"
  claim := .effect g_wipi1 .neg (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)
  evidence := [
    { pmid := 39961409, year := 2025, kind := .mechanistic, polarity := .supports, note := "WIPI1 knockdown led to mitochondrial dysfunction, characterized by loss of membrane potential and reduced respiratory capacity." },
    { pmid := 41828345, year := 2026, kind := .review, polarity := .supports, note := "In addition, there was no association between autophagy markers and ventricular ejection fraction, except for WIPI1, which was found to be elevated in ventricular failure, attributing the phenomenon to its role in promoting autophagy, and demonstrated reduced levels in diabetic patients who developed diabetic cardiomyopathy, as its reduction impairs mitophagy, resulting in deterioration of cardiac function [72,74]." }
  ]

def gene_SLC2A2_insulinSecretion : Statement where
  id := "gene_SLC2A2_insulinSecretion"
  text := "SLC2A2 raises insulin secretion by beta cells"
  claim := .effect g_slc2a2 .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 20081858, year := 2010, kind := .observational, polarity := .supports, note := "SLC2A2 encodes the GLUT2 transporter responsible for transport of glucose into β cells and triggering the glucose-mediated insulin secretion cascade." },
    { pmid := 25421524, year := 2015, kind := .review, polarity := .supports, note := "In pancreatic beta cells, GLUT2 is required for glucose-stimulated insulin secretion." },
    { pmid := 36979475, year := 2023, kind := .mechanistic, polarity := .refutes, note := "We report that both male and female β- Glut2 KD mice have normal glucose-stimulated insulin secretion." },
    { pmid := 42220722, year := 2026, kind := .review, polarity := .supports, note := "GLUT2 deficiency models disrupt glucose sensing in beta-cells and other metabolic tissues, resulting in impaired insulin secretion and disordered glucose metabolism [2,12]." },
    { pmid := 42733620, year := 2026, kind := .mechanistic, polarity := .supports, note := "Consistent with this role, Slc2a2−/− mice develop hyperglycemia and hypoinsulinemia [2], providing direct evidence that GLUT2 plays the essential role in glucose sensing and insulin secretion in β-cells." },
    { pmid := 42835153, year := 2026, kind := .review, polarity := .supports, note := "Constitutive Slc2a2/Glut2 loss impaired rapid glucose-stimulated insulin secretion and the biosynthetic response to insulin demand." }
  ]

def gene_HNF1B_insulinSecretion : Statement where
  id := "gene_HNF1B_insulinSecretion"
  text := "HNF1B raises insulin secretion by beta cells"
  claim := .effect g_hnf1b .pos (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 15142986, year := 2004, kind := .mechanistic, polarity := .supports, note := "Moreover, beta/H1beta-KO islets had increased HNF1alpha and Pdx-1, decreased HNF4 mRNA levels, and reduced glucose-stimulated insulin release. These results indicate that HNF1beta is involved in regulating the beta-cell transcription factor network and is necessary for glucose sensing or glycolytic signaling." },
    { pmid := 16837621, year := 2006, kind := .inVitro, polarity := .refutes, note := "Induction of WT HNF1beta also inhibited the insulin secretory response to nutrient stimuli, membrane depolarisation or activation of protein kinases A and C and this correlated with a significant decrease in pancrease-duodenum homeobox-1 protein levels." },
    { pmid := 33527355, year := 2021, kind := .mechanistic, polarity := .refutes, note := "Whereas Hnf1b sp2/+ isolated islets showed no altered insulin secretion, we found a 65% decrease in pancreatic insulin content associated with a 30% decrease in total large islet volume and a 20% decrease in total β-cell volume." },
    { pmid := 42934248, year := 2026, kind := .review, polarity := .supports, note := "HNF1B LoF disrupts pancreatic transcriptional programme, impairing β-cell differentiation and insulin secretion; insulin therapy typically required138" }
  ]

def gene_GLP1R_incretinAxis : Statement where
  id := "gene_GLP1R_incretinAxis"
  text := "GLP1R lowers incretin axis dysfunction"
  claim := .effect g_glp1r .neg (.phenotype s_incretinAxisDysfunction)
  evidence := [
    { pmid := 31767182, year := 2019, kind := .review, polarity := .supports, note := "The molecular mechanism underlying the diminished insulinotropic response of the GLP-1R KO mice to orally administered glucose likely reflects loss of GLP-1R-dependent augmentation of insulin secretion." },
    { pmid := 42741173, year := 2026, kind := .review, polarity := .supports, note := "Circulating GLP-1 enhances glucose-dependent insulin secretion, slows gastric emptying to regulate nutrient absorption, and promotes satiety, collectively contributing to weight loss and glycemic control (25, 26, 27). These actions are mediated through the GLP1R, a class B G protein–coupled receptor that activates diverse intracellular signaling cascades, including cAMP (cyclic adenosine monophosphate), protein kinase A, and PI3K (phosphoinositide 3-kinase) pathways (25,26)." },
    { pmid := 42941884, year := 2026, kind := .inVitro, polarity := .supports, note := "GLP-1, secreted by intestinal L-cells, potentiates insulin secretion through the β-cell GLP-1 receptor (GLP-1R), a Gs-coupled receptor, in a glucose-dependent manner, minimizing hypoglycemia risk, which is an advantage over glucose-independent insulin secretagogues and approaches that modulate insulin sensitivity or signaling without addressing insulin secretion itself." }
  ]

def gene_ACVR1C_insulinSecretion : Statement where
  id := "gene_ACVR1C_insulinSecretion"
  text := "ACVR1C lowers insulin secretion by beta cells"
  claim := .effect g_acvr1c .neg (.process s_betaCellDysfunction)
  evidence := [
    { pmid := 15196700, year := 2004, kind := .inVitro, polarity := .refutes, note := "The combination of ActRIIA and ALK7, preferred by activin AB and activin B but not by activin A, is responsible for activin-mediated secretion of insulin from pancreatic beta cell line, MIN6." },
    { pmid := 18480258, year := 2008, kind := .mechanistic, polarity := .supports, note := "In agreement with this, mutant islets showed enhanced insulin secretion under sustained glucose stimulation, indicating that ALK7 negatively regulates glucose-stimulated insulin release in beta-cells." },
    { pmid := 22933117, year := 2013, kind := .mechanistic, polarity := .supports, note := "It has been reported that, although pancreatic islets from lean ALK7-deficient mice exhibit normal insulin secretion in response to initial glucose stimulation, they show enhanced insulin secretion under sustained glucose stimulation (21)." },
    { pmid := 25161195, year := 2014, kind := .mechanistic, polarity := .supports, note := "Pancreatic islets from Alk7 knock-out mice show enhanced glucose-stimulated insulin secretion (Bertolino et al., 2008), a phenotype that is also present in islets from mutant mice lacking the ALK7 ligand activin B (Wu et al., 2014)." },
    { pmid := 30409165, year := 2018, kind := .mechanistic, polarity := .supports, note := "This notion is consistent with previous observations that mice lacking Nodal receptor ALK7 displayed increased β-cell proliferation, enlarged β-cell mass enlargement and enhanced glucose-stimulated insulin secretion [15]." },
    { pmid := 36626233, year := 2023, kind := .mechanistic, polarity := .refutes, note := "These findings are consistent with previous findings that ALK7 expression is barely detectable in islets of TSOD mice and that islets from ALK7-deficient T.B-Nidd5/3 mice show no changes in insulin secretory ability compared with those from ALK7-intact TSOD mice (5)." },
    { pmid := 40208114, year := 2025, kind := .review, polarity := .supports, note := "Thus, activin B signaling via ALK7 in the pancreas may be important for inhibiting basal and glucose-dependent insulin secretion (40)." },
    { pmid := 43121899, year := 2026, kind := .review, polarity := .supports, note := "Acvr1c-null mice first develop progressive hyperinsulinaemia and subsequently show reduced insulin sensitivity, hepatic steatosis, impaired glucose tolerance and enlarged islets; mutant islets secrete more insulin during sustained glucose stimulation (52)." }
  ]

def gene_MC4R_insulinSignalling : Statement where
  id := "gene_MC4R_insulinSignalling"
  text := "MC4R raises insulin receptor signalling"
  claim := .effect g_mc4r .pos (.process s_insulinResistance)
  evidence := [
    { pmid := 16141392, year := 2005, kind := .mechanistic, polarity := .supports, note := "Interestingly, ablation of Vgf in ob/ob mice decreased circulating glucose and insulin levels but did not affect adiposity, whereas MC4R(-)/MC4R(-) mice that are additionally deficient in VGF have improved insulin responsiveness at 7-8 wk of age, when lean MC4R(-)/MC4R(-) mice already have impaired insulin tolerance but are not yet obese." },
    { pmid := 22106157, year := 2012, kind := .observational, polarity := .supports, note := "It is unclear why MC4R deficiency would impart additional risk for diabetes beyond that conferred by an increased BMI, although recent studies have implicated MC4R in potentiating downstream insulin signaling (35,36)." },
    { pmid := 23048186, year := 2013, kind := .mechanistic, polarity := .supports, note := "MC4R−/− mice are hyperphagic, have increased adipose and lean mass, and develop insulin resistance (10)." },
    { pmid := 24705671, year := 2014, kind := .mechanistic, polarity := .supports, note := "Additionally, selective receptor re-expression in neurons of Mc4r knock-out mice normalized weight-loss and insulin resistance in mice after gastric bypass surgery [15]." },
    { pmid := 25605803, year := 2015, kind := .mechanistic, polarity := .supports, note := "Loss of function of MC4R in both humans and rodents leads to the development of obesity, insulin resistance, and diabetes (5,6)." },
    { pmid := 25605803, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Restoration of MC4RLHA signaling does not affect hepatic gluconeogenesis and peripheral insulin signaling." },
    { pmid := 33817246, year := 2020, kind := .mechanistic, polarity := .supports, note := "An MC4R deficiency results in obesity and many features of the metabolic syndrome, including insulin resistance, hyperinsulinemia, and increased visceral adiposity [6]." },
    { pmid := 33434184, year := 2021, kind := .mechanistic, polarity := .supports, note := "As shown in Figure 5B, an impaired response to insulin injection was observed in both male and female homozygous R165W-hMC4R mice measured at 17–18 and 27–28 weeks, indicative of insulin resistance." },
    { pmid := 38448811, year := 2024, kind := .mechanistic, polarity := .supports, note := "Ablation of MC4R in the hypothalamus decreased hepatic insulin sensitivity." },
    { pmid := 41102563, year := 2025, kind := .observational, polarity := .refutes, note := "Previous studies using hyperinsulinemic euglycemic clamps have shown that insulin sensitivity and body fat distribution are comparable in adults with MC4R deficiency compared to age-matched, sex-matched and BMI-matched controls, but insulin secretion (measured by hyperglycemic clamps) may be increased35." }
  ]

end BioLean.Diseases.Type2Diabetes
