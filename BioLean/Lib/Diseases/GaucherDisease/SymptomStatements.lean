import BioLean
import BioLean.Lib.Diseases.GaucherDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/gaucher_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.GaucherDisease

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

end BioLean.Diseases.GaucherDisease
