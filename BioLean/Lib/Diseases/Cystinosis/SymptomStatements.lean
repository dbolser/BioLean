import BioLean
import BioLean.Lib.Diseases.Cystinosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystinosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Cystinosis

-- st_extrarenalTissueCystineAccumulation_maleHypogonadism: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_polyuria: no sound quote, no statement.

-- st_progressiveKidneyFailure_polyuria: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_proximalTubulopathy: no sound quote, no statement.

-- st_progressiveKidneyFailure_proximalTubulopathy: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_abnormalCorneaMorphology: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_cornealCrystals: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_blindness: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_hematuria: no sound quote, no statement.

-- st_progressiveKidneyFailure_hematuria: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_diabetesMellitus: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_growthAbnormality: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_growthAbnormality: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_failureToThriveInInfancy: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_acidosis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_acidosis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_abnormalTubulointerstitialMorphology: no sound quote, no statement.

-- st_progressiveKidneyFailure_abnormalTubulointerstitialMorphology: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_generalizedAminoaciduria: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_abnormalityOfThyroidPhysiology: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_abnormalCirculatingElectrolyteConcentration: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_lowMolecularWeightProteinuria: no sound quote, no statement.

def st_electrolyteWastingRicketsAndGrowthFailure_elevatedCirculatingAlkalinePhosphataseConcentration : Statement where
  id := "st_electrolyteWastingRicketsAndGrowthFailure_elevatedCirculatingAlkalinePhosphataseConcentration"
  text := "electrolyte wasting, rickets, and growth failure raises elevated circulating alkaline phosphatase concentration"
  claim := .effect s_electrolyteWastingRicketsAndGrowthFailure .pos (.phenotype p_elevatedCirculatingAlkalinePhosphataseConcentration)
  evidence := [
    { pmid := 42647288, year := 2026, kind := .observational, polarity := .supports, note := "The extensive skeletal remodeling driven by chronic phosphate wasting triggers a robust osteoblast response, which explains the isolated elevation of serum alkaline phosphatase observed upon her admission." }
  ]

-- st_progressiveKidneyFailure_stage5ChronicKidneyDisease: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_stage5ChronicKidneyDisease: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_episodicMetabolicAcidosis: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_hypophosphatemicRickets: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_hyperchloremicMetabolicAcidosis: no sound quote, no statement.

-- st_cornealCystineCrystalDeposition_reducedVisualAcuity: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_medullaryNephrocalcinosis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_medullaryNephrocalcinosis: no sound quote, no statement.

-- st_progressiveKidneyFailure_medullaryNephrocalcinosis: no sound quote, no statement.

-- st_extrarenalTissueCystineAccumulation_oralMotorHypotonia: no sound quote, no statement.

-- st_electrolyteWastingRicketsAndGrowthFailure_cystineNephrolithiasis: no sound quote, no statement.

-- st_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome_cystineNephrolithiasis: no sound quote, no statement.

-- st_progressiveKidneyFailure_cystineNephrolithiasis: no sound quote, no statement.

end BioLean.Diseases.Cystinosis
