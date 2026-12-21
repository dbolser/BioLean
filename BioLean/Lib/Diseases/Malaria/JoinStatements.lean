import BioLean
import BioLean.Lib.Diseases.Malaria.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

def drug_amodiaquine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_amodiaquine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "amodiaquine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect amodiaquine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 10403519, year := 1999, kind := .inVitro, polarity := .supports, note := "We have shown previously that chloroquine and amodiaquine inhibit the glutathione-dependent degradation of ferriprotoporphyrin IX (FP). We have also demonstrated that treatment of human erythrocytes infected with Plasmodium falciparum with chloroquine or amodiaquine results in a dose- and time-dependent accumulation of FP in the membrane fraction of these cells in correlation with parasite killing." },
    { pmid := 23043646, year := 2013, kind := .inVitro, polarity := .supports, note := "Extension of the cell fractionation study to other drugs has shown that artesunate, amodiaquine, lumefantrine, mefloquine, and quinine, all clinically important antimalarials, also inhibit hemozoin formation in the parasite cell, while the antifolate pyrimethamine and its combination with sulfadoxine do not." },
    { pmid := 26099266, year := 2015, kind := .inVitro, polarity := .supports, note := "The assay was successfully applied to amodiaquine (AQ), which was shown to inhibit Hz formation, while the antifolate pyrimethamine (PYR) and the mitochondrial electron transporter inhibitor atovaquone (Atov) demonstrated no increase in toxic cellular free haem." },
    { pmid := 32905757, year := 2020, kind := .review, polarity := .supports, note := "Furthermore, parasitized red blood cells treated with chloroquine, amodiaquine, or piperaquine show a dose-dependent increase in intracellular free heme with a corresponding decrease in hemozoin (26, 32)." }
  ]

def drug_chloroquine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_chloroquine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "chloroquine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect chloroquine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 14967191, year := 2004, kind := .review, polarity := .supports, note := "According to the ferriprotoporphyrin IX interaction hypothesis, chloroquine would bind to undimerized ferriprotoporphyrin IX, delay its detoxification, cause it to accumulate, and allow it to exert its intrinsic biological toxicities." },
    { pmid := 22652884, year := 2012, kind := .review, polarity := .supports, note := "Antimalarial quinoline drugs, such as chloroquine, act by binding to heme and thus prevent its sequestration into hemozoin." },
    { pmid := 24556123, year := 2014, kind := .review, polarity := .supports, note := "A first line drug against malaria for more than four decades up to the mid 1980s, chloroquine is thought to act via its action in the digestive vacuole related to the inhibition of hemozoin formation. It has been demonstrated that there is a relationship between the HZ inhibition effect and the antiplasmodial IC50 activity of chloroquine. Also, CQ-mediated parasite death is directly related to hemozoin inhibition [107]." },
    { pmid := 38663046, year := 2024, kind := .inVitro, polarity := .supports, note := "Quinine (2), mefloquine (3) and chloroquine (4) kill P. falciparum via inhibition of hemozoin formation (Sullivan et al., 1996)." }
  ]

-- drug_hydroxychloroquine_erythrocyticSchizontRuptureAndMalariaParoxysm: no sound quote, no statement.

def drug_halofantrine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_halofantrine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "halofantrine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect halofantrine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 1372221, year := 1992, kind := .review, polarity := .supports, note := "Halofantrine is an orally administered blood schizontocide which is active against both chloroquine-sensitive and chloroquine-resistant plasmodia." },
    { pmid := 37030471, year := 2023, kind := .mechanistic, polarity := .supports, note := "The antimalarials (ATMs) halofantrine (HAL) and amodiaquine (AQ) block Plasmodium heme polymerase, and artesunate (ART) induces oxidative stress." }
  ]

def drug_lumefantrine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_lumefantrine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "lumefantrine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect lumefantrine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 9707360, year := 1998, kind := .inVitro, polarity := .supports, note := "Benflumetol, a novel antimalarial compound belonging to the fluorenes (2,3-benzindenes), has high blood schizontocidal activity, in vitro and in vivo, against mammalian plasmodia, including chloroquine-resistant Plasmodium falciparum." },
    { pmid := 20924691, year := 2010, kind := .inVitro, polarity := .supports, note := "The geometric mean values for complete inhibition of schizont maturation were 1035.7 nM for lumefantrine, 655 nM for monodesbutyl-benflumetol and 222.5 nM for the combination of both." },
    { pmid := 24561477, year := 2014, kind := .inVitro, polarity := .supports, note := "Lumefantrine, a commonly used antimalarial drug, inhibits hemozoin formation in parasites." },
    { pmid := 31119263, year := 2019, kind := .review, polarity := .supports, note := "The aryl amino-alcohols include lumefantrine (LMF) and MFQ, which are aryl amino alcohol derivatives of quinine (Table 1). Their mechanism of action is not well understood; however, they likely interfere with the detoxification of the toxic byproducts of heme degradation [107]." }
  ]

def drug_mefloquine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_mefloquine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "mefloquine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect mefloquine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 10215030, year := 1999, kind := .inVitro, polarity := .supports, note := "Chloroquine, amodiaquine, quinine and mefloquine were found to inhibit hemozoin production in intact infected cells, but only the first two drugs caused a dose-dependent accumulation of FP in the membrane fraction of infected cells that correlated well with parasite killing, due to the permeabilization of membranes to ions." },
    { pmid := 25654185, year := 2015, kind := .mechanistic, polarity := .supports, note := "Mefloquine (MQ) has been used as an effective malaria prophylactic drug due to its being long-acting and having a high potency against blood stage P. falciparum (Pf)." },
    { pmid := 36412499, year := 2023, kind := .review, polarity := .supports, note := "It is the periodic rupture at this stage that causes malaria clinical symptoms. To prevent malaria infection, molecules can either have causal prophylaxis, stopping the development of parasites in the liver (e.g., atovaquone–proguanil, tafenoquine, or pyrimethamine), or suppressive prophylaxis, inhibiting the development of parasitemia (parasite levels in blood; e.g., mefloquine)." }
  ]

def drug_quinine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_quinine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "quinine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect quinine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 41230275, year := 2025, kind := .review, polarity := .supports, note := "The molecular mechanism by which quinine acts against P. falciparum is by accumulating in the parasite’s DV and preventing the detoxification of heme." },
    { pmid := 42006802, year := 2026, kind := .review, polarity := .supports, note := "Quinine (Fig. 6a), approved by the FDA in 2005 for oral use, has never been approved for intravenous administration.6 It works by inhibiting heme polymerization and disrupting the parasite's detoxification of heme, although it has a weaker binding affinity compared to chloroquine." },
    { pmid := 42414423, year := 2026, kind := .inVitro, polarity := .supports, note := "Many therapeutically effective antimalarial drugs, such as chloroquine and quinine, work by blocking hemozoin production, which leads to the accumulation of toxic free heme and the subsequent parasite death." },
    { pmid := 43146045, year := 2026, kind := .review, polarity := .supports, note := "Quinine, a derivative of cinchona bark, was isolated in 1820 by French Chemists Joseph Bienaimé Caventou and Pierre Joseph Pelletier and remained the foundation of treatment until the 20th century, when chloroquine and primaquine were developed.3,18 Its mechanism of action was not fully known until the 20th century, but it works on the malaria parasite’s asexual stage by blocking its heme polymerase enzyme, which prevents the development of hemozoin, an essential source of nutrients and energy needed for the parasite’s survival 3 however resistance wasn’t recorded until the 1980s, especially in South America and Southeast Asia 18 Hans Andersag, a German chemist, synthesized chloroquine (CQ) in 1934 as a less expensive alternative to the more expensive naturally occurring quinine and introduced it under the name Resochin at Bayer." },
    { pmid := 43189586, year := 2026, kind := .review, polarity := .supports, note := "Alkaloids such as quinine and quinidine may interfere with heme detoxification, while other alkaloids have been linked to disruption of parasite protein synthesis or DNA replication (Plirat et al., 2022; Moyo et al., 2023)." }
  ]

def drug_artemisinin_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_artemisinin_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "artemisinin lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect artemisinin .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 31210357, year := 2019, kind := .review, polarity := .supports, note := "Artemisinin derivatives have become the keystone of malaria treatment and control (WHO 2015). They are effective at killing all asexual blood stages of P falciparum parasites, as well as disrupting sexual development, resulting in rapid clinical and parasitological cure and a reduction in malaria transmission rates (Tyagi 2018)." },
    { pmid := 32905757, year := 2020, kind := .review, polarity := .supports, note := "In the 1970s, a team led by Dr. Youyou Tu defined artemisinin’s medicinal property and solved its chemical structure, for which she earned a Nobel Prize in Medicine (139). The compound’s remarkable characteristics include rapid drug-activated killing of both the asexual blood stage and early sexual gametocyte forms of P. falciparum parasites within hours of exposure at low nanomolar concentrations, despite having a short half-life of <1 h." }
  ]

def drug_artemether_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_artemether_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "artemether lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect artemether .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 31210357, year := 2019, kind := .review, polarity := .supports, note := "Artemether is a potent and rapidly acting blood schizonticide which is highly efficacious in treating complicated P falciparum malaria including cerebral malaria." }
  ]

def drug_artemotil_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_artemotil_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "artemotil lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect artemotil .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 23841019, year := 2013, kind := .mechanistic, polarity := .supports, note := "Hence it is widely used for the treatment of malaria [12]. α, β arteether (30 : 70 mixture of enantiomers) is a fast-acting blood schizonticide completed multicentric clinical trials in P. falciparum endemic areas and was found to be effective and marketed in 1997 as E Mal." },
    { pmid := 28955843, year := 2016, kind := .mechanistic, polarity := .supports, note := "Although the exact mechanism of action is not clear yet, from earlier studies it can be presumed that when infected mice were given suboptimal dose of arteether, it will clear the parasite quickly from the blood (erythrocytic stage) and garlic pearl oil, which mainly composes of cysteine protease inhibitors and thiosulfinate products (Diallyl disulfide, Diallyl trisulfide, Allyl methyl trisulfide etc), may have evaded infection of new blood cells by inhibiting cysteine protease enzyme which is essential for the invasion of malaria parasites to new red blood cells." },
    { pmid := 30094226, year := 2018, kind := .inVitro, polarity := .supports, note := "We have studied the effect of a/β arteether, artesunate and a synthetic 1, 2, 4 trioxane on mitochondria, caspase activity and DNA during asexual blood stages of Plasmodium falciparum 3D7. Results have shown that cleavage of peroxide bridge of artemisinin derivatives and 1,2,4 trioxane generate reactive oxygen species which depolarize mitochondrial membrane potential and make it permeable which further followed by activation of caspase like enzyme and DNA fragmentation, which are hallmark of apoptotic cell death." }
  ]

def drug_artenimol_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_artenimol_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "artenimol lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect artenimol .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 35228063, year := 2022, kind := .inVitro, polarity := .supports, note := "We found that three typical inducers of ferroptosis (erastin, RSL3 and sorafenib) could effectively mimic DHA inhibition on the growth of blood-stage parasites, which exhibited synergistic or nearly additive interactions in vitro with DHA, while the combination of DHA with ferroptosis inhibitors (deferoxamine, liproxstatin-1) had an obvious antagonistic effect." },
    { pmid := 40877256, year := 2025, kind := .inVitro, polarity := .supports, note := "RSA0-3h have come into favor over conventional half-maximal inhibitory or lethal dose measures (IC50, LD50) of parasite susceptibility, which show little variation of ART response among parasite strains (typically at low nM levels of DHA) because these measures cover the full 2-day P. falciparum life cycle and growing intraerythrocytic trophozoites and schizonts of all the strains are killed16." }
  ]

def drug_artesunate_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_artesunate_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "artesunate lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect artesunate .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 24663013, year := 2014, kind := .inVitro, polarity := .supports, note := "Complete inhibition of trophozoite and schizont maturation occurred in the wells containing 400 ng/ml of artesunate for all isolates evaluated." }
  ]

def drug_pyrimethamine_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_pyrimethamine_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "pyrimethamine lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect pyrimethamine .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 40823867, year := 2025, kind := .inVitro, polarity := .supports, note := "In this study, we demonstrate that RSL3 synergizes with Pyrimethamine, an inhibitor of P. falciparum dihydrofolate reductase (DHFR), to suppress parasite proliferation in red blood cells (RBCs)." },
    { pmid := 42706285, year := 2026, kind := .observational, polarity := .supports, note := "Sulfadoxine and pyrimethamine target P. falciparum dihydropteroate synthase (PfDHPS) and dihydrofolate reductase (PfDHFR), respectively, thereby blocking DNA synthesis and parasite multiplication9,10." }
  ]

def drug_proguanil_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_proguanil_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "proguanil lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect proguanil .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 40007641, year := 2025, kind := .mechanistic, polarity := .supports, note := "Considering that atovaquone and proguanil act by interfering with the mitochondrial electron transport and the pyrimidine biosynthesis of the parasite, respectively [53], they are active against both hepatic and blood stages [45] but not against quiescent cells." },
    { pmid := 42006802, year := 2026, kind := .review, polarity := .supports, note := "Proguanil (Fig. 5b), a biguanide, is metabolized to cycloguanil, which effectively inhibits the asexual erythrocytic stages of P. falciparum with an IC50 range of 18 to 36 nM, while proguanil itself is less active.33 Cycloguanil selectively targets Plasmodium species by inhibiting dihydrofolate reductase (DHFR), depleting tetrahydrofolate cofactors, blocking DNA synthesis and halting parasite growth." }
  ]

def drug_atovaquone_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_atovaquone_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "atovaquone lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect atovaquone .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 17266530, year := 2007, kind := .review, polarity := .supports, note := "Atovaquone, a broad spectrum antiparasitic drug, selectively inhibits mitochondrial electron transport at the cytochrome bc(1) complex and collapses mitochondrial membrane potential." },
    { pmid := 20855748, year := 2010, kind := .inVitro, polarity := .supports, note := "Although mitochondrial electron transport is a validated target of the antimalarial drug atovaquone, the molecular details underlying parasite demise are unclear." },
    { pmid := 33715347, year := 2021, kind := .inVitro, polarity := .supports, note := "Not only does blockage of cytochrome bc1 by atovaquone disrupt the mitochondrial electron transport chain (mETC), but also it triggers the downstream inhibition of pyrimidine biosynthesis due to the loss in production of ubiquinone (CoQ), a molecule that is regenerated through the mETC and is in turn the substrate of Pf dihydroorotate dehydrogenase (DHODH), the enzyme responsible for the conversion of dihydroorotate to orotate, a pyrimidine precursor25 (Figure 3a). The parasiticidal action of atovaquone, therefore, is driven by the inhibition of these essential biological processes." },
    { pmid := 41719230, year := 2026, kind := .review, polarity := .supports, note := "Asexual blood stage P. falciparum rely on glycolysis for ATP generation with little contribution from mitochondrial oxidative phosphorylation [45,46]. Yet the parasite maintains an active mtETC, inhibition of which by antimalarials such as atovaquone results in parasite death." }
  ]

def drug_doxycycline_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "drug_doxycycline_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "doxycycline anhydrous lowers erythrocytic schizont rupture and malaria paroxysm (kills the asexual blood-stage parasite)"
  claim := .effect doxycycline .neg (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 26555664, year := 2015, kind := .review, polarity := .supports, note := "Doxycycline is a slow-acting blood schizontocidal agent that is highly effective at preventing malaria." },
    { pmid := 31318858, year := 2019, kind := .inVitro, polarity := .supports, note := "Inhibitors that selectively target apicoplast housekeeping functions, including DNA replication and protein translation, are lethal for the parasite, and several (doxycycline, clindamycin, and azithromycin) are in clinical use as antimalarials. A major limitation of such drugs is that treated parasites only arrest one intraerythrocytic development cycle (approximately 48 hours) after treatment commences, a phenotype known as the 'delayed death' effect." }
  ]

def drug_primaquine_hypnozoitePersistenceAndVivaxRelapse : Statement where
  id := "drug_primaquine_hypnozoitePersistenceAndVivaxRelapse"
  text := "primaquine lowers hypnozoite persistence and vivax relapse (kills liver-stage hypnozoites)"
  claim := .effect primaquine .neg (.phenotype s_hypnozoitePersistenceAndVivaxRelapse)
  evidence := [
    { pmid := 29802605, year := 2018, kind := .review, polarity := .supports, note := "Only the 8-aminoquinolines (primaquine, tafenoquine) are active against hypnozoites for relapse prevention in vivax or ovale malaria" },
    { pmid := 30650326, year := 2019, kind := .observational, polarity := .supports, note := "Clearance of P. vivax parasitemia and elimination of hypnozoites (termed “radical cure”) require combined treatment with primaquine (15 mg administered orally once daily for 14 days) and a schizonticide." },
    { pmid := 31305490, year := 2019, kind := .review, polarity := .supports, note := "Single-dose tafenoquine provides equivalent efficacy to 14 days of primaquine for radical cure in P. vivax, and it can be dosed weekly to prevent malaria." },
    { pmid := 31547827, year := 2019, kind := .observational, polarity := .supports, note := "Artemisinin-based combination therapy (ACT) is effective against blood-stage P. vivax but requires co-administration with primaquine to achieve radical cure." },
    { pmid := 32656850, year := 2022, kind := .review, polarity := .supports, note := "Recent studies have shown that radical curative regimens of primaquine (to prevent relapse) can be shortened to 7 days, and that the newly introduced single dose tafenoquine is an alternative, although the currently recommended dose is insufficient in Southeast Asia and Oceania." },
    { pmid := 36092359, year := 2022, kind := .mechanistic, polarity := .supports, note := "We also reveal that, while primaquine does not immediately eliminate hypnozoites from the liver, it arrests developing schizonts and prevents activation of hypnozoites, consistent with its clinical activity in humans." },
    { pmid := 41100507, year := 2025, kind := .inVitro, polarity := .supports, note := "The availability of such a tool would prove invaluable for determining the scale of the hypnozoite infection problem and for combating this hidden parasite reservoir by specifically treating hypnozoite carriers with hypnozoite-killing drugs such as Primaquine." }
  ]

def drug_tafenoquine_hypnozoitePersistenceAndVivaxRelapse : Statement where
  id := "drug_tafenoquine_hypnozoitePersistenceAndVivaxRelapse"
  text := "tafenoquine lowers hypnozoite persistence and vivax relapse (kills liver-stage hypnozoites)"
  claim := .effect tafenoquine .neg (.phenotype s_hypnozoitePersistenceAndVivaxRelapse)
  evidence := [
    { pmid := 29802605, year := 2018, kind := .review, polarity := .supports, note := "Like primaquine, tafenoquine is an 8-aminoquinoline active against asexual stages of P. vivax, but more importantly against hypnozoites which cause relapse." },
    { pmid := 31094679, year := 2019, kind := .inVitro, polarity := .supports, note := "We further demonstrate that prophylactic drugs selectively kill all LISP2-positive parasites, while LISP2-negative hypnozoites are only sensitive to anti-relapse drug tafenoquine." },
    { pmid := 31305490, year := 2019, kind := .review, polarity := .supports, note := "Single-dose tafenoquine provides equivalent efficacy to 14 days of primaquine for radical cure in P. vivax, and it can be dosed weekly to prevent malaria." },
    { pmid := 32073254, year := 2020, kind := .review, polarity := .supports, note := "In 2018, the U.S. Food and Drug Administration and the Australian Therapeutic Goods Administration approved tafenoquine for the radical cure (clearing of all parasite forms, including hypnozoites) of P. vivax infection (Krintafel, Kozenis) and for malaria chemoprophylaxis (Arakoda, Kodatef) (Figure 1)." },
    { pmid := 32169086, year := 2020, kind := .review, polarity := .supports, note := "The potential of tafenoquine for both reducing the burden of P. vivax malaria and draining the hypnozoite malaria transmission reservoir represents the first major advance in the treatment and control of P. vivax since primaquine was introduced nearly 70 years ago." },
    { pmid := 33306921, year := 2021, kind := .review, polarity := .supports, note := "Tafenoquine is an alternative anti-relapse treatment for vivax malaria and malaria prophylaxis." },
    { pmid := 32656850, year := 2022, kind := .review, polarity := .supports, note := "Tafenoquine is a well‐tolerated single‐dose radical curative treatment which solves the problem of potentially poor primaquine adherence." }
  ]

def gene_ABO_aboDependentRosettingAndSevereMalariaRisk : Statement where
  id := "gene_ABO_aboDependentRosettingAndSevereMalariaRisk"
  text := "ABO raises ABO-dependent rosetting and severe malaria risk (the A/B antigen strengthens P. falciparum rosetting)"
  claim := .effect g_abo .pos (.phenotype s_aboDependentRosettingAndSevereMalariaRisk)
  evidence := [
    { pmid := 37708213, year := 2023, kind := .observational, polarity := .supports, note := "Rosetting iRBCs show a “preference” for uninfected A or B RBCs, and form larger, more stable rosettes than with O RBCs [16–19,25–27]. The protection against severe malaria associated with blood group O may be due to reduced rosetting, and hence reduced microvascular obstruction and pathology [7,16,25,28–30]." }
  ]

end BioLean.Diseases.Malaria
