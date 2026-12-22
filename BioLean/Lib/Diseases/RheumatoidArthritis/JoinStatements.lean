import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rheumatoid_arthritis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RheumatoidArthritis

def drug_tolmetin_arthralgia : Statement where
  id := "drug_tolmetin_arthralgia"
  text := "tolmetin lowers joint pain"
  claim := .effect tolmetin .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 776539, year := 1976, kind := .observational, polarity := .supports, note := "In a 6-week open study in 24 patients with rheumatoid arthritis, tolmetin was shown to have analgesic and anti-inflammatory activity at daily doses in excess of 1200 mg per day and produced statistically significant reductions in overall joint pain, walking time and articular index." }
  ]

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
    { pmid := 20133510, year := 2010, kind := .observational, polarity := .supports, note := "The ketoprofen patch was more effective than placebo for relieving persistent local joint pain in patients with rheumatoid arthritis." },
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

def drug_diflunisal_arthralgia : Statement where
  id := "drug_diflunisal_arthralgia"
  text := "diflunisal lowers joint pain"
  claim := .effect diflunisal .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 2692819, year := 1989, kind := .observational, polarity := .supports, note := "Diflunisal (500 mg orally, twice daily) and naproxen (375 mg orally, twice daily) were compared for efficacy and tolerability in a 12-week open-label study in 33 patients with active rheumatoid arthritis (RA). Both drugs resulted in marked reduction in the number of swollen, tender, and painful joints and comparable improvement in patients' assessment of disease activity and pain." }
  ]

def drug_aceclofenac_arthralgia : Statement where
  id := "drug_aceclofenac_arthralgia"
  text := "aceclofenac lowers joint pain"
  claim := .effect aceclofenac .neg (.phenotype arthralgia)
  evidence := [
    { pmid := 8778950, year := 1996, kind := .observational, polarity := .supports, note := "Pain at rest was relieved in 65.3% of aceclofenac-treated patients and in 67.1% of those treated with indomethacin (n.s.)." },
    { pmid := 8853164, year := 1996, kind := .observational, polarity := .supports, note := "Treatment with aceclofenac was effective in improving the Ritchie articular index (predetermined primary end point), duration of morning stiffness, joint swelling, ARA functional class, patient's and physician's global assessments, and pain." }
  ]

def drug_methylprednisoloneHemisuccinate_cytokineProduction : Statement where
  id := "drug_methylprednisoloneHemisuccinate_cytokineProduction"
  text := "methylprednisolone hemisuccinate lowers inflammatory cytokine production"
  claim := .effect methylprednisoloneHemisuccinate .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 16260722, year := 2005, kind := .mechanistic, polarity := .supports, note := "Although high-dose EPO and MPSS suppressed proinflammatory cytokines within the injured spinal cord, only EPO was associated with reduced microglial infiltration, attenuated scar formation, and sustained neurological improvement." },
    { pmid := 17909718, year := 2007, kind := .observational, polarity := .supports, note := "Intravenous methylprednisolone administration before hepatic resection significantly reduced systemic inflammatory cytokine release." },
    { pmid := 42330243, year := 2026, kind := .inVitro, polarity := .supports, note := "Lidocaine, methylprednisolone, and methylprednisolone acetate suppressed TNF-α-induced IL-6 expression." }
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
    { pmid := 2281828, year := 1990, kind := .inVitro, polarity := .supports, note := "Dihydrotestosterone in concentrations of up to 10(-6) M had no effect on TNF release in any patient group, whereas hydrocortisone at 10(-6) M was a potent inhibitor of TNF release in all groups." },
    { pmid := 41053867, year := 2025, kind := .mechanistic, polarity := .supports, note := "Long-term use of hydrocortisone resulted in a number of changes, such as the damage of testicular tissue, the decreasing of the number of spermatogonia in all three phases, a selective effect on spermatocytes in proliferative phase only, the decreasing of the number of sperm cells in all three phases, the down regulation of IL-2, IL-6 and TNF-ɑ both in the serum and testicular tissue of male juvenile mice." },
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

def gene_ETS1_autoimmuneResponse : Statement where
  id := "gene_ETS1_autoimmuneResponse"
  text := "ETS1 lowers the autoimmune response"
  claim := .effect g_ets1 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 43149587, year := 2026, kind := .mechanistic, polarity := .supports, note := "Accordingly, ETS1 hypomorphic mice show impaired Th1 differentiation and enhanced Th17 responses, suggesting a plausible role for ETS1 in PsA pathogenesis109." }
  ]

def gene_BACH2_autoimmuneResponse : Statement where
  id := "gene_BACH2_autoimmuneResponse"
  text := "BACH2 lowers the autoimmune response"
  claim := .effect g_bach2 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 42725026, year := 2026, kind := .review, polarity := .supports, note := "BACH2 limits terminal differentiation by restricting chromatin accessibility at sites bound by effector transcription factors such as IRF4 and AP-1, while preserving accessibility at memory-associated genes, including Cxcr5 (70, 71)." },
    { pmid := 42820929, year := 2026, kind := .mechanistic, polarity := .supports, note := "In addition, the TFs Tcf1, Lef1, and Bach2 also block differentiation to effector subsets but promote TFR differentiation (Sumida et al., 2024)." },
    { pmid := 43075044, year := 2026, kind := .review, polarity := .supports, note := "Declining BACH2 weakens repression of effector differentiation programs." }
  ]

def gene_STAT4_cytokineSignalling : Statement where
  id := "gene_STAT4_cytokineSignalling"
  text := "STAT4 raises cytokine-mediated signalling"
  claim := .effect g_stat4 .pos (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 39575235, year := 2024, kind := .review, polarity := .supports, note := "Studies have indicated that JAK activation most likely results in the phosphorylation of tyrosine residue 693 on STAT4, which facilitates STAT4 dimerization and nuclear translocation. Mutation at this site completely abrogates IL-12-induced STAT4 transcriptional activity." },
    { pmid := 41781377, year := 2026, kind := .mechanistic, polarity := .supports, note := "Stat4-deficient (Stat4-/-) mice are viable and fertile; however, they display an impaired response to IL-12-mediated signaling, resulting in inhibited T helper 1 (Th1) activation and subsequent immune system abnormalities." }
  ]

def gene_IL6R_cytokineSignalling : Statement where
  id := "gene_IL6R_cytokineSignalling"
  text := "IL6R raises cytokine-mediated signalling"
  claim := .effect g_il6r .pos (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 41216363, year := 2025, kind := .review, polarity := .supports, note := "Loss of IL6R function disrupts several key immune processes, including fever generation, acute-phase reactant production, and Th17 cell differentiation, primarily through the JAK/STAT3 signaling axis.40–42" },
    { pmid := 43022585, year := 2026, kind := .review, polarity := .supports, note := "IL-6 binding to IL-6R/gp130 activates JAK, which drives STAT3, Ras–Raf–MAPK, and PI3K–Akt–mTOR." },
    { pmid := 43075453, year := 2026, kind := .mechanistic, polarity := .supports, note := "In a mouse cardiac-surgery model, Keefe and colleagues found that infiltrating atrial macrophages shed soluble IL-6 receptor-α, enabling interleukin-6 (IL-6) trans-signaling in cardiomyocytes. Downstream signal transducer and activator of transcription 3 (STAT3)–CaMKII activation promoted RyR2 phosphorylation, calcium leak, and postoperative AF." }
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
  claim := .effect g_padi4 .pos (.phenotype s_neutrophilExtracellularTrapFormation)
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
    { pmid := 42939670, year := 2026, kind := .inVitro, polarity := .supports, note := "Exogenous recombinant human PAD2 increased epithelial protein citrullination and altered active β-catenin abundance in HT29 cells." },
    { pmid := 42960441, year := 2026, kind := .review, polarity := .supports, note := "PAD2-mediated citrullination of marginal zone B and B1 cell-specific protein disrupts mucosal immune homeostasis by affecting IgM and IgA secretion, and local deposition of immune complexes may trigger complement activation, exacerbating tissue damage (80,81)." }
  ]

def gene_IRF4_bCells : Statement where
  id := "gene_IRF4_bCells"
  text := "IRF4 raises B cell and plasma cell responses"
  claim := .effect g_irf4 .pos (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 42806691, year := 2026, kind := .review, polarity := .supports, note := "Plasma cell differentiation requires the up‐regulation of the master transcription factor IRF4 [99]. The deletion of Irf4 in activated B cells using Cγ1‐cre mice suppressed their differentiation into plasmablasts and plasma cells [100]." },
    { pmid := 42685883, year := 2027, kind := .review, polarity := .supports, note := "Interferon regulatory factor 4 (IRF4) is a lineage-restricted transcription factor essential for plasma cell differentiation and represents an important dependency in multiple myeloma (MM)." }
  ]

def gene_IL12B_cytokines : Statement where
  id := "gene_IL12B_cytokines"
  text := "IL12B raises cytokine production"
  claim := .effect g_il12b .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 20027291, year := 2009, kind := .inVitro, polarity := .supports, note := "To verify the role of IL-23 in the induction of IFN-γ by supernatants of Salmonella infected Mϕ1, we neutralized IL-23 using an antibody binding the p40 subunit of IL-23. (Note that although the p40 antibody can also neutralize IL-12, we have shown above that no IL-12 was present in these supernatants). When IL-23 was thus neutralized, IFN-γ production was effectively abrogated (Fig. 5B), even when exogenous IL-18 was added (data not shown)." },
    { pmid := 42746493, year := 2026, kind := .inVitro, polarity := .refutes, note := "Consistent to the suppression of EAE, p40 inhibited the production of both IFN-γ and IL-17 in MBP-primed T cells, suggesting that the presence of p40 may not favor the interaction of IL-12 with IL-12R and IL-23 with IL-23R to turn on signaling pathways for the production of IFN-γ and IL-17." }
  ]

def gene_IL23R_cytokines : Statement where
  id := "gene_IL23R_cytokines"
  text := "IL23R raises cytokine production"
  claim := .effect g_il23r .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 41536464, year := 2026, kind := .observational, polarity := .supports, note := "In this context, periodontal bacteria are known to stimulate dendritic cells (DCs) present in gingival tissue (GT) to secrete proinflammatory cytokines, such as IL‐23, which binds to its receptor (IL‐23R) expressed on T helper 17 (Th17) cells [4] to induce the synthesis of various cytokines such as IL‐17A and receptor activator of nuclear factor‐κB ligand (RANKL)." },
    { pmid := 42112876, year := 2026, kind := .review, polarity := .supports, note := "iNKT cells constitutively express the IL‐23R, allowing them to respond to IL‐23 stimulation and secrete IL‐17, thus contributing to the perpetuation of inflammation in axSpA." },
    { pmid := 42267671, year := 2026, kind := .inVitro, polarity := .supports, note := "In addition to previously known regulators of type III cytokines, including IL-23 receptor components IL23R and IL12Rβ1, the screen identified a large set of new factors that either potentiate or attenuate expression of IL-22 and/or IL-17." },
    { pmid := 42539675, year := 2026, kind := .review, polarity := .supports, note := "IL-23R risk variants identified in Turkish BD cohorts may lead to enhanced IL-23 signaling, resulting in increased IL-17 production and neutrophil activation." },
    { pmid := 43032036, year := 2026, kind := .review, polarity := .supports, note := "In CD, IL-23, through IL-23R signaling, drives Th17 cell differentiation and expansion, promotes the production of pro-inflammatory factors such as IL-17, IL-22, and IFN-γ, and directly mediates intestinal inflammatory responses (134)." }
  ]

def gene_IL12RB2_cytokines : Statement where
  id := "gene_IL12RB2_cytokines"
  text := "IL12RB2 raises cytokine production"
  claim := .effect g_il12rb2 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 10706670, year := 2000, kind := .inVitro, polarity := .refutes, note := "The expression of IL-12R beta 2 in Th2 cells did not lead to significant levels of IFN-gamma production, although IL-12-mediated STAT signaling and proliferation were restored." },
    { pmid := 11086056, year := 2000, kind := .mechanistic, polarity := .supports, note := "IL-12R beta 2(-/-) splenocytes were deficient in IFN-gamma secretion when stimulated with either Con A or anti-CD3 mAb in vitro." },
    { pmid := 42216402, year := 2026, kind := .review, polarity := .supports, note := "IL-2 activates a series of signaling molecules, such as Nuclear Factor-kB (NF-kB) and STAT4, through its receptor subunit IL12RB2, promoting the production of pro-inflammatory Th1 cytokines, including TNF-α and IFN-γ, and enhancing the cytotoxic responses of NK, NKT, and CD8 + T cells." },
    { pmid := 43117823, year := 2026, kind := .mechanistic, polarity := .supports, note := "Within an identical colonic inflammatory milieu, WT cells executed the pathogenic program, downregulating IL-17A and acquiring IFN-γ and T-bet, whereas Il12rb2- deficient Th17 cells were resistant to transdifferentiation, with markedly reduced IFN-γ+ and IL-17A+IFN-γ+ frequencies, lower T-bet expression, and sustained IL-17A production (Fig. 3 J–L)." }
  ]

def gene_GATA3_cytokines : Statement where
  id := "gene_GATA3_cytokines"
  text := "GATA3 raises cytokine production"
  claim := .effect g_gata3 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 15475959, year := 2004, kind := .inVitro, polarity := .supports, note := "Deletion of Gata3 from established T(H)2 cells abolished IL-5 and IL-13 but not IL-4 production." },
    { pmid := 18162042, year := 2007, kind := .mechanistic, polarity := .supports, note := "GATA3 is sufficient to induce a Th2 phenotype [3] and acts not only through the induction of IL-4, IL-5 and IL-13, the Th2 cytokines, but also through the inhibition of Th1 cell-specific factors [3]." },
    { pmid := 23063330, year := 2012, kind := .inVitro, polarity := .supports, note := "Ectopic expression of GATA3 in Lin(-)CD127(+)CRTH2(-) cells resulted in induction of CRTH2 and the capacity to produce high amounts of type 2 cytokines in response to TSLP plus IL-33." },
    { pmid := 41422349, year := 2025, kind := .inVitro, polarity := .supports, note := "Additionally, GATA3 overexpression also elevated the Th2 cell percentage and the IL-5 production, but STEAP4 knockdown reversed these effects (Fig. 7H and J)." },
    { pmid := 42226044, year := 2026, kind := .mechanistic, polarity := .supports, note := "It is well-established that GATA3, acting as a master transcriptional regulator, is essential for IL-5 and IL-13 production in ILC2s [54]." }
  ]

def gene_IRF5_cytokines : Statement where
  id := "gene_IRF5_cytokines"
  text := "IRF5 raises cytokine production"
  claim := .effect g_irf5 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 22412986, year := 2012, kind := .inVitro, polarity := .supports, note := "IRF5 is required for TLR signal transduction to induce proinflammatory cytokines including tumor necrosis factor-α (TNF-α), interleukin-6 (IL-6), and interleukin-12 (IL-12)." },
    { pmid := 23300459, year := 2013, kind := .mechanistic, polarity := .supports, note := "Although IRF-5 was originally identified as an inducer of inflammatory cytokines (IL-6 and TNF-α) downstream of TLR-7 and MyD88 signaling, subsequent studies suggested that it could contribute to type I IFN production after viral infection [35]–[37]." },
    { pmid := 24818655, year := 2014, kind := .mechanistic, polarity := .refutes, note := "Surprisingly, Irf5−/− mice showed comparable expressions of Il1b, Il6, Tnfa and P2rx7 to WT mice (Fig. 5a), and a slight inhibition of Ctss expression in Irf5−/− mice was observed (Fig. 5a)." },
    { pmid := 30984161, year := 2019, kind := .review, polarity := .supports, note := "Enhanced expression of IRF5 in M1 macrophages is required to drive transcription of M1 markers such as IL-12, TNF-α, and IFN-γ and repress IL-10 (128)." },
    { pmid := 40897707, year := 2025, kind := .inVitro, polarity := .supports, note := "Consistently, IRF5 silencing reduced IL-6, TNF, CD80 and CD86 expression in both HMDM (Supplementary Fig. 5B) and THP-1 macrophages (Fig. 5E–G); while IRF5 overexpression restored TNF and IL-6 expression attenuated by miR-122-5p in both HMDM (Supplementary Fig. 5C) and THP-1 macrophages (Fig. 5H, I)." },
    { pmid := 40920333, year := 2025, kind := .observational, polarity := .supports, note := "In murine models, IRF5 has been shown to promote the polarization of synovial macrophages toward the M1 phenotype, leading to increased production of TNF and other pro-inflammatory cytokines, including IL-6, IL-12, and IL-23." },
    { pmid := 40943154, year := 2025, kind := .review, polarity := .supports, note := "IRF5 promotes the polarization of macrophages toward a pro-inflammatory M1 phenotype and controls the expression of several cytokines involved in metabolic inflammation, including TNF-α, IL-6, and IL-12 [2,14,17,18]." },
    { pmid := 41639423, year := 2026, kind := .mechanistic, polarity := .supports, note := "In addition, IL-6 expression had a similar pattern to IFN-γ expression, with its expression being repressed in Irf5-KO groups." },
    { pmid := 41677605, year := 2026, kind := .inVitro, polarity := .supports, note := "IRF5 enhances the expression of pro-inflammatory cytokines (IL-12 and IL-23) and suppresses the expression of anti-inflammatory cytokine IL-10 in human M1 macrophages [7]." },
    { pmid := 41993165, year := 2026, kind := .review, polarity := .supports, note := "The upregulation of IRF5 can increase the production of cytokines like TNF-α and IL-6, which are very important for the disease to get worse and worse." },
    { pmid := 42343899, year := 2026, kind := .review, polarity := .supports, note := "Myeloid cell-specific deletion of IRF5 in ApoE−/− mice markedly reduced necrotic core volume by restoring efferocytosis and decreasing pro-inflammatory cytokines production (Lv et al., 2024; Seneviratne et al., 2017; Leipner et al., 2021)." },
    { pmid := 42759276, year := 2026, kind := .mechanistic, polarity := .supports, note := "Moreover, IRF5 deletion increased anti-inflammatory cytokines (IL-1rn, IL-10, IL-13, IL-17) and decreased pro-inflammatory cytokines (IL-1β, TNF)." },
    { pmid := 42781718, year := 2026, kind := .review, polarity := .supports, note := "In myeloid cells, IRF5 is a prominent driver of proinflammatory cytokine production, macrophage polarization, migration, and immune cell recruitment." },
    { pmid := 43048480, year := 2026, kind := .mechanistic, polarity := .supports, note := "In contrast, IRF5 silencing markedly elevated IL-10 levels and reduced TNF-α expression compared to the SE group (*p<0.05)." }
  ]

def gene_TNFSF4_cytokines : Statement where
  id := "gene_TNFSF4_cytokines"
  text := "TNFSF4 raises cytokine production"
  claim := .effect g_tnfsf4 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 9378971, year := 1997, kind := .inVitro, polarity := .supports, note := "Both types of Mo-DC expressed OX40L after stimulation through CD40; ligation of OX40L on activated IL-4-Mo-DC enhanced by 4- to 35-fold their cytokine production (TNF-alpha, IL-12 p40, IL-1 beta, and IL-6) and increased CD80, CD86, CD54, and CD40 expression." },
    { pmid := 10626891, year := 1999, kind := .mechanistic, polarity := .supports, note := "Mice lacking Ox40L exhibit an impaired contact hypersensitivity response, a dendritic cell-dependent T cell-mediated response, due to defects in T cell priming and cytokine production." },
    { pmid := 20844189, year := 2010, kind := .mechanistic, polarity := .supports, note := "In an animal model of polymicrobial sepsis, a direct role for OX40L in regulating inflammation was indicated by improved survival, decreased cytokine production, and a decrease in remote organ damage in OX40L(-/-) mice." },
    { pmid := 41561762, year := 2025, kind := .review, polarity := .supports, note := "The binding of OX40L to OX40 on the surface of activated T cells significantly enhanced the proliferation and survival of CD4 + and CD8 + T cells and the secretion of IFN-γ and IL-2, while inhibiting the immunosuppressive activity of regulatory T cells, thereby amplifying the anti-tumor immunity." },
    { pmid := 41804384, year := 2026, kind := .mechanistic, polarity := .supports, note := "In murine arthritis models, inhibition of OX40L has been shown to reduce synovial inflammation and decrease levels of cytokines such as IL-17 and IFN-γ [7]." },
    { pmid := 42718826, year := 2026, kind := .inVitro, polarity := .supports, note := "While CTLA-4Ig alone or anti-OX40L alone can reduce MLR-mediated TNFα, IL-4, IL-13, and GMCSF cytokine production at high concentration but not at low concentration, M5542 can reduce these cytokine levels at either high or low concentration." }
  ]

def gene_CCN4_cytokines : Statement where
  id := "gene_CCN4_cytokines"
  text := "CCN4 raises cytokine production"
  claim := .effect g_ccn4 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 33192583, year := 2020, kind := .review, polarity := .supports, note := "In synovial fibroblasts of OA, WISP1 can stimulate the integrins αvβ5, PI3K, PKB (Akt), and NF-κB which drive upregulation of IL-6 production (Hou et al., 2013)." },
    { pmid := 38937782, year := 2024, kind := .review, polarity := .supports, note := "Furthermore, CCN4-dependent IL-6 production was also obliterated in the presence of PI3K (Wortmannin and LY294002), Akt (Akti) and NF-κB (TPCK and PCTC) inhibitors suggesting that CCN4 drives pro-inflammatory cytokine IL-6 release via αVβ5/PI3K/Akt/NF-κB pathway in OA [201]." },
    { pmid := 41029928, year := 2026, kind := .review, polarity := .supports, note := "In another study it could be shown that CCN4 promotes PI3K, Akt and NF-κB activation via integrin αvβ5 driving IL-6 release [49]." },
    { pmid := 43161923, year := 2026, kind := .review, polarity := .supports, note := "WISP1 promotes macrophages polarization toward the pro-inflammatory M1 phenotype and enhances the secretion of inflammatory cytokines [64]." }
  ]

def gene_ICOS_autoimmuneResponse : Statement where
  id := "gene_ICOS_autoimmuneResponse"
  text := "ICOS raises the autoimmune response"
  claim := .effect g_icos .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 19098919, year := 2009, kind := .mechanistic, polarity := .supports, note := "Here we show that ICOS-deficient mice had no defect in T(H)-17 differentiation but had fewer T(H)-17 cells after IL-23 stimulation and fewer T(FH) cells." },
    { pmid := 27135603, year := 2016, kind := .mechanistic, polarity := .supports, note := "Alteration of this motif in ICOS or depletion of TBK1 in T cells severely impaired the differentiation of germinal center (GC) TFH cells and the development of GCs, interfered with B cell differentiation and disrupted the development of antibody responses, but the IProx motif and TBK1 were dispensable for the early differentiation of TFH cells." },
    { pmid := 41007749, year := 2025, kind := .review, polarity := .supports, note := "ICOS is expressed on activated T cells, including Treg cells and follicular helper T (Tfh) cells, and is critical for the differentiation of Th17 lymphocytes [49,50]." },
    { pmid := 41474629, year := 2026, kind := .review, polarity := .supports, note := "ICOS plays an important role in differentiation and activation of T cells into T follicular helper cells (Tfh) and migration of CXCR5 positive Tfh‐cells from the T‐B cell border into the follicle." },
    { pmid := 42333263, year := 2026, kind := .review, polarity := .supports, note := "ICOS signalling is known to be crucial for the generation of Tfh cells, germinal center formation and the production of high‐affinity antibodies." },
    { pmid := 42510874, year := 2026, kind := .review, polarity := .supports, note := "The ICOS (Inducible Costimulator) Pathway is a member of the CD28 family on activated T-cells that enhance the differentiation of effector T-cells, while also serving a dual purpose in maintaining/supporting the homeostasis and function of regulatory T-cells [27,28]." },
    { pmid := 42938291, year := 2026, kind := .review, polarity := .supports, note := "ICOS stimulation of memory CD4+ T cells promotes TGF-beta-induced differentiation into CXCR5-PD-1highTph cells, which were shown to be involved in RA pathogenesis through the production of chemokine (C-X-C motif) ligand 13 (CXCL13), a molecule attracting B cells and Interleukin-21, a cytokine promoting the differentiation of plasmablasts" }
  ]

def gene_NFKBIA_nfkb : Statement where
  id := "gene_NFKBIA_nfkb"
  text := "NFKBIA lowers NF-kB activation"
  claim := .effect g_nfkbia .neg (.phenotype s_nfBActivation)
  evidence := [
    { pmid := 11270616, year := 2001, kind := .review, polarity := .supports, note := "NF-kappaB, a heterotrimer composed of p50, p65 (Rel A) and IkappaB alpha, has been shown to be activated by elimination of the regulatory subunit IkappaB alpha from the heterotrimer." },
    { pmid := 15998793, year := 2005, kind := .mechanistic, polarity := .supports, note := "Remarkably, SCI-induced NF-κB activation was almost completely prevented in GFAP-IκBα-dn mice, where only a mild increase in activated p65 could be detected at 1 and 3 d." },
    { pmid := 34977871, year := 2021, kind := .review, polarity := .supports, note := "Upon activation, IκBα is phosphorylated by IκB kinase (IKK) complex and ubiquitinated and degraded through the proteasome‐dependent pathway, releasing NF‐κB into the nucleus for transcription to activate target genes." },
    { pmid := 38813139, year := 2024, kind := .review, polarity := .supports, note := "NFKBIA protein interacts with REL dimers to decrease inflammation by inhibiting NF-kB/REL complexes." },
    { pmid := 42327742, year := 2026, kind := .inVitro, polarity := .supports, note := "Patient PBMCs exhibited markedly delayed or minimal TNF-α-induced IκBα degradation, and all four mutant proteins more strongly suppressed TNF-α-induced NF-κB reporter activity compared to wild-type IκBα." },
    { pmid := 42754648, year := 2026, kind := .inVitro, polarity := .supports, note := "In HEI-OC1 cells, overexpression of NFKBIA suppressed the NLRP3 inflammasome and the pro-inflammatory NF-κB/IL-6/STAT3 axis." }
  ]

def gene_EOMES_cytokines : Statement where
  id := "gene_EOMES_cytokines"
  text := "EOMES raises cytokine production"
  claim := .effect g_eomes .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 17566017, year := 2007, kind := .inVitro, polarity := .supports, note := "Whereas overexpression of this factor induced perforin but not granzyme expression, siRNA mediated suppression of eomesodermin expression led to significantly reduced IFN-gamma production, perforin levels and cytolytic activity of CD8 T cells." },
    { pmid := 37279078, year := 2023, kind := .mechanistic, polarity := .supports, note := "ΔT-BET and ΔEOMES single-KO NK cells had significantly impaired IFN-γ and TNF production in response to cytokine stimulation compared with WT NK cells (Figure 3, F and G)." },
    { pmid := 42553973, year := 2026, kind := .review, polarity := .supports, note := "Analysis of 88 human colorectal tumor specimens demonstrated a significant inverse correlation between Eomes expression and the presence of lymph node metastases (p < 0.02); mechanistically, Eomes was found to control cytolytic activity through direct regulation of perforin and IFN-γ production in tumor-infiltrating CD8+ T cells (Atreya et al., 2007; Rahim et al., 2023)." }
  ]

def gene_AIRE_autoimmuneResponse : Statement where
  id := "gene_AIRE_autoimmuneResponse"
  text := "AIRE lowers the autoimmune response"
  claim := .effect g_aire .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 12376594, year := 2002, kind := .mechanistic, polarity := .supports, note := "Humans expressing a defective form of the transcription factor AIRE (autoimmune regulator) develop multiorgan autoimmune disease." },
    { pmid := 16111640, year := 2005, kind := .mechanistic, polarity := .supports, note := "Aire promotes the tolerization of thymocytes by inducing the expression of a battery of peripheral-tissue antigens in thymic medullary epithelial cells." },
    { pmid := 42375376, year := 2026, kind := .review, polarity := .supports, note := "Medullary thymic epithelial cells (mTECs) express the Autoimmune Regulator (AIRE) protein, which drives the promiscuous transcription of peripheral tissue-restricted antigens - including insulin - thereby creating a 'genetic mirror' essential for the clonal deletion of autoreactive T-cells." },
    { pmid := 42493359, year := 2026, kind := .mechanistic, polarity := .supports, note := "Aire‐deficient mice develop multiorgan autoimmunity and exhibit defects in negative selection within the thymus." },
    { pmid := 42812403, year := 2026, kind := .review, polarity := .supports, note := "Impaired AIRE function results in multiorgan autoimmunity in mice and humans." },
    { pmid := 42840929, year := 2026, kind := .review, polarity := .supports, note := "Generation of corresponding Aire mutations in mice similarly resulted in multi-organ autoimmunity, which has been shown to result from loss of expression of tissue-specific autoantigens (TSAs) in thymic medullary epithelial cells, expression that is important for T cell central tolerance to such proteins (9)." },
    { pmid := 42847449, year := 2026, kind := .observational, polarity := .supports, note := "Autoimmune regulator mutations disrupt central tolerance and cause immunodeficiency and autoimmune manifestations." },
    { pmid := 42872933, year := 2026, kind := .observational, polarity := .supports, note := "With neoplastic transformation of thymic cells, these cells may exhibit reduced AIRE, leading to an overabundance of autoreactive T cells." },
    { pmid := 42965643, year := 2026, kind := .review, polarity := .supports, note := "The autoimmune regulator (AIRE) promotes the expression of tissue-restricted antigens by medullary thymic epithelial cells, enabling negative selection of autoreactive T cells before they enter the peripheral immune repertoire. Pathogenic AIRE variants disrupt this process, allowing autoreactive T cells to enter the peripheral repertoire, resulting in a characteristic pattern of organ-specific autoimmunity [21]." },
    { pmid := 43009759, year := 2026, kind := .review, polarity := .supports, note := "AIRE activates the expression of a vast repertoire of TRAs, and its mutation leads to severe multi-organ autoimmunity; this is further supported by evidence that AIRE controls the heterogeneity of mTECs for self-antigen expression (Miller et al. 2024, Nishijima et al. 2022)." },
    { pmid := 43113574, year := 2026, kind := .mechanistic, polarity := .supports, note := "When Aire‐dependent antigen presentation fails, central tolerance is disrupted, permitting the escape of autoreactive T cells and the development of multi‐organ autoimmunity." }
  ]

def gene_CCR6_autoimmuneResponse : Statement where
  id := "gene_CCR6_autoimmuneResponse"
  text := "CCR6 raises the autoimmune response"
  claim := .effect g_ccr6 .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 18025126, year := 2007, kind := .mechanistic, polarity := .supports, note := "Administration of blocking anti-CCR6 monoclonal antibody substantially inhibits mouse arthritis." },
    { pmid := 19050256, year := 2008, kind := .mechanistic, polarity := .supports, note := "Lack of CCR6 in Th17 cells reduces the severity of experimental autoimmune encephalomyelitis and Th17 and Treg recruitment into inflammatory tissues." },
    { pmid := 30133119, year := 2018, kind := .mechanistic, polarity := .supports, note := "In sharp contrast, CCR6 −/− mice developed a less severe arthritis in the CIA mouse model, which is dependent on the adaptive immune system." },
    { pmid := 32339538, year := 2020, kind := .mechanistic, polarity := .refutes, note := "CCR6-knockout mice were resistant to IL-23-induced skin inflammation but exhibited no changes in joint inflammation compared with wild-type mice." },
    { pmid := 38449060, year := 2024, kind := .review, polarity := .supports, note := "Treatments targeting CCL20 or employing CCR6-deficient CD4 + T cells have been shown to suppress the accumulation of pathogenic CD4 + T cells in the L5 spinal cord." },
    { pmid := 42266272, year := 2026, kind := .review, polarity := .supports, note := "Studies have shown that CCL20 is constitutively expressed by choroid plexus epithelial cells in both mice and humans, and that CCR6-dependent migration through the choroid plexus is essential for the initial entry of Th17 cells into the CNS during EAE" },
    { pmid := 42266272, year := 2026, kind := .review, polarity := .refutes, note := "In CCR6-deficient mice, Foxp3+ cell infiltration into the spinal cord was reduced by approximately 75% at the peak phase of EAE, resulting in an elevated effector-to-Treg ratio and a more severe, prolonged disease course." },
    { pmid := 42316210, year := 2026, kind := .review, polarity := .supports, note := "In arthritis models, inflammatory synovial cells and Th17 cells induce CCL20 production, which in turn selectively recruits pathogenic CCR6⁺ Th17 cells to inflamed joints. Blocking CCR6 significantly slows the progression of arthritis" },
    { pmid := 42579216, year := 2026, kind := .review, polarity := .supports, note := "Consistently, administration of neutralizing anti-CCL20 antibodies or the use of CCR6-deficient CD4 + T cells significantly reduced pathogenic T-cell accumulation at this site [14]." },
    { pmid := 42813045, year := 2026, kind := .review, polarity := .supports, note := "CCL20 selectively attracted CCR6+ Th17 cells, whereas anti-CCR6 antibodies markedly reduced joint infiltration and alleviated experimental arthritis" },
    { pmid := 42938291, year := 2026, kind := .review, polarity := .supports, note := "CCR6, through binding of chemokine (C-C motif) ligand 20 (CCL20), promotes migration of mononuclear cells (including Th17) to the inflamed joints [85]." }
  ]

def gene_FCGR2A_cytokines : Statement where
  id := "gene_FCGR2A_cytokines"
  text := "FCGR2A raises cytokine production"
  claim := .effect g_fcgr2a .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 40945637, year := 2025, kind := .inVitro, polarity := .supports, note := "In purified cultures of primary astrocytes, IgG immune complexes (IgG-IC) increased transcription of proinflammatory cytokines and chemokines. Expression of these cytokines and chemokines was reduced by siRNA-mediated knockdown of Fcgr2a, or by inhibition of the FcγRIIa effectors spleen tyrosine kinase (Syk) or nuclear factor-κB (NF-κB)." },
    { pmid := 41112259, year := 2025, kind := .review, polarity := .supports, note := "The binding of immune complexes to FcγRIIA initiates intracellular signaling cascades, facilitating internalization and activation of downstream pathways (77). This engagement enhances phagocytic activity and promotes pro-inflammatory cytokine production through signal transduction pathways (78)." },
    { pmid := 41112309, year := 2025, kind := .inVitro, polarity := .supports, note := "Cytokine production was altered in both lines, with CD16b -/- cells producing less IL-6 and IL-1β, and CD32a -/- cells producing less TNF-α and IL-10." },
    { pmid := 42871134, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, FCGR2A signaling drives NLRP3- and ROS-dependent IL-1β production and neutrophil-recruiting chemokines, with responses modulated by FCGR2A genotype (36)." }
  ]

def gene_IL13_cytokines : Statement where
  id := "gene_IL13_cytokines"
  text := "IL13 lowers cytokine production"
  claim := .effect g_il13 .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 40943537, year := 2025, kind := .review, polarity := .supports, note := "Notably, IL-13 can inhibit the expression of pro-inflammatory cytokines such as IL-1β, TNF-α, and IL-6 in monocytes and macrophages, which contributes to reducing tissue damage [98]." },
    { pmid := 41573554, year := 2025, kind := .review, polarity := .supports, note := "Additionally, IL-13 inhibits the polarization of pro-inflammatory M1 macrophages, resulting in a decreased production of neuronal excitability-enhancing factors such as IL-1β and CCL3." },
    { pmid := 41752221, year := 2026, kind := .review, polarity := .supports, note := "An in vitro study using the peripheral blood of patients with chronic inflammatory arthritis shows reduced TNF-α and IL-1β production by macrophages in the presence of IL-13 [235]." },
    { pmid := 42237108, year := 2026, kind := .mechanistic, polarity := .supports, note := "For instance, IL-13 suppresses Th1 cell activity and cellular immune responses while inhibiting the secretion of pro-inflammatory cytokines, such as TNF-α, IL-6, and IL-1β." }
  ]

def gene_MACIR_cytokines : Statement where
  id := "gene_MACIR_cytokines"
  text := "MACIR lowers cytokine production"
  claim := .effect g_macir .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 43089359, year := 2026, kind := .review, polarity := .refutes, note := "MACIR also affects the expression of key cytokines in macrophages. Silencing of this gene resulted in reduced expression of multifunctional IL-6 and anti-inflammatory IL-10." }
  ]

def gene_PTPN2_cytokineSignalling : Statement where
  id := "gene_PTPN2_cytokineSignalling"
  text := "PTPN2 lowers cytokine-mediated signalling"
  claim := .effect g_ptpn2 .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 12138178, year := 2002, kind := .inVitro, polarity := .supports, note := "Furthermore, the dephosphorylation of IFN-induced tyrosine-phosphorylated Stat1 is defective in TC-PTP-null mouse embryonic fibroblasts (MEFs) and primary thymocytes." },
    { pmid := 39959585, year := 2024, kind := .observational, polarity := .supports, note := "Thaventhiran J.E.D. et al. demonstrated IFNγ-induced hyperphosphorylation of STAT1 in T-cell blasts of PTPN2-deficient patients (1). Meanwhile, Parlato M. et al. showed increased phosphorylation of STAT1 and STAT3 in response to IL-21 in a patient’s EBV-B cells compared to a healthy control (2)." },
    { pmid := 39944077, year := 2025, kind := .review, polarity := .supports, note := "A mechanistic study revealed that loss of TC-PTP expression in Treg cells enhances IL-6-induced signal transducer and activator of transcription (STAT)3 phosphorylation, driving the conversion of Treg cells into pathogenic IL-17-producing “exTreg” cells [81]." },
    { pmid := 40344246, year := 2025, kind := .review, polarity := .supports, note := "The protein tyrosine phosphatases (PTPs) PTPN1 and PTPN2 are known negative regulators of cytokine signaling." },
    { pmid := 41424386, year := 2025, kind := .mechanistic, polarity := .supports, note := "After IL-21 stimulation, phosphorylation of Stat1 (Figure 6A) and Stat3 (Figure 6B) were found to be increased in Ptpn2-deficient B cells compared with controls." },
    { pmid := 41438753, year := 2025, kind := .review, polarity := .supports, note := "Enhanced activation of the JAK-STAT pathway in T-ALL can result from mutations and deletions in protein tyrosine phosphatase non-receptor type 2 (PTPN2). Loss of PTPN2 function increases IL-7R signaling responsiveness, thereby amplifying downstream JAK-STAT activation (17)." },
    { pmid := 42509809, year := 2026, kind := .inVitro, polarity := .supports, note := "Mechanistic studies have shown that PTPN2 deficiency enhances the responsiveness of leukemia cells to cytokines such as IL-7, leading to hyperactivation of the JAK/STAT signaling pathway and consequent promotion of cellular proliferation." },
    { pmid := 42616863, year := 2026, kind := .mechanistic, polarity := .supports, note := "Using a B cell-specific Ptpn2 knockout mouse model, we show that Ptpn2 restrains both B cell receptor and interferon-γ (IFN-γ) signaling by directly dephosphorylating Lyn, STAT1, and STAT3. Loss of Ptpn2 leads to hyperactivation of these two signaling pathways, resulting in transcriptional reprogramming that promotes plasma cell differentiation and increased IFN-γ-driven antibody production." },
    { pmid := 42738917, year := 2026, kind := .review, polarity := .supports, note := "Within the cell, the nuclear isoform TC45 (the nuclear localization variant of TC-PTP) acts on STAT3 within the nucleus to induce its dephosphorylation [83,84]" },
    { pmid := 42882465, year := 2026, kind := .inVitro, polarity := .supports, note := "CRISPR-Cas9-mediated deletion of PTPN2, or pharmacologic inhibition using the PTPN2/PTP1B inhibitor ABBV-CLS-484, enhanced CAR and cytokine signaling in Lewis Y-specific CAR T cells [103]." },
    { pmid := 42974102, year := 2026, kind := .review, polarity := .supports, note := "PTPN2 is an important negative regulator of the JAK–STAT pathway. By dephosphorylating JAK1 and STAT1, increased PTPN2 activity can attenuate IFN-γ signaling, impair antigen-presentation programs, and reduce the immunogenicity of tumor cells." }
  ]

def gene_TRAF3IP2_cytokines : Statement where
  id := "gene_TRAF3IP2_cytokines"
  text := "TRAF3IP2 raises cytokine production"
  claim := .effect g_traf3ip2 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 18411338, year := 2008, kind := .inVitro, polarity := .supports, note := "Also, although WT MEFs up-regulated the expression of IL-6, CXCL-1, and the transcriptional regulators CCAAT/enhancer binding protein δ and IκBζ upon IL-17F treatment, Act1-deficient MEFs did not (Fig. 2 D)." },
    { pmid := 28316374, year := 2017, kind := .review, polarity := .supports, note := "Act1 deficiency results in loss of IL-17-dependent NF-κB activation and proinflammatory cytokine production." },
    { pmid := 41504891, year := 2026, kind := .inVitro, polarity := .supports, note := "Silencing of Act1 with shRNAs in N4BP1-deficient cells greatly diminished the upregulation of CXCL1, CCL20 and MMP9." }
  ]

def gene_RUNX1_cytokines : Statement where
  id := "gene_RUNX1_cytokines"
  text := "RUNX1 raises cytokine production"
  claim := .effect g_runx1 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 17377532, year := 2007, kind := .inVitro, polarity := .supports, note := "Here we show that the transcription factor AML1 (acute myeloid leukaemia 1)/Runx1 (Runt-related transcription factor 1), which is crucially required for normal haematopoiesis including thymic T-cell development, activates IL-2 and IFN-gamma gene expression in conventional CD4+ T cells through binding to their respective promoters." },
    { pmid := 41132193, year := 2025, kind := .inVitro, polarity := .refutes, note := "Moreover, it has been shown that overexpression of Runx1 strikingly inhibits the invasive phenotype of RA‐associated fibroblast‐like synoviocytes (RA‐FLS) and suppresses the expression of pro‐inflammatory cytokines IL‐6 and IL‐1β [16]." },
    { pmid := 42243529, year := 2026, kind := .inVitro, polarity := .supports, note := "ELISA quantification revealed that RUNX1 knockdown in keratinocytes significantly decreased T cell secretion of pro-inflammatory cytokines (TNF-α, IFN-γ, and IL-17) (Fig. 4n, p, r). Conversely, RUNX1 overexpression in keratinocytes increased the percentage of T cells that produced pro-inflammatory cytokines (Fig. 4o, q, s)." },
    { pmid := 42589239, year := 2026, kind := .review, polarity := .supports, note := "Functionally, RUNX1-mediated LRRC15 upregulation promotes FLS activation and inflammatory cytokine production. RUNX1 knockdown in RA FLS reduced LRRC15 expression by ~70% and also led to a significant decrease in IL-6, IL-8, and MMP3 secretion [14]. Conversely, RUNX1 overexpression in healthy FLSs induced LRRC15 expression and conferred an RA-like inflammatory phenotype [14]." }
  ]

def gene_IL12B_autoimmuneResponse : Statement where
  id := "gene_IL12B_autoimmuneResponse"
  text := "IL12B raises the autoimmune response"
  claim := .effect g_il12b .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 30909615, year := 2019, kind := .review, polarity := .supports, note := "IL-12 is a dimer consisting of p40 and p35, and is involved in the differentiation of naïve T cells into Th1 cells. By targeting p40, ustekinumab blocks two different T-cell activating mechanisms, namely Th1 and Th17 selection." },
    { pmid := 34824210, year := 2021, kind := .review, polarity := .supports, note := "IL-12 and IL-23 share the signature p40 subunit, and an anti-IL-12/23 p40 antibody (p40 mAb) interferes with Tfh cell differentiation and inhibits proinflammatory cytokine secretion." },
    { pmid := 42577425, year := 2026, kind := .review, polarity := .supports, note := "IL-12/23 inhibitors, represented by ustekinumab, target the shared p40 subunit of IL-12 and IL-23, thereby suppressing both Th1- and Th17-related immune pathways (84, 85)." }
  ]

def gene_IL23R_autoimmuneResponse : Statement where
  id := "gene_IL23R_autoimmuneResponse"
  text := "IL23R raises the autoimmune response"
  claim := .effect g_il23r .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 40429917, year := 2025, kind := .review, polarity := .supports, note := "The disease-protective Arg381Gln IL-23R variant leads to a loss of function in primary human CD4+ and CD8+ T cells, resulting in decreased cytokine production through the IL-23/Th17 pathway and enhanced microbial clearance" },
    { pmid := 40685773, year := 2025, kind := .observational, polarity := .supports, note := "GWAS have highlighted the protective effect of the R381Q IL23R variant against IL‐17‐driven diseases, conferred through impaired IL‐23‐mediated TH‐17 responses" },
    { pmid := 42488849, year := 2026, kind := .review, polarity := .supports, note := "Under homeostatic conditions, IL-21 acts in an autocrine loop to amplify early Th17 differentiation, while myeloid-derived IL-23 acts via IL-23R to lock in the aggressive, non-resolving phenotype characteristic of diseases like MS, EAE, and MUO." },
    { pmid := 42608893, year := 2026, kind := .review, polarity := .supports, note := "IL‐23 binds to its receptor (IL‐23R) on the membrane of Th17 cells, maintaining clonal expansion and increasing the levels of other proinflammatory cytokines, including TNF‐α, IL‐6, IL‐21, IL‐22, granulocyte‐macrophage colony‐stimulating factor (GM‐CSF), interferon gamma (IFN‐γ), receptor activator of nuclear factor κB ligand (RANKL), and IL‐17." },
    { pmid := 43011814, year := 2026, kind := .review, polarity := .supports, note := "When IL-23 binds to the IL-23R on Th17 cells, it interacts with the JAK2 and tyrosine kinase 2 (TYK2), resulting in the phosphorylation and activation of STAT3. This promotes the expression of pro-inflammatory cytokines, including IL-17 and IL-22, and reinforces the Th17 transcriptional program" },
    { pmid := 43101479, year := 2026, kind := .review, polarity := .supports, note := "There, IL-23R signaling promotes the differentiation of Th17 cells, which express CCR6 and CCR4, enabling their homing to both oral and intestinal mucosa." },
    { pmid := 43117823, year := 2026, kind := .mechanistic, polarity := .supports, note := "More recent single-cell fate-mapping studies have identified a stem-like, homeostatic Th17 reservoir (SLAMF6+) in the intestine that gives rise to encephalitogenic, IFN-γ–producing effectors (CXCR6+) during experimental autoimmune encephalomyelitis in an IL-23R–dependent manner (10)." }
  ]

def gene_REL_cytokines : Statement where
  id := "gene_REL_cytokines"
  text := "REL raises cytokine production"
  claim := .effect g_rel .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 32062419, year := 2020, kind := .inVitro, polarity := .supports, note := "We show here that c-Rel is not a global suppressor of TNF-α-induced gene expression, and in fact several inflammatory genes are indeed dependent on c-Rel, including TNF-α itself (Figure S1), and several others show altered expression kinetics in the absence of c-Rel (Figure 1B)." },
    { pmid := 37962530, year := 2023, kind := .mechanistic, polarity := .supports, note := "Unlike other NF-κB proteins that are expressed in a variety of cell types, c-Rel is preferentially expressed in activated lymphocytes and monocytes and promotes the expression of various pro-inflammatory cytokines such as interleukin (IL)-23,21 tumor necrosis factor-alpha (TNF-α),22 IL-17A,23 IL-2,24 IL-6,25 IL-1β,26 and interferon-gamma (IFN-γ).27" },
    { pmid := 39586195, year := 2024, kind := .inVitro, polarity := .supports, note := "Mechanistically, c-Rel deficiency disrupted activating NF-κB dimers and allowed binding of inhibitory NF-κB homodimers to the IL-1β and IL-6 promoters thus inhibiting their expression." },
    { pmid := 40562870, year := 2025, kind := .review, polarity := .supports, note := "c-Rel binds to the Il12b promoter to activate its transcription, and c-Rel deficiency in macrophages severely reduces the expression of IL-12 p40 at the mRNA and protein levels [65]." },
    { pmid := 42400001, year := 2026, kind := .review, polarity := .supports, note := "Recent evidence from TLR7-driven inflammatory models indicates that c-Rel deficiency can alter the formation of activating NF-κB dimers and favor inhibitory p50 homodimer binding at the IL-1β and IL-6 promoters, thereby reducing inflammatory cytokine expression and Th17-polarizing capacity [178]." },
    { pmid := 42483204, year := 2026, kind := .review, polarity := .supports, note := "Selective inhibition of c-Rel disrupts these c-Rel/p65 heterodimers, shifting the balance toward p50/p65 or p65/p65 dimers, which have different promoter affinities and transcriptional outputs. Consequently, TLR7-mediated production of IL-23, IL-12, and IL-1β is markedly reduced, while certain homeostatic NF-κB target genes remain intact." }
  ]

def gene_ETS1_bCells : Statement where
  id := "gene_ETS1_bCells"
  text := "ETS1 lowers B cell and plasma cell responses"
  claim := .effect g_ets1 .neg (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 37565573, year := 2023, kind := .review, polarity := .supports, note := "In accord with this, gene knockout of Ets1 in mice leads to development of a lupus-like autoimmune disease, with enhanced activation and differentiation of both B cells and T cells." },
    { pmid := 40053568, year := 2025, kind := .mechanistic, polarity := .supports, note := "Loss of Ets1 leads to increased B cell differentiation into antibody-secreting plasma cells [20] and forced expression of Ets1 blocks development of plasma cells [7,15,16,21]." },
    { pmid := 40861439, year := 2025, kind := .review, polarity := .supports, note := "ETS1, whose expression is decreased in autoimmune diseases such as lupus, acts as a negative regulator of autoreactive plasma cell differentiation." },
    { pmid := 42095075, year := 2026, kind := .observational, polarity := .supports, note := "In addition, ETS1 has been shown to inhibit plasmacytic differentiation, in part by blocking BLIMP1’s (PRDM1, upregulated in NR, see later in discussion) ability to bind to DNA, which allows for higher expression of its target genes such as PAX5." }
  ]

def gene_TNFRSF1A_nfkb : Statement where
  id := "gene_TNFRSF1A_nfkb"
  text := "TNFRSF1A raises NF-kB activation"
  claim := .effect g_tnfrsf1a .pos (.phenotype s_nfBActivation)
  evidence := [
    { pmid := 29362479, year := 2018, kind := .review, polarity := .supports, note := "Death receptor signaling can also lead to NF-κB activation, generally resulting in cell survival associated with a robust inflammatory response [272, 342]. The ability of some death receptors including TNFR1 to promote NF-κB activation over CASP8 activation appears to depend on the degree of receptor oligomerization (i.e., trimerization vs. higher-order multimerization) [343], the scaffolding (i.e., non-enzymatic) functions of CASP8, and the consequent assembly of TNFR1-like complexes containing RIPK1 and LUBAC [272, 286, 344]." },
    { pmid := 30948788, year := 2019, kind := .review, polarity := .supports, note := "TNF is one of the most potent physiological inducers of the NF-κB pathway to transactivate genes coding for cytokines and pro-survival factors. This effect is achieved through the TNFRSF1A complex including FADD." },
    { pmid := 32958760, year := 2020, kind := .review, polarity := .supports, note := "And in most cell types, TNFR1 induces the activation of NF-κB rather than apoptosis." },
    { pmid := 42118821, year := 2026, kind := .inVitro, polarity := .supports, note := "Tumor necrosis factor (TNF) is a pivotal inflammatory cytokine, and it predominantly signals by binding to TNF receptor 1 (TNFR1), a type I single-spanning transmembrane protein that is thought to exist primarily as monomers and dimers. The binding of trimeric ligands induces the formation of signaling-competent trimers and higher-order oligomers that lead to full activation of downstream NF-κB and MAPK signaling pathways." },
    { pmid := 42121010, year := 2026, kind := .inVitro, polarity := .supports, note := "When we knocked down TNFRSF1A in mTECs, it blocked H/R-induced NF-κB activation." },
    { pmid := 42231904, year := 2026, kind := .inVitro, polarity := .supports, note := "Our data refine this model by identifying a key upstream regulator: It is the TNFRSF1A-mediated activation of the canonical NF-κB pathway that drives TNFSF13B (BAFF) transcription." },
    { pmid := 42412915, year := 2026, kind := .inVitro, polarity := .supports, note := "IFN-γ also enhanced the activation of nuclear factor κB (NF-κB) signaling in a TNFR1-dependent manner in cells deficient in both TBK1 and IKKε." },
    { pmid := 42505417, year := 2026, kind := .review, polarity := .supports, note := "Upon binding of TNF-α to TNFR1, TNFR1 recruits multiple adaptor proteins to assemble the membrane-associated complex I, a signaling platform composed of TRADD, RIPK1, TRAF2/5, cIAP1/2, and LUBAC [38,126,127]. Under homeostatic conditions, cIAP1 and cIAP2 function as critical E3 ubiquitin ligases that conjugate K63-linked polyubiquitin chains onto RIPK1, thereby stabilizing pro-survival signaling platforms and suppressing aberrant cell death activation. These RIPK1-associated ubiquitin scaffolds facilitate the recruitment of TAK1-binding protein 2/3 (TAB2/3)–transforming growth factor-beta-activated kinase-1 (TAK1) and IκB kinase (IKK) signaling complexes, resulting in canonical NF-κB activation." },
    { pmid := 42506979, year := 2026, kind := .inVitro, polarity := .supports, note := "In vitro treatment of fibroblast-like synoviocytes with TNF induces upregulation of GLUT-1 and HIF-1α, which depends on TAK1-induced NF-κB activation downstream of TNF receptor 1 (Koedderitzsch et al., 2021)." },
    { pmid := 42670568, year := 2026, kind := .review, polarity := .supports, note := "TNFR1 signaling also engages NF-κB and p38/JNK–MAPK pathways and is potentiated by FUT10-dependent α-1,3-fucosylation of TNFR1." },
    { pmid := 42685206, year := 2026, kind := .inVitro, polarity := .supports, note := "TNFR1 signal activation triggers IKK phosphorylation, leading to Nuclear Factor Kappa-Light-Chain-Enhancer of Activated B Cells [NF-κB (p65/p50)] nuclear translocation (41)." },
    { pmid := 43022585, year := 2026, kind := .review, polarity := .supports, note := "Upon TNFR1 activation, TRADD recruits TRAF2 and RIP-1 (69), activating the IKK complex (70). IKK-mediated phosphorylation and degradation of IκBα releases p65/p50 dimers for nuclear translocation, where they initiate transcription of pro-inflammatory genes (71, 72) (Figure 1)." },
    { pmid := 43037062, year := 2026, kind := .inVitro, polarity := .supports, note := "Collectively, these data show that TNFR1 variants impair NF-κB signaling in a variant-dependent manner at a steady state and after TNF stimulation." },
    { pmid := 43048583, year := 2026, kind := .review, polarity := .supports, note := "Cell-based experiments have shown that TNF-α stimulates the NF-κB pathway via TNFR1 (TNFRSF1A, tumor necrosis factor receptor superfamily member 1A), mediating p65 nuclear translocation, which disrupts mitochondrial function in human fat-derived mesenchymal stromal cells (hADSCs), inhibits their chondrocyte differentiation and matrix synthesis, and impairs cartilage self-repair, further exacerbating KOA degeneration.64" },
    { pmid := 43132826, year := 2026, kind := .inVitro, polarity := .supports, note := "Activation of the TNFR1 associated complex I promote NF-κB and mitogen activated protein kinase (MAPK) signaling through the recruitment of adaptor proteins such as TRADD, TRAF2, RIPK1, and the IKK complex5–7." }
  ]

def gene_CD40_nfkb : Statement where
  id := "gene_CD40_nfkb"
  text := "CD40 raises NF-kB activation"
  claim := .effect g_cd40 .pos (.phenotype s_nfBActivation)
  evidence := [
    { pmid := 23915189, year := 2013, kind := .review, polarity := .supports, note := "An alternative pathway of NF-κB activation, also designated as non-canonical pathway [34] (Figure 2B) originates from different classes of receptors including B-cell activation factor (BAFFR), lymphotoxin β-receptor (LTβR), CD40, receptor activator for nuclear factor kappa B (RANK), TNFR2 and Fn14 [35]." },
    { pmid := 29158945, year := 2017, kind := .review, polarity := .supports, note := "In contrast to the canonical NF-κB pathway, the noncanonical NF-κB pathway selectively responds to a specific group of stimuli, including ligands of a subset of TNFR superfamily members such as LTβR, BAFFR, CD40 and RANK." },
    { pmid := 40672954, year := 2025, kind := .review, polarity := .supports, note := "Unlike the canonical NF-κB pathway, which responds to a broad range of inflammatory stimuli, the non-canonical pathway is activated by specific receptors, including BAFFR in B cells, CD40 in dendritic cells, and LTβR in stromal cells, leading to unique downstream effects on immune function." },
    { pmid := 41669117, year := 2025, kind := .review, polarity := .supports, note := "In B cells, NF-κB activation is induced by BCR engagement and CD40 signaling, supporting survival, proliferation, and antibody production [14, 75, 123, 124]." },
    { pmid := 41587214, year := 2026, kind := .inVitro, polarity := .supports, note := "LMP1 mimics aspects of signaling by the B-cell co-receptor CD40, whose binding by CD40 ligand stimulates NF-κB, MAP kinase activity." },
    { pmid := 42167686, year := 2026, kind := .review, polarity := .supports, note := "In contrast, the non-canonical NF-κB pathway is activated by a more restricted set of stimuli, including certain members of the TNF receptor superfamily such as CD40, BAFF-R, and lymphotoxin-β receptor." },
    { pmid := 42233036, year := 2026, kind := .review, polarity := .supports, note := "Disruption of this PxQxT motif through mutation abolishes the recruitment of TRAF2 and TRAF3 to the CD40 tail, leading to a pronounced impairment in the downstream activation of NF-κB, JNK, and p38 MAPK signaling cascades (27)." },
    { pmid := 42244042, year := 2026, kind := .review, polarity := .supports, note := "While IKKα contributes to canonical cascades via IκBα phosphorylation (S32/S36) and subsequent proteasomal degradation [51, 123], the NIK/IKKα haα axis is primarily defined as the master regulator of the non‐canonical NF‐κB pathway. This alternate cascade is selectively engaged by specific TNFR superfamily members, such as LTβR, CD40, RANK, and BAFFR." },
    { pmid := 42344924, year := 2026, kind := .mechanistic, polarity := .supports, note := "While the canonical pathway is primarily known for its role in initiating and amplifying inflammatory responses (16), the noncanonical NF-κB pathway is critical for immune organogenesis, lymphocyte trafficking, and the priming of adaptive immunity (17). This noncanonical pathway is activated by a subset of TNF superfamily receptors, including lymphotoxin-beta receptor (LTβR), B cell activating factor receptor (BAFF-R), CD40, RANK, OX40, and Fn14, which orchestrate signaling across diverse cellular compartments (17)." },
    { pmid := 42390017, year := 2026, kind := .inVitro, polarity := .supports, note := "The noncanonical NF‐κB pathway is activated by a specific subset of receptors, including lymphotoxin β receptor (LTβR), BAFF receptor, CD40, and TWEAK receptor (Fn14), and primarily signals through RelB:p52 heterodimers (Sun 2017)." },
    { pmid := 42458059, year := 2026, kind := .inVitro, polarity := .supports, note := "We next tested whether a similar principle applies to CD40, whose juxtamembrane BRS is enriched in lysine rather than arginine residues. Mutation of four conserved lysines in this region strongly impaired CD40L-induced NF-κB activation (Fig. 7E)." },
    { pmid := 42533086, year := 2026, kind := .mechanistic, polarity := .supports, note := "One of the best-characterized outcomes of CD40 stimulation includes the activation of the NEMO-dependent canonical NF-κB pathway and the NEMO-independent noncanonical NF-κB pathway (Zarnegar et al, 2004)." },
    { pmid := 42739529, year := 2026, kind := .review, polarity := .supports, note := "In contrast to the rapid and usually transient activation of the canonical pathway, the non-canonical (alternative) NF-κB pathway is activated more slowly and produces a more sustained transcriptional response. It is triggered by selected members of the tumor necrosis factor receptor superfamily, including BAFF receptor (BAFF-R), CD40, lymphotoxin-β receptor (LTβR), and RANK." },
    { pmid := 42746438, year := 2026, kind := .review, polarity := .supports, note := "The non-canonical NF-κB pathway induces a slower but more sustained signaling response compared with the canonical pathway. It is selectively activated by members of the tumor necrosis factor receptor superfamily, including CD40, receptor activator of NF-κB (RANK), lymphotoxin β receptor (LTβR), and B-cell activating factor receptor (BAFFR) (30)." }
  ]

def gene_NFKBIE_nfkb : Statement where
  id := "gene_NFKBIE_nfkb"
  text := "NFKBIE lowers NF-kB activation"
  claim := .effect g_nfkbie .neg (.phenotype s_nfBActivation)
  evidence := [
    { pmid := 38575671, year := 2024, kind := .inVitro, polarity := .supports, note := "We found that IκBε loss leads to NF-κB pathway activation and promotes both migration and proliferation of CLL cells in a dose-dependent manner." },
    { pmid := 41545700, year := 2026, kind := .mechanistic, polarity := .supports, note := "Subsequent murine studies showed that IκBε deficiency led to B1 cell expansions in various secondary lymphoid organs at 18 months of age [86], consistent with enhanced NF-κB activation in stimulated IκBε-deficient B cells [86, 87]." },
    { pmid := 41721839, year := 2026, kind := .review, polarity := .supports, note := "NFKBIE mutations have been demonstrated to reduce the level of IκBε protein (encoded by the NFKBIE gene) and increase nuclear translocation of p50/p65, resulting in sustained activation of the classical NF-κB pathway and CLL cell survival [62]." },
    { pmid := 41986344, year := 2026, kind := .inVitro, polarity := .supports, note := "To further validate the role of RelA through orthogonal methods, we promoted RelA nuclear translocation by using CRISPR to knockout (KO) NFKBIE, thereby releasing the cytoplasmic retention of RelA (Fig. 5h)." },
    { pmid := 42244042, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, classical IκB proteins (IκBα, IκBβ and IκBϵ) inhibit NF‐κB by masking the Nuclear Localization Signal (NLS) of specific subunits (e.g., p65) via ARD‐RHD interactions." },
    { pmid := 42577866, year := 2026, kind := .mechanistic, polarity := .supports, note := "NF-κB activity and activation dynamics are controlled by three “canonical” IκB proteins, IκBα, -β, and -ε, that bind NF-κB dimers and block their DNA-binding activity; their abundance is diminished by IKK, whose activity is responsive to PAMPs, tissue DAMPs, or inflammatory cytokines." },
    { pmid := 42938794, year := 2026, kind := .review, polarity := .supports, note := "Constitutive activation of the NF-κB pathway, involved in up to 40% of cHL cases, represents a central oncogenic mechanism and is observed in the majority of cases, resulting from inactivating mutations in negative regulators such as NFKBIA, NFKBIE, TNFAIP3, and CYLD, as well as from genomic gains or amplifications involving positive pathway components including REL and MAP3K14 [40]." },
    { pmid := 42985206, year := 2026, kind := .mechanistic, polarity := .supports, note := "NFKBIE, also known as NF-κB inhibitor epsilon or IκBε, is an important member of the IκB family. It functions primarily as a negative feedback regulator of immune activation and inflammatory responses by binding to NF-κB complexes and preventing their nuclear translocation." }
  ]

def gene_TNIP1_nfkb : Statement where
  id := "gene_TNIP1_nfkb"
  text := "TNIP1 lowers NF-kB activation"
  claim := .effect g_tnip1 .neg (.phenotype s_nfBActivation)
  evidence := [
    { pmid := 39996775, year := 2025, kind := .review, polarity := .supports, note := "An in vitro overexpression experiment showed that ABIN-1 inhibits TNFα- and IL-1-induced NF-κB activation [118]." },
    { pmid := 41479556, year := 2026, kind := .observational, polarity := .supports, note := "In vitro, in the nuclear factor kappa-light-chain-enhancer of activated B (NF-κB) signaling pathway, TNIP1 interacts with TNFAIP3 and the inhibitor of kappaB kinase (IKK) complex to inhibit the nuclear translocation of p65." },
    { pmid := 41714924, year := 2026, kind := .review, polarity := .supports, note := "ABIN-1 interacts with A20, enhancing its inhibitory effects on NF-κB signaling by binding to polyubiquitin chains and facilitating the recruitment of A20 to its targets." },
    { pmid := 42714762, year := 2026, kind := .mechanistic, polarity := .refutes, note := "TNIP1 has also been shown to activate the nuclear factor kappa B signaling pathway, thus promoting inflammatory processes at the transcriptional level [5, 6]." },
    { pmid := 42992662, year := 2026, kind := .review, polarity := .supports, note := "Another GWAS locus, TNF‐α‐induced protein 3 interacting protein (TNIP1), encodes a negative regulator of nuclear factor kappa B signaling." }
  ]

def gene_IFNGR2_cytokineSignalling : Statement where
  id := "gene_IFNGR2_cytokineSignalling"
  text := "IFNGR2 raises cytokine-mediated signalling"
  claim := .effect g_ifngr2 .pos (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 42183200, year := 2026, kind := .observational, polarity := .supports, note := "Individuals heterozygous for the IFNGR2 gene have low levels of IFN-γR2 expression on the cell surface, impaired signal transduction and STAT phosphorylation and GAF-DNA binding in EBV-B cells, and exhibit a pathogenic form of haploinsufficiency (55)." },
    { pmid := 42450175, year := 2026, kind := .inVitro, polarity := .supports, note := "The IFNGR2 truncated receptor impairs JAK-STAT signaling, accounting for the resistance phenotype." }
  ]

def gene_IFNAR2_cytokineSignalling : Statement where
  id := "gene_IFNAR2_cytokineSignalling"
  text := "IFNAR2 raises cytokine-mediated signalling"
  claim := .effect g_ifnar2 .pos (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 41897309, year := 2026, kind := .review, polarity := .supports, note := "IFN-I signals through the heterodimeric IFNAR receptor (IFNAR1/IFNAR2), activating JAK1 and TYK2 and promoting phosphorylation of STAT proteins that regulate transcriptional programs." },
    { pmid := 42378512, year := 2026, kind := .review, polarity := .supports, note := "Canonical IFN signaling through the JAK-STAT pathway is a central driver of ISG expression and defining how these pathways operate in neurons is helpful to understand how the immune system might operate in the CNS. Type I IFNs initiate this pathway by binding to the heterodimeric IFN-α/β receptor (IFNAR) composed of IFNAR1 and IFNAR2, which are ubiquitously expressed by nearly all cells and associated with the kinases JAK1 and TYK2, respectively." },
    { pmid := 42563962, year := 2026, kind := .review, polarity := .supports, note := "The intracellular domain of IFNAR1 associates with TYK2, whereas that of IFNAR2 associates with JAK1; upon ligand-induced assembly of the extracellular signaling complex, these kinases initiate phosphorylation cascades dominated by STAT activation (41)." },
    { pmid := 42798008, year := 2026, kind := .inVitro, polarity := .supports, note := "Upon activation of the cGAS/STING pathway, interferons are secreted into the extracellular space and bind to their cognate receptors, IFNAR1 and IFNAR2, on the cell membrane, thereby triggering the JAK/STAT signaling cascade." },
    { pmid := 42921037, year := 2026, kind := .review, polarity := .supports, note := "IFN-I binds the IFNAR1/IFNAR2 receptor complex, activates JAK1 and tyrosine kinase 2 (TYK2), and induces phosphorylation of STAT1 and STAT2 (20)." },
    { pmid := 43041536, year := 2026, kind := .inVitro, polarity := .supports, note := "Accordingly, Ifnar1 or Ifnar2 knockout cells showed significantly reduced ISRE reporter activation stimulated with IFN-α, IFN-β or cGAMP without affecting cell viability (Figures 3A, B)." }
  ]

def gene_SH2B3_cytokineSignalling : Statement where
  id := "gene_SH2B3_cytokineSignalling"
  text := "SH2B3 lowers cytokine-mediated signalling"
  claim := .effect g_sh2b3 .neg (.process s_jakSTATSignaling)
  evidence := [
    { pmid := 34824210, year := 2021, kind := .review, polarity := .supports, note := "Data from biochemical experiments implicate that in response to TPO stimulation, the SH2 domain of Lnk interacts with the phosphorylated tyrosine residue 813 (Y813) of JAK2, which makes JAK2 activation suppressed to constrain the quiescence and self-renewal of HSCs." },
    { pmid := 41027725, year := 2025, kind := .mechanistic, polarity := .supports, note := "Phosphorylation of STAT3 markedly increased in Lnk−/− cDC1, whereas STAT1 phosphorylation was unchanged (Fig 2D)." },
    { pmid := 41665690, year := 2026, kind := .review, polarity := .supports, note := "LNK-SH2B3 is an adaptor protein that physiologically binds JAK2 and negatively regulates JAK-STAT signaling [92]." },
    { pmid := 41858757, year := 2026, kind := .review, polarity := .supports, note := "LNK can inhibit JAK tyrosine kinase activity,16 thereby preventing activation of downstream STAT transcription factors.16" },
    { pmid := 41858757, year := 2026, kind := .review, polarity := .refutes, note := "However, the authors of the study found that, at least in glioblastoma cells, LNK can interact with the IL-6 receptor subunit gp130, which forms a complex with interleukin 6 receptor (IL-6R), resulting in downstream STAT3 activation (Figure 3).23" },
    { pmid := 42120370, year := 2026, kind := .review, polarity := .supports, note := "The remaining cases may involve other mutations affecting JAK/STAT (signal transducer and activator of transcription) signaling, either known, such as LNK mutations (lymphocyte adapter protein or SH2B3, a negative regulator of JAK–STAT signaling) [6], or yet to be identified." },
    { pmid := 42161666, year := 2026, kind := .observational, polarity := .supports, note := "As a negative regulator of JAK2, inactivating mutations in the SH2B3 gene lead to weakened negative regulation of the JAK2/STAT signaling pathway by the SH2B3 protein, thereby causing continuous activation of this pathway and inducing the development of MPN." },
    { pmid := 42351351, year := 2026, kind := .observational, polarity := .supports, note := "SH2B3 negatively regulates cytokine signaling and cell proliferation by attenuating JAK-STAT pathway activation." },
    { pmid := 42519390, year := 2026, kind := .mechanistic, polarity := .supports, note := "Upon stimulation with interleukin-8 family chemokines, Lnk-deficient CD8 + T cells exhibited increased activation of STAT3 and ERK signaling pathways." },
    { pmid := 42731102, year := 2026, kind := .observational, polarity := .supports, note := "The SH2B3 gene, also known as LNK, encodes an adaptor protein that negatively regulates key hematopoietic signaling pathways, including JAK-STAT, MAPK, and PI3K/AKT, thereby maintaining hematopoietic homeostasis." },
    { pmid := 42807322, year := 2026, kind := .inVitro, polarity := .supports, note := "For instance, SH2B3 suppresses CD8⁺ T cell cytotoxicity in the tumor microenvironment by inhibiting IFN-STAT1 signaling in melanoma cells 36, and SH2B3 overexpression promotes tumor growth but suppresses migration in ovarian cancer through sustained activation of mitotic signaling pathways 37." },
    { pmid := 43074785, year := 2026, kind := .mechanistic, polarity := .supports, note := "Recent experimental work further showed that hematopoietic and eosinophil-specific LNK deficiency enhanced JAK-STAT signaling, eosinophil activation, extracellular trap formation and arterial thrombosis in mice (41)." },
    { pmid := 43099562, year := 2026, kind := .review, polarity := .supports, note := "SH2B3 (also known as lymphocythe-adaptor protein – LNK) has a role in the regulation of hemopoiesis in the measure that downregulates JAK/STAT signalling." },
    { pmid := 43107356, year := 2026, kind := .observational, polarity := .supports, note := "SH2B3 encodes a negative regulator of JAK-STAT signaling, and loss-of-function mutations occur in a subset of myeloproliferative neoplasms (MPNs), conferring a proliferative advantage to hematopoietic progenitors [14]." },
    { pmid := 43115505, year := 2026, kind := .review, polarity := .supports, note := "SH2B3 also attenuates erythropoietin-dependent JAK2 and STAT activation (19)." }
  ]

def gene_IL2RA_autoimmuneResponse : Statement where
  id := "gene_IL2RA_autoimmuneResponse"
  text := "IL2RA lowers the autoimmune response"
  claim := .effect g_il2ra .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 41694357, year := 2026, kind := .observational, polarity := .supports, note := "Loss-of-function variants in IL2RA cause a very rare autosomal recessive disorder marked by early-onset autoimmunity and recurrent infections with an IPEX-like presentation." },
    { pmid := 42740916, year := 2026, kind := .observational, polarity := .supports, note := "Mechanistic studies in humans and NOD mice have shown that IL2RA risk haplotypes or reduced IL-2R signalling impair Treg stability, lower FOXP3 expression, and diminish suppressive capacity, thereby favouring the expansion of pathogenic effector T cells and accelerating T1D development [6,7]." },
    { pmid := 43047365, year := 2026, kind := .inVitro, polarity := .supports, note := "Notably, disruption of this axis is associated with immunodeficiency, in fact, CD25 (IL2RA) deficiency itself is a primary immunodeficiency causing an IPEX-like syndrome with immune dysregulation, autoimmunity, and infection, confirming that CD25 expression and IL-2 signaling are essential for peripheral tolerance and immune homeostasis (19)." }
  ]

def gene_BCL2L11_autoimmuneResponse : Statement where
  id := "gene_BCL2L11_autoimmuneResponse"
  text := "BCL2L11 lowers the autoimmune response"
  claim := .effect g_bcl2l11 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 39824797, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Bcl2l11/BIM-deficient T cells, which escape deletion by TECs yet do not produce autoimmune disease63,67, express anergic phenotypic markers CD73/FR4 in the periphery64, and exhibit impaired TCR signaling91." },
    { pmid := 41465366, year := 2025, kind := .review, polarity := .supports, note := "For instance, the work of Wang and colleagues demonstrated that inhibiting Bim expression impaired the deletion of autoreactive thymocytes, leading to their escape from apoptosis [51]." },
    { pmid := 41492852, year := 2026, kind := .mechanistic, polarity := .supports, note := "For Tfh cells, this is somewhat surprising as aberrant miR‐17‐92 expression causes autoimmunity that critically involves Tfh cells [24, 29], and BIM‐deficient mice are prone to the same autoimmune disease, that is SLE [46]." },
    { pmid := 42023717, year := 2026, kind := .mechanistic, polarity := .supports, note := "The level of BIM correlates with signaling through TCRs, and Bim knock‐out mice have defective thymic negative selection (Erlacher et al. 2006)." },
    { pmid := 42344906, year := 2026, kind := .review, polarity := .supports, note := "The principal mechanism behind the clonal deletion of thymocytes bearing self-reactive TCRs involves the transduction of a robust TCR-mediated signal upon the recognition of tissue-restricted antigenic peptides, which requires the pro-apoptotic BH3-only Bim protein (112) and its increased association with the anti-apoptotic proteins Bcl-2 and Bcl-xL (113)." },
    { pmid := 42935787, year := 2026, kind := .mechanistic, polarity := .supports, note := "The proapoptotic BCL2L11/BIM is key in immunity; Bim deficiency skews T-cell development and predisposes to autoimmunity in mice." },
    { pmid := 42941850, year := 2026, kind := .review, polarity := .supports, note := "Gene knockout studies have demonstrated a requirement for Bim for the deletion of thymocytes bearing autoreactive TCRs [41] and specifically during negative selection [42]." }
  ]

def gene_TAGAP_autoimmuneResponse : Statement where
  id := "gene_TAGAP_autoimmuneResponse"
  text := "TAGAP raises the autoimmune response"
  claim := .effect g_tagap .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 28462950, year := 2017, kind := .mechanistic, polarity := .supports, note := "We found that TAGAP was required for T H 17 differentiation in vitro and that the loss of TAGAP in mice ameliorated the clinical features of experimental autoimmune encephalomyelitis, indicating that TAGAP is critical for disease progression." },
    { pmid := 36704549, year := 2022, kind := .mechanistic, polarity := .refutes, note := "Here, we report that TAGAP-deficient mice are susceptible to DSS-induced colitis, and this is due to significantly increased abundance of IL-17A-and IFN-γ-producing colitogenic CD4+ T cells in the gut." },
    { pmid := 39998561, year := 2025, kind := .review, polarity := .supports, note := "In rheumatoid arthritis, overexpressed TAGAP could disrupt the balance between Th17 and regulatory T (Treg) cells transformation, promoting Th17 cell differentiation, releasing more inflammatory factors, and exacerbating the progression of rheumatoid arthritis [23]." },
    { pmid := 41058702, year := 2025, kind := .mechanistic, polarity := .refutes, note := "TAGAP deficiency led to significantly increased Th17 cell accumulation due to reduced apoptosis in the murine small intestine and exacerbated chronic intestinal inflammation." }
  ]

def gene_UBASH3A_autoimmuneResponse : Statement where
  id := "gene_UBASH3A_autoimmuneResponse"
  text := "UBASH3A lowers the autoimmune response"
  claim := .effect g_ubash3a .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 37240179, year := 2023, kind := .review, polarity := .supports, note := "Further, using an alternative autoimmune model, collagen-induced arthritis, Okabe et al. demonstrated that Sts-2-/- mice were significantly more susceptible to autoimmune induction than wild-type or Sts-1-/- animals, a finding that correlated with the observation of increased numbers of IL-2-producing splenic CD4+ T cells in Sts-2-/- vs. WT or Sts-1-/--challenged animals [26]." },
    { pmid := 39679790, year := 2025, kind := .mechanistic, polarity := .supports, note := "Although UBASH3a is known to suppress T cell activation and proliferation in vitro and in autoimmune diabetes (62), UBASH3a regulation has not been explored in studies focusing on CD6." },
    { pmid := 40707988, year := 2025, kind := .review, polarity := .supports, note := "Considering that UBASH3A plays a role in the suppression of autoimmune responses through the negative regulation of the T cell receptor (TCR) signaling pathway, in addition to its function in predicting tumor prognosis, the expression levels of UBASH3A may also serve as indicators of chemosensitivity and the likelihood of response to immunotherapy." },
    { pmid := 41091129, year := 2026, kind := .mechanistic, polarity := .supports, note := "Concordant with a role in suppressing T cell functions, Ubash3a deletion in mice led to exacerbated experimental autoimmune encephalomyelitis (Carpino et al., 2004), and deletion of the UBASH3A gene in primary human CD8+ T lymphocytes led to increased cell proliferation (Shifrut et al., 2018)." }
  ]

def gene_CD226_autoimmuneResponse : Statement where
  id := "gene_CD226_autoimmuneResponse"
  text := "CD226 raises the autoimmune response"
  claim := .effect g_cd226 .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 36979144, year := 2023, kind := .review, polarity := .supports, note := "Accordingly, adoptive transfer of CD4+ T lymphocytes carrying this gain-of-function DNAM-1 mutation worsens EAE severity, which can be explained by increased pro-inflammatory T cells infiltrating the CNS [64]." },
    { pmid := 37625150, year := 2023, kind := .mechanistic, polarity := .supports, note := "Genetic deletion of Cd226 led to reduced diabetes incidence and insulitis severity." },
    { pmid := 39636437, year := 2025, kind := .mechanistic, polarity := .supports, note := "Previous work by our laboratory has shown that the global knockout (KO) of Cd226 in the NOD mouse model reduced the severity of insulitis and the frequency of diabetes incidence, indicating a crucial role of CD226 in disease pathogenesis in this model [20]." },
    { pmid := 40723878, year := 2025, kind := .review, polarity := .supports, note := "CD226 deficiency in experimental autoimmune encephalomyelitis models reduces Th17 infiltration and increases Treg suppressive capacity, attenuating disease severity [103,104,105]." },
    { pmid := 40723878, year := 2025, kind := .review, polarity := .refutes, note := "CD226 is found to play roles in maintaining Treg metabolic fitness and lineage stability via the adenosine monophosphate-activated protein kinase (AMPK)/mammalian target of rapamycin (mTOR)/myelocytomatosis oncogene (Myc) axis [26], and its deficiency impairs Treg immunosuppressive function and induces apoptosis, thereby exacerbating inflammatory responses [27,28]." },
    { pmid := 40787453, year := 2025, kind := .mechanistic, polarity := .supports, note := "The latest research has shown that CD226 blockade enhances the function of regulatory T cells, reduces the cytotoxicity of effector T cells, and lower the incidence of spontaneous diabetes in NOD mouse models (54)." },
    { pmid := 39945256, year := 2026, kind := .mechanistic, polarity := .supports, note := "The expression of CD4+CD226+ cells is up-regulated in a mouse model of autoimmune encephalomyelitis (EAE), and blocking CD226 by anti-CD226 monoclonal antibodies can delay the onset of EAE. At the same time, mice with CD226 knocked out had reduced infiltration of Th17 cells in the central nervous system and increased Treg cells, thus reducing the occurrence of EAE [79]." }
  ]

def gene_BLK_bCellResponses : Statement where
  id := "gene_BLK_bCellResponses"
  text := "BLK raises B cell and plasma cell responses"
  claim := .effect g_blk .pos (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 34638804, year := 2021, kind := .review, polarity := .refutes, note := "B lymphoid tyrosine kinase (Blk) knockout mice, which exhibit defective BCR signaling, have increased numbers of splenic B-1a cells, which differentiate into CD138+ IgG-secreting B1-a cells that produce anti-dsDNA IgG antibodies [47]." },
    { pmid := 42183278, year := 2026, kind := .review, polarity := .refutes, note := "pSjD patients carrying BLK risk alleles may evade self-reactive B cell clearance by reducing BLK expression, resulting in B cell overproliferation, activation, and immune dysregulation (18)." },
    { pmid := 42336993, year := 2026, kind := .observational, polarity := .supports, note := "As a key initiating kinase in B-cell receptor signaling, BLK promotes B-cell activation and development40." }
  ]

def gene_BLK_autoimmuneResponse : Statement where
  id := "gene_BLK_autoimmuneResponse"
  text := "BLK lowers the autoimmune response"
  claim := .effect g_blk .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 31101814, year := 2019, kind := .mechanistic, polarity := .supports, note := "We chose C57BL/6.Faslpr mice because Fas.lpr mice in the MRL genetic background develop a syndrome that resembles human lupus and Blk haploinsufficiency exacerbates lupus in MRL.Faslpr mice26." },
    { pmid := 34638804, year := 2021, kind := .review, polarity := .supports, note := "B lymphoid tyrosine kinase (Blk) knockout mice, which exhibit defective BCR signaling, have increased numbers of splenic B-1a cells, which differentiate into CD138+ IgG-secreting B1-a cells that produce anti-dsDNA IgG antibodies [47]." },
    { pmid := 38997544, year := 2024, kind := .mechanistic, polarity := .supports, note := "Subsequent animal experiments also confirmed this finding, linking the reduction of BLK expression in mice to a dysregulated pro-inflammatory cytokine network and an increased risk of SLE [27]." }
  ]

def gene_PLCL2_bCellResponses : Statement where
  id := "gene_PLCL2_bCellResponses"
  text := "PLCL2 lowers B cell and plasma cell responses"
  claim := .effect g_plcl2 .neg (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 15747061, year := 2005, kind := .review, polarity := .supports, note := "When PLC-L2 is absent, B cells exhibit a hyper-reactive phenotype which strongly suggests that the physiological role of PLC-L2 is to negatively regulate BCR signaling and immune responses." },
    { pmid := 35126281, year := 2021, kind := .observational, polarity := .supports, note := "Experimental data showed (27) that (a) in PLCL2-deficient mice, mature B cells were hyperproliferative in response to B-cell receptor cross-linking and had a more intense T-cell-independent antigen reaction and that (b) in PLCL2-deficient B cells, calcium influx accumulation in nuclei was increased, and extracellular signal-regulated kinase movement was reinforced." }
  ]

def gene_TNFSF15_cytokineProduction : Statement where
  id := "gene_TNFSF15_cytokineProduction"
  text := "TNFSF15 raises inflammatory cytokine production"
  claim := .effect g_tnfsf15 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 18411337, year := 2008, kind := .inVitro, polarity := .supports, note := "Under conditions of suboptimal anti-CD3/CD28 stimulation, TL1A increases IL-2–driven proliferation and IFN-γ and GM-CSF production by human PB T cells, and in vivo administration of recombinant TL1A enhances mouse graft-versus-host reactions (20)." },
    { pmid := 18598698, year := 2008, kind := .mechanistic, polarity := .supports, note := "TL1A up-regulated both IFN-gamma production from T(H)1 cells and IL-17 production from T(H)17 cells in GALT CD4(+) T cells." },
    { pmid := 26000334, year := 2015, kind := .review, polarity := .supports, note := "Another possibility based on TL1a signaling via DR3 (TNFSFR15) and its capacity to induce IL-1β via the NLRP3 inflammasome is that IL-1β production is a necessary antecedent of the TH1 response." },
    { pmid := 31886308, year := 2019, kind := .review, polarity := .supports, note := "Lamina propria CD14+ macrophages in Crohn's disease patients produce a higher level of TL1A, and TL1A promotes alloantigen-induced IL-17 and IFN-γ production from T cells [129]." },
    { pmid := 40507829, year := 2025, kind := .review, polarity := .supports, note := "The TL1A-DR3 interaction acts as a co-stimulatory signal that boosts T-cell receptor activation and drives the secretion of key pro-inflammatory mediators, including interferon-γ, interleuchin-17, and TNF-α [26,27,28]." },
    { pmid := 41867469, year := 2026, kind := .review, polarity := .supports, note := "In the absence of TL1A, DSS-induced colitis led to reduced production of Th1 (IL-12, IFN-γ, TNF-α) and Th17 (IL-23, IL-1β, IL-6, IL-17a) cytokines.53" },
    { pmid := 41970030, year := 2026, kind := .mechanistic, polarity := .supports, note := "Crucially, myeloid-cell-specific genetic deletion of Tnfsf15 attenuated airway inflammation, eosinophil infiltration, and type 2 cytokine production, establishing macrophage-derived TL1A as an independent contributor to asthma pathogenesis." },
    { pmid := 42166713, year := 2026, kind := .review, polarity := .supports, note := "Sustained TL1A expression led to intestinal immune hyperactivation and spontaneous inflammation, characterized by an overexpressed T-cell phenotype and an increased expression of gut-homing receptors (CCR9 and CCR10), Foxp3+ Treg cells, and Th1/Th17 cytokine activity.12–16 Furthermore, TL1A signaling also influenced the severity and anatomical distribution of mucosal inflammation. Transgenic models demonstrated increased IL-17 production, while T-cell transfer models increased interferon-γ (IFN-γ) expression, indicating pathway-specific modulation of effector responses." },
    { pmid := 42660189, year := 2026, kind := .review, polarity := .supports, note := "Engagement of DR3 by TL1A activates multiple downstream signaling cascades, including NF-κB, MAPK (ERK, JNK, and p38), and PI3K/Akt pathways.23,34 These signals promote T-cell activation, proliferation, and cytokine production, synergizing with T-cell receptor engagement to amplify Th1, Th2, and Th17 responses and drive production of IFN-γ, IL-17, and TNF (Figure 2A).34,35" },
    { pmid := 42894862, year := 2026, kind := .review, polarity := .supports, note := "TL1A is highly upregulated in inflamed intestinal tissues of IBD patients and signals through DR3 to activate NF-κB and MAPK signaling, promoting T cell co-stimulation, inflammatory cytokine secretion, and intestinal fibrosis." },
    { pmid := 43121089, year := 2026, kind := .review, polarity := .supports, note := "In particular, TL1A-driven activation of ILC3s can promote GM-CSF production, emergency granulopoiesis, and recruitment of inflammatory neutrophils to the colon; this neutrophil signature was reduced in UC patients receiving anti-TL1A therapy, suggesting that TL1A blockade may normalize both mucosal and systemic inflammatory circuits." }
  ]

def gene_CCL21_cytokineProduction : Statement where
  id := "gene_CCL21_cytokineProduction"
  text := "CCL21 raises inflammatory cytokine production"
  claim := .effect g_ccl21 .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 19625643, year := 2009, kind := .inVitro, polarity := .supports, note := "Exogenous CCL19/CCL21 induced IL-23p19 expression and IL-23 production by plt/plt or wild-type DCs." },
    { pmid := 21225692, year := 2011, kind := .inVitro, polarity := .refutes, note := "However, CCL19 and CCL21 were unable to induce production of IL-6, CCL2/MCP-1, CCL3/MIP-1α, or Ang-2 from RA synovial tissue fibroblasts or macrophages." },
    { pmid := 31824269, year := 2019, kind := .mechanistic, polarity := .supports, note := "The main finding in this study was that NeP after SCI was reduced in plt mice, which have deficient CCL21 expression, due to decreased infiltration of M1-type hematogenous macrophages/activated microglia and reduced expression of pro-inflammatory cytokines without affecting M2-type chemotaxis at the injured site and lumbar enlargement." },
    { pmid := 31342120, year := 2020, kind := .inVitro, polarity := .supports, note := "We also uncovered that CCL21 stimulation increases the number of M1-polarized macrophages (CD14+CD86+), resulting in elevated transcription of IL-6 and IL-23." },
    { pmid := 42840471, year := 2026, kind := .review, polarity := .supports, note := "In RA, pro-inflammatory macrophages respond to the chemokine CCL21 by upregulating their secretion of IL-6 and IL-23, which in turn promotes the polarization of naive T cells toward the Th17 phenotype (111)." }
  ]

def gene_NCF2_netFormation : Statement where
  id := "gene_NCF2_netFormation"
  text := "NCF2 raises neutrophil extracellular trap formation"
  claim := .effect g_ncf2 .pos (.phenotype s_neutrophilExtracellularTrapFormation)
  evidence := [
    { pmid := 40696520, year := 2025, kind := .inVitro, polarity := .supports, note := "Knockdown of NCF2 reduced NETs formation in neutrophil-like cells and alleviated NETs-induced osteoblast differentiation impairment." },
    { pmid := 42158676, year := 2026, kind := .observational, polarity := .supports, note := "These include promoting myeloid cell development and activation (e.g., SPI1) (31), enhancing phagocytosis and FcγR-mediated signaling (e.g., FCER1G and ITGAX), and enhancing oxidative burst and NET generation (e.g., NCF2) (32)." }
  ]

def gene_LBH_synovialHyperplasia : Statement where
  id := "gene_LBH_synovialHyperplasia"
  text := "LBH lowers synovial hyperplasia"
  claim := .effect g_lbh .neg (.phenotype s_synovialHyperplasia)
  evidence := [
    { pmid := 32849810, year := 2020, kind := .review, polarity := .supports, note := "In addition, limb bud and heart development (LBH) is a transcription regulator of the cell cycle and is involved in the control of cell growth and proliferation. The activity of LBH decreases by enhanced methylation, which may contribute to synovial hyperplasia by initiating the cell cycle (Ekwall et al., 2015; Hammaker et al., 2016)." },
    { pmid := 42178582, year := 2026, kind := .review, polarity := .supports, note := "Ekwall AK and colleagues reported that LBH deficiency increased fibroblast-like synoviocyte proliferation; conversely, LBH overexpression significantly inhibited cell growth [12]." }
  ]

-- gene_CLNK_autoimmuneResponse: no sound quote, no statement.

def gene_RASGRP1_autoimmuneResponse : Statement where
  id := "gene_RASGRP1_autoimmuneResponse"
  text := "RASGRP1 lowers the autoimmune response"
  claim := .effect g_rasgrp1 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 26714738, year := 2015, kind := .observational, polarity := .supports, note := "Therefore, RasGRP1 inhibition promotes autoimmunity via activation of B cells by autoreactive CD4+ T cells, while RasGRP3 inhibition renders B cells less sensitive to T cell signals [20]." },
    { pmid := 27804980, year := 2016, kind := .observational, polarity := .supports, note := "Mice deficient in Rasgrp1 develop a lymphoproliferative disorder with features of human systemic lupus erythematosus and altered expression of the different isoforms of Rasgrp1 may be a cause of susceptibility to systemic lupus erythematosus (SLE)15." },
    { pmid := 29942301, year := 2018, kind := .review, polarity := .supports, note := "Along these lines, RASGRP1-deficient mice developed autoimmune LPD resembling systemic lupus erythematous when getting older (127, 128) and RASGRP1 is considered as a risk locus for autoimmunity (129–131)." },
    { pmid := 33065764, year := 2021, kind := .mechanistic, polarity := .supports, note := "We show for the first time that decreased expression levels of Rasgrp1 induce autoimmunity in mice through a reduction of positive thymocyte selection, and that decreased RASGRP1 in CD4+ T cells is specifically detected under circumstances of active autoimmunity in patients." },
    { pmid := 36675167, year := 2023, kind := .review, polarity := .supports, note := "RasGRP1-deficient mice develop splenomegaly and autoantibodies as a result of T cell dysregulation, characterized by an elevated interleukin (IL)-4 secretion [31,59,60,61]." },
    { pmid := 42253627, year := 2026, kind := .observational, polarity := .supports, note := "This suggests that the loss of RASGRP1‐mediated signaling impairs not only T‐cell‐dependent viral clearance but also B‐cell tolerance, leading to the production of diverse autoantibodies." }
  ]

def gene_CD83_autoimmuneResponse : Statement where
  id := "gene_CD83_autoimmuneResponse"
  text := "CD83 lowers the autoimmune response"
  claim := .effect g_cd83 .neg (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 36769151, year := 2023, kind := .review, polarity := .supports, note := "Moreover, Bates et al. [33] conducted a CD83 KO colitis mice model and found that CD83 deletion on DCs exacerbates disease symptoms." },
    { pmid := 40034690, year := 2025, kind := .review, polarity := .supports, note := "Recently, it has been shown that CD83 expression in microglia is important for regulating their function, by a study showing that specific deletion of CD83 expression in microglia promoted an over-activated phenotype, increasing the production of TNF and exacerbating EAE symptoms and neuroinflammation, suggesting that microglia, by modulating the microenvironment, could participate in the propagation of the neuro-inflammatory damage in the CNS during EAE (103)." },
    { pmid := 40777014, year := 2025, kind := .observational, polarity := .supports, note := "Studies have shown that knockout of CD83 in Tregs results in a more highly activated, pro-inflammatory phenotype (26) and that CD83 knockout in the autoimmune animal models, EAE and colitis, consistently demonstrated a more severe disease course (27, 28)." },
    { pmid := 42026736, year := 2026, kind := .inVitro, polarity := .supports, note := "When mice with a conditional knockout for CD83 were challenged within autoimmune models such as experimental autoimmune encephalomyelitis, the mice not only developed an aggravated paralysis but the resolution of inflammation was drastically impaired [20]." }
  ]

def gene_FCRL3_autoimmuneResponse : Statement where
  id := "gene_FCRL3_autoimmuneResponse"
  text := "FCRL3 raises the autoimmune response"
  claim := .effect g_fcrl3 .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 41300769, year := 2025, kind := .review, polarity := .supports, note := "The underlying mechanism is thought to involve modulation of activating and inhibitory signals, whereby FcRL3 promotes the survival and activation of autoreactive B cells while reducing the immunoregulatory efficacy of Tregs, thus contributing to resistance against standard treatment regimens [21,23,24]." },
    { pmid := 41551875, year := 2025, kind := .observational, polarity := .supports, note := "Thus, elevated FCRL3 expression disturbs the immune-suppressive roles of Tregs via the cytoplasmic motif (ITIM) and causes autoimmune diseases, including RA." }
  ]

def gene_FLT3_cytokines : Statement where
  id := "gene_FLT3_cytokines"
  text := "FLT3 lowers cytokine production"
  claim := .effect g_flt3 .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 20457904, year := 2010, kind := .mechanistic, polarity := .refutes, note := "Rather, coculture experiments demonstrated that NK cells are suboptimally activated by wmfl DCs, which showed impaired cytokine production in response to MCMV or synthetic TLR7 and TLR9 ligands. The wmfl mutation was identified in the gene encoding the Fms-like tyrosine kinase 3 (Flt3)." },
    { pmid := 36198439, year := 2023, kind := .inVitro, polarity := .supports, note := "(D–F) The proliferation, migration and expression of inflammatory cytokines are induced in FLT3 knockdown RA-FLS." },
    { pmid := 39732800, year := 2024, kind := .observational, polarity := .refutes, note := "Previously, it was reported that inhibition of receptor tyrosine kinase Flt3 (FMS-like tyrosine-3) modifies microglia cell activity by decreasing activation-induced IL-6 production and expression of antigen-presenting surface components31." },
    { pmid := 43206410, year := 2026, kind := .mechanistic, polarity := .supports, note := "Similarly, FL produced only slight changes in inflammatory cytokines (TNF-α, IL-6, IL-1β; Fig. 8G) and antioxidant capacity (GSH, CAT, SOD; Fig. 8H), indicating that the majority of its anti-inflammatory and antioxidative effects depend on macrophage Flt3." }
  ]

def gene_ANKRD55_autoimmuneResponse : Statement where
  id := "gene_ANKRD55_autoimmuneResponse"
  text := "ANKRD55 raises the autoimmune response"
  claim := .effect g_ankrd55 .pos (.phenotype s_autoimmuneResponse)
  evidence := [
    { pmid := 40932625, year := 2025, kind := .mechanistic, polarity := .supports, note := "Here, we demonstrate that Ankrd55-deficient mice are protected from T cell-mediated colitis but are more susceptible to Citrobacter rodentium infection." },
    { pmid := 41090353, year := 2025, kind := .mechanistic, polarity := .supports, note := "Genetic or T cell–specific ablation of Ankrd55 led to a robustly reduced disease severity and neuroinflammation in EAE." }
  ]

def gene_SPRED2_cytokines : Statement where
  id := "gene_SPRED2_cytokines"
  text := "SPRED2 lowers cytokine production"
  claim := .effect g_spred2 .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 25275324, year := 2014, kind := .mechanistic, polarity := .supports, note := "LPS-stimulated Spred-2−/− alveolar macrophages produced significantly higher levels of TNF-α, CXCL2 and CCL2 than WT alveolar macrophages (Fig. 5A)." },
    { pmid := 28993690, year := 2017, kind := .inVitro, polarity := .supports, note := "As shown in Fig. 2b, however, macrophages from Spred2−/− mice produced significantly higher levels of IL-6, CXCL1 and CCL2 than those from WT mice.Figure 2Increased production of IL-6, CXCL1 and CCL2 by LPS-activated peritoneal macrophages." }
  ]

def gene_ARID5B_cytokines : Statement where
  id := "gene_ARID5B_cytokines"
  text := "ARID5B lowers cytokine production"
  claim := .effect g_arid5b .neg (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 35227297, year := 2022, kind := .inVitro, polarity := .supports, note := "In ARID5B-overexpressing THP-1 cells, the expression of CCR2, MCP-1, and TNF-α was significantly suppressed, whereas this effect was reversed when ARID5B expression was inhibited (Fig. 5B)." },
    { pmid := 38747454, year := 2024, kind := .inVitro, polarity := .supports, note := "The siRNA knockdown and lentiviral overexpression of long and short isoforms of ARID5B revealed that the long isoform suppressed IL-6 production stimulated with TNF-α. eQTL analysis using 58 SFs demonstrated that RA risk allele, rs10821944, in intron 4 of the ARID5B gene had a trend of eQTL effects to the expression of long isoform of ARID5B in SFs treated with TNF-α." }
  ]

def gene_MACIR_cartilageAndBoneDestruction : Statement where
  id := "gene_MACIR_cartilageAndBoneDestruction"
  text := "MACIR lowers cartilage and bone destruction"
  claim := .effect g_macir .neg (.phenotype s_cartilageAndBoneDestruction)
  evidence := [
    { pmid := 26316022, year := 2015, kind := .mechanistic, polarity := .supports, note := "Importantly, loss of C5orf30 contributes to the pathology of inflammatory arthritis in vivo, because inhibition of C5orf30 in the collagen-induced arthritis model markedly accentuated joint inflammation and tissue damage." },
    { pmid := 43089359, year := 2026, kind := .review, polarity := .supports, note := "Consistently, experimental inhibition of C5orf30 in collagen-induced arthritis markedly increases joint inflammation and cartilage damage [5]." }
  ]

end BioLean.Diseases.RheumatoidArthritis
