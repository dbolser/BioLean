import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rheumatoid_arthritis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RheumatoidArthritis

-- drug_tolmetin_arthralgia: no sound quote, no statement.

def drug_nabumetone_arthralgia : Statement where
  id := "drug_nabumetone_arthralgia"
  text := "nabumetone lowers joint pain"
  claim := .effect nabumetone .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 8356999, year := 1993, kind := .observational, polarity := .supports, note := "In contrast, nabumetone was significantly (p < or = 0.02) more effective than the comparator NSAIDs in RA patients for the global assessments of disease activity, pain relief, and improving the Activities and Lifestyle Index, primarily due to the poor response in the ibuprofen and piroxicam treatment groups." },
    { pmid := 15456329, year := 2004, kind := .review, polarity := .supports, note := "Nabumetone is clinically used mainly for the management of patients with osteoarthritis (OA) or rheumatoid arthritis (RA) to reduce pain and inflammation." },
    { pmid := 40572523, year := 2025, kind := .review, polarity := .supports, note := "Nabumetone (4-(6-methoxynaphthalen-2-yl) butan-2-one, Figure 1), on the other hand, is a non-acidic prodrug that is clinically used to relieve pain and inflammation in the treatment of patients with osteoarthritis or rheumatoid arthritis [23]." }
  ]

def drug_oxaprozin_arthralgia : Statement where
  id := "drug_oxaprozin_arthralgia"
  text := "oxaprozin lowers joint pain"
  claim := .effect oxaprozin .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 35907929, year := 2022, kind := .review, polarity := .supports, note := "Oxaprozin is a nonsteroidal anti-inflammatory drug which is useful in arthritis disease to improve swelling and pain." }
  ]

def drug_celecoxib_arthralgia : Statement where
  id := "drug_celecoxib_arthralgia"
  text := "celecoxib lowers joint pain"
  claim := .effect celecoxib .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 10804043, year := 2000, kind := .review, polarity := .supports, note := "All dosages of celecoxib (100 to 400 mg twice daily) and naproxen 500 mg twice daily produced significant anti-inflammatory and analgesic effects in patients with active rheumatoid arthritis." },
    { pmid := 42606636, year := 2026, kind := .observational, polarity := .supports, note := "Celecoxib provided rapid, sustained OA pain relief across the two subpopulations." }
  ]

-- drug_diclofenac_arthralgia: no sound quote, no statement.

def drug_fenoprofen_arthralgia : Statement where
  id := "drug_fenoprofen_arthralgia"
  text := "fenoprofen lowers joint pain"
  claim := .effect fenoprofen .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 4590669, year := 1974, kind := .observational, polarity := .supports, note := "Fenoprofen, a compound with analgesic, anti-inflammatory, and antipyretic properties in animals, has been compared with placebo in a double-blind cross-over trial in 60 patients with rheumatoid arthritis. There was a statistically highly significant reduction in pain, duration of morning stiffness, analgesic requirements, and articular index, with increase in grip strength." },
    { pmid := 38607180, year := 2024, kind := .review, polarity := .supports, note := "Fenoprofen, a nonsteroidal anti-inflammatory drug [81], is usually used to relieve the pain from osteoarthritis and rheumatoid arthritis." }
  ]

def drug_naproxen_arthralgia : Statement where
  id := "drug_naproxen_arthralgia"
  text := "naproxen lowers joint pain"
  claim := .effect naproxen .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 18514729, year := 2008, kind := .observational, polarity := .supports, note := "After 90 h the reduction in the pain score was 44.7 mm and 46.0 mm for prednisolone and naproxen, respectively (difference 1.3 mm; 95% CI -9.8 to 7.1), suggesting equivalence." },
    { pmid := 41347637, year := 2026, kind := .review, polarity := .supports, note := "Naproxen, a nonsteroidal anti‐inflammatory drug (NSAID), is indicated to relieve pain and inflammation in OA, rheumatoid arthritis, and other painful musculoskeletal conditions [20]." }
  ]

-- drug_sulindac_arthralgia: no sound quote, no statement.

-- drug_meclofenamicAcid_arthralgia: no sound quote, no statement.

def drug_ibuprofen_arthralgia : Statement where
  id := "drug_ibuprofen_arthralgia"
  text := "ibuprofen lowers joint pain"
  claim := .effect ibuprofen .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 2052056, year := 1991, kind := .observational, polarity := .supports, note := "The mean improvement (change) in the scores on the pain scale of the Health Assessment Questionnaire was 0.33 with acetaminophen (95 percent confidence interval, 0.14 to 0.52), 0.30 with the low dose of ibuprofen (95 percent confidence interval, 0.09 to 0.51), and 0.35 with the high dose of ibuprofen (95 percent confidence interval, 0.13 to 0.57)." },
    { pmid := 41108024, year := 2025, kind := .review, polarity := .refutes, note := "In contrast, ibuprofen 400 mg by mouth three times daily and ketoprofen 50 mg by mouth three times daily showed little to no improvement in pain scores [16]." }
  ]

def drug_piroxicam_arthralgia : Statement where
  id := "drug_piroxicam_arthralgia"
  text := "piroxicam lowers joint pain"
  claim := .effect piroxicam .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 41108024, year := 2025, kind := .review, polarity := .supports, note := "In the 5-point pain scale subgroup, etodolac (200 mg and 300 mg) and piroxicam demonstrated the greatest pain relief among all treatments." }
  ]

def drug_ketoprofen_arthralgia : Statement where
  id := "drug_ketoprofen_arthralgia"
  text := "ketoprofen lowers joint pain"
  claim := .effect ketoprofen .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 41108024, year := 2025, kind := .review, polarity := .refutes, note := "In contrast, ibuprofen 400 mg by mouth three times daily and ketoprofen 50 mg by mouth three times daily showed little to no improvement in pain scores [16]." }
  ]

-- drug_meloxicam_arthralgia: no sound quote, no statement.

-- drug_indomethacin_arthralgia: no sound quote, no statement.

def drug_etodolac_arthralgia : Statement where
  id := "drug_etodolac_arthralgia"
  text := "etodolac lowers joint pain"
  claim := .effect etodolac .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 40872546, year := 2025, kind := .observational, polarity := .supports, note := "Etodolac is well recognized for its therapeutic benefits in managing symptoms associated with various types of arthritis and other pain-related conditions, primarily through the reduction of inflammation, swelling, stiffness, and joint pain." },
    { pmid := 41108024, year := 2025, kind := .review, polarity := .supports, note := "Etodolac demonstrated significant pain reduction on a 5-point scale (200 mg: 3.24; 95% CI: 2.86 to 3.63; p < 0.001; 300 mg: 3.35; 95% CI: 2.96 to 3.74; p = 0.00)." }
  ]

-- drug_valdecoxib_arthralgia: no sound quote, no statement.

-- drug_diflunisal_arthralgia: no sound quote, no statement.

def drug_aceclofenac_arthralgia : Statement where
  id := "drug_aceclofenac_arthralgia"
  text := "aceclofenac lowers joint pain"
  claim := .effect aceclofenac .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 34876850, year := 2021, kind := .review, polarity := .supports, note := "Aceclofenac 100 mg twice daily was at least as effective as diclofenac, indomethacin, ketoprofen, and tenoxicam in reducing pain intensity and joint inflammation, and improving morning stiffness and hand grip strength in four 12- to 24-week, randomized clinical trials in patients with confirmed active RA (see Table 4 for dosage details)." }
  ]

def drug_methylprednisoloneHemisuccinate_cytokineProduction : Statement where
  id := "drug_methylprednisoloneHemisuccinate_cytokineProduction"
  text := "methylprednisolone hemisuccinate lowers inflammatory cytokine production"
  claim := .effect methylprednisoloneHemisuccinate .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 16260722, year := 2005, kind := .mechanistic, polarity := .supports, note := "Although high-dose EPO and MPSS suppressed proinflammatory cytokines within the injured spinal cord, only EPO was associated with reduced microglial infiltration, attenuated scar formation, and sustained neurological improvement." }
  ]

def drug_dexamethasonePhosphoricAcid_cytokineProduction : Statement where
  id := "drug_dexamethasonePhosphoricAcid_cytokineProduction"
  text := "dexamethasone phosphoric acid lowers inflammatory cytokine production"
  claim := .effect dexamethasonePhosphoricAcid .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 42625759, year := 2026, kind := .mechanistic, polarity := .supports, note := "These anti‐inflammatory effects of dexamethasone also extend to cytokine production, where IL‐6 and TNF‐α were significantly reduced in ALI mice receiving dexamethasone." },
    { pmid := 42732337, year := 2026, kind := .review, polarity := .supports, note := "Through the action of in vivo enzymes, DXP is gradually released and hydrolyzed into dexamethasone (DXM). DXM exerts its anti-inflammatory effects by inhibiting transcription factors such as NF-κB and AP-1, thereby blocking the MAPK signaling pathway and reducing the production of pro-inflammatory cytokines." },
    { pmid := 42817405, year := 2026, kind := .inVitro, polarity := .refutes, note := "Previous work by de Haij et al. demonstrated that cytokine production by primary human PTECs is largely insensitive to Dexa [11]." }
  ]

def drug_prednisolone_cytokineProduction : Statement where
  id := "drug_prednisolone_cytokineProduction"
  text := "prednisolone lowers inflammatory cytokine production"
  claim := .effect prednisolone .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 2379873, year := 1990, kind := .observational, polarity := .supports, note := "Prednisolone inhibited interleukin 1 release in a dose dependent fashion." },
    { pmid := 31819422, year := 2019, kind := .mechanistic, polarity := .supports, note := "An effective therapy against the disease is glucocorticoids (GCs) such as prednisolone (PD), which can inhibit secretion of pro-inﬂammatory cytokines.7,8" }
  ]

def drug_methylprednisoloneAcetate_cytokineProduction : Statement where
  id := "drug_methylprednisoloneAcetate_cytokineProduction"
  text := "methylprednisolone acetate lowers inflammatory cytokine production"
  claim := .effect methylprednisoloneAcetate .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 9421299, year := 1997, kind := .mechanistic, polarity := .supports, note := "Intraperitoneal administration of methylprednisolone inhibited the induction of TNF-alpha protein in a dose-dependent manner." },
    { pmid := 42330243, year := 2026, kind := .inVitro, polarity := .supports, note := "Lidocaine, methylprednisolone, and methylprednisolone acetate suppressed TNF-α-induced IL-6 expression." }
  ]

-- drug_triamcinoloneAcetonide_cytokineProduction: no sound quote, no statement.

-- drug_cortisoneAcetate_cytokineProduction: no sound quote, no statement.

def drug_dexamethasone_cytokineProduction : Statement where
  id := "drug_dexamethasone_cytokineProduction"
  text := "dexamethasone lowers inflammatory cytokine production"
  claim := .effect dexamethasone .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 41892253, year := 2026, kind := .inVitro, polarity := .supports, note := "DEX significantly reduced inflammatory markers (e.g., PTGS , IL-1β , and IDO) and VEGF expression in both tissues, while CM did not elicit consistent anti-inflammatory effects." },
    { pmid := 42578819, year := 2026, kind := .inVitro, polarity := .supports, note := "Furthermore, dexamethasone reduced metabolic enzyme expression and proinflammatory cytokines, without affecting bacterial control in human macrophages." },
    { pmid := 43168856, year := 2026, kind := .review, polarity := .supports, note := "Dexamethasone inhibits the synthesis of pro-inflammatory cytokines such as tumor necrosis factor-alpha (TNF-α), interleukin (IL)-1β, IL-6, and interferon-gamma while simultaneously promoting the expression of anti-inflammatory proteins [10,11]." }
  ]

def drug_hydrocortisone_cytokineProduction : Statement where
  id := "drug_hydrocortisone_cytokineProduction"
  text := "hydrocortisone lowers inflammatory cytokine production"
  claim := .effect hydrocortisone .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 43041386, year := 2026, kind := .review, polarity := .supports, note := "Modern guidelines demonstrate that 60–100 mg daily hydrocortisone effectively suppresses inflammatory cytokine production while minimizing hypothalamic–pituitary–adrenal axis suppression (18, 19)." }
  ]

-- drug_prednisone_cytokineProduction: no sound quote, no statement.

-- drug_methylprednisolone_cytokineProduction: no sound quote, no statement.

def drug_etanercept_cytokineSignalling : Statement where
  id := "drug_etanercept_cytokineSignalling"
  text := "etanercept lowers cytokine-mediated signalling"
  claim := .effect etanercept .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 11096165, year := 2000, kind := .observational, polarity := .supports, note := "Etanercept, which blocks the action of tumor necrosis factor, reduces disease activity in patients with long-standing rheumatoid arthritis." },
    { pmid := 20194223, year := 2010, kind := .review, polarity := .supports, note := "Anti-TNF agents infliximab, adalimumab and etanercept bind to and neutralize soluble TNF-alpha, but exert different effects on transmembrane TNF-alpha-expressing cells (TNF-alpha-producing cells)." },
    { pmid := 30747501, year := 2019, kind := .observational, polarity := .supports, note := "Etanercept is a dimeric fusion protein (comprising the extracellular ligand‐binding domain of the human TNF p75 receptor linked to the Fc portion of human IgG1) that inhibits the activity of TNFα and TNFβ 33." },
    { pmid := 43053046, year := 2026, kind := .mechanistic, polarity := .supports, note := "Etanercept interrupts the cascade by neutralising TNF-α and is associated with preservation of barrier integrity and attenuation of neuronal death programmes." }
  ]

def drug_adalimumab_cytokineSignalling : Statement where
  id := "drug_adalimumab_cytokineSignalling"
  text := "adalimumab lowers cytokine-mediated signalling"
  claim := .effect adalimumab .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 20194223, year := 2010, kind := .review, polarity := .supports, note := "Anti-TNF agents infliximab, adalimumab and etanercept bind to and neutralize soluble TNF-alpha, but exert different effects on transmembrane TNF-alpha-expressing cells (TNF-alpha-producing cells)." },
    { pmid := 42696910, year := 2026, kind := .inVitro, polarity := .supports, note := "Adalimumab neutralized supernatant TNF-α but failed to suppress MIF-driven IL-6 and IL-1β activation, whereas ISO-1 and anti-CD74 effectively blocked MIF-induced effects at all levels examined." }
  ]

def drug_infliximab_cytokineSignalling : Statement where
  id := "drug_infliximab_cytokineSignalling"
  text := "infliximab lowers cytokine-mediated signalling"
  claim := .effect infliximab .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 12466181, year := 2002, kind := .observational, polarity := .supports, note := "To evaluate the potentials of infliximab, a mouse-human chimeric immunoglobulin G1 monoclonal antibody that binds both the soluble form and the membrane-bound precursor of tumor necrosis factor-alpha (TNF-alpha), thus inhibiting a broad range of biologic activities of TNF-alpha, in the therapy of patients with acute HLA B27-associated anterior uveitis." },
    { pmid := 15870671, year := 2005, kind := .observational, polarity := .supports, note := "Cases were retrospectively collected from clinicians throughout the United States who had used infliximab, a chimeric murine/human immunoglobulin (Ig)G1 monoclonal antibody that binds specifically to human TNF-alpha-1, for patients with KS who had either persistent arthritis or persistent or recrudescent fever > or =48 hours following infusion of 2 g/kg of IVIG." },
    { pmid := 19364087, year := 2009, kind := .observational, polarity := .supports, note := "Infliximab is a human-murine chimeric monoclonal antibody that specifically binds to and neutralizes soluble TNF-alpha." },
    { pmid := 34703704, year := 2021, kind := .observational, polarity := .supports, note := "Infliximab is a chimeric monoclonal antibody that targets TNF alpha (cytokine involved in modulation of inflammatory responses) and neutralizes its effects." },
    { pmid := 41832369, year := 2026, kind := .review, polarity := .supports, note := "Infliximab is a κ-κ-chain-containing monoclonal IgG1 antibody with high affinity for both the transmembrane and soluble forms of TNF, thereby interrupting pro-inflammatory signaling pathways. The interaction between TNF and its receptors is prevented by binding TNF with the antibody." }
  ]

def drug_certolizumabPegol_cytokineSignalling : Statement where
  id := "drug_certolizumabPegol_cytokineSignalling"
  text := "certolizumab pegol lowers cytokine-mediated signalling"
  claim := .effect certolizumabPegol .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 19894782, year := 2009, kind := .review, polarity := .supports, note := "Certolizumab pegol is a PEGylated humanized Fab' monoclonal antibody that targets and neutralizes both membrane-bound and soluble tumor necrosis factor (TNF)-alpha, preventing inflammation and consequently the destruction of cartilage and bone." },
    { pmid := 20477691, year := 2009, kind := .review, polarity := .supports, note := "Certolizumab pegol is a polyethylene glycolated FAb' fragment of a humanized anti-TNF-alpha monoclonal antibody. This pegylated molecule binds with circulating TNF-alpha and forms an inactive complex that is then eliminated from the body." },
    { pmid := 20194223, year := 2010, kind := .review, polarity := .supports, note := "Although these kinds of analysis at the molecular level have not been performed, certolizumab pegol showed similar potency in neutralizing soluble TNF-α to infliximab, adalimumab and etanercept [89]." },
    { pmid := 33614722, year := 2021, kind := .observational, polarity := .supports, note := "Certolizumab pegol is a humanized antigen-binding fragment of a monoclonal antibody which binds to TNF-alpha." }
  ]

def drug_golimumab_cytokineSignalling : Statement where
  id := "drug_golimumab_cytokineSignalling"
  text := "golimumab lowers cytokine-mediated signalling"
  claim := .effect golimumab .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 20635122, year := 2010, kind := .observational, polarity := .supports, note := "Application of the model is demonstrated with data from a phase 3 clinical trial of golimumab, a human IgG1kappa monoclonal antibody that binds with high affinity and specificity to tumor necrosis factor (TNF)-alpha, in patients with rheumatoid arthritis." },
    { pmid := 36606106, year := 2023, kind := .review, polarity := .supports, note := "Golimumab is a monoclonal Ab that can bind both soluble and transmembrane TNF, thereby preventing binding and activity of the TNF-alpha receptors, and is administered by subcutaneous injections (50 or 100 mg) every four weeks [28]." }
  ]

def drug_tocilizumab_cytokineSignalling : Statement where
  id := "drug_tocilizumab_cytokineSignalling"
  text := "tocilizumab lowers cytokine-mediated signalling"
  claim := .effect tocilizumab .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 18625622, year := 2008, kind := .observational, polarity := .supports, note := "Tocilizumab is a humanised anti-IL-6R monoclonal antibody that prevents IL-6 from binding to IL-6R.14" },
    { pmid := 42488529, year := 2026, kind := .mechanistic, polarity := .supports, note := "Local application of a tocilizumab-loaded sustained-release hydrogel to neutralize IL-6 signaling in the injured area reduces immune cell infiltration and alleviates the immune response while promoting axonal regeneration and synapse formation, ultimately improving the prognosis in SCI mice." },
    { pmid := 42759885, year := 2026, kind := .observational, polarity := .supports, note := "Participants were studied on one occasion, where they received either saline 0.9% as placebo (saline) or the IL-6 receptor antibody (IL-6R ab) tocilizumab, which blocks all IL-6-induced signaling [22] and thus IL-6 activity, and performed a continuous moderate-intensity exercise bout." },
    { pmid := 42768705, year := 2026, kind := .observational, polarity := .supports, note := "Tocilizumab is a monoclonal antibody that targets the IL‐6 receptor, preventing IL‐6 from binding and exerting its biological effects [3]." }
  ]

def drug_sarilumab_cytokineSignalling : Statement where
  id := "drug_sarilumab_cytokineSignalling"
  text := "sarilumab lowers cytokine-mediated signalling"
  claim := .effect sarilumab .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 27722854, year := 2017, kind := .observational, polarity := .supports, note := "The investigational drug sarilumab is a human monoclonal antibody (mAb) that blocks IL-6 from binding to both membrane-bound and soluble IL-6Rα [16]." },
    { pmid := 28579757, year := 2017, kind := .review, polarity := .supports, note := "Sarilumab is a fully human IgG1 monoclonal antibody that binds to both soluble and membrane-bound IL-6Rα with high affinity (Figure 1), thereby interfering with cis- and trans-IL-6-mediated inflammatory pathway.60" },
    { pmid := 35890286, year := 2022, kind := .inVitro, polarity := .supports, note := "Sarilumab is a monoclonal antibody that targets the membrane-bound and the soluble form of the IL-6 receptor and thus inhibits IL-6-mediated signal transduction in cells [16]." },
    { pmid := 38001504, year := 2023, kind := .observational, polarity := .supports, note := "Sarilumab is a biologic disease-modifying antirheumatic drug (bDMARD) that exhibits specific binding affinity to both soluble and membrane-bound IL-6 receptors (IL-6R), thereby inhibiting IL-6 mediated signaling." },
    { pmid := 38393945, year := 2024, kind := .review, polarity := .supports, note := "Structural comparisons with the IL-6/IL-6R/gp130 complex indicate that sarilumab and tocilizumab probably inhibit IL-6/IL-6R signaling by competing for the IL-6 binding site." },
    { pmid := 40988741, year := 2025, kind := .observational, polarity := .supports, note := "Sarilumab is a fully humanized IgG1 subclass monoclonal antibody that targets the IL-6 receptor α (including soluble sIL-6Rα and membrane-bound mIL-6Rα), effectively blocking IL-6-mediated signal transduction and regulating inflammation (6)." }
  ]

def drug_anakinra_cytokineSignalling : Statement where
  id := "drug_anakinra_cytokineSignalling"
  text := "anakinra lowers cytokine-mediated signalling"
  claim := .effect anakinra .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 30459597, year := 2018, kind := .review, polarity := .supports, note := "Blocking IL-1 entered the clinical arena with anakinra, the recombinant form of the naturally occurring IL-1 receptor antagonist (IL-1Ra); IL-1Ra prevents the binding of IL-1α as well as IL-1β to IL-1R1." },
    { pmid := 42693602, year := 2026, kind := .mechanistic, polarity := .supports, note := "A therapeutic blockade of the IL1R1-signaling by i.p. administration of the IL-1-receptor antagonist Anakinra showed the same effect; the severity of acute pancreatitis and fibrogenesis during chronic pancreatitis were reduced." }
  ]

def drug_baricitinib_cytokineSignalling : Statement where
  id := "drug_baricitinib_cytokineSignalling"
  text := "baricitinib lowers cytokine-mediated signalling"
  claim := .effect baricitinib .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 24965573, year := 2014, kind := .observational, polarity := .supports, note := "Baricitinib (also known as LY3009104 or INCB028050), a novel and potent small molecule inhibitor of Janus kinase family of enzymes (JAKs) with selectivity for JAK1 and JAK2, is currently in clinical development for the treatment of rheumatoid arthritis (RA) and other inflammatory disorders." },
    { pmid := 32645632, year := 2020, kind := .review, polarity := .supports, note := "Baricitinib intracellularly inhibits the proinflammatory signal of several cytokines by suppressing Janus kinase (JAK) JAK1/JAK2." },
    { pmid := 34824210, year := 2021, kind := .review, polarity := .supports, note := "Moreover, baricitinib inhibits inflammation via JAK1/2-mediated cytokine signaling.381,382" }
  ]

def drug_tofacitinib_cytokineSignalling : Statement where
  id := "drug_tofacitinib_cytokineSignalling"
  text := "tofacitinib lowers cytokine-mediated signalling"
  claim := .effect tofacitinib .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 41438753, year := 2025, kind := .observational, polarity := .supports, note := "Treatment with tofacitinib reduced STAT hyperphosphorylation and improved disease outcomes." },
    { pmid := 42300713, year := 2026, kind := .review, polarity := .supports, note := "JAKi (such as tofacitinib, baricitinib, and upadacitinib) target JAK1, JAK2, or both, and therefore effectively block the downstream signaling inflammatory molecules like IL‐6." },
    { pmid := 42603447, year := 2026, kind := .inVitro, polarity := .supports, note := "In vitro cell experiments further demonstrated that the JAK inhibitor tofacitinib suppresses STAT phosphorylation in myeloid and T cells, myeloid NETosis, and IL-17A production." },
    { pmid := 42825998, year := 2026, kind := .inVitro, polarity := .supports, note := "Dose–response curves show how five JAK inhibitors (povorcitinib, upadacitinib, abrocitinib, baricitinib, and tofacitinib) inhibit pSTAT3 signaling induced by submaximal concentrations of IL-6 (100 ng/mL; JAK1-mediated; red curves) and TPO (50 ng/mL; JAK2-mediated; blue curves) in human whole blood." },
    { pmid := 42997327, year := 2026, kind := .review, polarity := .supports, note := "Tofacitinib (TF) is an oral JAKi that primarily acts on the JAK1/JAK3 binding site and reduces inflammatory responses by inhibiting the JAK–signal transducer and activator of transcription (STAT) signaling pathway." }
  ]

def drug_filgotinib_cytokineSignalling : Statement where
  id := "drug_filgotinib_cytokineSignalling"
  text := "filgotinib lowers cytokine-mediated signalling"
  claim := .effect filgotinib .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 33237566, year := 2020, kind := .review, polarity := .supports, note := "Filgotinib modulates the JAK-STAT signalling pathway by preventing the phosphorylation and activation of STATs." },
    { pmid := 33741556, year := 2021, kind := .inVitro, polarity := .supports, note := "Filgotinib inhibited JAK1-mediated signalling similarly to other JAKinibs, but with less inhibition of JAK2-dependent and JAK3-dependent pathways, providing a mechanistic rationale for its apparently differentiated efficacy:safety profile." },
    { pmid := 41922492, year := 2026, kind := .inVitro, polarity := .supports, note := "In PDAC cells, we also observed that filgotinib could effectively inhibit p-STAT3 without a significant downregulation of STAT3 (Figure S5A, B)." },
    { pmid := 43162609, year := 2026, kind := .observational, polarity := .supports, note := "Filgotinib is an oral, preferential JAK1 inhibitor. By preferentially inhibiting JAK1, it modulates signaling downstream of a subset of proinflammatory cytokines within the JAK–STAT pathway, with a cytokine-signaling profile that differs from inhibition of JAK2 or JAK3." }
  ]

def drug_upadacitinib_cytokineSignalling : Statement where
  id := "drug_upadacitinib_cytokineSignalling"
  text := "upadacitinib lowers cytokine-mediated signalling"
  claim := .effect upadacitinib .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 31375130, year := 2019, kind := .inVitro, polarity := .supports, note := "For example, tofacitinib and upadacitinib were the most potent inhibitors of the JAK1/3-dependent cytokines tested (interleukin [IL]-2, IL-4, IL-15, and IL-21) with lower IC 50 values and increased time above IC 50 translating to a greater overall inhibition of STAT signaling during the dosing interval." },
    { pmid := 34824210, year := 2021, kind := .review, polarity := .supports, note := "Upadacitinib, also named ABT-494, is an orally administered JAK1 inhibitor. It potently inhibits JAK1-dependent cytokines, including IL-6, OSM, IL-2, and IFNγ." },
    { pmid := 42609438, year := 2026, kind := .observational, polarity := .supports, note := "Upadacitinib selectively inhibits JAK1 and thereby modulates the JAK-STAT signaling pathway, reducing downstream transcription of pruritus and inflammation-related cytokines.4,5" },
    { pmid := 42825998, year := 2026, kind := .inVitro, polarity := .supports, note := "Intriguingly, upadacitinib showed almost equipotent inhibition of JAK1 (IL-6 or IL-2 signaling) and JAK2 (TPO) signaling in whole-blood assays, thus displaying a profile akin to nonselective JAK inhibitors." }
  ]

def drug_hydroxychloroquine_cytokineProduction : Statement where
  id := "drug_hydroxychloroquine_cytokineProduction"
  text := "hydroxychloroquine lowers inflammatory cytokine production"
  claim := .effect hydroxychloroquine .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 9002011, year := 1997, kind := .inVitro, polarity := .supports, note := "We observed that chloroquine and hydroxychloroquine equally inhibit PHA induced TNF-alpha and IFN-gamma production, and LPS induced TNF-alpha and IL-6 production, while PHA induced IL-6 production was not affected." },
    { pmid := 41655684, year := 2026, kind := .mechanistic, polarity := .supports, note := "HCQ inhibited DCs maturation, enhanced immunosuppressive markers [(programmed death-ligand1 (PD-L1), indoleamine 2,3-dioxygenase (IDO), immunoglobulin-like transcript (ILT)-3], suppressed pro-inflammatory cytokines while elevating anti-inflammatory cytokines both in vivo and in vitro." },
    { pmid := 42155905, year := 2026, kind := .inVitro, polarity := .supports, note := "Moreover, HCQ markedly suppressed PEDV-induced expression of pro-inflammatory cytokines, including IL-1β, IL-6, IL-8, and TNF-α, and attenuated activation of the nuclear factor kappa B (NF-κB) signaling pathway." }
  ]

def drug_methotrexate_cytokineProduction : Statement where
  id := "drug_methotrexate_cytokineProduction"
  text := "methotrexate lowers inflammatory cytokine production"
  claim := .effect methotrexate .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 42737864, year := 2026, kind := .review, polarity := .supports, note := "The primary mechanism for MTX is its involvement in the inhibition of folate-dependent enzymes, suppression of purine and pyrimidine synthesis, and inflammatory signaling pathway modulation, eventually leading to reduced immune-cell proliferation and cytokine production [15]." },
    { pmid := 43032676, year := 2026, kind := .observational, polarity := .supports, note := "Methotrexate (MTX) is the main traditional therapy for treating RA. It was originally developed as an anti-folate but is now best known for its anti-inflammatory effects, which increase extracellular adenosine levels, thereby suppressing immune activity and cytokine production." }
  ]

def drug_sulfasalazine_cytokineProduction : Statement where
  id := "drug_sulfasalazine_cytokineProduction"
  text := "sulfasalazine lowers inflammatory cytokine production"
  claim := .effect sulfasalazine .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 12135912, year := 2002, kind := .inVitro, polarity := .supports, note := "Treatment of placenta, amnion, and choriodecidua with SASP at concentrations 5 mM or greater significantly inhibited the release of IL-6, IL-8, and TNF-alpha, and NF-kappaB activation (ANOVA, P < 0.05)." },
    { pmid := 42657748, year := 2026, kind := .review, polarity := .supports, note := "Sulfasalazine inhibits NFκB activation, decreases proinflammatory cytokine production, and reduces reactive oxygen species, which may reduce atherosclerotic plaque progression." }
  ]

def drug_auranofin_cytokineProduction : Statement where
  id := "drug_auranofin_cytokineProduction"
  text := "auranofin lowers inflammatory cytokine production"
  claim := .effect auranofin .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 26895605, year := 2016, kind := .mechanistic, polarity := .supports, note := "In addition to reducing the bacterial load, topical treatment of auranofin greatly reduced the production of inflammatory cytokines, including tumour necrosis factor-α (TNFα), interleukin-6 (IL-6), interleukin-1 beta (IL-1β) and monocyte chemoattractant protein-1 (MCP-1), in infected skin lesions." },
    { pmid := 34072916, year := 2021, kind := .inVitro, polarity := .supports, note := "However, auranofin significantly inhibited the levels of NO, monocyte chemoattractant protein-1, and pro-inflammatory cytokines, such as interleukin (IL)-1β, tumor necrosis factor-α, and IL-6, which had been increased by co-treatment with PA and LPS." },
    { pmid := 42381129, year := 2026, kind := .review, polarity := .supports, note := "Auranofin, a drug for rheumatoid arthritis, shows potential in treating metabolic syndrome and NAFLD through immune regulation. In C57BL/6 mice, it reduced HFD-induced hepatic steatosis. It also suppressed inflammasome-related markers including NLRP3, caspase-1, IL-1β, and IL-18." },
    { pmid := 42921893, year := 2026, kind := .inVitro, polarity := .supports, note := "Importantly, when assessed in the context of active SARS‐CoV‐2 infection, Auranofin produced a more pronounced effect, reducing NF‐κB activation by over three‐fold (Figure S5C), accompanied by an approximately two‐fold decrease in TNF‐α expression (Figure S5D)." }
  ]

def drug_abatacept_autoimmuneResponse : Statement where
  id := "drug_abatacept_autoimmuneResponse"
  text := "abatacept lowers the autoimmune response"
  claim := .effect abatacept .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 42718826, year := 2026, kind := .review, polarity := .supports, note := "Abatacept, a recombinant fusion protein comprising human immunoglobulin G (IgG) and the extracellular domain of cytotoxic T lymphocyte-associated protein 4 (CTLA-4Ig), selectively binds to CD80/CD86 on APCs effectively preventing CD28 signaling on T cells, attenuating T-cell activation and proliferation (10–12)." },
    { pmid := 42787587, year := 2026, kind := .review, polarity := .supports, note := "Abatacept (CTLA4-Ig) is the best-characterized therapeutic agent targeting CTLA-4 and has been widely applied in AD therapy (69, 76). It mimics checkpoint signaling while retaining immunoglobulin properties. By competitively binding CD80/CD86 on APCs with greater affinity than CD28, it suppresses T-cell co-stimulation, reduces effector cytokine secretion (IL-2, IFN-γ), limits effector T-cell proliferation, and modulates Treg activity (Figure 4)." },
    { pmid := 42794643, year := 2026, kind := .mechanistic, polarity := .supports, note := "Systemic abatacept—a soluble CTLA-4-Ig fusion protein competitively blocking CD28–CD80/CD86 engagement—reduced post-interventional intimal thickening by 58.5% in the femoral cuff model and accelerated atherosclerosis by 78.1% in hypercholesterolemic ApoE3*Leiden mice, with reduced splenic CD4+ T-cell activation markers, lower interferon-γ and higher interleukin-10 [67]." }
  ]

def drug_leflunomide_autoimmuneResponse : Statement where
  id := "drug_leflunomide_autoimmuneResponse"
  text := "leflunomide lowers the autoimmune response"
  claim := .effect leflunomide .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 42698059, year := 2026, kind := .review, polarity := .supports, note := "Leflunomide inhibits dihydroorotate dehydrogenase, reducing de novo pyrimidine synthesis and thereby limiting activated T and B cell proliferation." },
    { pmid := 42734877, year := 2026, kind := .review, polarity := .supports, note := "LEF acts directly on B cells by reducing proliferation, and also reduces ADA production by inhibiting TFH cells and inducing Treg cells, leading to B cell inhibition." },
    { pmid := 42871157, year := 2026, kind := .review, polarity := .supports, note := "DHODH inhibition is clinically validated in autoimmune disease through leflunomide or teriflunomide, which restricts de novo pyrimidine synthesis and lymphocyte proliferation.97–99" },
    { pmid := 43080792, year := 2026, kind := .review, polarity := .supports, note := "Leflunomide (LEF) is a disease-modifying antirheumatic drug that primarily inhibits dihydroorotate dehydrogenase, thereby suppressing de novo pyrimidine synthesis and limiting activated lymphocyte proliferation." }
  ]

def drug_azathioprine_autoimmuneResponse : Statement where
  id := "drug_azathioprine_autoimmuneResponse"
  text := "azathioprine lowers the autoimmune response"
  claim := .effect azathioprine .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 1569921, year := 1992, kind := .inVitro, polarity := .supports, note := "Azathioprine, on the other hand, inhibits proliferation by a mechanism independent of purine ribonucleotide depletion." },
    { pmid := 42734877, year := 2026, kind := .review, polarity := .supports, note := "In summary, the antimetabolites MMF, azathioprine, and leflunomide reduce antibody production by disrupting nucleic acid synthesis in lymphocytes, impairing lymphocyte proliferation [42, 44, 54]." },
    { pmid := 43093891, year := 2026, kind := .review, polarity := .supports, note := "The two most common antimetabolites are mycophenolate mofetil, which inhibits inosine monophosphate dehydrogenase, resulting in inhibition of T- and B-cell production, and azathioprine, a purine analogue that inhibits purine synthesis, reducing T-cell production." }
  ]

def drug_cyclosporine_autoimmuneResponse : Statement where
  id := "drug_cyclosporine_autoimmuneResponse"
  text := "cyclosporine lowers the autoimmune response"
  claim := .effect cyclosporine .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 41361657, year := 2025, kind := .review, polarity := .supports, note := "Cyclosporine, tacrolimus, pimecrolimus and newer derivatives of cyclosporine such as voclosporin are calcineurin inhibitors (CNIs), have a potent immunosuppressant effect. They act by inhibiting the calcium dependent phosphatase, calcineurin. This process inhibits the phosphorylation of Nuclear Factor of Activated T-cells (NFAT) and the transcription of IL-2, which results in impaired T-cell activation." },
    { pmid := 42589028, year := 2026, kind := .mechanistic, polarity := .supports, note := "Prednisolone exerts broad anti-inflammatory and immunosuppressive effects, whereas cyclosporine suppresses T-cell activation through inhibition of calcineurin-dependent signaling and reduced cytokine production, including IL-2 [11,12]." },
    { pmid := 42762229, year := 2026, kind := .observational, polarity := .supports, note := "CsA dampens T cell proliferation by inhibiting the phosphatase calcineurin [42]." },
    { pmid := 43028283, year := 2026, kind := .review, polarity := .supports, note := "CNIs, including tacrolimus and cyclosporine, inhibit calcineurin activity and prevent NF-AT nuclear translocation, suppressing T-cell activation and cytokine release." }
  ]

def drug_rituximab_bCells : Statement where
  id := "drug_rituximab_bCells"
  text := "rituximab lowers B cell and plasma cell responses"
  claim := .effect rituximab .neg (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 18272891, year := 2008, kind := .observational, polarity := .supports, note := "Rituximab, a monoclonal antibody, selectively targets and depletes CD20+ B lymphocytes." },
    { pmid := 29736302, year := 2018, kind := .review, polarity := .supports, note := "The binding to CD20 enables rituximab to deplete subpopulations of B lymphocytes by way of cell-mediation, complement-dependent cytotoxicity, and the promotion of apoptosis and growth arrest." },
    { pmid := 41787696, year := 2026, kind := .observational, polarity := .supports, note := "By removing B cells, rituximab likely reduces autoantibody production and proinflammatory cytokines, 6 although its precise mechanisms are not completely understood, particularly because long‐lived plasma cells and tissue‐resident B cells are spared, 7 yet clinical improvement is often observed." },
    { pmid := 42671316, year := 2026, kind := .inVitro, polarity := .supports, note := "Although systemic rituximab may deplete normal CD20‐positive B cells and impair de novo humoral responses, this on‐target effect is generally clinically manageable through vaccination before treatment, monitoring of B‐cell counts, serum immunoglobulin levels, and infections, and immunoglobulin replacement when clinically indicated." }
  ]

-- drug_penicillamine_rheumatoidFactor: no sound quote, no statement.

def gene_PTPN22_autoimmuneResponse : Statement where
  id := "gene_PTPN22_autoimmuneResponse"
  text := "PTPN22 lowers the autoimmune response"
  claim := .effect g_ptpn22 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 42263152, year := 2026, kind := .inVitro, polarity := .supports, note := "Protein tyrosine phosphatase nonreceptor type 22 (PTPN22) is a key negative regulator of T cell activation, acting with C-terminal Src kinase (Csk) to suppress early T cell receptor (TCR) signaling and maintain immune tolerance." },
    { pmid := 42399866, year := 2026, kind := .observational, polarity := .supports, note := "LYP acts as a negative regulator of B-cell receptor (BCR) and T-cell receptor (TCR) signaling by inhibiting activation from weak BCR/TCR ligation in B cells or T cells and modulating type I interferon responses in myeloid cells, thereby maintaining immune homeostasis and self-tolerance [10, 12, 13]." }
  ]

def gene_CTLA4_autoimmuneResponse : Statement where
  id := "gene_CTLA4_autoimmuneResponse"
  text := "CTLA4 lowers the autoimmune response"
  claim := .effect g_ctla4 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 42406167, year := 2026, kind := .observational, polarity := .supports, note := "In LRBA deficiency, the levels of CTLA-4 on activated T cells decrease due to increased lysosomal degradation, leading to diverse clinical manifestations, including autoimmune manifestations, enteropathy, and endocrinopathy." },
    { pmid := 42510861, year := 2026, kind := .observational, polarity := .supports, note := "CTLA 4 inhibits autoreactive T-cell responses by binding CD80/CD86 ligands with higher affinity than CD28, thereby delivering inhibitory signals [18,19]." }
  ]

-- gene_ETS1_autoimmuneResponse: no sound quote, no statement.

def gene_BACH2_autoimmuneResponse : Statement where
  id := "gene_BACH2_autoimmuneResponse"
  text := "BACH2 lowers the autoimmune response"
  claim := .effect g_bach2 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 42725026, year := 2026, kind := .review, polarity := .supports, note := "BACH2 limits terminal differentiation by restricting chromatin accessibility at sites bound by effector transcription factors such as IRF4 and AP-1, while preserving accessibility at memory-associated genes, including Cxcr5 (70, 71)." },
    { pmid := 42820929, year := 2026, kind := .mechanistic, polarity := .supports, note := "In addition, the TFs Tcf1, Lef1, and Bach2 also block differentiation to effector subsets but promote TFR differentiation (Sumida et al., 2024)." },
    { pmid := 43075044, year := 2026, kind := .review, polarity := .supports, note := "Declining BACH2 weakens repression of effector differentiation programs." }
  ]

-- gene_STAT4_cytokineSignalling: no sound quote, no statement.

def gene_IL6R_cytokineSignalling : Statement where
  id := "gene_IL6R_cytokineSignalling"
  text := "IL6R raises cytokine-mediated signalling"
  claim := .effect g_il6r .pos (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 42938291, year := 2026, kind := .review, polarity := .supports, note := "A functional SNP rs222814 (IL6R Asp358Ala) impairs the classical signalling pathway, which has a protective effect on coronary heart disease (CHD), abdominal aortic aneurysm (AAA), and RA, but predisposes a person to asthma [52]." }
  ]

def gene_TYK2_cytokineSignalling : Statement where
  id := "gene_TYK2_cytokineSignalling"
  text := "TYK2 raises cytokine-mediated signalling"
  claim := .effect g_tyk2 .pos (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 40823507, year := 2025, kind := .inVitro, polarity := .supports, note := "Immunofluorescence analysis demonstrated that LPS stimulation significantly increased p-STAT3 levels in the control group, whereas this induction was markedly attenuated in the TYK2-P1104A group (Figure 4A), suggesting that the mutation may inhibit LPS-triggered STAT3 activation and its downstream inflammatory signaling." },
    { pmid := 42382739, year := 2026, kind := .inVitro, polarity := .supports, note := "CRISPR-Cas9 engineering of rs34536443 into HEK293T cells confirmed reduced TYK2 and STAT phosphorylation after IFN-β stimulation, albeit to a lesser extent than complete TYK2 knockout." },
    { pmid := 42875499, year := 2026, kind := .inVitro, polarity := .supports, note := "Consistent with these findings in mouse BMDMs, pharmacological inhibition of TYK2 with zasocitinib partially reduced IL-10-driven STAT3 phosphorylation in human monocytes (Fig.1c, Extended Data Fig. 1f and Supplementary Fig. 2) yet did not impair functional suppression of lipopolysaccharide (LPS)-induced TNF and IL-6 in primary blood mononuclear cells (PBMCs) (Fig. 1d)." },
    { pmid := 43101450, year := 2026, kind := .review, polarity := .supports, note := "It binds the regulatory JAK homology 2 pseudokinase domain rather than the conserved JAK homology 1 catalytic site, locking TYK2 in an inactive conformation and suppressing IL-12, IL-23, and type I interferon signaling with minimal inhibition of JAK1, JAK2, or JAK3 at therapeutic concentrations (Armstrong et al., 2023)." }
  ]

def gene_TNFAIP3_nfkb : Statement where
  id := "gene_TNFAIP3_nfkb"
  text := "TNFAIP3 lowers NF-kB activation"
  claim := .effect g_tnfaip3 .neg (.phenotype s_nfBActivation)
  evidence := [
    { pmid := 41583484, year := 2025, kind := .review, polarity := .supports, note := "A20 counteracts this process non-catalytically by competing with LUBAC for ubiquitin chain binding through ZnF4 and ZnF7, thereby attenuating NF-κB activation (45, 46)." },
    { pmid := 42539585, year := 2026, kind := .mechanistic, polarity := .supports, note := "Through its ubiquitin (Ub)-binding domains, A20 interacts with ubiquitinated proteins to terminate sustained NF-κB signaling and inhibit cell death (5–9)." },
    { pmid := 42572791, year := 2026, kind := .review, polarity := .supports, note := "At the molecular level, haploinsufficiency (reduced dose) of A20 leads to impaired termination of NF-κB activation and dysregulated ubiquitin signaling, resulting in increased production of proinflammatory cytokines (eg, TNF-α, IL-1β, IL-6) and enhanced responses to TLR and TNF stimuli." },
    { pmid := 43048450, year := 2026, kind := .observational, polarity := .supports, note := "This is consistent with TNFAIP3 mutations leading to constitutive activation of the NFkB pathway." }
  ]

-- gene_REL_nfkb: no sound quote, no statement.

def gene_PADI4_nets : Statement where
  id := "gene_PADI4_nets"
  text := "PADI4 raises neutrophil extracellular trap formation"
  claim := .effect g_padi4 .pos (.process s_neutrophilExtracellularTrapFormation)
  evidence := [
    { pmid := 42222154, year := 2026, kind := .review, polarity := .supports, note := "One of its best characterized functions is its role in neutrophil extracellular trap (NET) formation, in which PAD4-mediated histone citrullination contributes to chromatin decondensation and extracellular release of DNA-protein complexes that entrap pathogens (Thiam et al., 2020b; Lewis et al., 2015; Papayannopoulos, 2018; Cuthbert et al., 2004)." },
    { pmid := 42989085, year := 2026, kind := .mechanistic, polarity := .supports, note := "Inhibition of NET formation by genetic ablation of PAD4 alleviated renal injury and inflammation." },
    { pmid := 43042021, year := 2026, kind := .review, polarity := .supports, note := "Pharmacological inhibition of PAD4 using Cl-amidine markedly reduces NET formation and the expression of NET-associated biomarkers, including citrullinated histone H3 (CitH3) and myeloperoxidase (MPO)." },
    { pmid := 43108872, year := 2027, kind := .review, polarity := .supports, note := "Pharmacological inhibition of MBD2, JAK2 or PAD4 each independently reduced NETosis and attenuated neutrophilic airway inflammation." }
  ]

def gene_PADI2_mucosa : Statement where
  id := "gene_PADI2_mucosa"
  text := "PADI2 raises mucosal citrullination"
  claim := .effect g_padi2 .pos (.phenotype s_mucosalOriginsAndDysbiosis)
  evidence := [
    { pmid := 42939670, year := 2026, kind := .inVitro, polarity := .supports, note := "Exogenous recombinant human PAD2 increased epithelial protein citrullination and altered active β-catenin abundance in HT29 cells." }
  ]

def gene_IRF4_bCells : Statement where
  id := "gene_IRF4_bCells"
  text := "IRF4 raises B cell and plasma cell responses"
  claim := .effect g_irf4 .pos (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 42806691, year := 2026, kind := .review, polarity := .supports, note := "Plasma cell differentiation requires the up‐regulation of the master transcription factor IRF4 [99]. The deletion of Irf4 in activated B cells using Cγ1‐cre mice suppressed their differentiation into plasmablasts and plasma cells [100]." },
    { pmid := 42685883, year := 2027, kind := .review, polarity := .supports, note := "Interferon regulatory factor 4 (IRF4) is a lineage-restricted transcription factor essential for plasma cell differentiation and represents an important dependency in multiple myeloma (MM)." }
  ]

end BioLean.Diseases.RheumatoidArthritis
