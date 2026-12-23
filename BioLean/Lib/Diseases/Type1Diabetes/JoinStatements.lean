import BioLean
import BioLean.Lib.Diseases.Type1Diabetes.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_1_diabetes/joins-opus/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type1Diabetes

def gene_CTSH_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_CTSH_autoimmuneDestructionOfBetaCells"
  text := "CTSH lowers autoimmune destruction of beta cells"
  claim := .effect g_ctsh .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 39470488, year := 2024, kind := .review, polarity := .supports, note := "it has been shown that the transcriptional downregulation of cathepsin H induced by proinflammatory cytokines can promote beta-cell apoptosis." }
  ]

def gene_IFIH1_interferonDrivenBetaCellResponse : Statement where
  id := "gene_IFIH1_interferonDrivenBetaCellResponse"
  text := "IFIH1 raises the type I interferon response that drives beta cell injury"
  claim := .effect g_ifih1 .pos (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 19825843, year := 2010, kind := .inVitro, polarity := .supports, note := "Expression of mRNAs encoding for IFN-β, IL15, CCL2, CCL5 and CXCL10 was also induced in β-cells, and this was partially prevented by KD of MDA5, except for IL15 (Fig. 4E)." },
    { pmid := 30567413, year := 2018, kind := .mechanistic, polarity := .supports, note := "Previous studies have shown that Mda5 has a dual role in cellular immune responses, because high Mda5 expression levels resulted in decreased susceptibility to viral infection, but also induced a chronic type 1 interferon signature which accelerated autoimmunity [40,58]." },
    { pmid := 32635205, year := 2020, kind := .review, polarity := .supports, note := "Binding of viral dsRNA via MDA5 induces synthesis of antiviral proteins such as interferon-alpha and -beta (IFN-α/β). Viral infection and subsequent IFN-α/β synthesis can lead to ER stress within insulin-producing β-cells causing neo-epitope generation, activation of β-cell-specific autoreactive T cells, and β-cell destruction." },
    { pmid := 38487540, year := 2024, kind := .mechanistic, polarity := .supports, note := "Ifih1R mice exhibited a significantly enhanced interferon stimulated gene (ISG) signature compared to Ifih1NR, indicative of increased IFN I signaling." }
  ]

def gene_IL10_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_IL10_autoimmuneDestructionOfBetaCells"
  text := "IL10 lowers autoimmune destruction of beta cells"
  claim := .effect g_il10 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 7696210, year := 1994, kind := .mechanistic, polarity := .refutes, note := "Thus, transgenic paracrine expression of IL-10 in situ in the NOD genetic background enhances autoimmune insulitis and diabetes in their onset and severity, ignoring gender difference." },
    { pmid := 8181185, year := 1994, kind := .mechanistic, polarity := .supports, note := "Histopathology performed on pancreatic tissue demonstrated that treatment with IL-10 reduced the severity of insulitis, prevented cellular infiltration of islet cells, and promoted normal insulin production by beta cells." },
    { pmid := 25998958, year := 2015, kind := .mechanistic, polarity := .supports, note := "In conclusion, the present study demonstrated that IL‑10 gene transfer reduced the expression of the inflammatory cytokines, attenuated pancreatic insulitis and inhibited β cell apoptosis." }
  ]

def gene_PTPN2_interferonDrivenBetaCellResponse : Statement where
  id := "gene_PTPN2_interferonDrivenBetaCellResponse"
  text := "PTPN2 lowers the type I interferon response that drives beta cell injury"
  claim := .effect g_ptpn2 .neg (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 35044456, year := 2022, kind := .inVitro, polarity := .supports, note := "Mechanistically, we demonstrated that PTPN2 inactivation in β-cells exacerbates type I and type II interferon signaling networks and the potential progression toward autoimmunity." },
    { pmid := 40966855, year := 2025, kind := .inVitro, polarity := .supports, note := "PTPN2 is essential to regulate early immune responses in beta cells, including viral and type I and II IFN responses, protecting beta cells from excessive cytotoxic signalling in a pro-inflammatory context by directly regulating the JAK/STAT signalling pathway." }
  ]

def gene_TYK2_interferonDrivenBetaCellResponse : Statement where
  id := "gene_TYK2_interferonDrivenBetaCellResponse"
  text := "TYK2 raises the type I interferon response that drives beta cell injury"
  claim := .effect g_tyk2 .pos (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 28062922, year := 2017, kind := .inVitro, polarity := .supports, note := "RESULTS: IFNα upregulates HLA class I, inflammation and ER stress markers in human beta cells via activation of the candidate gene TYK2, and the transcription factors signal transducer and activator of transcription 2 and IFN regulatory factor 9." },
    { pmid := 32476252, year := 2020, kind := .inVitro, polarity := .supports, note := "We presently show that TYK2 inhibitors can prevent the key deleterious effects of IFNα in human beta cells, namely, HLA class I overexpression, inflammation and ER stress, and, together with IL-1β induction of apoptosis." },
    { pmid := 36289205, year := 2022, kind := .inVitro, polarity := .supports, note := "In the SC-islets, the loss or inhibition of TYK2 prevents IFNα-induced antigen processing and presentation, including MHC Class Ι and Class ΙΙ expression, enhancing their survival against CD8+ T-cell cytotoxicity." },
    { pmid := 37854597, year := 2023, kind := .inVitro, polarity := .supports, note := "In mature stem cell-islets, TYK2 knockout or pharmacologic inhibition decreased T-cell-mediated cytotoxicity by preventing IFNα-induced antigen processing and presentation, including MHC class I expression (22)." },
    { pmid := 38351043, year := 2024, kind := .mechanistic, polarity := .supports, note := "These results suggest that type I IFN signaling, T cell migration into inflamed islets, and FAS-mediated β-cell death are impaired in β-cells of Tyk2−/− mice compared with Tyk2-sufficient mice." },
    { pmid := 40335415, year := 2025, kind := .inVitro, polarity := .supports, note := "In vitro studies showed that TYK2is prevented IFNα-induced β cell HLA class I up-regulation, endoplasmic reticulum stress, and chemokine production." },
    { pmid := 41480350, year := 2025, kind := .review, polarity := .supports, note := "In this same study, TYK2 knockdown in EndoC-BH1 and primary human islet cells decreased apoptosis, STAT1 and STAT2 phosphorylation, IFNα and CXCL10 secretion, and class I HLA protein expression (67)." }
  ]

def drug_insulinGlargine_insulinDeficiency : Statement where
  id := "drug_insulinGlargine_insulinDeficiency"
  text := "insulin glargine lowers insulin deficiency"
  claim := .effect insulinGlargine .neg (.phenotype s_insulinDeficiency)
  evidence := [
    { pmid := 12860485, year := 2003, kind := .review, polarity := .supports, note := "As a basal insulin replacement, insulin glargine administered once daily demonstrates a steady time-action profile over 24 hours without a pronounced peak." },
    { pmid := 18454569, year := 2008, kind := .review, polarity := .supports, note := "Structurally modified insulin molecules or insulin 'analogs' have been developed with the aim of delivering insulin replacement therapy in a more physiological manner. In the last 10 years, five insulin analog preparations have become commercially available for clinical use in patients with type 1 diabetes mellitus: three 'rapid' or fast-acting analogs (insulin lispro, aspart, and glulisine) and two long-acting analogs (insulin glargine and detemir)." },
    { pmid := 20209060, year := 2010, kind := .inVitro, polarity := .supports, note := "The binding of insulin glargine and its metabolites M1 and M2 to the IR were similar and correlated well with their corresponding autophosphorylation and metabolic activities in vitro." },
    { pmid := 20835859, year := 2010, kind := .inVitro, polarity := .supports, note := "Dose-dependency experiments showed that insulin glargine was able to phosphorylate the IGF-IR at fivefold lower doses than those required to activate the insulin receptor." },
    { pmid := 29874257, year := 2018, kind := .inVitro, polarity := .supports, note := "Insulin glargine is an analog of the native insulin peptide hormone that has a well-established role in regulating carbohydrate metabolism via its ability to increase glucose transport across cell membranes, enhance cellular glycolysis, and trigger glycogen synthesis in various cell types [1]." },
    { pmid := 30702611, year := 2019, kind := .observational, polarity := .supports, note := "For both patients, the long-term insulin replacement therapy of 'insulin aspart plus insulin glargine' was selected." },
    { pmid := 31555212, year := 2019, kind := .mechanistic, polarity := .supports, note := "Endogenous human insulin and glargine can bind to IR, and high doses of insulin can also cross-react with IGF-1R." },
    { pmid := 34133466, year := 2021, kind := .other, polarity := .supports, note := "Insulin glargine is a long-acting analogue of human insulin that has been used to manage hyperglycemia in patients with diabetes mellitus (DM) for nearly 20 years." }
  ]

def drug_insulinDetemir_insulinDeficiency : Statement where
  id := "drug_insulinDetemir_insulinDeficiency"
  text := "insulin detemir lowers insulin deficiency"
  claim := .effect insulinDetemir .neg (.phenotype s_insulinDeficiency)
  evidence := [
    { pmid := 12610006, year := 2003, kind := .observational, polarity := .supports, note := "Insulin detemir is a soluble basal insulin analog with a unique mechanism of protracted action designed to reduce the variability associated with conventional basal insulins." },
    { pmid := 15298338, year := 2004, kind := .observational, polarity := .supports, note := "The aim of the trial was to compare the efficacy and tolerability of two types of basal-bolus therapy, using either the soluble long-acting basal insulin analogue, insulin detemir, in combination with the rapid-acting analogue, insulin aspart, or NPH insulin in combination with mealtime regular human insulin." },
    { pmid := 40038239, year := 2025, kind := .review, polarity := .supports, note := "Detemir (Levemir®), which is a long-acting insulin, adds a fatty acid chain to the carboxyl terminus of the insulin β-chain." },
    { pmid := 41531706, year := 2025, kind := .review, polarity := .supports, note := "Insulin detemir is another type of long-acting insulin (59)." },
    { pmid := 41924517, year := 2026, kind := .observational, polarity := .supports, note := "Long-acting insulin analogs (insulin degludec, insulin detemir, and insulin glargine) are core basal medications for glycemic control in clinical practice. They are designed to mimic physiological basal insulin secretion, thereby maintaining stable fasting blood glucose levels." },
    { pmid := 42046184, year := 2026, kind := .review, polarity := .supports, note := "Insulin detemir (detemir) became the second 'long‐acting' BI analogue available for clinical use (approved from 2004)." }
  ]

def drug_insulinIcodec_insulinDeficiency : Statement where
  id := "drug_insulinIcodec_insulinDeficiency"
  text := "insulin icodec lowers insulin deficiency"
  claim := .effect insulinIcodec .neg (.phenotype s_insulinDeficiency)
  evidence := [
    { pmid := 34728221, year := 2022, kind := .review, polarity := .supports, note := "Currently, the two most advanced clinical development programs are: (1) basal insulin icodec, an insulin analog acylated with a C20 fatty diacid (icosanedioic acid) side chain (Novo Nordisk) and (2) basal insulin Fc, a fusion protein that combines a single-chain insulin variant with a human immunoglobulin G fragment crystallizable domain (Eli Lilly)." },
    { pmid := 35890301, year := 2022, kind := .review, polarity := .supports, note := "Lastly, icodec is a revolutionary basal insulin analog, which was recently developed in 2020/2021 [58]." },
    { pmid := 36106652, year := 2023, kind := .other, polarity := .supports, note := "Insulin icodec (icodec) is a basal insulin analogue that has been developed for once‐weekly subcutaneous administration in individuals with diabetes." },
    { pmid := 38679644, year := 2024, kind := .review, polarity := .supports, note := "The icodec molecule is characterised by three amino acid substitutions and, similarly to degludec, attachment to a C20 icosane fatty diacid. The amino acid substitutions are aimed at reducing enzymatic degradation, decreasing the affinity for the insulin receptor (therefore reducing insulin receptor-mediated clearance) and improving solubility. The fatty acid molecule, on the other hand, allows strong, non-covalent reversible binding to albumin, thereby forming an inactive circulating depot from which insulin molecules are continuously and slowly released [17, 18]." },
    { pmid := 42254168, year := 2026, kind := .review, polarity := .supports, note := "AwiqliTM binds reversibly to albumin, forming a circulating depot from which insulin icodec-abae is gradually released[4]. This sustained release activates insulin receptors and provides a stable glucose-lowering effect[4]." },
    { pmid := 42662952, year := 2026, kind := .review, polarity := .supports, note := "Insulin icodec is a novel insulin analog, specifically designed to provide a steady, prolonged glucose-lowering effect with minimal peak-to-trough variations over a full 168-hour weekly dosing interval [4]." },
    { pmid := 42766382, year := 2026, kind := .observational, polarity := .supports, note := "Insulin icodec is a novel once-weekly basal insulin analog designed to provide a stable glucose-lowering effect over seven days through strong, reversible albumin binding and a prolonged half-life of approximately 196 h (6)." },
    { pmid := 42932162, year := 2026, kind := .review, polarity := .supports, note := "Insulin icodec is a novel long-acting basal insulin engineered for once-weekly administration. Structural modifications enhance reversible albumin binding and slow insulin receptor binding, resulting in protracted exposure and glucose-lowering effect." }
  ]

def drug_teplizumab_autoimmuneDestruction : Statement where
  id := "drug_teplizumab_autoimmuneDestruction"
  text := "teplizumab lowers autoimmune destruction of beta cells"
  claim := .effect teplizumab .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 15919798, year := 2005, kind := .observational, polarity := .supports, note := "We conclude that treatment with the anti-CD3 monoclonal antibody hOKT3gamma1(Ala-Ala) results in improved C-peptide responses and clinical parameters in type 1 diabetes for at least 2 years in the absence of continued immunosuppressive medications." },
    { pmid := 23835333, year := 2013, kind := .observational, polarity := .supports, note := "We conclude that teplizumab treatment preserves insulin production and reduces the use of exogenous insulin in some patients with new-onset T1D." },
    { pmid := 31180194, year := 2019, kind := .observational, polarity := .supports, note := "Fc receptor–nonbinding anti-CD3 monoclonal antibodies, such as teplizumab; multiple studies involving patients with type 1 diabetes have shown that teplizumab treatment reduces the loss of beta-cell function, even as long as 7 years after diagnosis." },
    { pmid := 41026533, year := 2025, kind := .observational, polarity := .supports, note := "Teplizumab, a humanized anti-CD3 mAb, represents a breakthrough in autoimmune type 1 diabetes (T1D) treatment, by delaying clinical onset in stage 2 and slowing progression in early stage 3 of the disease." },
    { pmid := 41574610, year := 2026, kind := .mechanistic, polarity := .supports, note := "In humans at risk for, or with, T1D, the humanized FcR non-binding anti-CD3 monoclonal antibody (mAb) teplizumab attenuates immune-mediated destruction of β cells. Clinical studies showed that a single or two 14-day courses of teplizumab preserved function of β cells and significantly increased C-peptide levels (1, 2)." },
    { pmid := 42332392, year := 2026, kind := .review, polarity := .supports, note := "Particular focus is given to teplizumab (Tzield), an anti-CD3 monoclonal antibody that is the first FDA-approved therapy shown to delay progression from stage 2 to stage 3 T1D in individuals ages 8 years and older." },
    { pmid := 42720752, year := 2026, kind := .observational, polarity := .supports, note := "It is likely that the initial course of teplizumab induces a functional recovery in residual beta cells by suppressing active autoimmunity." },
    { pmid := 42975313, year := 2026, kind := .review, polarity := .supports, note := "Teplizumab establishes that a finite immunotherapy course can delay progression from stage 2 to stage 3 T1D, but it does not prevent disease." },
    { pmid := 43193229, year := 2026, kind := .review, polarity := .supports, note := "Moreover, the anti-CD3 antibody teplizumab, which delays the onset of clinical T1D, induces functional reprogramming of pathogenic T cell states toward exhaustion-like phenotypes, suggesting that targeting T cell differentiation states may provide a promising direction for novel therapies." },
    { pmid := 43195357, year := 2027, kind := .observational, polarity := .supports, note := "Teplizumab, an anti-CD3 monoclonal antibody, was the first therapy shown in a randomized trial to delay progression to clinical type 1 diabetes in high-risk individuals, with sustained benefit demonstrated during extended follow-up (2, 3)." }
  ]

def drug_sotagliflozin_hyperglycemia : Statement where
  id := "drug_sotagliflozin_hyperglycemia"
  text := "sotagliflozin lowers hyperglycemia"
  claim := .effect sotagliflozin .neg (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 26049551, year := 2015, kind := .observational, polarity := .supports, note := "As adjunct to insulin, dual SGLT1 and SGLT2 inhibition with sotagliflozin improved glycemic control and the CGM profile with bolus insulin dose reduction, weight loss, and no increased hypoglycemia in type 1 diabetes." },
    { pmid := 30819210, year := 2019, kind := .review, polarity := .supports, note := "Sotagliflozin inhibits renal sodium-glucose co-transporter 2 (determining significant excretion of glucose in the urine, in the same way as other, already available SGLT-2 selective inhibitors) and intestinal SGLT-1, delaying glucose absorption and therefore reducing post prandial glucose." },
    { pmid := 31183975, year := 2019, kind := .review, polarity := .supports, note := "These trials studied SGLT2 inhibitors (dapagliflozin and empagliflozin) and a dual SGLT1 and SGLT2 inhibitor (sotagliflozin), and demonstrated that these oral non-insulin antihyperglycaemic medications are able not only to improve glycaemic control, but also to reduce body weight and extend time in range without increasing rates of hypoglycaemia in type 1 diabetes." },
    { pmid := 31371432, year := 2019, kind := .observational, polarity := .supports, note := "In addition to renal SGLT2 inhibition and its effect on urinary glucose excretion (UGE), SOTA reduces postprandial hyperglycemia by blunting glucose absorption via local SGLT1 inhibition in the gut (20)." },
    { pmid := 34894038, year := 2022, kind := .review, polarity := .supports, note := "Differently from dapagliflozin and empagliflozin, sotagliflozin is a non‐selective SGLT inhibitor. Inhibition of both SGLT2 and 1 receptor may increase glycosuria, especially in diabetic patients." },
    { pmid := 40486606, year := 2025, kind := .review, polarity := .supports, note := "Sotagliflozin, a dual inhibitor of sodium-glucose co-transporters 1 and 2 (SGLT1 and SGLT2) is effective in managing blood glucose levels in diabetic individuals by reducing glucose absorption in the intestines and enhancing glucose excretion through the kidneys." },
    { pmid := 40529829, year := 2025, kind := .review, polarity := .supports, note := "As an SGLT1/2 inhibitor, Sotagliflozin can more effectively lower blood glucose levels in patients with T1D compared to a placebo when used as an adjunctive therapy (8)." },
    { pmid := 40545438, year := 2025, kind := .review, polarity := .supports, note := "By inhibiting SGLT1 in the small intestine and SGLT2 in the kidneys, sotagliflozin uniquely improves glycemic control through reduced postprandial glucose absorption and enhanced urinary glucose excretion." },
    { pmid := 41498016, year := 2025, kind := .mechanistic, polarity := .supports, note := "Sotagliflozin induces its hypoglycemic effect through dual inhibition of SGLT 1 and 2; however, sotagliflozin is 20‐fold more selective to SGLT2 than SGLT1 [18]." },
    { pmid := 41551500, year := 2025, kind := .review, polarity := .supports, note := "By inhibiting SGLT1 in the proximal intestine, sotagliflozin reduces postprandial hyperglycemia (15, 16)." },
    { pmid := 42557352, year := 2026, kind := .mechanistic, polarity := .supports, note := "Among these agents, sotagliflozin (SOTA) is unique as a dual inhibitor of SGLT2 in the kidney and SGLT1 in the intestine, thereby reducing renal glucose reabsorption and delaying intestinal glucose absorption." }
  ]

def drug_dasiglucagon_hyperglycemia : Statement where
  id := "drug_dasiglucagon_hyperglycemia"
  text := "dasiglucagon raises blood glucose"
  claim := .effect dasiglucagon .pos (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 35963508, year := 2022, kind := .review, polarity := .supports, note := "Dasiglucagon is a novel stable peptide analog of human glucagon consisting of 29 amino acids with 7 amino acid substitutions relative to native glucagon. In clinical trials, the time taken to increase glucose concentration to above 70 mg/dL was 6 minutes with doses of 0.3 mg and 0.6 mg of dasiglucagon, which is comparable to standard glucagon at doses of 0.5 mg and 1 mg." },
    { pmid := 40300042, year := 2025, kind := .observational, polarity := .supports, note := "Dasiglucagon activates hepatic glucagon receptors, thereby stimulating glycogen breakdown, glucose release from the liver and gluconeogenesis, thus increasing blood glucose levels." }
  ]

def gene_HNF1A_hyperglycemia : Statement where
  id := "gene_HNF1A_hyperglycemia"
  text := "HNF1A lowers hyperglycemia"
  claim := .effect g_hnf1a .neg (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 9566924, year := 1998, kind := .mechanistic, polarity := .supports, note := "In contrast to an earlier HNF-1alpha-null mouse line that had been produced by use of standard gene disruption methodology (M. Pontoglio, J. Barra, M. Hadchouel, A. Doyen, C. Kress, J. P. Bach, C. Babinet, and M. Yaniv, Cell 84:575-585, 1996), these mice exhibited no increased mortality and only minimal renal dysfunction during the first 6 months of development. Both dwarfism and NIDDM are most likely due to the loss of expression of insulin-like growth factor I (IGF-I) and lower levels of insulin, resulting in stunted growth and elevated serum glucose levels, respectively." },
    { pmid := 9593777, year := 1998, kind := .mechanistic, polarity := .supports, note := "Blood glucose concentrations were similar in HNF-1alpha (+/+) and (+/-) mice (7.8+/-0.2 and 7.9+/-0.3 mM), but were significantly higher in the HNF-1alpha (-/-) mice (13.1+/-0.7 mM, P < 0.001)." },
    { pmid := 20808783, year := 2010, kind := .mechanistic, polarity := .supports, note := "As previously reported [15], the basal blood glucose concentration was significantly higher in Hnf1α mutant as compared to control mice (Figure 5B)." },
    { pmid := 24647409, year := 2014, kind := .mechanistic, polarity := .supports, note := "We have successfully created diabetic pigs carrying the dominant-negative mutant HNF1αP291fsinsC gene that is responsible for severe hyperglycemia with decreasing numbers of pancreatic beta cells [18]." },
    { pmid := 25987348, year := 2015, kind := .mechanistic, polarity := .supports, note := "For example, it was shown that ghrelin contributed to the HNF1A loss-related hyperglyceamia in rodents and the ghrelin receptor blockade in HNF1A knockout mice led to a recovery of diabetic symptoms [6]." },
    { pmid := 34035238, year := 2021, kind := .mechanistic, polarity := .supports, note := "In rodent models, insulin secretory defects and higher blood glucose concentrations are found to occur only in Hnf1α−/− homozygous knockout mice but not in Hnf1α+/− heterozygous mice7." },
    { pmid := 35328643, year := 2022, kind := .review, polarity := .supports, note := "Hnf1a-null mice showed impaired insulin secretion and subsequent hyperglycemia, suggesting that HNF1A was involved in insulin secretion in mouse beta cells [42,60]." },
    { pmid := 35328643, year := 2022, kind := .review, polarity := .refutes, note := "However, heterozygous Hnf1a-deficient mice have normal blood glucose levels [60]." },
    { pmid := 36202974, year := 2022, kind := .mechanistic, polarity := .refutes, note := "Single heterozygous Haster+/− or Hnf1a+/− mice do not develop hyperglycaemia21 (in contrast with human HNF1A heterozygous mutations, which cause diabetes) (Fig. 5a)." },
    { pmid := 40774250, year := 2025, kind := .mechanistic, polarity := .supports, note := "Thus, β cell-specific Hnf1a inactivation recapitulates hyperglycemia observed in germline mutants, indicating that β cell-autonomous functions of HNF1A are critical for diabetes." },
    { pmid := 40774250, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Liver HNF1A deficiency, therefore, does not contribute to hyperglycemia observed in Hnf1a germline mutants." },
    { pmid := 42100870, year := 2026, kind := .mechanistic, polarity := .supports, note := "Similarly, conditional β cell–specific Hnf1a-knockout models require homozygous mutation to display hyperglycemia, with heterozygotes remaining normoglycemic (21)." }
  ]

def gene_GLIS3_hyperglycemia : Statement where
  id := "gene_GLIS3_hyperglycemia"
  text := "GLIS3 lowers hyperglycemia"
  claim := .effect g_glis3 .neg (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 19481545, year := 2009, kind := .mechanistic, polarity := .supports, note := "The Glis3(-/-) mice had significant increases in the basal blood sugar level during the first few days after birth." },
    { pmid := 21786021, year := 2011, kind := .mechanistic, polarity := .supports, note := "To gain insight into the physiological and pathophysiological roles of GLIS3, we created Glis3−/− mice, which die with severe hyperglycaemia and ketoacidosis within 4 to 6 days of birth." },
    { pmid := 34943978, year := 2021, kind := .review, polarity := .supports, note := "GLIS3 deficiency significantly reduces the generation of endocrine cells, particularly β-cells, causing severe hyperglycemia in both mice and humans." },
    { pmid := 35246208, year := 2022, kind := .observational, polarity := .supports, note := "Loss of GLIS3 results in a drastic reduction in insulin expression, leading to hyperglycemia that subsequently induces beta-cell apoptosis and culminates in severe fulminant diabetes." },
    { pmid := 38914291, year := 2024, kind := .review, polarity := .supports, note := "Mouse Glis3-deficient models display hyperglycemia and shortened lifespan." },
    { pmid := 39505148, year := 2024, kind := .mechanistic, polarity := .supports, note := "In addition to PKD, ubiquitous GLIS3-deficient mice develop neonatal diabetes and hyperglycemia [[4], [5], [6]], which are well-established risk factors in the development of renal dysfunction and diabetic nephropathy [38]." }
  ]

def gene_TCF7L2_hyperglycemia : Statement where
  id := "gene_TCF7L2_hyperglycemia"
  text := "TCF7L2 lowers hyperglycemia"
  claim := .effect g_tcf7l2 .neg (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 21673050, year := 2011, kind := .mechanistic, polarity := .refutes, note := "We show that a null Tcf7l2 allele leads, in a dose-dependent manner, to lower glycemic profiles." },
    { pmid := 22719219, year := 2012, kind := .mechanistic, polarity := .refutes, note := "Lastly, the decreased blood glucose and improved glucose intolerance in the Tcf7l2+/- mice may be reflective of improved glucose utilization due to the global Tcf7l2 knockdown in the whole body." },
    { pmid := 22892353, year := 2012, kind := .review, polarity := .refutes, note := "Briefly, neonatal TCF7L2−/− mice exhibited hypoglycemia, while TCF7L2+/− mice were protected from diabetes [52]." },
    { pmid := 23028378, year := 2012, kind := .mechanistic, polarity := .supports, note := "Knockdown of hepatic TCF7L2 promoted increased blood glucose levels and glucose intolerance with increased gluconeogenic gene expression in wild-type mice, in accordance with the PCR array data showing that only the gluconeogenic pathway is specifically up-regulated upon depletion of hepatic TCF7L2." },
    { pmid := 25414334, year := 2014, kind := .mechanistic, polarity := .supports, note := "In rodents, Oh et al. (10) first demonstrated that mice with reduced hepatic TCF7L2 levels similarly have elevated rates of HGP and higher fasting and postprandial plasma glucose levels in vivo." },
    { pmid := 25414334, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Although a recent study demonstrated that tamoxifen-induced liver TCF7L2 knock-out lowered fasting glucose levels (10), it is clear from the literature that TCF7L2 has an important role in glucose metabolism in the liver." },
    { pmid := 25398947, year := 2015, kind := .mechanistic, polarity := .supports, note := "Collectively, these data suggest that reduced Tcf7l2 expression leads to beta cell depletion and malfunction, hyperglycemia and T2D-like phenotypes." },
    { pmid := 25398947, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Mice homozygous for a Tcf7l2 null allele are born with dramatically low blood glucose levels and die perinatally partially due to hypoglycemia (9,15,16)." },
    { pmid := 28851992, year := 2017, kind := .mechanistic, polarity := .supports, note := "In this latter test, we could reveal a significant increase of blood glucose level in tcf7l2 exI/+ heterozygous animals compared with tcf7l2 +/+ controls (Fig. 1A) indicating that in zebrafish, under specific nutritional contexts, partial loss of tcf7l2 activity can lead to an increase of blood glucose, a condition that somehow mimics T2D." }
  ]

def gene_UBASH3A_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_UBASH3A_autoimmuneDestructionOfBetaCells"
  text := "UBASH3A lowers autoimmune destruction of beta cells"
  claim := .effect g_ubash3a .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 32694640, year := 2020, kind := .mechanistic, polarity := .supports, note := "In both 10-week-old females and males, significantly more advanced insulitis was observed in UBASH3A-deficient than in wild-type NOD mice. Consistently, UBASH3A-deficient NOD mice developed accelerated T1D in both sexes, which was associated with increased accumulation of β-cell autoreactive T cells in the spleen and pancreatic lymph node." }
  ]

def gene_CD226_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_CD226_autoimmuneDestructionOfBetaCells"
  text := "CD226 raises autoimmune destruction of beta cells"
  claim := .effect g_cd226 .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 33013915, year := 2020, kind := .mechanistic, polarity := .supports, note := "CD226 knockout (KO) NOD mice displayed decreased disease incidence and insulitis in comparison to wild-type (WT) controls." },
    { pmid := 37625150, year := 2023, kind := .mechanistic, polarity := .supports, note := "We generated a novel Treg-conditional knockout (TregΔCd226) strain that displayed decreased insulitis and diabetes incidence." },
    { pmid := 39636437, year := 2025, kind := .mechanistic, polarity := .supports, note := "Compared with isotype-treated controls, anti-CD226-treated NOD mice showed reduced insulitis severity (0.84-fold, p=0.0002) at 12 weeks and decreased disease incidence (HR 0.41, p=0.015) at 30 weeks." },
    { pmid := 40723878, year := 2025, kind := .review, polarity := .supports, note := "Functional studies in NOD mice models have shown that CD226 deficiency or blockade delays insulitis onset and reduces diabetes incidence by inhibiting effector T cell activation and enhancing Treg function [99,100]." }
  ]

def gene_SH2B3_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_SH2B3_autoimmuneDestructionOfBetaCells"
  text := "SH2B3 lowers autoimmune destruction of beta cells"
  claim := .effect g_sh2b3 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 40048557, year := 2025, kind := .mechanistic, polarity := .supports, note := "Using the rat insulin promoter-membrane-bound ovalbumin (RIP-mOVA) model, we found CD8+ T cells lacking SH2B3 promoted early islet destruction and diabetes without requiring CD4+ T cell help." },
    { pmid := 41027725, year := 2025, kind := .mechanistic, polarity := .supports, note := "We found that Lnk -/- mice showed increased susceptibility to diabetes following treatment with fairly low doses of streptozotocin, manifested by hyperglycemia and insulitis accompanied by accumulation of CD8 + T-cells and loss of pancreatic β cells." }
  ]

def gene_ICOS_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_ICOS_autoimmuneDestructionOfBetaCells"
  text := "ICOS raises autoimmune destruction of beta cells"
  claim := .effect g_icos .pos (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 18292537, year := 2008, kind := .mechanistic, polarity := .supports, note := "The presence of ICOS was indispensable for the development of insulitis and hyperglycemia in NOD mice." },
    { pmid := 20544729, year := 2010, kind := .mechanistic, polarity := .supports, note := "Our data further show that protection from diabetes results from defective activation of autoimmune diabetogenic effector T cells in ICOS(-/-) NOD mice, whereas acceleration of diabetes in BDC2.5 ICOS(-/-) NOD mice is induced by a dominant defect in Treg." },
    { pmid := 25946021, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Furthermore, co-transfer of ICOS+ Treg cells, but not their ICOS- or icos deficient (ICOS-/-) counterparts, protects lymphopenic NOD recipients from Teff cell-induced insulitis and disease." },
    { pmid := 28424681, year := 2017, kind := .mechanistic, polarity := .supports, note := "In this model, defective activation of diabetogenic effector ICOS−/−T-cells and a defect in Treg cells result in the protection of ICOS−/− NOD mice from diabetes (14)." },
    { pmid := 28424681, year := 2017, kind := .mechanistic, polarity := .refutes, note := "However, an accelerated form of diabetes was observed in BDC2.5 ICOS−/− transgenic NOD mice, indicating both that diabetogenic BDC2.5 effectors were ICOS-independent and that the ICOS/ICOSL interaction was central in the activation of regulatory T-cells." }
  ]

def gene_CTLA4_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_CTLA4_autoimmuneDestructionOfBetaCells"
  text := "CTLA4 lowers autoimmune destruction of beta cells"
  claim := .effect g_ctla4 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 9449722, year := 1998, kind := .mechanistic, polarity := .supports, note := "When injected into young mice, months before they would normally become diabetic, anti-CTLA-4 induced diabetes rapidly and essentially universally; this was not the result of a global activation of T lymphocytes, but did reflect a much more aggressive T cell infiltrate in the pancreatic islets." },
    { pmid := 15210748, year := 2004, kind := .mechanistic, polarity := .supports, note := "Histological examination of the pancreas from adoptive transfer recipients showed severe insulitis with massive infiltration of DO.11 cells only when CTLA-4−/− T cells were transferred into RIP-mOVA/Rag−/− mice (Fig. 2, E and F) or when wild-type DO.11 cells received a priming signal with OVA peptide and IFA (Fig. 2, C and D)." },
    { pmid := 19109158, year := 2009, kind := .mechanistic, polarity := .supports, note := "Collectively, these data suggest that the proliferation of Treg in the periphery is tuned by CTLA-4 signals and that Treg expression of CTLA-4 is required for regulation of pancreas autoimmunity." },
    { pmid := 23293354, year := 2013, kind := .mechanistic, polarity := .supports, note := "Using this approach, we showed that increasing li-CTLA-4 expression to levels observed in B6 mice decreases insulitis in the replete NOD mouse and significantly reduced diabetes incidence in the cyclophosphamide model of T1D to levels comparable to those observed in NOD.Idd5.1-congenic mice (40)." },
    { pmid := 24494586, year := 2014, kind := .mechanistic, polarity := .supports, note := "Mice treated to produce liCTLA-4 at the time of elevated blood glucose levels exhibited a significant reduction in the incidence of insulitis and diabetes, whereas a marked increase in the incidence of both was observed in animals treated to produce sCTLA-4." },
    { pmid := 35950451, year := 2022, kind := .review, polarity := .supports, note := "In addition, li-Ctla-4 Tg nonobese diabetic (NOD) mice show protection against autoimmune diabetes and insulitis (Stumpf et al., 2013)." }
  ]

def gene_INS_hyperglycemia : Statement where
  id := "gene_INS_hyperglycemia"
  text := "INS lowers hyperglycemia"
  claim := .effect g_ins .neg (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 27656411, year := 2016, kind := .mechanistic, polarity := .supports, note := "As expected, GcgrHet/InsKO pups were hyperglycemic compared to controls." },
    { pmid := 32252216, year := 2020, kind := .observational, polarity := .supports, note := "Neonatal diabetes mellitus is defined as hyperglycemia lasting for more than 2 weeks and occurring within the first 6 months of life [1]. Two main clinical types of neonatal diabetes exist; permanent neonatal diabetes and transient neonatal diabetes [2]. Insulin gene (INS) mutation is a rare cause of permanent neonatal diabetes and mature-onset diabetes of the young (MODY10) [3]." },
    { pmid := 39104009, year := 2025, kind := .mechanistic, polarity := .supports, note := "The C96Y mutation in Ins2 reported in Akita mice, which is inherited as an autosomal dominant trait, is known to cause hyperglycemia and severe diabetes in homozygous and heterozygous mice." }
  ]

def gene_IL2RA_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_IL2RA_autoimmuneDestructionOfBetaCells"
  text := "IL2RA lowers autoimmune destruction of beta cells"
  claim := .effect g_il2ra .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 30888520, year := 2019, kind := .review, polarity := .supports, note := "Individuals with recessively inherited IL2RA mutations develop immunodeficiency 31C syndrome [35], which is similar to IPEX syndrome (enteropathy, hypothyroidism and severe eczema) and can include neonatal-onset autoimmune diabetes [36]." },
    { pmid := 40804870, year := 2025, kind := .review, polarity := .supports, note := "But when IL-2 or IL2RA function is disrupted, Tregs are unable to perform their function properly, leading to the autoimmune destruction of pancreatic β cells, suggesting that improving IL-2 signaling might help restore immune balance and slow disease progression [61]." }
  ]

-- gene_BACH2_autoimmuneDestructionOfBetaCells: no sound quote, no statement.

def gene_GATA3_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_GATA3_autoimmuneDestructionOfBetaCells"
  text := "GATA3 lowers autoimmune destruction of beta cells"
  claim := .effect g_gata3 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 39704171, year := 2024, kind := .mechanistic, polarity := .supports, note := "Moreover, pancreatic Tregs express GATA3 to suppress β cell destruction in NOD mice (33)." }
  ]

def gene_SIRPG_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_SIRPG_autoimmuneDestructionOfBetaCells"
  text := "SIRPG lowers autoimmune destruction of beta cells"
  claim := .effect g_sirpg .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 34603322, year := 2021, kind := .review, polarity := .supports, note := "These data support the hypothesis that decreased SIRPγ expression may enhance CD8+ T cell-mediated β-cell destruction in T1D." }
  ]

def gene_FTO_persistentLowGradeIsletEnteroviralInfection : Statement where
  id := "gene_FTO_persistentLowGradeIsletEnteroviralInfection"
  text := "FTO raises persistent low-grade islet enteroviral infection"
  claim := .effect g_fto .pos (.phenotype s_persistentLowGradeIsletEnteroviralInfection)
  evidence := [
    { pmid := 39744389, year := 2024, kind := .inVitro, polarity := .supports, note := "Notably, the inhibition of Fat Mass and Obesity-associated protein (FTO), a key m6A eraser, reduced by 95% the production of infectious CVB1 in both human insulin-producing EndoC-βH1 cells and in induced pluripotent stem cell (iPSC)-derived islets." }
  ]

end BioLean.Diseases.Type1Diabetes
