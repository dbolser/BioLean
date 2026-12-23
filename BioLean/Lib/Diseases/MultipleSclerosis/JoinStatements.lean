import BioLean
import BioLean.Lib.Diseases.MultipleSclerosis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/multiple_sclerosis/joins-opus/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.MultipleSclerosis

def gene_CBLB_th1Th17MediatedNeuroinflammation : Statement where
  id := "gene_CBLB_th1Th17MediatedNeuroinflammation"
  text := "CBLB lowers Th1/Th17-mediated neuroinflammation"
  claim := .effect g_cblb .neg (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 30349541, year := 2018, kind := .mechanistic, polarity := .supports, note := "Cblb knockout mice demonstrated significantly exacerbated severity of experimental autoimmune encephalomyelitis (EAE), augmented T cell infiltration into the central nervous system (CNS) and strongly increased production of GM-CSF in T cells in vitro and in vivo." },
    { pmid := 36185364, year := 2022, kind := .mechanistic, polarity := .supports, note := "Cbl-b expression in macrophages, but not T cells or dendritic cells (DCs), restrains the generation of pathogenic Th17 cells and the development of EAE." },
    { pmid := 39726027, year := 2025, kind := .mechanistic, polarity := .supports, note := "Finally, flow cytometry and immunofluorescence staining showed that overexpression of CBL or Cbl-b decreased the proportion of Th17 cells in the spinal cord of EAE mice, ultimately reducing neuronal damage." },
    { pmid := 41126242, year := 2025, kind := .mechanistic, polarity := .supports, note := "Cbl-b, a Cbl family E3 ubiquitin ligase, also acts in monocyte-derived macrophages, but not microglia, to inhibit IL-6 production and Th17 differentiation, thus limiting EAE progression [89, 91]." }
  ]

def gene_CD40_th1Th17MediatedNeuroinflammation : Statement where
  id := "gene_CD40_th1Th17MediatedNeuroinflammation"
  text := "CD40 raises Th1/Th17-mediated neuroinflammation"
  claim := .effect g_cd40 .pos (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 29312317, year := 2017, kind := .review, polarity := .supports, note := "By using bone marrow (BM) chimeric mice, Becher et al. showed that lack of expression of CD40 on CNS-resident microglia also diminishes EAE severity and reduces the amount of leukocyte infiltration into the CNS (91)." },
    { pmid := 30471110, year := 2019, kind := .mechanistic, polarity := .supports, note := "This myeloid-specific deletion of CD40 resulted in a significant reduction in EAE severity, reduced CNS inflammation and demyelination." },
    { pmid := 40462656, year := 2025, kind := .mechanistic, polarity := .supports, note := "The small‐molecule inhibitor 6877002 specifically blocks CD40‐TRAF6 interactions in experimental autoimmune encephalomyelitis (EAE) animal models, effectively alleviating neuroinflammation without inducing significant immunosuppression (Aarts et al. 2017)." },
    { pmid := 41479156, year := 2025, kind := .observational, polarity := .supports, note := "Studies in animal models of experimental autoimmune encephalomyelitis have shown that blocking the CD40-CD40L pathway leads to attenuation of CNS inflammation and demyelination32, indicating the mechanistic relevance of this pathway to immune activation." }
  ]

def gene_CD5_th1Th17MediatedNeuroinflammation : Statement where
  id := "gene_CD5_th1Th17MediatedNeuroinflammation"
  text := "CD5 raises Th1/Th17-mediated neuroinflammation"
  claim := .effect g_cd5 .pos (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 22904299, year := 2012, kind := .mechanistic, polarity := .supports, note := "Similarly, the CNS of CD5-CK2 signaling deficient mice with EAE also contained fewer IL-17 expressing Th Cells but not Th1 than that is CD5WT mice." },
    { pmid := 23483035, year := 2013, kind := .review, polarity := .supports, note := "In particular, Cd5-Ck2 double-deficient mice, which are resistance to experimental autoimmune encephalomyelitis (EAE), exhibit a reduced TH17 cell compartment.39 Of note, CD5 co-stimulation can also induce stable TH17 development by promoting the expression of the interleukin (IL)-23 receptor and sustained STAT3 activation.40,41" },
    { pmid := 28030587, year := 2016, kind := .mechanistic, polarity := .supports, note := "We previously reported that ablation of the ability of CD5 to engage and activate CK2 in peripheral T cells attenuated EAE disease severity by enhancing T cell death and hampering differentiation to encephalitogenic Th17 cells [10, 20]." }
  ]

-- gene_CD86_demyelination: no sound quote, no statement.

def gene_GATA3_demyelination : Statement where
  id := "gene_GATA3_demyelination"
  text := "GATA3 raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_gata3 .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 24463292, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Histologically, GATA3-tg mice had decreased levels of meningitis and demyelination in the spinal cord, and anti-inflammatory cytokine profiles immunologically, however both groups developed similar levels of MOG-specific lymphoproliferative responses." },
    { pmid := 37449212, year := 2023, kind := .mechanistic, polarity := .supports, note := "Early deletion of Gata3 in three complimentary conditional knockout models by Cre-ERT2, hCd2 Cre and Tbx21 Cre, respectively, limited the pathogenicity of Th17 cells during EAE, which was correlated with a defect in generating pathogenic T-bet-expressing Th17 cells." }
  ]

def gene_IL12A_th1Th17MediatedNeuroinflammation : Statement where
  id := "gene_IL12A_th1Th17MediatedNeuroinflammation"
  text := "IL12A lowers Th1/Th17-mediated neuroinflammation"
  claim := .effect g_il12a .neg (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 29051763, year := 2017, kind := .mechanistic, polarity := .supports, note := "We further show that IL-12p35 conferred protection from neuropathy by inhibiting the expansion of pathogenic Th17 and Th1 cells and inhibiting trafficking of inflammatory cells into the brain and spinal cord." },
    { pmid := 30415321, year := 2018, kind := .review, polarity := .supports, note := "Recently, it was demonstrated that the IL-12p35 alpha subunit of IL-35 efficiently suppressed encephalitogenic T cell responses and ameliorated experimental autoimmune encephalomyelitis (EAE), a well-characterized murine model of MS [65]." },
    { pmid := 33995347, year := 2021, kind := .review, polarity := .supports, note := "Similar to IL-35, the rIL-12p35 subunit suppressed EAU and EAE by inducing expansion of B10 and i35-Bregs while inhibiting Th17 responses (91, 92)." },
    { pmid := 36177043, year := 2022, kind := .review, polarity := .supports, note := "For example, IL-12p35 suppressed neuroinflammatory responses and ameliorated the pathology of EAE by boosting the expansion of IL-10-producing Tregs in the brain and spinal cord as well as by inhibiting the STAT1/STAT3 pathways, and pathogenic Th17 and Th1 cells (101)." }
  ]

-- gene_IL2RA_demyelination: no sound quote, no statement.

def gene_IL7R_demyelination : Statement where
  id := "gene_IL7R_demyelination"
  text := "IL7R raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_il7r .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 23530149, year := 2013, kind := .mechanistic, polarity := .supports, note := "Compared with wild-type (WT) mice, IL7RTg(IL7R-/-) mice exhibited reduced paralysis and myelin damage that correlated with dampened effector responses, namely decreased TNF production." },
    { pmid := 26223651, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Against our expectations, IL-7Rα expression on T cells from IL-23R−/− mice did not restore EAE susceptibility and did not promote the expansion of Th17 cells." },
    { pmid := 26319414, year := 2015, kind := .mechanistic, polarity := .supports, note := "Accordingly, short-term in vivo IL-7Rα blockade inhibited the activation and expansion of autoantigen-specific CD4(+) T cells and, when used to treat experimental autoimmune encephalomyelitis (EAE), prevented and ameliorated disease." }
  ]

def gene_TNFSF14_demyelination : Statement where
  id := "gene_TNFSF14_demyelination"
  text := "TNFSF14 raises autoreactive T cell activation that drives demyelination"
  claim := .effect g_tnfsf14 .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 23720813, year := 2013, kind := .mechanistic, polarity := .supports, note := "However, myelin oligodendrocyte glycoprotein peptide-specific CD4(+) T cells from LIGHT-deficient mice showed reduced IFN-γ and IL-17 production and migration." }
  ]

def gene_TAGAP_th1Th17MediatedNeuroinflammation : Statement where
  id := "gene_TAGAP_th1Th17MediatedNeuroinflammation"
  text := "TAGAP raises Th1/Th17-mediated neuroinflammation"
  claim := .effect g_tagap .pos (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 29904389, year := 2018, kind := .mechanistic, polarity := .supports, note := "Moreover, T-cells expressing a constitutively active RhoA (V14RhoA) have been shown to be hyperresponsive in the context of TCR-induced proliferation (37), and a study using mice knock-out for TAGAP, a T-cell-specific RhoA-activating protein, demonstrated that RhoA activation enhances TCR-mediated Th17 differentiation, thereby contributing to EAE pathogenesis (38)." },
    { pmid := 41058702, year := 2025, kind := .mechanistic, polarity := .supports, note := "While previous studies have reported that TAGAP interference reduces Th17-related inflammation in collagen-induced arthritis CIA (7) and that TAGAP deficiency diminishes EAE severity by modulating Th17 responses (11, 12), our findings revealed a more pronounced Th17 induction in the SI of TAGAP KO mice." },
    { pmid := 42048163, year := 2026, kind := .mechanistic, polarity := .supports, note := "Knockout mouse studies similarly demonstrated that TAGAP is required for Th17 cell differentiation and that TAGAP depletion ameliorates the pathological features of experimental autoimmune encephalomyelitis and rheumatoid arthritis (25, 26)." }
  ]

def gene_BACH2_th1Th17MediatedNeuroinflammation : Statement where
  id := "gene_BACH2_th1Th17MediatedNeuroinflammation"
  text := "BACH2 lowers Th1/Th17-mediated neuroinflammation"
  claim := .effect g_bach2 .neg (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 40887501, year := 2025, kind := .review, polarity := .supports, note := "Thus, loss of either TCF1 or BACH2 enhances the encephalitogenic capacity of Th17 cells155,156." },
    { pmid := 41540890, year := 2026, kind := .observational, polarity := .supports, note := "In CD4+ T cells, reduced BACH2 expression further skews T helper 17 cells towards pathogenic TH1‐like programs that drive tissue inflammation [49]. Thus, the rs7292803 minor allele reduces BACH2 expression, exacerbating autoimmunity in MS while potentially bolstering anti‐tumor activity." }
  ]

def gene_TNFRSF1A_inflammatoryLesions : Statement where
  id := "gene_TNFRSF1A_inflammatoryLesions"
  text := "TNFRSF1A raises inflammatory lesions"
  claim := .effect g_tnfrsf1a .pos (.process s_inflammatoryLesions)
  evidence := [
    { pmid := 24587232, year := 2014, kind := .mechanistic, polarity := .supports, note := "Accordingly, in the spinal cord of TNFR1-/- mice, activation of macrophages as well as infiltration of CD3-positive T-cells was highly reduced compared to wild type mice (Fig. 2A, B)." },
    { pmid := 24587232, year := 2014, kind := .mechanistic, polarity := .refutes, note := "At first sight it may be surprising that we did not find a significant reduction of the amount of infiltrating lymphocytes and activated macrophages in sections of the spinal cord after treatment with anti-TNFR1." },
    { pmid := 29057962, year := 2017, kind := .mechanistic, polarity := .supports, note := "Generally, it is believed that TNFR1 signaling promotes inflammatory degeneration of the CNS, while TNFR2 signaling is neuroprotective14,18,39." },
    { pmid := 30206422, year := 2018, kind := .mechanistic, polarity := .supports, note := "Our data support the hypothesis that anti-TNFR1 therapy restricts immune cell infiltration across the blood-brain barrier through the down-regulation of TNF-induced adhesion molecules, rather than altering immune cell composition or activity." },
    { pmid := 33066433, year := 2020, kind := .review, polarity := .supports, note := "Recently the generation of a nanobody-based selective inhibitor of human TNFR1 was tested in EAE showing that both prophylactic and therapeutic administrations of the compound ameliorate disease symptoms, reducing neuroinflammation in spinal cord and subsequent neurodegeneration [133]." },
    { pmid := 34305946, year := 2021, kind := .mechanistic, polarity := .supports, note := "Our published data indicate that anti-TNFR1 therapy restricts immune cell infiltration across the blood-brain barrier through the downregulation of TNF-induced adhesion molecules resulting in ameliorated neuronal injury and EAE motor disease (17)." },
    { pmid := 38488548, year := 2024, kind := .review, polarity := .supports, note := "Atrosab, a novel humanized monovalent antibody against TNFR1, significantly reduced the demyelination and CNS immune cell infiltration in EAE mice (Williams et al., 2018)." }
  ]

def drug_alemtuzumab_demyelination : Statement where
  id := "drug_alemtuzumab_demyelination"
  text := "alemtuzumab lowers demyelination"
  claim := .effect alemtuzumab .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 32503344, year := 2020, kind := .review, polarity := .supports, note := "The efficacy of anti-CD52 therapy was also assessed in the EAE models, which allow to demonstrate both the immunosuppressive action of anti-CD52 antibody and parallel the long term ability of alemtuzumab to control disease in Relapsing Remitting MS (RRMS) patients [23]: Anti-murine CD52 antibody was able to reduce the number of circulating and CNS infiltrating antigen-specific T cells; EAE mice treated at early stages of the disease maintained stable disease up to 90 days without retreatment despite complete lymphocyte repopulation in the blood and lymphoid organs." },
    { pmid := 32913622, year := 2020, kind := .observational, polarity := .supports, note := "Early studies found that alemtuzumab markedly reduced gadolinium-enhanced magnetic imaging lesions in progressive MS patients, corresponding to a reduced relapse rate.1–4" },
    { pmid := 41670732, year := 2026, kind := .review, polarity := .supports, note := "Alemtuzumab stabilized MWF in lesions and NAWM over 24 months [77]." }
  ]

def drug_cladribine_demyelination : Statement where
  id := "drug_cladribine_demyelination"
  text := "cladribine lowers demyelination"
  claim := .effect cladribine .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 21323395, year := 2011, kind := .review, polarity := .supports, note := "The mean numbers of brain lesions on magnetic resonance imaging were also significantly reduced with cladribine compared with placebo in the CLARITY trial." },
    { pmid := 42611333, year := 2026, kind := .review, polarity := .supports, note := "These insights have catalyzed the development of two therapeutic frameworks: continuous immunomodulation targeting pathogenic pathways (for example, S1P modulators that trap lymphocytes and anti-CD20 therapies that deplete B cells) versus immune reconstitution therapies (such as alemtuzumab, cladribine, and autologous haematopoietic stem cell transplantation (aHSCT)) that temporarily eliminate autoreactive clones." }
  ]

def drug_corticotropin_demyelination : Statement where
  id := "drug_corticotropin_demyelination"
  text := "corticotropin lowers demyelination"
  claim := .effect corticotropin .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 35868840, year := 2022, kind := .mechanistic, polarity := .supports, note := "Ingested (oral) ACTH attenuated ongoing clinical EAE disease, decreased IL-6 production, and increased T regulatory cells in the lamina propria and decreased CD4 + and γδ IL-17 production in the CNS." },
    { pmid := 38070316, year := 2024, kind := .mechanistic, polarity := .supports, note := "Ingested (oral) ACTH attenuated ongoing clinical EAE disease and decreased the frequencies of Th17 cells in the spleen and in the CNS, but not Th1." }
  ]

def drug_daclizumab_demyelination : Statement where
  id := "drug_daclizumab_demyelination"
  text := "daclizumab lowers demyelination"
  claim := .effect daclizumab .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 40649768, year := 2025, kind := .review, polarity := .supports, note := "According to the authors, Daclizumab therapy, primarily in combination with interferon, achieved a reduction in ARR and contrast-enhancing lesions, as well as a reduction in, or stabilization of, Expanded Disability Status Scale (EDSS) scores in all patients." },
    { pmid := 43000694, year := 2026, kind := .review, polarity := .supports, note := "Daclizumab is a humanized monoclonal antibody that blocks the interleukin-2 receptor α-chain (CD25) and reduces activation of auto reactive T cells." }
  ]

-- drug_dexamethasone_demyelination: no sound quote, no statement.

def drug_dimethylFumarate_demyelination : Statement where
  id := "drug_dimethylFumarate_demyelination"
  text := "dimethyl fumarate lowers demyelination"
  claim := .effect dimethylFumarate .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 20482831, year := 2010, kind := .inVitro, polarity := .supports, note := "In patients with relapsing-remitting MS, DMF reduced new inflammatory lesions in serial MRI-scans in a Phase II trial [7]." },
    { pmid := 32132672, year := 2020, kind := .review, polarity := .supports, note := "DMF lowered the number of spinal inflammatory cells including neutrophils and reduced demyelination with none of the protective effects of DMF evident in hca2−/− mice, suggesting that HCA2 is required for the therapeutic benefits of DMF." },
    { pmid := 32820063, year := 2020, kind := .mechanistic, polarity := .supports, note := "DMF blocked the onset of EAE and reduced neuropathology and demyelination (Fig. 4, A to C)." },
    { pmid := 42327485, year := 2026, kind := .mechanistic, polarity := .supports, note := "In this study, DMF served as the standard agent and positive control group for the treatment of MS symptoms, reducing inflammation and demyelination." }
  ]

def drug_diroximelFumarate_demyelination : Statement where
  id := "drug_diroximelFumarate_demyelination"
  text := "diroximel fumarate lowers demyelination"
  claim := .effect diroximelFumarate .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 41146249, year := 2025, kind := .inVitro, polarity := .supports, note := "Indeed, myelin damage induced by ferroptosis is diminished in presence of DRF or its active metabolite monomethyl fumarate." },
    { pmid := 42607049, year := 2026, kind := .mechanistic, polarity := .supports, note := "In summary, oral administration of DRF in the MOG-induced EAE model resulted in immunomodulation characterized by reduced Th1 and likely Th17 responses, decreased CNS immune cell infiltration and demyelination, and preservation of axonal integrity, ultimately leading to improved clinical outcomes." }
  ]

def drug_fingolimod_demyelination : Statement where
  id := "drug_fingolimod_demyelination"
  text := "fingolimod lowers demyelination"
  claim := .effect fingolimod .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 42268470, year := 2026, kind := .review, polarity := .supports, note := "Fingolimod was the most extensively studied compound (16/24 studies) and consistently prevented and reduced demyelination across EAE, LPC, and CPZ models based on histological evidence." },
    { pmid := 42268470, year := 2026, kind := .review, polarity := .refutes, note := "FTY720 did not ameliorate myelin loss vs vehicle during demyelination (p = 0.38)." },
    { pmid := 42824017, year := 2026, kind := .mechanistic, polarity := .supports, note := "Fingolimod treatment successfully rescued these structural deficits, alongside clinical motor deficits and T-cell infiltration." }
  ]

def drug_glatiramerAcetate_demyelination : Statement where
  id := "drug_glatiramerAcetate_demyelination"
  text := "glatiramer acetate lowers demyelination"
  claim := .effect glatiramerAcetate .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 21476611, year := 2011, kind := .review, polarity := .supports, note := "The beneficial effect of glatiramer acetate is not limited to its effect on neurons but also involves a reduction of demyelination and an increase of myelin repair. In this regard, glatiramer acetate-treated mice reveal a substantial decrease of demyelination, which correlates with an improved clinical score." },
    { pmid := 42383100, year := 2026, kind := .review, polarity := .supports, note := "Glatiramer acetate promotes Th2 and Treg responses that counteract pathogenic Th1/Th17 activity." }
  ]

def drug_interferonBeta1a_demyelination : Statement where
  id := "drug_interferonBeta1a_demyelination"
  text := "interferon beta-1a lowers demyelination"
  claim := .effect interferonBeta1a .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 38174776, year := 2024, kind := .review, polarity := .supports, note := "Treatment with interferon beta‐1a (Avonex, Rebif) (RR 0.34, 95% CI 0.21 to 0.55), fingolimod (RR 0.29, 95% CI 0.23 to 0.38), dimethyl fumarate (RR 0.50, 95% CI 0.37 to 0.69), ozanimod (RR 0.30, 95% CI 0.18 to 0.49), and glatiramer acetate (RR 0.59, 95% CI 0.42 to 0.84) may have resulted in a moderate reduction in new gadolinium‐enhancing positive T1‐weighted MRI lesions." },
    { pmid := 39254048, year := 2024, kind := .review, polarity := .supports, note := "Using placebo as the common comparator, treatment with interferon beta‐1a (Avonex, Rebif) probably results in a moderate reduction in new gadolinium‐enhancing positive T1‐weighted MRI lesions (RR 0.40, 95% CI 0.26 to 0.61)." },
    { pmid := 41813749, year := 2026, kind := .review, polarity := .supports, note := "For T2W lesions, IFN beta-1a showed strong evidence of preventing new lesions compared to placebo (MD − 2.11; 95% CrI − 4.24 to − 0.27; SUCRA 72.70)." },
    { pmid := 41813749, year := 2026, kind := .review, polarity := .refutes, note := "There were no clear differences in posterior probabilities between cladribine, IFN beta-1a, and IFN beta-1b compared to placebo in preventing new GDE lesions." }
  ]

def drug_interferonBeta1b_demyelination : Statement where
  id := "drug_interferonBeta1b_demyelination"
  text := "interferon beta-1b lowers demyelination"
  claim := .effect interferonBeta1b .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 35807462, year := 2022, kind := .mechanistic, polarity := .supports, note := "In addition, the effects of interferon β-1b (IFNβ-1b) include interference with T-cell activation, reduction in the production of proinflammatory cytokines, downregulation of antigen presentation, and inhibition of T-lymphocyte penetration into the CNS [11]." },
    { pmid := 38174776, year := 2024, kind := .review, polarity := .supports, note := "Treatment with interferon beta‐1b (Betaferon) (RR 0.16, 95% CI 0.08 to 0.31) may have resulted in a large reduction in new gadolinium‐enhancing positive T1‐weighted MRI lesions." },
    { pmid := 38174776, year := 2024, kind := .review, polarity := .refutes, note := "A large increase in new or enlarging T2‐weighted MRI lesions may have resulted in people treated with glatiramer acetate (RR 2.37, 95% CI 0.50 to 11.30), interferon beta‐1b (RR 2.12, 95% CI 0.45 to 9.97), natalizumab (RR 2.01, 95% CI 0.43 to 9.51) and fingolimod (RR 1.89, 95% CI 0.40 to 8.99)." },
    { pmid := 41813749, year := 2026, kind := .review, polarity := .refutes, note := "There were no clear differences in posterior probabilities between cladribine, IFN beta-1a, and IFN beta-1b compared to placebo in preventing new GDE lesions." }
  ]

def drug_methylprednisolone_demyelination : Statement where
  id := "drug_methylprednisolone_demyelination"
  text := "methylprednisolone lowers demyelination"
  claim := .effect methylprednisolone .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 37621667, year := 2023, kind := .mechanistic, polarity := .supports, note := "Several studies have shown that methylprednisolone remarkably improved the clinical score of EAE and ameliorated the spinal cord inflammation and demyelination [22]." },
    { pmid := 38980500, year := 2025, kind := .mechanistic, polarity := .supports, note := "These findings indicate that MP effectively alleviates inflammatory cell infiltration and demyelination in a murine model of EAE." },
    { pmid := 42630219, year := 2026, kind := .observational, polarity := .supports, note := "Furthermore, methylprednisolone has been reported to inhibit the entry of T cells into the central nervous system, suppress pro-inflammatory T cell activity, and promote Treg cell activity." }
  ]

def drug_methylprednisoloneHemisuccinate_demyelination : Statement where
  id := "drug_methylprednisoloneHemisuccinate_demyelination"
  text := "methylprednisolone hemisuccinate lowers demyelination"
  claim := .effect methylprednisoloneHemisuccinate .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 11321194, year := 2001, kind := .observational, polarity := .supports, note := "IFNbeta-1b and IVMP reduce tissue damage and promote lesion recovery in RRMS patients. The additional benefit of IVMP compared to IFNbeta-1b may be related to its inhibitory effect on demyelination." },
    { pmid := 18354017, year := 2008, kind := .mechanistic, polarity := .supports, note := "Consistent with these findings, the volume of demyelination, assessed by Luxol fast blue staining, was attenuated by MP and reversed by RU486." }
  ]

def drug_mitoxantrone_demyelination : Statement where
  id := "drug_mitoxantrone_demyelination"
  text := "mitoxantrone lowers demyelination"
  claim := .effect mitoxantrone .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 9048709, year := 1997, kind := .observational, polarity := .supports, note := "In the mitoxantrone group there was a month by month decrease almost to zero in the number of new enhancing lesions, and in the total number of enhancing lesions, whereas both remained high in the steroid alone group." },
    { pmid := 24834466, year := 2014, kind := .review, polarity := .supports, note := "Mitoxantrone is effective in reducing inflammatory activity by decreasing the number of relapses and MRI lesions and simultaneously decreasing the worsening of disability." },
    { pmid := 31922582, year := 2020, kind := .observational, polarity := .supports, note := "We found an 86% decrease in the proportion of patients with gadolinium-enhancing lesions on MRI after MTX infusions." }
  ]

def drug_monomethylFumarate_demyelination : Statement where
  id := "drug_monomethylFumarate_demyelination"
  text := "monomethyl fumarate lowers demyelination"
  claim := .effect monomethylFumarate .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 32756501, year := 2020, kind := .review, polarity := .supports, note := "In vitro and in vivo studies showed that both DMF and its metabolite monomethyl fumarate (MMF) reduce the relapse rate and the number of new lesions in MS." },
    { pmid := 41146249, year := 2025, kind := .inVitro, polarity := .supports, note := "Indeed, myelin damage induced by ferroptosis is diminished in presence of DRF or its active metabolite monomethyl fumarate." },
    { pmid := 41627610, year := 2026, kind := .review, polarity := .supports, note := "DMF and MMF were shown to act as agonists of the hydroxycarboxylic acid receptor 2 (HCAR2), and this action resulted in reduction of neuronal deficit, inflammation and demyelination in the spinal cord of EAE mice." }
  ]

def drug_natalizumab_demyelination : Statement where
  id := "drug_natalizumab_demyelination"
  text := "natalizumab lowers demyelination"
  claim := .effect natalizumab .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 42383100, year := 2026, kind := .review, polarity := .supports, note := "Both natalizumab and fingolimod inhibit α4-integrin dependent lymphocyte trafficking into the CNS: natalizumab by blocking α4-integrin and fingolimod by modulating the sphingosine-1-phosphate receptor." },
    { pmid := 42920560, year := 2026, kind := .observational, polarity := .supports, note := "Natalizumab is supposed to inhibit lymphocyte entry into the CNS mostly by binding to its α4 chain of α4β1 integrin, preventing it from adhering to endothelial vascular cell adhesion molecule 1 (VCAM-1) (22), but there is no data demonstrating the direct impact of natalizumab on further leukocyte adhesion mediated by endothelial ICAM-1." }
  ]

def drug_ocrelizumab_demyelination : Statement where
  id := "drug_ocrelizumab_demyelination"
  text := "ocrelizumab lowers demyelination"
  claim := .effect ocrelizumab .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 42964802, year := 2026, kind := .observational, polarity := .refutes, note := "Over the subsequent two years, she experienced recurrent flares of TMS with new demyelinating lesions despite disease-modifying therapy (DMT) with ocrelizumab, resulting in progressive disability accrual." }
  ]

def drug_ofatumumab_demyelination : Statement where
  id := "drug_ofatumumab_demyelination"
  text := "ofatumumab lowers demyelination"
  claim := .effect ofatumumab .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 41096667, year := 2025, kind := .review, polarity := .supports, note := "In a phase II trial in RRMS, ofatumumab reduced enhancing lesions at 12 weeks across multiple dosing regimens, emphasizing the unclear optimal extent of B-cell suppression for these patients [72]." },
    { pmid := 41239063, year := 2025, kind := .observational, polarity := .supports, note := "The seminal MIRROR study assessing efficacy and safety outcomes of ofatumumab demonstrated an approximate 65% reduction in the cumulative number of new MS lesions for all ofatumumab dose groups compared to placebo [9]." },
    { pmid := 41488677, year := 2025, kind := .observational, polarity := .supports, note := "Ofatumumab, a fully human anti-CD20 monoclonal antibody, has demonstrated robust efficacy in relapsing forms of MS by selectively targeting and depleting circulating B cells, thereby attenuating the autoimmune cascade responsible for demyelination and axonal injury (2)." },
    { pmid := 42741082, year := 2026, kind := .observational, polarity := .supports, note := "Ofatumumab, one of the DMTs, is an anti-CD20 monoclonal antibody that depletes circulating B cells to suppress demyelination and is used to prevent relapse and slow the progression of MS." },
    { pmid := 42793314, year := 2026, kind := .review, polarity := .supports, note := "MRI was used to study patients with recurrent forms of MS in the phase II of trials of ofatumumab, which revealed a significant decrease in the activity of new CNS lesions compared with baseline or compared with placebo [33,34]." }
  ]

def drug_ozanimod_demyelination : Statement where
  id := "drug_ozanimod_demyelination"
  text := "ozanimod lowers demyelination"
  claim := .effect ozanimod .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 34535564, year := 2021, kind := .mechanistic, polarity := .supports, note := "Hence, in the experimental autoimmune encephalomyelitis model, ozanimod exposures sufficient to engage S1P 1 , but not S1P 5 , resulted in reduced circulating lymphocytes, disease scores, and body weight loss; reduced inflammation, demyelination, and apoptotic cell counts in the spinal cord; and reduced circulating levels of the neuronal degeneration marker, neurofilament light." },
    { pmid := 37149155, year := 2023, kind := .review, polarity := .supports, note := "Ozanimod blocked cuprizone-induced demyelination (Selkirk et al., 2021)." },
    { pmid := 38533505, year := 2024, kind := .mechanistic, polarity := .supports, note := "Ozanimod was effective in reducing the clinical severity of EAE and reducing the percentage of autoreactive CD4 + and CD8 + T cells along with significant inhibition of lymphocyte infiltration into the spinal cord, accompanied by reversed demyelination." },
    { pmid := 42780639, year := 2026, kind := .review, polarity := .supports, note := "In EAE, exposure to ozanimod reduced inflammation, demyelination and neurodegeneration." }
  ]

def drug_peginterferonBeta1a_demyelination : Statement where
  id := "drug_peginterferonBeta1a_demyelination"
  text := "peginterferon beta-1a lowers demyelination"
  claim := .effect peginterferonBeta1a .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 41583439, year := 2025, kind := .review, polarity := .supports, note := "In the pivotal ADVANCE trial, Plegridy produced meaningful reductions in relapse rates and MRI lesion activity, and these therapeutic gains were maintained over several years in extension studies (196)." },
    { pmid := 42058731, year := 2026, kind := .review, polarity := .supports, note := "In the Phase III Trial of PEGylated ylated IFN β−1a in Relapsing–Remitting Multiple Sclerosis (ADVANCE) study, peginterferon β−1a administered every 2 weeks significantly reduced annualized relapse rate, MRI lesion burden and risk of disability progression compared with placebo, with a safety profile similar to conventional IFNs [214]." }
  ]

def drug_ponesimod_demyelination : Statement where
  id := "drug_ponesimod_demyelination"
  text := "ponesimod lowers demyelination"
  claim := .effect ponesimod .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 37480622, year := 2023, kind := .mechanistic, polarity := .supports, note := "Ponesimod (ACT-128800 (Z,Z)-5-[3-chloro-4-(2R)-2,3-dihydroxy-propoxy)-benzylidene]-2-propylimino-3-o-tolylthiazolidin-4-one) was developed as a specific S1PR1 antagonist that does not require phosphorylation for its activity.19 The specificity of Ponesimod is 4.4-fold higher for targeting S1PR1 and 150-fold lower for activating S1PR3 as compared to S1P.22 Therefore, Ponesimod is a highly selective S1PR1 modulator.22,23 Ponesimod attenuates inflammation, demyelination and axonal loss in the brain and spinal cord of mice with experimental autoimmune encephalomyelitis (EAE), an animal model for MS.24 Recently, Ponesimod has been approved by the FDA for MS therapy.25 Tissue distribution studies show that Ponesimod can penetrate the blood–brain-barrier and partition to the brain and spinal cord.19,26 These studies indicate that, in addition to preventing access of lymphocytes to the CNS, Ponesimod may have also direct effects on neuroprotection and anti-neuroinflammation via downregulating S1PR1 cell signaling pathways in neural cells." },
    { pmid := 38162670, year := 2023, kind := .review, polarity := .supports, note := "In addition, ponesimod prevented cuprizone-induced demyelination in the cingulum of an EAE mouse model, supporting protective and likely selective effects against demyelination in the brain (93)." },
    { pmid := 42780639, year := 2026, kind := .review, polarity := .supports, note := "In cuprizone mice model, preventively, ponesimod was administered simultaneously with cuprizone, while therapeutically, it was given after cuprizone exposition. Results showed reduced demyelination and signs of remyelination with prolonged exposure (13)." }
  ]

-- drug_prednisolone_demyelination: no sound quote, no statement.

def drug_prednisone_demyelination : Statement where
  id := "drug_prednisone_demyelination"
  text := "prednisone lowers demyelination"
  claim := .effect prednisone .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 29038005, year := 2018, kind := .mechanistic, polarity := .supports, note := "CPZ-induced demyelination was observed to be alleviated in PDN-treated mice based on luxol fast blue (LFB) staining and myelin basic protein (MBP) expression analyses." },
    { pmid := 33669242, year := 2021, kind := .review, polarity := .supports, note := "Specifically, the synthetic GC prednisone, which is often given to MS patients for its anti-inflammatory properties, alleviates cuprizone-induced demyelination and inhibits inflammatory cytokines and signaling pathways in mice [49]." }
  ]

def drug_siponimod_demyelination : Statement where
  id := "drug_siponimod_demyelination"
  text := "siponimod lowers demyelination"
  claim := .effect siponimod .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 42268470, year := 2026, kind := .review, polarity := .supports, note := "Siponimod partially reduced demyelination (LFB/PAS, anti-MAG, p < 0.05)." },
    { pmid := 42780639, year := 2026, kind := .review, polarity := .supports, note := "In demyelinating groups, siponimod-treated mice exhibited a significant 25% to 40% decrease in the loss of myelin proteins, mature oligodendrocytes, and axon damage." }
  ]

def drug_teriflunomide_demyelination : Statement where
  id := "drug_teriflunomide_demyelination"
  text := "teriflunomide lowers demyelination"
  claim := .effect teriflunomide .neg (.phenotype s_demyelination)
  evidence := [
    { pmid := 19169851, year := 2009, kind := .mechanistic, polarity := .supports, note := "Teriflunomide at 10 mg/kg significantly reduced inflammation, demyelination, and axonal loss when dosed prophylactically or therapeutically." },
    { pmid := 41972458, year := 2026, kind := .mechanistic, polarity := .supports, note := "Teriflunomide treatment did not affect developmental myelination but attenuated myelin degradation induced by LPC, as assessed by myelin basic protein and myelin oligodendrocyte glycoprotein immunoreactivity." }
  ]

end BioLean.Diseases.MultipleSclerosis
