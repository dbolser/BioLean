import BioLean
import BioLean.Lib.Diseases.Type1Diabetes.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/type_1_diabetes/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Type1Diabetes

-- gene_CTSH_autoimmuneDestructionOfBetaCells: no sound quote, no statement.

def gene_IFIH1_interferonDrivenBetaCellResponse : Statement where
  id := "gene_IFIH1_interferonDrivenBetaCellResponse"
  text := "IFIH1 raises the type I interferon response that drives beta cell injury"
  claim := .effect g_ifih1 .pos (.phenotype s_interferonDrivenBetaCellResponse)
  evidence := [
    { pmid := 30567413, year := 2018, kind := .mechanistic, polarity := .supports, note := "Previous studies have shown that Mda5 has a dual role in cellular immune responses, because high Mda5 expression levels resulted in decreased susceptibility to viral infection, but also induced a chronic type 1 interferon signature which accelerated autoimmunity [40,58]." },
    { pmid := 32635205, year := 2020, kind := .review, polarity := .supports, note := "Binding of viral dsRNA via MDA5 induces synthesis of antiviral proteins such as interferon-alpha and -beta (IFN-α/β). Viral infection and subsequent IFN-α/β synthesis can lead to ER stress within insulin-producing β-cells causing neo-epitope generation, activation of β-cell-specific autoreactive T cells, and β-cell destruction." }
  ]

def gene_IL10_autoimmuneDestructionOfBetaCells : Statement where
  id := "gene_IL10_autoimmuneDestructionOfBetaCells"
  text := "IL10 lowers autoimmune destruction of beta cells"
  claim := .effect g_il10 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 7696210, year := 1994, kind := .mechanistic, polarity := .refutes, note := "Thus, transgenic paracrine expression of IL-10 in situ in the NOD genetic background enhances autoimmune insulitis and diabetes in their onset and severity, ignoring gender difference." }
  ]

-- gene_PTPN2_interferonDrivenBetaCellResponse: no sound quote, no statement.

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
    { pmid := 31555212, year := 2019, kind := .mechanistic, polarity := .supports, note := "Endogenous human insulin and glargine can bind to IR, and high doses of insulin can also cross-react with IGF-1R." }
  ]

def drug_insulinDetemir_insulinDeficiency : Statement where
  id := "drug_insulinDetemir_insulinDeficiency"
  text := "insulin detemir lowers insulin deficiency"
  claim := .effect insulinDetemir .neg (.phenotype s_insulinDeficiency)
  evidence := [
    { pmid := 40038239, year := 2025, kind := .review, polarity := .supports, note := "Detemir (Levemir®), which is a long-acting insulin, adds a fatty acid chain to the carboxyl terminus of the insulin β-chain." }
  ]

def drug_insulinIcodec_insulinDeficiency : Statement where
  id := "drug_insulinIcodec_insulinDeficiency"
  text := "insulin icodec lowers insulin deficiency"
  claim := .effect insulinIcodec .neg (.phenotype s_insulinDeficiency)
  evidence := [
    { pmid := 36106652, year := 2023, kind := .review, polarity := .supports, note := "Insulin icodec (icodec) is a basal insulin analogue that has been developed for once‐weekly subcutaneous administration in individuals with diabetes." },
    { pmid := 38679644, year := 2024, kind := .review, polarity := .supports, note := "The icodec molecule is characterised by three amino acid substitutions and, similarly to degludec, attachment to a C20 icosane fatty diacid. The amino acid substitutions are aimed at reducing enzymatic degradation, decreasing the affinity for the insulin receptor (therefore reducing insulin receptor-mediated clearance) and improving solubility. The fatty acid molecule, on the other hand, allows strong, non-covalent reversible binding to albumin, thereby forming an inactive circulating depot from which insulin molecules are continuously and slowly released [17, 18]." }
  ]

def drug_teplizumab_autoimmuneDestruction : Statement where
  id := "drug_teplizumab_autoimmuneDestruction"
  text := "teplizumab lowers autoimmune destruction of beta cells"
  claim := .effect teplizumab .neg (.phenotype s_autoimmuneDestructionOfBetaCells)
  evidence := [
    { pmid := 15919798, year := 2005, kind := .observational, polarity := .supports, note := "We conclude that treatment with the anti-CD3 monoclonal antibody hOKT3gamma1(Ala-Ala) results in improved C-peptide responses and clinical parameters in type 1 diabetes for at least 2 years in the absence of continued immunosuppressive medications." },
    { pmid := 31180194, year := 2019, kind := .observational, polarity := .supports, note := "Fc receptor–nonbinding anti-CD3 monoclonal antibodies, such as teplizumab; multiple studies involving patients with type 1 diabetes have shown that teplizumab treatment reduces the loss of beta-cell function, even as long as 7 years after diagnosis." },
    { pmid := 41574610, year := 2026, kind := .mechanistic, polarity := .supports, note := "In humans at risk for, or with, T1D, the humanized FcR non-binding anti-CD3 monoclonal antibody (mAb) teplizumab attenuates immune-mediated destruction of β cells. Clinical studies showed that a single or two 14-day courses of teplizumab preserved function of β cells and significantly increased C-peptide levels (1, 2)." },
    { pmid := 42720752, year := 2026, kind := .observational, polarity := .supports, note := "It is likely that the initial course of teplizumab induces a functional recovery in residual beta cells by suppressing active autoimmunity." },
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
    { pmid := 40486606, year := 2025, kind := .review, polarity := .supports, note := "Sotagliflozin, a dual inhibitor of sodium-glucose co-transporters 1 and 2 (SGLT1 and SGLT2) is effective in managing blood glucose levels in diabetic individuals by reducing glucose absorption in the intestines and enhancing glucose excretion through the kidneys." },
    { pmid := 40529829, year := 2025, kind := .review, polarity := .supports, note := "As an SGLT1/2 inhibitor, Sotagliflozin can more effectively lower blood glucose levels in patients with T1D compared to a placebo when used as an adjunctive therapy (8)." },
    { pmid := 40545438, year := 2025, kind := .review, polarity := .supports, note := "By inhibiting SGLT1 in the small intestine and SGLT2 in the kidneys, sotagliflozin uniquely improves glycemic control through reduced postprandial glucose absorption and enhanced urinary glucose excretion." },
    { pmid := 41498016, year := 2025, kind := .mechanistic, polarity := .supports, note := "Sotagliflozin induces its hypoglycemic effect through dual inhibition of SGLT 1 and 2; however, sotagliflozin is 20‐fold more selective to SGLT2 than SGLT1 [18]." }
  ]

def drug_dasiglucagon_hyperglycemia : Statement where
  id := "drug_dasiglucagon_hyperglycemia"
  text := "dasiglucagon raises blood glucose"
  claim := .effect dasiglucagon .pos (.phenotype s_hyperglycemia)
  evidence := [
    { pmid := 40300042, year := 2025, kind := .observational, polarity := .supports, note := "Dasiglucagon activates hepatic glucagon receptors, thereby stimulating glycogen breakdown, glucose release from the liver and gluconeogenesis, thus increasing blood glucose levels." }
  ]

end BioLean.Diseases.Type1Diabetes
