import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rheumatoid_arthritis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RheumatoidArthritis

def synovium_jointSwelling : Statement where
  id := "synovium_jointSwelling"
  text := "synovial hyperplasia raises joint swelling"
  claim := .effect s_synovialHyperplasia .pos (.phenotype p_jointSwelling)
  evidence := [
    { pmid := 39396974, year := 2024, kind := .review, polarity := .supports, note := "RA is a multifactorial autoimmune disorder which characterized by the bone and cartilage destruction and synovial hyperplasia, thereby leading to joint pain, swelling and stiffness." },
    { pmid := 42206288, year := 2026, kind := .review, polarity := .supports, note := "As inflammation persists, the synovial membrane proliferates, leading to swelling, tenderness, and progressive loss of joint mobility, and although RA initially targets small joints, larger joints become increasingly involved as the disease advances." }
  ]

def cytokines_arthritis : Statement where
  id := "cytokines_arthritis"
  text := "inflammatory cytokine production raises arthritis"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype p_erosiveArthritis)
  evidence := [
    { pmid := 20193003, year := 2010, kind := .review, polarity := .supports, note := "Fibroblast-like synoviocytes (FLS) in the synovial intimal lining also play a key role by producing cytokines that perpetuate inflammation and proteases that contribute to cartilage destruction." },
    { pmid := 42941807, year := 2026, kind := .review, polarity := .supports, note := "The original Tg197 model demonstrated TNF-α’s central role: constitutive expression of human TNF-α caused spontaneous chronic inflammatory polyarthritis, while a TNF-neutralizing antibody prevented disease development [18]." },
    { pmid := 42983569, year := 2026, kind := .mechanistic, polarity := .supports, note := "In addition to promoting bone erosion, these pro-inflammatory cytokines directly aggravate joint inflammation by activating synovial fibroblasts, macrophages, and infiltrating immune cells, leading to synovial hyperplasia, pannus formation, and persistent inflammatory responses within the joint microenvironment [7]." },
    { pmid := 43093595, year := 2026, kind := .review, polarity := .supports, note := "These findings suggest that IL-17A-dependent macrophage dysregulation maintains synovitis through the production of inflammatory cytokines, modification of macrophage–synoviocyte interaction and inhibition of inflammation resolution." }
  ]

def destruction_jointDeformity : Statement where
  id := "destruction_jointDeformity"
  text := "cartilage and bone destruction raises abnormal joint morphology"
  claim := .effect s_cartilageAndBoneDestruction .pos (.phenotype p_jointDeformity)
  evidence := [
    { pmid := 36797236, year := 2023, kind := .review, polarity := .supports, note := "IL-17, TNF-α, and other cytokines are involved in the generation of osteoclasts, which destroy articular cartilage and bone, resulting in joint stiffness and deformity.225" },
    { pmid := 41669723, year := 2026, kind := .review, polarity := .supports, note := "류마티스 관절염에서 원위 요척 관절(distal radioulnar joint)에 만성 활막염이 발생하면, 원위 요골과 척골에 골미란이 생기고 삼각섬유연골 복합체 및 척측수근신건(extensor carpi ulnaris tendon)의 건초가 손상되어 관절이 불안정하게 된다(8). 그 결과 척골두(ulnar head)가 손등 쪽으로 전위되어 종괴처럼 돌출되는데, 이를 caput ulnae syndrome이라 한다(810)." }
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

def bCells_lymphadenopathy : Statement where
  id := "bCells_lymphadenopathy"
  text := "B cell and plasma cell responses raises lymphadenopathy"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype p_lymphadenopathy)
  evidence := [
    { pmid := 40233503, year := 2025, kind := .observational, polarity := .supports, note := "However, there were significant differences in the number and density of lymphatic follicles, confirming that BLNE was the consequence of activated B and T cell proliferation." },
    { pmid := 40283629, year := 2025, kind := .review, polarity := .supports, note := "Overproduction of IL-6 results in hyperactivation of B and plasma cells, contributing to the development of the characteristic lymph node enlargement and systemic inflammatory response [4]." },
    { pmid := 40801926, year := 2025, kind := .review, polarity := .supports, note := "Such vaccines will cause both cell-mediated (T cell) and humoral (B cell) responses resulting in increased likelihood of patients developing a lymphadenopathy." },
    { pmid := 41664979, year := 2026, kind := .review, polarity := .supports, note := "Additionally, vIL‐6 induces the plasmacytic differentiation of B cells, which contributes to the polyclonal proliferation of plasmablasts and the lymphadenopathy observed in MCD [38, 39]." }
  ]

-- centralPain_arthralgia: no sound quote, no statement.

def jakStat_crp : Statement where
  id := "jakStat_crp"
  text := "JAK/STAT signalling raises elevated circulating C-reactive protein"
  claim := .effect s_jakSTATSignaling .pos (.phenotype elevatedCRP)
  evidence := [
    { pmid := 42924606, year := 2026, kind := .review, polarity := .supports, note := "Acute inflammatory stimuli induce its expression via the IL-6/JAK/STAT3 pathway, promoting the synthesis of acute-phase proteins such as C-reactive protein, while simultaneously reprogramming fatty acid metabolic pathways through a PPARγ-regulated module (42,43)." },
    { pmid := 43104587, year := 2026, kind := .review, polarity := .supports, note := "Because JAK-STAT signaling mediates IL-6–driven hepatic C – reactive protein (CRP) production, JAK inhibitors can markedly suppress CRP concentrations, potentially reducing the sensitivity of CRP for detecting intercurrent infection [83]." }
  ]

def cytokines_crp : Statement where
  id := "cytokines_crp"
  text := "inflammatory cytokine production raises elevated circulating C-reactive protein"
  claim := .effect s_inflammatoryCytokineProduction .pos (.phenotype elevatedCRP)
  evidence := [
    { pmid := 42291085, year := 2026, kind := .review, polarity := .supports, note := "IL-6 also induces hepatic synthesis of CRP, a protein associated with inflammation, thrombosis, and cardiovascular events [7]." },
    { pmid := 42415996, year := 2026, kind := .review, polarity := .supports, note := "Human hepatocyte studies have shown that IL-6 directly induces acute-phase protein synthesis, including C-reactive protein, serum amyloid A, fibrinogen, and haptoglobin (25, 26)." },
    { pmid := 42645388, year := 2026, kind := .review, polarity := .supports, note := "CRP, a liver-produced acute-phase protein synthesized in response to IL-6, rises as a downstream marker of this inflammatory activity and reflects the overall systemic inflammatory burden [6]." },
    { pmid := 43088921, year := 2026, kind := .review, polarity := .supports, note := "Whereas short-acting CRP is produced mainly by the liver in response to circulating IL-6, long-acting PTX3 is produced locally by vascular and cardiac tissues in response to primary inflammatory triggers [6]." },
    { pmid := 43165032, year := 2026, kind := .review, polarity := .supports, note := "CRP, an acute-phase protein synthesized primarily by hepatocytes and induced mainly by IL-6 and IL-1β, correlates closely with adiposity markers (BMI, waist circumference, waist-to-hip ratio) independently of age, sex, and ethnicity [45, 46]." }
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

-- jakStat_esr: no sound quote, no statement.

def autoimmune_polyarthritis : Statement where
  id := "autoimmune_polyarthritis"
  text := "the autoimmune response raises polyarticular arthritis"
  claim := .effect s_autoimmuneResponse .pos (.phenotype polyarticularArthritis)
  evidence := [
    { pmid := 42806674, year := 2026, kind := .observational, polarity := .supports, note := "Autoimmunity is most likely to account for symmetric, progressive polyarthritis." }
  ]

def autoimmune_synovitis : Statement where
  id := "autoimmune_synovitis"
  text := "the autoimmune response raises synovitis"
  claim := .effect s_autoimmuneResponse .pos (.phenotype synovitis)
  evidence := [
    { pmid := 32260219, year := 2020, kind := .review, polarity := .supports, note := "Since the ubiquitously present RA-specific autoantigens cannot be completely cleared, this continuous immune cell activation results in a self-perpetuating, chronic inflammatory state in the joint and swelling of the synovial membrane that is recognized by the affected patients as pain and joint swelling [1]." },
    { pmid := 41716384, year := 2026, kind := .review, polarity := .supports, note := "Upon activation, B cells undergo differentiation into plasma cells that secrete these autoantibodies, thereby driving synovial inflammation and joint destruction." }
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
    { pmid := 18226189, year := 2008, kind := .review, polarity := .supports, note := "Histopathologically, RA is characterized by synovial inflammation, cartilage destruction and erosion of subchondral bone, eventually leading to a substantial loss of joint mobility." },
    { pmid := 42805636, year := 2026, kind := .observational, polarity := .supports, note := "Bone erosion and cartilage damage play a more significant role in determining functional impairment than inflammation in established RA." }
  ]

def bCells_nodule : Statement where
  id := "bCells_nodule"
  text := "B cell and plasma cell responses raises subcutaneous nodules"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype subcutaneousNodule)
  evidence := [
    { pmid := 37123690, year := 2023, kind := .observational, polarity := .supports, note := "The most accepted hypothesis regarding the pathogenesis of rheumatoid nodule formation is repetitive trauma to the small vessels that may result in the accumulation of rheumatoid factors and other immune complexes, resulting in the activation of inflammation and fibrin deposition [12]. As the enzymatic and cyclic degradation of tissue is a gradual slow process, necrosis develops with palisading histiocytes surrounding the necrotic area forming a rheumatoid nodule [12]." },
    { pmid := 42005197, year := 2026, kind := .review, polarity := .supports, note := "The pathogenesis of rheumatoid nodules involves immune complex deposition, complement activation, and subsequent granulomatous inflammation leading to central necrosis and peripheral fibrosis [9]." }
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

def neutropenia_recurrentInfections : Statement where
  id := "neutropenia_recurrentInfections"
  text := "a decreased neutrophil count raises recurrent infections"
  claim := .effect neutropenia .pos (.phenotype recurrentInfections)
  evidence := [
    { pmid := 39768600, year := 2024, kind := .observational, polarity := .supports, note := "The most common complication of neutropenia, whatever the cause, is infection, which can be serious [1,2,3]." },
    { pmid := 42088197, year := 2026, kind := .observational, polarity := .supports, note := "FS previously had a 5-year mortality of 36% with infections being the most common cause of death due to severe neutropenia (2)." },
    { pmid := 42292363, year := 2026, kind := .observational, polarity := .supports, note := "Congenital neutropenia refers to a group of rare inherited disorders in which neutrophil development or release is disrupted, predisposing affected children to frequent infections." },
    { pmid := 42366919, year := 2026, kind := .review, polarity := .supports, note := "Severe chronic neutropenia increases susceptibility to bacterial or fungal infections." },
    { pmid := 42678914, year := 2026, kind := .observational, polarity := .supports, note := "Neutropenia remained the dominant driver of infection risk; however, immune dysfunction independently increased susceptibility." },
    { pmid := 43161833, year := 2026, kind := .observational, polarity := .supports, note := "Methimazole (MMI) is a primary pharmacological treatment for autoimmune thyrotoxicosis, but it carries a risk of agranulocytosis-a rare yet severe adverse effect that can lead to life-threatening infections due to profound immunosuppression." },
    { pmid := 43171216, year := 2026, kind := .review, polarity := .supports, note := "Patients with chronic neutropenia disorders are at significant risk of morbidity and mortality secondary to infection or myeloid malignancy." }
  ]

def neutropenia_recurrentRespiratoryInfections : Statement where
  id := "neutropenia_recurrentRespiratoryInfections"
  text := "a decreased neutrophil count raises recurrent respiratory infections"
  claim := .effect neutropenia .pos (.phenotype recurrentRespiratoryInfections)
  evidence := [
    { pmid := 42418362, year := 2026, kind := .review, polarity := .supports, note := "In paediatrics, neutrophil disorders such as neutropenia can lead to increased susceptibility to infections, particularly in the lungs, skin and gastrointestinal tract." },
    { pmid := 42483438, year := 2026, kind := .observational, polarity := .supports, note := "This induces the significant destruction of granulocytes leading to increased susceptibility to bacterial and viral infections with the most common to be respiratory tract infections due to the additional involvement of clozapine into the respiratory center of the brain and medulla oblongata" },
    { pmid := 42526691, year := 2026, kind := .observational, polarity := .supports, note := "Two readily assessable risk factors-systemic glucocorticoid exposure and neutropenia-independently predict LRTI progression across IFV, RSV, and PIV and inform bedside risk stratification." }
  ]

def neutropenia_recurrentPneumonia : Statement where
  id := "neutropenia_recurrentPneumonia"
  text := "a decreased neutrophil count raises recurrent pneumonia"
  claim := .effect neutropenia .pos (.phenotype recurrentPneumonia)
  evidence := [
    { pmid := 39768896, year := 2024, kind := .review, polarity := .supports, note := "It is broadly understood that neutropenia, sialorrhea and Parkinsonian features may contribute to pneumonia risk [14]." },
    { pmid := 40418265, year := 2025, kind := .review, polarity := .supports, note := "Severe neutropenia is defined as an ANC < 500/μL, which significantly raises the likelihood of opportunistic infections, including bacterial and fungal bloodstream infections, pneumonia, and severe mucosal ulcerations." }
  ]

def neutropenia_sinusitis : Statement where
  id := "neutropenia_sinusitis"
  text := "a decreased neutrophil count raises sinusitis"
  claim := .effect neutropenia .pos (.phenotype sinusitis)
  evidence := [
    { pmid := 42220831, year := 2026, kind := .observational, polarity := .supports, note := "Additionally, this case illustrates the severe complications that can arise from transient neutropenia, such as rare, life-threatening fungal infections, even in otherwise healthy individuals. Our patient developed invasive fungal sinusitis caused by Fusarium species, an occurrence much less common than infections caused by Aspergillus or Mucorales [10]." },
    { pmid := 42783983, year := 2026, kind := .review, polarity := .supports, note := "For example, prolonged neutropenia related to hematological malignancy may allow for inhaled fungal conidia to more readily establish a foothold in sinus cavities or distal airways as the lower relative number of neutrophils leads to lower fungal clearance. This may in part account for a higher rate of sinopulmonary infections." }
  ]

-- neutropenia_chronicOtitisMedia: no sound quote, no statement.

-- neutropenia_recurrentPharyngitis: no sound quote, no statement.

-- neutropenia_rhinitis: no sound quote, no statement.

def neutropenia_immunodeficiency : Statement where
  id := "neutropenia_immunodeficiency"
  text := "a decreased neutrophil count raises immunodeficiency"
  claim := .effect neutropenia .pos (.phenotype immunodeficiency)
  evidence := [
    { pmid := 17187068, year := 2007, kind := .observational, polarity := .supports, note := "Autosomal recessive severe congenital neutropenia (SCN) constitutes a primary immunodeficiency syndrome associated with increased apoptosis in myeloid cells, yet the underlying genetic defect remains unknown." },
    { pmid := 42625688, year := 2026, kind := .review, polarity := .supports, note := "However, depleting neutrophils or artificially blocking their recruitment to sites of pathology would clinically recapitulate the fatal condition of leukocyte adhesion deficiency, then lead to a complete breakdown of host defense against bacterial and fungal pathogens and predispos patients to acute, uncontrollable, and life-threatening infections." },
    { pmid := 42966964, year := 2026, kind := .review, polarity := .supports, note := "These agents provide a clear clinical benefit when neutropenia is the principal cause of impaired host defense, although their utility is less evident when neutrophil dysfunction results from pathological activation rather than insufficient cell numbers." },
    { pmid := 43022277, year := 2026, kind := .review, polarity := .supports, note := "Quantitative neutrophil deficiency reduces available phagocytic capacity, whereas qualitative phagocyte dysfunction impairs recruitment, bacterial uptake, and intracellular killing." }
  ]

def synovium_limitedMobility : Statement where
  id := "synovium_limitedMobility"
  text := "synovial hyperplasia raises limitation of joint mobility"
  claim := .effect s_synovialHyperplasia .pos (.phenotype limitationOfJointMobility)
  evidence := [
    { pmid := 42206288, year := 2026, kind := .review, polarity := .supports, note := "As inflammation persists, the synovial membrane proliferates, leading to swelling, tenderness, and progressive loss of joint mobility, and although RA initially targets small joints, larger joints become increasingly involved as the disease advances." }
  ]

def autoimmune_nodule : Statement where
  id := "autoimmune_nodule"
  text := "the autoimmune response raises subcutaneous nodules"
  claim := .effect s_autoimmuneResponse .pos (.phenotype subcutaneousNodule)
  evidence := [
    { pmid := 34248985, year := 2021, kind := .observational, polarity := .supports, note := "Immune complexes containing anti-α501-515cit antibodies and rheumatoid factors might be involved in the development of rheumatoid nodules on the HLA-DRB1*04:01 background." },
    { pmid := 37123690, year := 2023, kind := .observational, polarity := .supports, note := "The most accepted hypothesis regarding the pathogenesis of rheumatoid nodule formation is repetitive trauma to the small vessels that may result in the accumulation of rheumatoid factors and other immune complexes, resulting in the activation of inflammation and fibrin deposition [12]." },
    { pmid := 39070924, year := 2024, kind := .observational, polarity := .supports, note := "Interferon gamma plays a prominent role in inflammatory polarization of macrophages and granuloma formation, whereas IL-6 serves as a reinforcing cytokine, perpetuating granulomatous inflammation in the presence of pathogenic antigens.9 Tofacitinib, which inhibits JAK1, JAK3, and to a slightly lesser extent JAK2, therefore may function to reduce or inhibit inflammatory pathways that lead to rheumatoid nodule formation." },
    { pmid := 40290798, year := 2025, kind := .observational, polarity := .supports, note := "Interferon-γ and IL-6, JAK1 signaling cytokines, have been implicated in the pathogenesis of RA and contribute to the formation of rheumatoid nodules,12 potentially through macrophage and T cell activation." },
    { pmid := 42005197, year := 2026, kind := .observational, polarity := .supports, note := "The pathogenesis of rheumatoid nodules involves immune complex deposition, complement activation, and subsequent granulomatous inflammation leading to central necrosis and peripheral fibrosis [9]." }
  ]

-- cytokines_jointSwelling: no sound quote, no statement.

def bCells_esr : Statement where
  id := "bCells_esr"
  text := "B cell and plasma cell responses raises elevated erythrocyte sedimentation rate"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype elevatedESR)
  evidence := [
    { pmid := 41798660, year := 2026, kind := .observational, polarity := .supports, note := "From a mechanistic perspective, ESR is influenced by erythrocyte aggregation, which is driven primarily by acute-phase reactants such as fibrinogen and immunoglobulins. In inflammatory states, increased plasma protein concentrations promote rouleaux formation and accelerate sedimentation." },
    { pmid := 42991092, year := 2026, kind := .mechanistic, polarity := .supports, note := "The erythrocyte sedimentation rate (ESR) is a hematological marker that reflects the sedimentation of erythrocytes in anticoagulated whole blood. Its elevation is mainly driven by erythrocyte aggregation, which is promoted by plasma proteins such as fibrinogen and immunoglobulins that reduce the negative surface charge of red blood cells and facilitate rouleaux formation (1, 2)." }
  ]

def anemia_fatigue : Statement where
  id := "anemia_fatigue"
  text := "anemia raises fatigue"
  claim := .effect p_anemiaOfChronicDisease .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 42496447, year := 2026, kind := .review, polarity := .supports, note := "Beyond physiological consequences, anemia contributes significantly to fatigue, exercise intolerance, cognitive dysfunction, and reduced quality of life." },
    { pmid := 42648243, year := 2026, kind := .review, polarity := .supports, note := "Biomarkers such as C-reactive protein (CRP), IL-6, and interferons may contribute to central fatigue by inducing anemia and cachexia [[34], [35], [36], [37], [38]]." }
  ]

def arthritis_arthralgia : Statement where
  id := "arthritis_arthralgia"
  text := "arthritis raises arthralgia"
  claim := .effect p_erosiveArthritis .pos (.phenotype arthralgia)
  evidence := [
    { pmid := 42842145, year := 2026, kind := .review, polarity := .supports, note := "It is primarily characterized by synovitis, resulting in joint pain, stiffness, tenderness, and swelling [15]." },
    { pmid := 43082746, year := 2026, kind := .review, polarity := .supports, note := "In active arthritis, synovial remodeling involves immune-cell recruitment, vascular change, fibroblast activation, and altered sensory innervation. Macrophages and other immune cells release tumor necrosis factor (TNF), interleukin (IL)-1β, IL-6, chemokines, prostaglandins, and growth factors acting on nociceptor terminals [31,32,33]. These mediators modify nociceptor electrophysiology [34] through cascades regulating transient receptor potential and voltage-gated sodium channels, lowering activation thresholds and amplifying responses to mechanical, thermal, and chemical stimuli [31,33], changes thought to underlie tenderness, movement-evoked pain, hyperalgesia and, in intense inflammation, spontaneous pain." }
  ]

def synovitis_swanNeck : Statement where
  id := "synovitis_swanNeck"
  text := "synovitis raises swan neck deformity of the fingers"
  claim := .effect synovitis .pos (.phenotype p_swanNeckDeformity)
  evidence := [
    { pmid := 39479072, year := 2024, kind := .review, polarity := .supports, note := "Commonly, the synovial joints are impacted by the autoantibody-cytokine-interleukin inflammatory cascade, resulting in inflammation, erythema, warmth, and limited range of motion, which can lead to the development of swan neck or boutonniere deformation of fingers, ulnar deviation, and metacarpal subluxation if the inflammation is not suppressed early [9]." },
    { pmid := 41302161, year := 2025, kind := .review, polarity := .supports, note := "As the disease advances, chronic synovitis leads to joint deformities including ulnar deviation, boutonnière and swan-neck deformities, and subluxations, leading to progressive loss of function [68]." }
  ]

def autoimmune_abnormalLymphocytes : Statement where
  id := "autoimmune_abnormalLymphocytes"
  text := "the autoimmune response raises abnormal lymphocyte morphology (large granular lymphocyte expansion)"
  claim := .effect s_autoimmuneResponse .pos (.phenotype abnormalLymphocyteMorphology)
  evidence := [
    { pmid := 37142644, year := 2023, kind := .observational, polarity := .supports, note := "Various stimuli including infection, cytokines, autoimmune, or unknown antigens cause polyclonal expansion of T large granular lymphocytes (LGL)." },
    { pmid := 38610985, year := 2024, kind := .review, polarity := .supports, note := "Another proposed mechanism is that RA is a cause of LGL, where chronic autoantigen exposure to CD8+ T-cells in RA leads to monoclonal expansion with acquired somatic gene rescue in STAT3 and alternative proliferator genes, resulting in progression to LGL [95]." },
    { pmid := 40951347, year := 2025, kind := .observational, polarity := .supports, note := "The pathogenesis of NK-LGLL remains unclear, though most studies suggest that exogenous antigenic stimulation (e.g., various viruses) and autoimmune dysfunction ultimately lead to abnormal NK cell proliferation." }
  ]

def bCells_splenomegaly : Statement where
  id := "bCells_splenomegaly"
  text := "B cell and plasma cell responses raises splenomegaly"
  claim := .effect s_bCellAndPlasmaCellResponses .pos (.phenotype splenomegaly)
  evidence := [
    { pmid := 34039422, year := 2021, kind := .observational, polarity := .supports, note := "It comes as a result of underproduction of neutrophils and autoantibodies to neutrophils, which leads to antigen–antibody complexes aggregating in the spleen, causing splenomegaly [6]." },
    { pmid := 38773004, year := 2024, kind := .review, polarity := .supports, note := "Aging Aiolos-deficient mice also develop splenomegaly due to the expansion of the B cell compartment." },
    { pmid := 39420111, year := 2024, kind := .mechanistic, polarity := .supports, note := "Most aged CD30//CD19-Cre mice developed strong splenomegaly, which was caused by the expansion of B cells, T cells and myeloid cells." },
    { pmid := 40693792, year := 2025, kind := .mechanistic, polarity := .supports, note := "One of the clearest morphological changes in the BM12 model is splenomegaly, which results from germinal center expansion." }
  ]

def abnormalLymphocytes_splenomegaly : Statement where
  id := "abnormalLymphocytes_splenomegaly"
  text := "abnormal lymphocyte morphology (large granular lymphocyte expansion) raises splenomegaly"
  claim := .effect abnormalLymphocyteMorphology .pos (.phenotype splenomegaly)
  evidence := [
    { pmid := 31947841, year := 2020, kind := .mechanistic, polarity := .supports, note := "Large granular lymphocyte (LGL) leukemia is a lymphoproliferative neoplasm characterized by uncontrolled clonal expansion of LGLs of T-cell or natural killer (NK) cell origin, which causes anemia, neutropenia, and splenomegaly [1]." }
  ]

end BioLean.Diseases.RheumatoidArthritis
