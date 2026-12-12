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
    { pmid := 42941807, year := 2026, kind := .mechanistic, polarity := .supports, note := "The original Tg197 model demonstrated TNF-α’s central role: constitutive expression of human TNF-α caused spontaneous chronic inflammatory polyarthritis, while a TNF-neutralizing antibody prevented disease development [18]." }
  ]

-- destruction_jointDeformity: no sound quote, no statement.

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
    { pmid := 42100076, year := 2026, kind := .observational, polarity := .supports, note := "The underlying mechanism of RV involves the deposition of circulating immune complexes, particularly IgG rheumatoid factor (RF) and other autoantibodies, into the walls of small- and medium-sized vessels. This immune complex deposition activates the complement system, leading to inflammation, endothelial injury, and damage to the vessel wall." }
  ]

-- autoimmune_lymphadenopathy: no sound quote, no statement.

-- centralPain_arthralgia: no sound quote, no statement.

-- jakStat_crp: no sound quote, no statement.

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

-- cytokines_jointStiffness: no sound quote, no statement.

-- cytokines_weightLoss: no sound quote, no statement.

-- cytokines_fever: no sound quote, no statement.

-- cytokines_esr: no sound quote, no statement.

-- autoimmune_polyarthritis: no sound quote, no statement.

-- autoimmune_synovitis: no sound quote, no statement.

-- synovium_ipErosions: no sound quote, no statement.

-- synovium_tenosynovitis: no sound quote, no statement.

-- synovium_osteolysis: no sound quote, no statement.

-- destruction_limitedMobility: no sound quote, no statement.

-- bCells_nodule: no sound quote, no statement.

-- bCells_neutropenia: no sound quote, no statement.

end BioLean.Diseases.RheumatoidArthritis
