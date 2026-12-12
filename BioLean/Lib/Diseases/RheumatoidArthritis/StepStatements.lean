import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rheumatoid_arthritis/steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RheumatoidArthritis

def step_cytokines_centralPain : Statement where
  id := "step_cytokines_centralPain"
  text := "inflammatory cytokine production raises central sensitization"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype s_centrallyMediatedPainAndCentralSensitization)
  evidence := [
    { pmid := 41883343, year := 2026, kind := .review, polarity := .supports, note := "Simultaneously, IL‐6–stimulated glial cells release pro‐inflammatory mediators (e.g., IL‐1β, TNF‐α, and prostaglandins) that further lower nociceptive thresholds within the CNS, perpetuating central sensitization even in the absence of active peripheral inflammation." }
  ]

def step_hypoxia_glycolysis : Statement where
  id := "step_hypoxia_glycolysis"
  text := "synovial hypoxia raises glycolytic reprogramming"
  claim := .effect s_inflammatoryInducedHypoxicMicroenvironment .pos (.process s_glycolyticReprogrammingOfInflammatoryCells)
  evidence := [
    { pmid := 42212124, year := 2026, kind := .review, polarity := .supports, note := "At the same time, hypoxia, inflammatory cytokines, and metabolic stress present in the joint microenvironment of RA induce cellular metabolic reprogramming, characterized by a shift toward aerobic glycolysis (Warburg effect), a reorganization of lipid synthesis and oxidation pathways, and an increase in glutamine uptake and catabolism; these changes all contribute to accelerating disease progression." },
    { pmid := 42221219, year := 2026, kind := .review, polarity := .supports, note := "Under hypoxic conditions, HIF-1α upregulates a broad array of metabolic genes, including glucose transporters (GLUT1/GLUT3) to boost glucose uptake, and key glycolytic enzymes such as hexokinase, phosphofructokinase, glyceraldehyde-3-phosphate dehydrogenase (GAPDH), and lactate dehydrogenase (LDH)." },
    { pmid := 42653141, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, the hypoxic synovial microenvironment stabilizes hypoxia-inducible factor-1α (HIF-1α), which upregulates glycolytic machinery (GLUT1, HK2, PFKFB3) and leads to elevated synovial lactate." },
    { pmid := 43054613, year := 2026, kind := .review, polarity := .supports, note := "Hypoxia not only affects cellular energy metabolism but also promotes the expression of VEGF, GLUT1, LDHA, and PDK1 through HIF-1α, thereby enhancing glycolysis, promoting angiogenesis, and maintaining inflammatory-cell activation." }
  ]

def step_glycolysis_cytokines : Statement where
  id := "step_glycolysis_cytokines"
  text := "glycolytic reprogramming raises inflammatory cytokine production"
  claim := .effect s_glycolyticReprogrammingOfInflammatoryCells .pos (.process s_inflammatoryCytokineProduction)
  evidence := [
    { pmid := 31333642, year := 2019, kind := .review, polarity := .supports, note := "Glycolysis is a crucial metabolic event for M1 macrophages and its inhibition affects many functions typical of their inflammatory phenotype, including phagocytosis, ROS production, and secretion of pro-inflammatory cytokines (29, 39, 40)." },
    { pmid := 41716384, year := 2026, kind := .review, polarity := .supports, note := "Aberrant glycolysis, lipid reprogramming, and amino acid catabolism drive functional alterations in T cells, B cells, macrophages, neutrophils, and fibroblast-like synoviocytes (FLSs), promoting inflammatory cytokine production, angiogenesis, and autoantibody generation." }
  ]

def step_glycolysis_lactate : Statement where
  id := "step_glycolysis_lactate"
  text := "glycolytic reprogramming raises lactate signalling and lactylation"
  claim := .effect s_glycolyticReprogrammingOfInflammatoryCells .pos (.phenotype s_lactateMediatedSignalingAndEpigeneticModification)
  evidence := [
    { pmid := 31645732, year := 2019, kind := .inVitro, polarity := .supports, note := "Hypoxia and bacterial challenges induce the production of lactate by glycolysis, and this acts as a precursor that stimulates histone lactylation." },
    { pmid := 42885587, year := 2026, kind := .review, polarity := .supports, note := "In synovial macrophages, high‐glucose exposure enhanced glycolysis and lactate accumulation, resulting in CBP‐mediated lactylation of the efferocytosis receptor CD11b at K575 (Zhou et al., 2025)." }
  ]

def step_lactate_hyperplasia : Statement where
  id := "step_lactate_hyperplasia"
  text := "lactate signalling raises synovial hyperplasia"
  claim := .effect s_lactateMediatedSignalingAndEpigeneticModification .pos (.phenotype s_synovialHyperplasia)
  evidence := [
    { pmid := 42258744, year := 2026, kind := .inVitro, polarity := .supports, note := "Further investigation reveals that lactate accumulation directly induces synovial proliferation in RA." },
    { pmid := 42294469, year := 2026, kind := .review, polarity := .supports, note := "A significant mechanistic exemplar is lactate-induced H3K18la, which has been demonstrated to promote RA-FLS proliferation and synovial hyperplasia by activating the methyltransferase 1 (METTL1)/NeuroD1/glutathione peroxidase 4 (GPX4) signaling axis, thereby conferring resistance to ferroptotic cell death [178]." },
    { pmid := 42658371, year := 2026, kind := .review, polarity := .supports, note := "In rheumatoid arthritis, elevated lactate in the synovial microenvironment increases p300-dependent H3K18la in rheumatoid arthritis synovial fibroblasts. H3K18la promotes methyltransferase 1 (METTL1) expression, after which METTL1 stabilizes neuronal differentiation 1 (NeuroD1) mRNA through m7G modification and NeuroD1 enhances glutathione peroxidase 4 (GPX4) transcription, thereby promoting ferroptosis resistance and synovial fibroblast hyperplasia [164]." }
  ]

def step_lactate_destruction : Statement where
  id := "step_lactate_destruction"
  text := "lactate signalling raises cartilage and bone destruction"
  claim := .effect s_lactateMediatedSignalingAndEpigeneticModification .pos (.phenotype s_cartilageAndBoneDestruction)
  evidence := [
    { pmid := 42246181, year := 2026, kind := .review, polarity := .supports, note := "Lactate is an important indicator of OA progression, and the gradual increase in lactate promotes the progression of OA by enhancing inflammation and degrading the cartilage matrix (17)." },
    { pmid := 42729156, year := 2026, kind := .review, polarity := .supports, note := "Lactylation can therefore disrupt cartilage homeostasis by reducing matrix synthesis and increasing matrix degradation (Lan et al., 2025)." }
  ]

def step_hyperplasia_destruction : Statement where
  id := "step_hyperplasia_destruction"
  text := "synovial hyperplasia raises cartilage and bone destruction"
  claim := .effect s_synovialHyperplasia .pos (.phenotype s_cartilageAndBoneDestruction)
  evidence := [
    { pmid := 42495625, year := 2026, kind := .review, polarity := .supports, note := "In early disease, there is angiogenesis and leukocyte influx, followed by the formation of organized lymphoid aggregates and an invasive pannus that causes erosion of cartilage and bone." },
    { pmid := 43093595, year := 2026, kind := .review, polarity := .supports, note := "One pathological feature of RA is pannus formation, in which an aggressive hyperplastic synovial tissue invades neighboring cartilage and bone and sustains inflammation and structural joint destruction [4]." }
  ]

def step_mucosa_periodontal : Statement where
  id := "step_mucosa_periodontal"
  text := "periodontal dysbiosis raises neutrophil hypercitrullination"
  claim := .effect s_mucosalOriginsAndDysbiosis .pos (.activity s_periodontalNeutrophilHypercitrullinationByLeukotoxinA)
  evidence := [
    { pmid := 29736302, year := 2018, kind := .review, polarity := .supports, note := "The pathogen Aa can secret leukotoxin A and form pores in the neutrophil membranes that lead to neutrophil hyper citrullination, which results in the release of citrullinated autoantigens in the gums." },
    { pmid := 33510490, year := 2021, kind := .review, polarity := .supports, note := "Although A. actinomycetemcomitans does not encode a PAD-like enzyme, it induces hypercitrullination of host proteins indirectly by secreting a pore-forming toxin, leukotoxin A (LtxA), that binds to β2 integrin adhesion receptors on neutrophils inducing calcium influx and aberrant hyperactivation of the neutrophil’s PAD enzymes12." }
  ]

def step_periodontal_nets : Statement where
  id := "step_periodontal_nets"
  text := "neutrophil hypercitrullination raises extracellular trap formation"
  claim := .effect s_periodontalNeutrophilHypercitrullinationByLeukotoxinA .pos (.process s_neutrophilExtracellularTrapFormation)
  evidence := [
    { pmid := 27974664, year := 2016, kind := .inVitro, polarity := .supports, note := "Moreover, LtxA induced changes in neutrophil morphology mimicking extracellular trap formation, thereby releasing the hypercitrullinated cargo." },
    { pmid := 41695579, year := 2026, kind := .review, polarity := .supports, note := "Moreover, LtxA provokes the release of neutrophil extracellular traps (NETs) (Hirschfeld et al., 2016), which induces periodontitis and further tissue destruction (Wang et al., 2021)." },
    { pmid := 41878157, year := 2026, kind := .review, polarity := .supports, note := "Beyond its cytotoxic effects, LtxA binding to LFA-1 induces neutrophil activation and NETosis, the release of neutrophil extracellular traps (NETs) containing proteolytic enzymes, metalloproteinases, and endogenous PAD, which promotes hypercitrullination of host antigens [5,14,15,65,135]." },
    { pmid := 42428784, year := 2026, kind := .inVitro, polarity := .supports, note := "While Aa has been shown to induce NETs via leukotoxin (Ltx) secretion [9,24], it is unknown whether Aa is captured and killed by NETs, or has the ability to evade NETs." },
    { pmid := 42681689, year := 2026, kind := .review, polarity := .supports, note := "Additionally, LtxA induces neutrophil cell death and NETosis, releasing hypercitrullinated proteins into the extracellular space, further amplifying the immune response [121]." }
  ]

def step_periodontal_bCells : Statement where
  id := "step_periodontal_bCells"
  text := "neutrophil hypercitrullination raises B cell and plasma cell responses"
  claim := .effect s_periodontalNeutrophilHypercitrullinationByLeukotoxinA .pos (.phenotype s_bCellAndPlasmaCellResponses)
  evidence := [
    { pmid := 39338471, year := 2024, kind := .review, polarity := .supports, note := "A. actinomycetemcomitans secretes LtxA, triggering neutrophil hypercitrullination and the release of citrullinated autoantigens, further fueling the ACPA response." },
    { pmid := 42194502, year := 2026, kind := .review, polarity := .supports, note := "In contrast, Aggregatibacter actinomycetemcomitans induces hypercitrullination indirectly through leukotoxin A-mediated pore formation in neutrophils, leading to calcium influx and activation of host peptidyl arginine deiminase enzymes, particularly PAD4. Both pathways result in the generation of citrullinated autoantigens that promote the production of ACPA, a hallmark of RA [36]." }
  ]

-- step_epigeneticT_autoimmune: no sound quote, no statement.

def step_heterogeneity_destruction : Statement where
  id := "step_heterogeneity_destruction"
  text := "activated synovial cell subsets raise cartilage and bone destruction"
  claim := .effect s_synovialCellularHeterogeneity .pos (.phenotype s_cartilageAndBoneDestruction)
  evidence := [
    { pmid := 42495625, year := 2026, kind := .review, polarity := .supports, note := "Invasive FLS are the primary cells degrading cartilage, a conclusion corroborated by cadherin-11 knockout models (which do not generate a proper synovial lining) in which much of the cartilage is preserved (36)." },
    { pmid := 42653141, year := 2026, kind := .review, polarity := .supports, note := "In rheumatoid arthritis (RA), aberrant activation of pro-inflammatory M1 macrophages critically drives joint destruction." },
    { pmid := 42870704, year := 2026, kind := .review, polarity := .supports, note := "In contrast, MDMs are recruited from circulating monocytes by chemokines, acquire pro-inflammatory phenotypes, and secrete TNF-α, IL-1β, and other factors that drive inflammation and bone destruction." },
    { pmid := 42997439, year := 2026, kind := .review, polarity := .supports, note := "RA-FLSs are particularly important because lining and sublining populations contribute to cartilage invasion, matrix degradation, leukocyte recruitment, cytokine production, and RANKL-dependent osteoclastogenesis." }
  ]

end BioLean.Diseases.RheumatoidArthritis
