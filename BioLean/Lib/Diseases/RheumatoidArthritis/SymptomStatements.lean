import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rheumatoid_arthritis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RheumatoidArthritis

-- synovium_jointSwelling: no sound quote, no statement.

def cytokines_arthritis : Statement where
  id := "cytokines_arthritis"
  text := "inflammatory cytokine production raises arthritis"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype p_erosiveArthritis)
  evidence := [
    { pmid := 20193003, year := 2010, kind := .review, polarity := .supports, note := "Fibroblast-like synoviocytes (FLS) in the synovial intimal lining also play a key role by producing cytokines that perpetuate inflammation and proteases that contribute to cartilage destruction." },
    { pmid := 42941807, year := 2026, kind := .mechanistic, polarity := .supports, note := "The original Tg197 model demonstrated TNF-α’s central role: constitutive expression of human TNF-α caused spontaneous chronic inflammatory polyarthritis, while a TNF-neutralizing antibody prevented disease development [18]." },
    { pmid := 42983569, year := 2026, kind := .review, polarity := .supports, note := "In addition to promoting bone erosion, these pro-inflammatory cytokines directly aggravate joint inflammation by activating synovial fibroblasts, macrophages, and infiltrating immune cells, leading to synovial hyperplasia, pannus formation, and persistent inflammatory responses within the joint microenvironment [7]." },
    { pmid := 43093595, year := 2026, kind := .review, polarity := .supports, note := "These findings suggest that IL-17A-dependent macrophage dysregulation maintains synovitis through the production of inflammatory cytokines, modification of macrophage–synoviocyte interaction and inhibition of inflammation resolution." }
  ]

def destruction_jointDeformity : Statement where
  id := "destruction_jointDeformity"
  text := "cartilage and bone destruction raises abnormal joint morphology"
  claim := .effect s_cartilageAndBoneDestruction .pos (.phenotype p_jointDeformity)
  evidence := [
    { pmid := 36797236, year := 2023, kind := .review, polarity := .supports, note := "IL-17, TNF-α, and other cytokines are involved in the generation of osteoclasts, which destroy articular cartilage and bone, resulting in joint stiffness and deformity.225" }
  ]

-- synovium_swanNeck: no sound quote, no statement.

-- cytokines_fatigue: no sound quote, no statement.

def cytokines_anemia : Statement where
  id := "cytokines_anemia"
  text := "inflammatory cytokine production raises anemia"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype p_anemiaOfChronicDisease)
  evidence := [
    { pmid := 42286909, year := 2026, kind := .observational, polarity := .supports, note := "Anemia of chronic disease is mediated in part by IL-6-induced hepcidin upregulation and impaired iron utilization (14)." },
    { pmid := 42878149, year := 2026, kind := .review, polarity := .supports, note := "Pro‐inflammatory cytokines impede erythropoietic output by suppressing renal erythropoietin (EPO) synthesis and erythroid erythroferrone (ERFE) expression, while concurrently activating macrophages to enhance erythrophagocytosis, thereby curtailing the circulatory lifespan of red blood cells. This dual defect of “suppressed production and accelerated depletion” is highly coupled with functional iron deficiency, collectively culminating in mild‐to‐moderate normocytic normochromic anemia." }
  ]

def bCells_vasculitis : Statement where
  id := "bCells_vasculitis"
  text := "B cell and plasma cell responses raises vasculitis"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype p_vasculitis)
  evidence := [
    { pmid := 41657869, year := 2026, kind := .observational, polarity := .supports, note := "Markedly elevated titers of rheumatoid factor (>900 IU/mL) and anti-cyclic citrullinated peptide antibodies (909 U/mL), together with the presence of hypocomplementemia, support a pathophysiological mechanism mediated by excessive formation of circulating immune complexes, with complement activation and systemic vascular deposition [7]. This process reflects the transition from a predominantly articular disease to an uncontrolled systemic inflammatory manifestation characteristic of severe RV." },
    { pmid := 42100076, year := 2026, kind := .observational, polarity := .supports, note := "The underlying mechanism of RV involves the deposition of circulating immune complexes, particularly IgG rheumatoid factor (RF) and other autoantibodies, into the walls of small- and medium-sized vessels. This immune complex deposition activates the complement system, leading to inflammation, endothelial injury, and damage to the vessel wall." },
    { pmid := 42122940, year := 2026, kind := .review, polarity := .supports, note := "PUK is thought to result from immune complex deposition within terminal limbal vessels, triggering immune-mediated vasculitis with inflammatory cell infiltration, complement activation, and release of proteolytic enzymes (including matrix metalloproteinases) that drive peripheral stromal melt." },
    { pmid := 42794459, year := 2026, kind := .review, polarity := .supports, note := "Soluble autoantibodies interact with systemic circulating autoantigens to form immune complexes (ICs). These complexes deposit in vascular microenvironments, particularly within renal glomeruli, synovial membranes, and dermal capillaries, driving immune-complex-mediated vasculitis and glomerulonephritis (e.g., systemic lupus erythematosus)." }
  ]

-- autoimmune_lymphadenopathy: no sound quote, no statement.

-- centralPain_arthralgia: no sound quote, no statement.

def jakStat_crp : Statement where
  id := "jakStat_crp"
  text := "JAK/STAT signalling raises elevated circulating C-reactive protein"
  claim := .effect s_jakSTATSignaling .pos (.phenotype elevatedCRP)
  evidence := [
    { pmid := 42924606, year := 2026, kind := .review, polarity := .supports, note := "Acute inflammatory stimuli induce its expression via the IL-6/JAK/STAT3 pathway, promoting the synthesis of acute-phase proteins such as C-reactive protein, while simultaneously reprogramming fatty acid metabolic pathways through a PPARγ-regulated module (42,43)." }
  ]

def nets_acpa : Statement where
  id := "nets_acpa"
  text := "neutrophil extracellular trap formation raises anti-citrullinated protein antibody positivity"
  claim := .effect s_neutrophilExtracellularTrapFormation .pos (.phenotype acpaPositivity)
  evidence := [
    { pmid := 41703739, year := 2026, kind := .review, polarity := .supports, note := "NETs also promote pathogenic processes, including anti-citrullinated protein antibody formation, Th17 activation, and osteoclastogenesis." },
    { pmid := 42364517, year := 2026, kind := .review, polarity := .supports, note := "In rheumatoid arthritis, NETs are enriched in citrullinated autoantigens, thereby promoting anti-citrullinated protein antibody production and contributing to joint structural damage." }
  ]

def bCells_rf : Statement where
  id := "bCells_rf"
  text := "B cell and plasma cell responses raises rheumatoid factor positivity"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype rheumatoidFactorPositive)
  evidence := [
    { pmid := 42158870, year := 2026, kind := .review, polarity := .supports, note := "Classical autoreactive B cells differentiate into plasma cells secreting pathogenic anti-citrullinated protein antibodies (ACPAs) and rheumatoid factor (RF)." },
    { pmid := 42553300, year := 2026, kind := .review, polarity := .supports, note := "EBV primes B- and T-cells to cross-react with synovial antigens which in genetically susceptible individuals, promote activation of autoreactive lymphocytes, including B-cells to produce rheumatoid factor, ACPA, and joint specific antibodies." },
    { pmid := 42577603, year := 2026, kind := .review, polarity := .supports, note := "Because this differentiation occurs in EF regions, the resulting plasma cells secrete ACPA and RF that typically exhibit low mutation levels but high polyreactivity and local pro-inflammatory activity (68)." }
  ]

def cytokines_jointStiffness : Statement where
  id := "cytokines_jointStiffness"
  text := "inflammatory cytokine production raises joint stiffness"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype jointStiffness)
  evidence := [
    { pmid := 42928923, year := 2026, kind := .review, polarity := .supports, note := "Rheumatoid arthritis (RA) exhibits a distinct circadian pattern in which severe morning stiffness and functional limitation are driven by a nocturnal surge in pro-inflammatory cytokines, particularly interleukin 6 (IL-6), which peaks during the early morning hours." },
    { pmid := 43152633, year := 2026, kind := .observational, polarity := .supports, note := "The circadian rhythm of proinflammatory cytokines like TNF-α and IL-6, which peak in the early morning, is a well-established driver of morning stiffness in inflammatory arthritis." }
  ]

def cytokines_weightLoss : Statement where
  id := "cytokines_weightLoss"
  text := "inflammatory cytokine production raises weight loss"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype weightLoss)
  evidence := [
    { pmid := 33329046, year := 2020, kind := .review, polarity := .supports, note := "Many in vivo studies have shown that the induction of an inflammatory state by TNF-α infusion initiate the development of cachexia, resulting in reduced food intake, loss of bodyweight, and skeletal muscle loss (Tracey et al., 1988; Llovera et al., 1993)." },
    { pmid := 42138129, year := 2026, kind := .review, polarity := .supports, note := "Similarly, recent studies indicate that inflammatory cytokines can promote adipose tissue browning and increased energy expenditure, further exacerbating weight loss [118]." }
  ]

def cytokines_fever : Statement where
  id := "cytokines_fever"
  text := "inflammatory cytokine production raises fever"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype fever)
  evidence := [
    { pmid := 25339958, year := 2014, kind := .review, polarity := .supports, note := "In the hypothalamus, TNF stimulates the release of corticotropic releasing hormone, suppresses appetite, and induces fever." },
    { pmid := 42866565, year := 2026, kind := .review, polarity := .supports, note := "Necrotic tumor tissues can induce the release of endogenous pyrogenic mediators, including IL-1β, IL-6, and TNF-α, thereby triggering fever." },
    { pmid := 43033944, year := 2026, kind := .mechanistic, polarity := .supports, note := "Together, these findings demonstrate that IL-1 acts in a cell type-specific and temporally restricted manner, with brain endothelial IL-1R1 signaling sustaining the late phase of fever, whereas earlier temperature responses arise through mechanisms independent of endothelial IL-1R1." }
  ]

def cytokines_esr : Statement where
  id := "cytokines_esr"
  text := "inflammatory cytokine production raises elevated erythrocyte sedimentation rate"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype elevatedESR)
  evidence := [
    { pmid := 41766909, year := 2026, kind := .observational, polarity := .supports, note := "IL-6 is a pleiotropic cytokine critically involved in the pathogenesis of RA (25, 26). It drives acute-phase responses (e.g., production of CRP and ESR elevation) (25, 27–29), B-cell differentiation into autoantibody-producing plasma cells (25, 26), T-cell activation (25, 26), and osteoclastogenesis, contributing to both joint destruction and systemic inflammation (25, 26)." }
  ]

-- autoimmune_polyarthritis: no sound quote, no statement.

def autoimmune_synovitis : Statement where
  id := "autoimmune_synovitis"
  text := "the autoimmune response raises synovitis"
  claim := .effect s_autoimmuneResponse .pos (.phenotype synovitis)
  evidence := [
    { pmid := 32260219, year := 2020, kind := .review, polarity := .supports, note := "Since the ubiquitously present RA-specific autoantigens cannot be completely cleared, this continuous immune cell activation results in a self-perpetuating, chronic inflammatory state in the joint and swelling of the synovial membrane that is recognized by the affected patients as pain and joint swelling [1]." }
  ]

-- synovium_ipErosions: no sound quote, no statement.

-- synovium_tenosynovitis: no sound quote, no statement.

def synovium_osteolysis : Statement where
  id := "synovium_osteolysis"
  text := "synovial hyperplasia raises osteolysis"
  claim := .effect s_synovialHyperplasia .pos (.phenotype osteolysis)
  evidence := [
    { pmid := 32260219, year := 2020, kind := .review, polarity := .supports, note := "This chronic inflammatory milieu in the arthritic joint in turn leads to an expansion of the synovial membrane termed “pannus” which invades the periarticular bone at the cartilage–bone junction, resulting in bone erosion and cartilage degradation [7]." },
    { pmid := 42553716, year := 2026, kind := .review, polarity := .supports, note := "Together with neovascularization and inflammatory cells, they form a highly vascularized, invasive tissue known as the pannus. This tissue overlays the articular cartilage surface like a membrane and directly erodes cartilage and subchondral bone by secreting MMPs and pro-inflammatory mediators, forming the structural basis for joint destruction." }
  ]

def destruction_limitedMobility : Statement where
  id := "destruction_limitedMobility"
  text := "cartilage and bone destruction raises limitation of joint mobility"
  claim := .effect s_cartilageAndBoneDestruction .pos (.phenotype limitationOfJointMobility)
  evidence := [
    { pmid := 42805636, year := 2026, kind := .observational, polarity := .supports, note := "Bone erosion and cartilage damage play a more significant role in determining functional impairment than inflammation in established RA." }
  ]

def bCells_nodule : Statement where
  id := "bCells_nodule"
  text := "B cell and plasma cell responses raises subcutaneous nodules"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype subcutaneousNodule)
  evidence := [
    { pmid := 42005197, year := 2026, kind := .observational, polarity := .supports, note := "The pathogenesis of rheumatoid nodules involves immune complex deposition, complement activation, and subsequent granulomatous inflammation leading to central necrosis and peripheral fibrosis [9]." }
  ]

def bCells_neutropenia : Statement where
  id := "bCells_neutropenia"
  text := "B cell and plasma cell responses raises a decreased neutrophil count"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype neutropenia)
  evidence := [
    { pmid := 16207350, year := 2005, kind := .review, polarity := .supports, note := "Antineutrophil antibodies are well recognized causes of neutropenia, producing both quantitative and qualitative defects in neutrophils and increased risk for infection." },
    { pmid := 39221434, year := 2024, kind := .observational, polarity := .supports, note := "Autoimmune neutropenia (AIN) is a disorder characterized by the presence of autoantibodies directed against neutrophils, thereby resulting in increased neutrophil destruction. Further, it is caused by the production of antineutrophil antibodies [1]." },
    { pmid := 39559396, year := 2024, kind := .observational, polarity := .supports, note := "The presence of anti-granulocyte colony-stimulating factor (anti-G-CSF) antibodies may lead to neutropenia in patients with FS." }
  ]

end BioLean.Diseases.RheumatoidArthritis
