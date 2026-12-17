import BioLean
import BioLean.Lib.Diseases.CoronaryArteryDisease

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/coronary_artery_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CoronaryArteryDisease

-- st_endothelialDysfunction_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

def st_coronaryEndothelialInjuryAndSubendothelialLDLRetention_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "st_coronaryEndothelialInjuryAndSubendothelialLDLRetention_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "coronary endothelial injury and subendothelial ldl retention raises monocyte recruitment and macrophage foam cell formation"
  claim := .effect s_coronaryEndothelialInjuryAndSubendothelialLDLRetention .pos (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 26844337, year := 2000, kind := .review, polarity := .supports, note := "Arterial injury causes endothelial dysfunction promoting modification of apoB containing lipoproteins and infiltration of monocytes into the subendothelial space. Internalization of the apoB containing lipoproteins by macrophages promotes foam cell formation, which is the hallmark of the fatty streak phase of atherosclerosis." },
    { pmid := 32872570, year := 2020, kind := .review, polarity := .supports, note := "At early stages of atherosclerosis, circulating LDL binds to matrix proteoglycans where their oxidation is favored, giving rise to highly pro-inflammatory particles that stimulate the expression of several adhesion molecules by endothelial cells [242,248]. This promotes selective binding of leukocytes and their transmigration into the vascular wall along with recruitment and activation of circulating monocytes that differentiate into macrophages." },
    { pmid := 42801207, year := 2026, kind := .review, polarity := .supports, note := "Atheroprone hemodynamics promote endothelial activation and a permissive adhesion landscape, while retained lipoproteins and inflammatory mediators establish chemokine gradients that recruit circulating monocytes and other leukocytes." },
    { pmid := 42989985, year := 2026, kind := .review, polarity := .supports, note := "Lp(a) penetrates the endothelial barrier and undergoes oxidative modification, triggering endothelial dysfunction, which is characterized by inflammation, oxidative stress and impaired nitric oxide bioavailability. These disruptions promote monocyte recruitment, foam cell formation and atherosclerosis development." }
  ]

def st_monocyteRecruitmentAndMacrophageFoamCellFormation_atheroscleroticPlaqueFormation : Statement where
  id := "st_monocyteRecruitmentAndMacrophageFoamCellFormation_atheroscleroticPlaqueFormation"
  text := "monocyte recruitment and macrophage foam cell formation raises atherosclerotic plaque formation"
  claim := .effect s_monocyteRecruitmentAndMacrophageFoamCellFormation .pos (.phenotype s_atheroscleroticPlaqueFormation)
  evidence := [
    { pmid := 29158945, year := 2017, kind := .review, polarity := .supports, note := "It is generally thought that the disease initiation involves activation of endothelial cells to express chemotactic factors and cell adhesion molecules that mediate recruitment of blood monocytes into the arterial intima, where they differentiate into macrophages and, following uptake of LDL particles, eventually become lipid-laden foam cells involved in atherosclerotic plaque formation." },
    { pmid := 42835684, year := 2026, kind := .review, polarity := .supports, note := "Once infiltrated, these immune cells propagate local inflammation, release cytokines, and contribute to the formation of foam cells, thereby accelerating plaque development (55)." }
  ]

-- st_atheroscleroticPlaqueFormation_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

def st_advancedAtheromaWithNecroticCoreAndFibrousCap_plaqueRuptureAndThrombosis : Statement where
  id := "st_advancedAtheromaWithNecroticCoreAndFibrousCap_plaqueRuptureAndThrombosis"
  text := "advanced atheroma with necrotic core and fibrous cap raises plaque rupture and thrombosis"
  claim := .effect s_advancedAtheromaWithNecroticCoreAndFibrousCap .pos (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 24902970, year := 2014, kind := .review, polarity := .supports, note := "Most often, the culprit morphology is plaque rupture with exposure of highly thrombogenic, red cell-rich necrotic core material. The permissive structural requirement for this to occur is an extremely thin fibrous cap, and thus, ruptures occur mainly among lesions defined as thin-cap fibroatheromas." }
  ]

-- st_advancedAtheromaWithNecroticCoreAndFibrousCap_anginaPectoris: no sound quote, no statement.

-- st_advancedAtheromaWithNecroticCoreAndFibrousCap_dyspneaOnExertion: no sound quote, no statement.

def st_plaqueRuptureAndThrombosis_myocardialInfarction : Statement where
  id := "st_plaqueRuptureAndThrombosis_myocardialInfarction"
  text := "plaque rupture and thrombosis raises myocardial infarction"
  claim := .effect s_plaqueRuptureAndThrombosis .pos (.phenotype p_myocardialInfarction)
  evidence := [
    { pmid := 42934820, year := 2026, kind := .observational, polarity := .supports, note := "The underlying pathophysiology of STEMI involves the rupture of a vulnerable atherosclerotic plaque, typically resulting in thrombus formation and acute occlusion of a coronary artery, leading to myocardial ischemia and infarction." },
    { pmid := 43163701, year := 2026, kind := .observational, polarity := .supports, note := "Intracoronary thrombus forms within the coronary lumen, typically on a substrate of plaque erosion or rupture, and produces myocardial infarction." }
  ]

end BioLean.Diseases.CoronaryArteryDisease
