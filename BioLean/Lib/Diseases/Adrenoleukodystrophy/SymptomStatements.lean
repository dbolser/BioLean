import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/adrenoleukodystrophy/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

-- st_inflammatoryCerebralDemyelination_visualLoss: no sound quote, no statement.

def st_inflammatoryCerebralDemyelination_behavioralAbnormality : Statement where
  id := "st_inflammatoryCerebralDemyelination_behavioralAbnormality"
  text := "inflammatory cerebral demyelination raises atypical behavior"
  claim := .effect s_inflammatoryCerebralDemyelination .pos (.phenotype p_behavioralAbnormality)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "This score correlates well with neurologic symptoms when the demyelinating lesions involve the parieto-occipital white matter. However, lesions in the frontal white matter can produce severe symptoms (especially behavioral), while the Loes score is still low." }
  ]

-- st_adrenocorticalDysfunction_adrenocorticalAbnormality: no sound quote, no statement.

-- st_adrenocorticalDysfunction_abnormalSkinPigmentation: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_spasticity: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_spasticParaplegia: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_progressiveMyelopathy: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_abnormalPeriventricularWhiteMatterMorphology: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_diffuseDemyelinationOfTheCerebralWhiteMatter: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_cerebralDysmyelination: no sound quote, no statement.

-- st_adrenocorticalDysfunction_primaryAdrenalInsufficiency: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_peripheralNeuropathy: no sound quote, no statement.

def st_veryLongChainFattyAcidAccumulation_peripheralNeuropathy : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_peripheralNeuropathy"
  text := "very long-chain fatty acid accumulation raises peripheral neuropathy"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 31909500, year := 2020, kind := .review, polarity := .supports, note := "In the peripheral nerves of the Abcd1 mouse, Kleinecke demonstrated lysosomal storage and increased VLCFA in gangliosides of lipid rafts causing altered axonal Kv1 channels in Schwann cells leading to peripheral neuropathy which was age dependent (Islinger et al., 2018; Kleinecke et al., 2017)." }
  ]

-- st_adrenocorticalDysfunction_abnormalityOfAdrenalPhysiology: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_impairedContinence: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_cognitiveImpairment: no sound quote, no statement.

-- st_adrenocorticalDysfunction_lipHyperpigmentation: no sound quote, no statement.

end BioLean.Diseases.Adrenoleukodystrophy
