import BioLean
import BioLean.Lib.Diseases.GaucherDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/gaucher_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.GaucherDisease

def st_thrombocytopenia_gingivalBleeding : Statement where
  id := "st_thrombocytopenia_gingivalBleeding"
  text := "thrombocytopenia raises gingival bleeding"
  claim := .effect p_thrombocytopenia .pos (.phenotype p_gingivalBleeding)
  evidence := [
    { pmid := 27182231, year := 2016, kind := .observational, polarity := .supports, note := "Overactivity of the enlarged spleen may result in an increased tendancy for bleeding, epistaxis, mouth or gum bleeding due to decreased platelets, or fatigue related to anaemia." },
    { pmid := 41226098, year := 2025, kind := .review, polarity := .supports, note := "Nosebleeds, gingival bleeding, prolonged menstrual bleeding, and a tendency to bruise easily are a consequence of thrombocytopenia, which occurs in virtually all patients; anemia is less common (in 20–50% of patients); leukopenia is the least common [18]." }
  ]

-- st_neuronalGlycosphingolipidAccumulation_microcephaly: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_microcephaly: no sound quote, no statement.

-- st_gba1AssociatedAlphaSynucleinProteostasis_microcephaly: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_abnormalityOfTheEye: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_esotropia: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_supranuclearGazePalsy: no sound quote, no statement.

-- st_boneRemodelingImbalance_abnormalityOfTheSkeletalSystem: no sound quote, no statement.

def st_neuronalDysfunctionAndLoss_spasticity_2 : Statement where
  id := "st_neuronalDysfunctionAndLoss_spasticity_2"
  text := "neuronal dysfunction and loss raises spasticity"
  claim := .effect s_neuronalDysfunctionAndLoss .pos (.phenotype p_spasticity_2)
  evidence := [
    { pmid := 22647656, year := 2012, kind := .review, polarity := .supports, note := "These diseases predominantly occur in the pediatric population, and the resulting neurodegeneration produces psychomotor retardation and myoclonus due to diffuse and progressive involvement of neurons, or weakness and spasticity due to involvement of white matter tracts." },
    { pmid := 39525762, year := 2024, kind := .review, polarity := .supports, note := "Muscle weakness, hypotonia, and spasticity are common features observed in many LSDs, resulting from the progressive degeneration of motor neurons and muscle fibers21." }
  ]

-- st_neuronalDysfunctionAndLoss_hypertonia: no sound quote, no statement.

-- st_visceralReticuloendothelialInfiltration_hepatosplenomegaly: no sound quote, no statement.

-- st_visceralReticuloendothelialInfiltration_nonimmuneHydropsFetalis: no sound quote, no statement.

-- st_glucocerebrosidaseDeficiency_nonimmuneHydropsFetalis: no sound quote, no statement.

def st_splenicSequestration_decreasedTotalLeukocyteCount : Statement where
  id := "st_splenicSequestration_decreasedTotalLeukocyteCount"
  text := "splenic sequestration raises decreased total leukocyte count"
  claim := .effect s_splenicSequestration .pos (.phenotype p_decreasedTotalLeukocyteCount)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Anemia is less common (56% of cases) and moderate, with hemoglobin levels rarely found to be less than 9 g/dL; leukopenia is rare. Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 32293205, year := 2020, kind := .review, polarity := .supports, note := "Hematologic abnormalities (i.e., leukopenia, lymphopenia, anemia, thrombocytopenia, and/or pancytopenia) are manifestations of sarcoidosis that raise the possibility of bone marrow involvement, although this is not the most common cause of such abnormalities. Splenomegaly with sequestration may be a more common cause of hematologic abnormalities." },
    { pmid := 42558364, year := 2026, kind := .review, polarity := .supports, note := "Hypersplenism represents an underrecognized but clinically significant contributor to cytopenias in WAS, driven by excessive splenic sequestration and destruction of blood cells. This process can exacerbate thrombocytopenia, anemia, and leukopenia independently of bone marrow function, thereby compounding the hematologic burden of the disease (97)." }
  ]

def st_boneMarrowInfiltration_decreasedTotalLeukocyteCount : Statement where
  id := "st_boneMarrowInfiltration_decreasedTotalLeukocyteCount"
  text := "hemopoiesis lowers decreased total leukocyte count"
  claim := .effect s_boneMarrowInfiltration .neg (.phenotype p_decreasedTotalLeukocyteCount)
  evidence := [
    { pmid := 28218669, year := 2017, kind := .review, polarity := .supports, note := "Anemia is less common (56% of cases) and moderate, with hemoglobin levels rarely found to be less than 9 g/dL; leukopenia is rare. Cases of GD without thrombocytopenia are observed. These cytopenias are attributed to splenic sequestration and bone marrow infiltration, but a direct impact of the enzyme deficiency on immature hematopoietic cells has also been described [26,129]." },
    { pmid := 42291732, year := 2026, kind := .review, polarity := .supports, note := "The infiltration of Gaucher cells in the bone marrow disrupts the normal hematopoietic microenvironment, leading to impaired hematopoiesis and clinically manifesting as anemia, thrombocytopenia, and leukopenia (Özdemir and Gündüz, 2022)." }
  ]

def st_macrophageInflammatoryMediatorRelease_decreasedTotalLeukocyteCount : Statement where
  id := "st_macrophageInflammatoryMediatorRelease_decreasedTotalLeukocyteCount"
  text := "macrophage inflammatory mediator release raises decreased total leukocyte count"
  claim := .effect s_macrophageInflammatoryMediatorRelease .pos (.phenotype p_decreasedTotalLeukocyteCount)
  evidence := [
    { pmid := 26345314, year := 2015, kind := .review, polarity := .supports, note := "Accumulation of Gaucher cells can also enhance production of inflammatory cytokines, which cause enlargement of the spleen and liver, destruction of bone, abnormalities of the lungs, and anemia, thrombocytopenia, and leukopenia.3–8" }
  ]

-- st_visceralReticuloendothelialInfiltration_hypersplenism: no sound quote, no statement.

-- st_neuronalGlycosphingolipidAccumulation_cerebralAtrophy: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_cerebralAtrophy: no sound quote, no statement.

-- st_gba1AssociatedAlphaSynucleinProteostasis_cerebralAtrophy: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_bilateralTonicClonicSeizure: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_generalizedMyoclonicSeizure: no sound quote, no statement.

-- st_boneRemodelingImbalance_increasedSusceptibilityToFractures: no sound quote, no statement.

-- st_boneRemodelingImbalance_abnormalBoneStructure: no sound quote, no statement.

-- st_visceralReticuloendothelialInfiltration_decreasedBodyWeight: no sound quote, no statement.

-- st_glucocerebrosidaseDeficiency_cornealOpacity: no sound quote, no statement.

def st_glucocerebrosidaseDeficiency_ichthyosis : Statement where
  id := "st_glucocerebrosidaseDeficiency_ichthyosis"
  text := "glucosylceramidase activity lowers ichthyosis"
  claim := .effect s_glucocerebrosidaseDeficiency .neg (.phenotype p_ichthyosis)
  evidence := [
    { pmid := 41399042, year := 2026, kind := .review, polarity := .supports, note := "In Gaucher disease type 2, for example, deficiency or severely diminished activity of glucocerebrosidase abolishes ceramide generation in the stratum corneum, leading to ichthyosiform skin changes and barrier dysfunction [16]." }
  ]

-- st_impairedSphingolipidCatabolism_ichthyosis: no sound quote, no statement.

-- st_lysolipidReactiveBCellStimulation_increasedCirculatingImmunoglobulinConcentration: no sound quote, no statement.

-- st_neuronalDysfunctionAndLoss_abnormalityOfMovement: no sound quote, no statement.

def st_gaucherCellFormation_elevatedCirculatingAngiotensinConvertingEnzymeConcentration : Statement where
  id := "st_gaucherCellFormation_elevatedCirculatingAngiotensinConvertingEnzymeConcentration"
  text := "gaucher cell formation raises elevated circulating angiotensin-converting enzyme concentration"
  claim := .effect s_gaucherCellFormation .pos (.phenotype p_elevatedCirculatingAngiotensinConvertingEnzymeConcentration)
  evidence := [
    { pmid := 6251722, year := 1980, kind := .observational, polarity := .supports, note := "These results and the demonstrated capability of mononuclear phagocytes for marked induction of this enzyme suggest the possibility that induction of active synthesis of ACE in Gaucher cells may be responsible for the elevated enzyme levels in the serum and spleen of patients with Gaucher's disease." },
    { pmid := 29478818, year := 2018, kind := .observational, polarity := .supports, note := "We show that in patients with Gaucher disease, the dramatically increased levels of ACE originate from activated splenic and/or hepatic macrophages (Gaucher cells), and that both its conformational fingerprint and kinetic characteristics (ZPHL/HHL ratio) differ from controls and from patients with sarcoid granulomas." }
  ]

end BioLean.Diseases.GaucherDisease
