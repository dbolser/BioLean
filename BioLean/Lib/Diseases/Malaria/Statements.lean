import BioLean
import BioLean.Lib.Diseases.Malaria

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

def st_mosquitoInoculationAndSporozoiteSkinToLiverMigration_cspMediatedHepatocyteInvasionAndHepaticSchizogony : Statement where
  id := "st_mosquitoInoculationAndSporozoiteSkinToLiverMigration_cspMediatedHepatocyteInvasionAndHepaticSchizogony"
  text := "mosquito inoculation and sporozoite skin-to-liver migration raises csp-mediated hepatocyte invasion and hepatic schizogony"
  claim := .effect s_mosquitoInoculationAndSporozoiteSkinToLiverMigration .pos (.phenotype s_cspMediatedHepatocyteInvasionAndHepaticSchizogony)
  evidence := [
    { pmid := 32153565, year := 2020, kind := .review, polarity := .supports, note := "Plasmodium spp.-infected mosquitos inject sporozoites into the skin of a mammalian host during a blood meal. These enter the host's circulatory system and establish an infection in the liver." },
    { pmid := 40738902, year := 2025, kind := .mechanistic, polarity := .supports, note := "RTS,S/AS01E (Mosquirix™; GSK) and R21/Matrix-M are vaccines that target the pre-erythrocytic stage of the Pf lifecycle, during which sporozoites injected by infected mosquitoes transit from the skin to the liver to establish infection." },
    { pmid := 42149978, year := 2026, kind := .inVitro, polarity := .supports, note := "Sporozoites of Plasmodium falciparum, the deadliest malaria parasite, are injected into the skin by infected mosquitoes and must reach the liver to initiate infection." }
  ]

-- st_cspMediatedHepatocyteInvasionAndHepaticSchizogony_infectedErythrocyteSequestrationAndCytoadherence: no sound quote, no statement.

def st_cspMediatedHepatocyteInvasionAndHepaticSchizogony_hypnozoitePersistenceAndVivaxRelapse : Statement where
  id := "st_cspMediatedHepatocyteInvasionAndHepaticSchizogony_hypnozoitePersistenceAndVivaxRelapse"
  text := "csp-mediated hepatocyte invasion and hepatic schizogony raises hypnozoite persistence and vivax relapse"
  claim := .effect s_cspMediatedHepatocyteInvasionAndHepaticSchizogony .pos (.phenotype s_hypnozoitePersistenceAndVivaxRelapse)
  evidence := [
    { pmid := 28759593, year := 2017, kind := .observational, polarity := .supports, note := "It has been shown that antibody responses against the circumsporozoite protein (CSP), a major surface protein on the Plasmodium sporozoite, can lead to sterile protection against infection, but in most cases these responses offer only partial protection in P. falciparum [12]. A recent clinical study in which a P. vivax CSP-based subunit vaccine was used showed no sterile protection, but a significant delay in the onset of parasitemia was observed [13]. As opposed to P. falciparum infection where partial protection offers only limited benefits, partial protection that could be observed after immunizations against P. vivax has the potential to considerably affect the hypnozoite burden in the liver by limiting the number of sporozoites reaching the hepatocyte and developing into hypnozoites, thereby directly decreasing the chances of relapse malaria [14]." }
  ]

def st_cspMediatedHepatocyteInvasionAndHepaticSchizogony_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "st_cspMediatedHepatocyteInvasionAndHepaticSchizogony_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "csp-mediated hepatocyte invasion and hepatic schizogony raises erythrocytic schizont rupture and malaria paroxysm"
  claim := .effect s_cspMediatedHepatocyteInvasionAndHepaticSchizogony .pos (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 25111632, year := 2014, kind := .inVitro, polarity := .supports, note := "These sporozoites efficiently travel through the dermis and the blood stream with the goal of finding and infecting liver cells. In the host liver cells, the parasites proliferate and develop into merozoites, the form that infects red blood cells and causes malaria’s characteristic symptoms." },
    { pmid := 26475447, year := 2015, kind := .review, polarity := .supports, note := "Leading approaches for achieving this goal include subunit vaccines that target sporozoites and blood stage parasites and that block transmission of gametocytes to mosquitoes, as well as whole organism vaccines intended to block sporozoite invasion of liver cells, entirely preventing blood stage infection and gametocytogenesis [1,2]." },
    { pmid := 32484795, year := 2020, kind := .mechanistic, polarity := .supports, note := "However, P. falciparum mei2- liver stages failed to complete development and did not form infectious exoerythrocytic merozoites, thereby preventing their transition to asexual blood stage infection." },
    { pmid := 33709544, year := 2021, kind := .mechanistic, polarity := .supports, note := "Targeting the malaria pre‐erythrocytic stages, an obligatory and clinically silent phase of the parasite’s life cycle, is considered an ideal and attractive strategy for vaccination; inhibiting parasite infection of, and development in hepatocytes results in preclusion of both disease‐causing blood stages and transmissible sexual stages." },
    { pmid := 35521513, year := 2022, kind := .mechanistic, polarity := .supports, note := "A mature late liver stage schizont ultimately differentiates into tens of thousands of exoerythrocytic merozoites, which initiate the symptomatic erythrocytic cycle of infection." },
    { pmid := 37212590, year := 2023, kind := .mechanistic, polarity := .supports, note := "The sporozoite stage of Plasmodium deposited by mosquitoes in the skin of vertebrate hosts undergoes a phase of mandatory development in the liver before initiating clinical malaria." },
    { pmid := 37728713, year := 2023, kind := .review, polarity := .supports, note := "Once inside the hepatocyte, the sporozoite undergoes exoerythrocytic schizogony which results in the production of tens of thousands of merozoites. When the hepatocyte ruptures, the merozoites are released into the bloodstream where they invade red blood cells (RBCs). Here, the parasites undergo further development, culminating in erythrocytic schizogony and the production of 16–32 merozoites which are released upon cell rupture and invade new RBCs." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_fever : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_fever"
  text := "erythrocytic schizont rupture and malaria paroxysm raises fever"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_fever)
  evidence := [
    { pmid := 21499691, year := 2011, kind := .review, polarity := .supports, note := "The rupture of the schizont and release of merozoites give rise to the so-called malaria paroxysms with spiking fever and rigors." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_chills : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_chills"
  text := "erythrocytic schizont rupture and malaria paroxysm raises chills"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_chills)
  evidence := [
    { pmid := 21499691, year := 2011, kind := .review, polarity := .supports, note := "The rupture of the schizont and release of merozoites give rise to the so-called malaria paroxysms with spiking fever and rigors." }
  ]

def st_infectedErythrocyteSequestrationAndCytoadherence_bloodBrainBarrierDysfunctionInCerebralMalaria : Statement where
  id := "st_infectedErythrocyteSequestrationAndCytoadherence_bloodBrainBarrierDysfunctionInCerebralMalaria"
  text := "infected erythrocyte sequestration and cytoadherence raises blood-brain barrier dysfunction in cerebral malaria"
  claim := .effect s_infectedErythrocyteSequestrationAndCytoadherence .pos (.phenotype s_bloodBrainBarrierDysfunctionInCerebralMalaria)
  evidence := [
    { pmid := 17330783, year := 2007, kind := .inVitro, polarity := .refutes, note := "Trypsin treatment significantly reduced Pf-IRBC binding but not their ability to decrease electrical resistance. Likewise, P. falciparum isolates with increased binding to human brain microvascular endothelial cells did not alter the electrical resistance response." },
    { pmid := 31375284, year := 2019, kind := .review, polarity := .supports, note := "The main mechanisms of cerebral malaria combine sequestration of parasitized red blood cells in brain capillaries, production of cytokines, immune cell/platelet accumulation, and release of microparticules, finally resulting in endothelial lesions of the blood brain barrier, which contribute to various brain injuries (oedema, ischemia, haemorrhages)." },
    { pmid := 32703204, year := 2020, kind := .review, polarity := .supports, note := "Binding of PRBC expressing differential PfEMP-1, as encoded by the var gene family, to its respective receptor leads to downstream host signalling, including activation of inflammatory and coagulatory pathways, eventually leading to loss of BBB integrity and encephalopathy (Fig. 1)." },
    { pmid := 35715862, year := 2022, kind := .review, polarity := .supports, note := "PRBC binding PfEMP-1 differential encoding of the var genes to each of the receptors leads to host signals downstream, including inflammatory and coagulatory pathways activation, which leads ultimately to the BBB disintegration including encephalopathy deficiency." },
    { pmid := 38864616, year := 2024, kind := .inVitro, polarity := .supports, note := "Binding of IE to endothelium reduces microvascular flow and, combined with an inflammatory response, perturbs endothelial barrier function, resulting in breakdown of the blood-brain barrier (BBB). Cytoadherence leads to activation of the endothelium and alters a range of cell processes affecting signaling pathways, receptor expression, coagulation, and disruption of BBB integrity." },
    { pmid := 40607809, year := 2025, kind := .mechanistic, polarity := .supports, note := "CM presents as an acute cerebrovascular encephalopathy with unarousable coma, and it is associated with the sequestration of the infected red blood cells (iRBCs) to the brain microvasculature via cytoadherence and the resultant mechanical obstruction of microvessels and/or activation of the brain endothelial cells, inflammation, and blood-brain barrier (BBB) dysregulation (2–4)." }
  ]

def st_infectedErythrocyteSequestrationAndCytoadherence_epcrAssociatedEndothelialPathology : Statement where
  id := "st_infectedErythrocyteSequestrationAndCytoadherence_epcrAssociatedEndothelialPathology"
  text := "infected erythrocyte sequestration and cytoadherence raises epcr-associated endothelial pathology"
  claim := .effect s_infectedErythrocyteSequestrationAndCytoadherence .pos (.phenotype s_epcrAssociatedEndothelialPathology)
  evidence := [
    { pmid := 23908442, year := 2013, kind := .review, polarity := .supports, note := "In this issue of Blood, Moxon et al provide novel insight into the pathogenesis of cerebral malaria, linking loss of the endothelial protein C receptor (EPCR) on brain vessels, caused by cytoadherent infected erythrocytes, with localized coagulation, inflammation, and disruption of endothelial barrier function." },
    { pmid := 25541704, year := 2014, kind := .observational, polarity := .supports, note := "It was postulated that, by occupying the protein C binding site, EPCR-mediated parasite adhesion could impair the cytoprotective and anti-inflammatory pathways. In consequence, a disruption of the endothelial layer could evoke vascular leakage, and, when these processes occur in cerebral microvessels, may result in brain hemorrhages typically observed in CM pathology." },
    { pmid := 26118955, year := 2015, kind := .review, polarity := .supports, note := "It has been postulated that parasite binding could exacerbate microvascular coagulation and endothelial dysfunction in cerebral malaria by impairing the protein C-EPCR interaction, but the extent of binding inhibition has not been fully determined." },
    { pmid := 26119044, year := 2015, kind := .inVitro, polarity := .supports, note := "By interfering with EPCR anti-coagulant and pro-endothelial barrier functions, IRBC adhesion could promote coagulation and vascular permeability that contribute to the pathogenesis of cerebral malaria." },
    { pmid := 26620701, year := 2015, kind := .observational, polarity := .supports, note := "Therefore it is likely that EPCR-mediated parasite sequestration aggravates malaria pathogenesis by disrupting the anti-coagulative, anti-inflammatory and cytoprotective effects of APC [3, 4]." },
    { pmid := 30610112, year := 2019, kind := .observational, polarity := .supports, note := "One clear example is that by binding to EPCR, the IE interfere with production of activated protein C thereby launching the coagulation cascade, leading to increased thrombin production (Moxon et al, 2013) and the potential to cause pro‐inflammatory PAR1‐mediated endothelial activation (Petersen et al, 2015; Gillrie et al, 2016)." },
    { pmid := 31369419, year := 2019, kind := .review, polarity := .supports, note := "Infected red blood cell (iRBC) sequestration in microvascular beds is a critical factor in the development of severe malaria syndromes. Interactions between iRBC variant adhesive peptides and the endothelial protein C receptor (EPCR) result in perturbations of coagulation and cytopreservation pathways. Alterations in the protein C/EPCR axis are implicated in cerebral malaria, respiratory distress, and anemia." },
    { pmid := 39567685, year := 2024, kind := .inVitro, polarity := .supports, note := "In addition to the adverse microvascular effects caused by sequestration, infected erythrocyte binding to EPCR impairs its normal function, leading to enhanced inflammation and permeability of the microvasculature7–9." },
    { pmid := 41246335, year := 2025, kind := .review, polarity := .supports, note := "In vitro and ex vivo data suggests that IEs expressing ICAM1 and EPCR dual-binding PfEMP1 variants are internalized by brain endothelial cells via an ICAM1–dependent mechanism, leading to endothelial cell swelling and impaired BBB integrity (26)." }
  ]

def st_bloodBrainBarrierDysfunctionInCerebralMalaria_coma : Statement where
  id := "st_bloodBrainBarrierDysfunctionInCerebralMalaria_coma"
  text := "blood-brain barrier dysfunction in cerebral malaria raises coma"
  claim := .effect s_bloodBrainBarrierDysfunctionInCerebralMalaria .pos (.phenotype p_coma)
  evidence := [
    { pmid := 35385300, year := 2022, kind := .mechanistic, polarity := .supports, note := "CM is characterized by disruption of the blood-brain barrier (BBB), brain swelling leading to an increase in intracranial pressure (ICP) with compression of cerebral vessels, and hemorrhaging, which causes altered consciousness, seizures, paralysis, coma, and ultimately death." },
    { pmid := 37819760, year := 2023, kind := .inVitro, polarity := .supports, note := "Hallmarks of CM include microvascular occlusion,3 vascular dysfunction,4–6 and brain swelling,7 which lead to neurological problems, coma, and, in the most severe cases, death.8" }
  ]

def st_bloodBrainBarrierDysfunctionInCerebralMalaria_seizure : Statement where
  id := "st_bloodBrainBarrierDysfunctionInCerebralMalaria_seizure"
  text := "blood-brain barrier dysfunction in cerebral malaria raises seizure"
  claim := .effect s_bloodBrainBarrierDysfunctionInCerebralMalaria .pos (.phenotype p_seizure)
  evidence := [
    { pmid := 41060528, year := 2025, kind := .review, polarity := .supports, note := "The resulting edema raises intracranial pressure (ICP), worsening perfusion and leading to seizures, coma, or fatal brain herniation [24, 25]." }
  ]

def st_aboDependentRosettingAndSevereMalariaRisk_infectedErythrocyteSequestrationAndCytoadherence : Statement where
  id := "st_aboDependentRosettingAndSevereMalariaRisk_infectedErythrocyteSequestrationAndCytoadherence"
  text := "abo-dependent rosetting and severe malaria risk raises infected erythrocyte sequestration and cytoadherence"
  claim := .effect s_aboDependentRosettingAndSevereMalariaRisk .pos (.process s_infectedErythrocyteSequestrationAndCytoadherence)
  evidence := [
    { pmid := 21175660, year := 2011, kind := .review, polarity := .supports, note := "The ABO system is important because the original allele, encoding glycosylation with the A sugar, acts as an adhesion ligand with infected red blood cells (iRBC), thereby promoting vasoocclusion. The prevalence of blood group O, which reduces this cytoadhesion, has increased in endemic areas." },
    { pmid := 38259428, year := 2023, kind := .observational, polarity := .refutes, note := "And by inference, in a non-blood group O pregnant woman, rosetting will reduce the chances of iRBCs reaching the microvasculature of the syncytiotrophoblasts, since many of these iRBCs would be clustered by uninfected RBCs and trapped in the intervillous space. This may reduce the chances of an iRBC sequestrating in the placenta, thus the relative protection observed in this group." }
  ]

def st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_anemia : Statement where
  id := "st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_anemia"
  text := "bystander destruction of uninfected erythrocytes in severe malarial anemia raises anemia"
  claim := .effect s_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia .pos (.phenotype p_anemia)
  evidence := [
    { pmid := 1511178, year := 1992, kind := .review, polarity := .supports, note := "Two clinical presentations predominate: severe acute malaria in which anaemia supervenes, and severe anaemia in patients in whom there have been repeated attacks of malaria. The major mechanisms are those of red cell destruction and decreased red cell production. Potential causes of haemolysis include loss of infected cells by rupture or phagocytosis, removal of uninfected cells due to antibody sensitization or other physicochemical membrane changes, and increased reticuloendothelial activity, particularly in organs such as the spleen." },
    { pmid := 9414641, year := 1997, kind := .observational, polarity := .supports, note := "One of the most serious manifestations of Plasmodium falciparum malaria is anaemia. Its established causes are increased red cell destruction and ineffective erythropoiesis." },
    { pmid := 12579035, year := 2003, kind := .review, polarity := .supports, note := "The anemia is caused by excess removal of nonparasitized erythrocytes in addition to immune destruction of parasitized red cells, and impaired compensation for this loss by bone marrow dysfunction." },
    { pmid := 16210332, year := 2006, kind := .mechanistic, polarity := .supports, note := "This study demonstrates that immunologic mechanisms may contribute to SMA by promoting the accelerated turnover of uninfected RBCs." },
    { pmid := 17341664, year := 2007, kind := .review, polarity := .supports, note := "There is now growing evidence, from both human and mouse studies of malaria, to show that anemia is due not only to increased hemolysis of infected and clearance of uninfected red blood cells (RBCs) but also to an inability of the infected host to produce an adequate erythroid response." },
    { pmid := 18461143, year := 2008, kind := .observational, polarity := .supports, note := "The anaemia of malaria results from the haemolysis of both infected and uninfected red blood cells, an inflammatory mediated effect on iron redistribution to reticulo-endothelial macrophages, and an impaired bone marrow response [11]." },
    { pmid := 19384231, year := 2009, kind := .review, polarity := .supports, note := "The prediction is that, in nonimmune children, stringent splenic retention of rings and uninfected erythrocytes reduces the risk of cerebral malaria (a complication associated with high parasite loads) but increases the risk of severe malarial anaemia." },
    { pmid := 19695213, year := 2009, kind := .inVitro, polarity := .supports, note := "Among several factors, the destruction of erythrocytes (RBCs) is the most frequently observed cause of severe malarial anaemia and the removal of non-parasitized RBCs (nEs) is thought to be the most important, accounting for approximately 90% of the reduction in haematocrit in acute malaria." },
    { pmid := 22110393, year := 2011, kind := .review, polarity := .supports, note := "The pathophysiological processes that contribute to SMA involve direct and indirect destruction of parasitized and non-parasitized red blood cells (RBCs), inefficient and/or suppression of erythropoiesis, and dyserythropoiesis." },
    { pmid := 24386973, year := 2014, kind := .observational, polarity := .supports, note := "The results of this ex vivo study suggest that haemozoin in the bone marrow has a role in the pathogenesis of malarial-anaemia through ineffective erythropoiesis." },
    { pmid := 25604792, year := 2015, kind := .mechanistic, polarity := .supports, note := "Together, these data suggest that CD8(+) T cell-dependent parasite clearance causes erythrocyte removal in the spleen and thus anemia." },
    { pmid := 25889165, year := 2015, kind := .inVitro, polarity := .supports, note := "These findings suggest that parasite proteins are able to inhibit erythroid cell growth by down-regulation of ezrin phosphorylation, leading to ineffective erythropoiesis ultimately resulting in severe malarial anaemia." },
    { pmid := 30340592, year := 2018, kind := .review, polarity := .supports, note := "Malaria infection causes haemolysis of infected and uninfected erythrocytes and bone marrow dyserythropoiesis which compromises rapid recovery from anaemia." },
    { pmid := 31533836, year := 2019, kind := .observational, polarity := .supports, note := "Anaemia is a major consequence of malaria, caused by the removal of both infected and uninfected red blood cells (RBCs) from the circulation." },
    { pmid := 35349634, year := 2022, kind := .inVitro, polarity := .supports, note := "In addition, the degradation of uninfected red blood cells (uRBCs) plays a crucial role in SMA, as 90% of RBC loss can be ascribed to the loss of uRBCs." }
  ]

def st_hypnozoitePersistenceAndVivaxRelapse_relapsingVivaxFeverEpisodes : Statement where
  id := "st_hypnozoitePersistenceAndVivaxRelapse_relapsingVivaxFeverEpisodes"
  text := "hypnozoite persistence and vivax relapse raises recurrent fever"
  claim := .effect s_hypnozoitePersistenceAndVivaxRelapse .pos (.phenotype p_relapsingVivaxFeverEpisodes)
  evidence := [
    { pmid := 2491691, year := 1989, kind := .review, polarity := .supports, note := "In between, varying proportions of sporozoites are depicted as producing hypnozoites, which exhibit varying periods of dormancy, ranging from less than 1 month (within the wide complement of the 'tropical' strains) to approximately 21 months or more for the 'northern' strains, before activation to schizogony and resultant relapse at the observed intervals." },
    { pmid := 23199487, year := 2012, kind := .review, polarity := .supports, note := "P. vivax infections are characterized by relapses of malaria arising from persistent liver stages of the parasite (hypnozoites), which can be prevented currently only by 8-aminoquinoline anti-malarials." },
    { pmid := 25406065, year := 2014, kind := .review, polarity := .supports, note := "Plasmodium vivax relapse infections occur following activation of latent liver-stages parasites (hypnozoites) causing new blood-stage infections weeks to months after the initial infection." },
    { pmid := 25800544, year := 2015, kind := .mechanistic, polarity := .supports, note := "Plasmodium vivax malaria is characterized by periodic relapses of symptomatic blood stage parasite infections likely initiated by activation of dormant liver stage parasites-hypnozoites." },
    { pmid := 27530139, year := 2016, kind := .review, polarity := .supports, note := "In contrast to malarias caused by P. falciparum, P. malariae, and P. knowlesi, both P. vivax and P. ovale form latent liver stages (hypnozoites) that remain dormant for weeks or months before awakening to produces relapses of malaria (Figure 2)." },
    { pmid := 28558712, year := 2017, kind := .observational, polarity := .supports, note := "Relapse infections resulting from the activation hypnozoites produced by Plasmodium vivax and Plasmodium ovale represent an important obstacle to the successful control of these species." },
    { pmid := 28857064, year := 2017, kind := .review, polarity := .supports, note := "P. vivax is generally perceived to be less severe but will be harder to eliminate, owing partly to its dormant liver stage (known as a hypnozoite) that can cause multiple relapses following an initial clinical episode caused by a mosquito-borne infection." },
    { pmid := 30916225, year := 2019, kind := .review, polarity := .supports, note := "It is most likely that the cause of relapse is the reactivation of the hypnozoites and the great capacity of Plasmodium vivax to adapt biologically, with phenotypic changes 7 ." },
    { pmid := 30999967, year := 2019, kind := .observational, polarity := .supports, note := "Importantly, a single P. vivax infection can cause many episodes of relapses days and months after the original infection due to activation of hypnozoites deposited in the liver of the infected host at the time of the original infection." },
    { pmid := 31909199, year := 2020, kind := .inVitro, polarity := .supports, note := "Plasmodium vivax malaria is characterized by repeated episodes of blood stage infection (relapses) resulting from activation of dormant stages in the liver, so-called hypnozoites." },
    { pmid := 33257270, year := 2021, kind := .review, polarity := .supports, note := "The phenomenon of relapsing malaria has been recognised for centuries. It is caused in humans by the parasite species Plasmodium vivax and Plasmodium ovale, which can arrest growth at an early, asymptomatic stage as hypnozoites inside liver cells. These dormant parasites can remain quiescent for months or years, then reactivate causing symptomatic malaria." },
    { pmid := 33481638, year := 2021, kind := .review, polarity := .supports, note := "However, some parasites arrest development in hepatocytes to remain temporarily dormant (hypnozoites), enabling multiple sequential clinical relapses, termed relapse infections, and potential transmission from a single infection." },
    { pmid := 33857426, year := 2021, kind := .mechanistic, polarity := .supports, note := "Latent forms of Plasmodium vivax, called hypnozoites, cause malaria relapses from the liver into the bloodstream and are a major obstacle to malaria eradication." },
    { pmid := 34474178, year := 2021, kind := .review, polarity := .supports, note := "These persistent liver stages can activate weeks, months or even years after an infected individual suffers a primary clinical infection. Activation then leads to replication and liver stage schizont maturation that ultimately cause relapse of blood stage infection, disease, and onward transmission." },
    { pmid := 35867730, year := 2022, kind := .observational, polarity := .supports, note := "Hypnozoite-induced relapses are responsible for most of the burden of acute P. vivax in Southeast Asia and South Pacific [3,4], but the molecular characterization of relapse events remains limited." },
    { pmid := 36339627, year := 2022, kind := .observational, polarity := .supports, note := "Vivax malaria has a relapse mechanism caused by the dormant liver stage (hypnozoite), resulting in the parasites reappearing months or even years after initial infection (Krotoski et al., 1982; White, 2011)." },
    { pmid := 36534705, year := 2022, kind := .observational, polarity := .supports, note := "A key characteristic of Plasmodium vivax parasites is their ability to adopt a latent liver-stage form called hypnozoites, able to cause relapse of infection months or years after a primary infection." }
  ]

def st_reducedK13AbundanceAndHemoglobinEndocytosis_artemisininPartialResistance : Statement where
  id := "st_reducedK13AbundanceAndHemoglobinEndocytosis_artemisininPartialResistance"
  text := "endocytosis lowers artemisinin partial resistance"
  claim := .effect s_reducedK13AbundanceAndHemoglobinEndocytosis .neg (.phenotype s_artemisininPartialResistance)
  evidence := [
    { pmid := 31896710, year := 2020, kind := .inVitro, polarity := .supports, note := "Hence, reduced activity of Kelch13 and its interactors diminishes hemoglobin endocytosis and thereby ART activation, resulting in parasite resistance." },
    { pmid := 32359872, year := 2020, kind := .review, polarity := .supports, note := "Here we explore the proposal that K13 mutations confer artemisinin resistance by dampening hemoglobin endocytosis. This model suggests that the resultant decrease in hemoglobin-derived heme reduces artemisinin activation, which is sufficient to enable parasite survival in the early ring stage of infection." },
    { pmid := 35420484, year := 2022, kind := .inVitro, polarity := .supports, note := "In ART-resistant PfK13 mutant parasites, the concentration of the PfK13 protein is depleted compared to that of ART-sensitive PfK13 wild-type (WT) parasites, and these PfK13-depleted parasites exhibit decreased hemoglobin uptake at the young ring stage (34), leading to dormancy and a consequent delay in progression to the trophozoite stage. Since ART is activated by iron derived from hemoglobin, the diminished availability of hemoglobin confers ART resistance (34)." },
    { pmid := 40396048, year := 2022, kind := .inVitro, polarity := .supports, note := "The major mutation in PfKelch13 impairs PfKelch13 levels, which significantly reduces hemoglobin endocytosis and degradation. The decreased availability of hemoglobin confers ART resistance as hemoglobin-derived iron is necessary to activate ART." },
    { pmid := 38039338, year := 2023, kind := .inVitro, polarity := .supports, note := "Point mutations in the gene encoding the parasite protein Kelch13 (K13) are the main cause for the reduced ART susceptibility of laboratory and field parasite isolates [27,28] and was shown to lead to decreased K13 protein levels [29–33]. This results in reduced hemoglobin uptake via endocytosis, which is assumed to cause less ART activation through hemoglobin degradation products, resulting in the reduced parasite ART susceptibility [29,34]." },
    { pmid := 39538019, year := 2024, kind := .review, polarity := .supports, note := "The overall resistant phenotype (reduced hemoglobin uptake and subsequent ART activation) is primarily controlled by decreased abundance of the mutant PfKelch13 at the cytostome collar ring where hemoglobin uptake is initiated34–36,78,111, thereby resulting in atypical invaginations lacking the constricted necks characteristic of cytostomes as reported in PfKelch13-mislocalized parasites36." },
    { pmid := 40369090, year := 2025, kind := .inVitro, polarity := .supports, note := "Resistant parasites with mutated K13 have lower levels of K13 protein and Hb uptake is reduced leading to less release of haem that temporarily allows the parasite to persist during the transient peak of high levels of artemisinin7,31,36,37." }
  ]

def st_raisedBaselineParasiteStressResponse_artemisininPartialResistance : Statement where
  id := "st_raisedBaselineParasiteStressResponse_artemisininPartialResistance"
  text := "raised baseline parasite stress response raises artemisinin partial resistance"
  claim := .effect s_raisedBaselineParasiteStressResponse .pos (.phenotype s_artemisininPartialResistance)
  evidence := [
    { pmid := 22812578, year := 2012, kind := .inVitro, polarity := .supports, note := "The parallel decrease and increase in pfmdr1 copy number and antioxidant activity and the up and down of DHA sensitivity strongly suggest that pfmdr1 and antioxidant defence play a role in in vitro resistance to DHA, providing potential molecular markers for ART resistance." },
    { pmid := 25901609, year := 2015, kind := .inVitro, polarity := .supports, note := "By contrast the extended lag phase before onset of killing and the delayed conversion to the pyknotic state exhibited by K13 mutants, as well as the lower levels of ubiquitinated proteins and the synergism with proteasome inhibitors, are consistent with the suggestion that an enhanced cellular stress response underlies resistance." },
    { pmid := 32324369, year := 2020, kind := .review, polarity := .supports, note := "Increased basal antioxidant response levels that counter the onslaught of artemisinin-generated ROS would allow increased survival of K13PDmut parasites." },
    { pmid := 34090067, year := 2021, kind := .review, polarity := .supports, note := "Consistent with this mode of action for ARTs, the molecular mechanisms of K13-mediated ART resistance involve reduced hemoglobin uptake/digestion and increased cellular stress response." },
    { pmid := 36007459, year := 2022, kind := .review, polarity := .supports, note := "Mutations in K13 also appear to mediate ART resistance through an increase in the baseline stress response, allowing for more effective mitigation of, or recovery from, the cell damage induced by ART exposure." },
    { pmid := 37292709, year := 2023, kind := .inVitro, polarity := .supports, note := "Mutations in Kelch13 have been proposed to mediate artemisinin resistance by either reducing artemisinin activation via reduced parasite hemoglobin digestion or by enhancing the parasite stress response." }
  ]

end BioLean.Diseases.Malaria
