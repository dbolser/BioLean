import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/adrenoleukodystrophy/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

-- st_adrenomyeloneuropathySpinalCordAxonopathy_neurogenicBladder: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_visualLoss: no sound quote, no statement.

def st_inflammatoryCerebralDemyelination_behavioralAbnormality : Statement where
  id := "st_inflammatoryCerebralDemyelination_behavioralAbnormality"
  text := "inflammatory cerebral demyelination raises atypical behavior"
  claim := .effect s_inflammatoryCerebralDemyelination .pos (.phenotype p_behavioralAbnormality)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "This score correlates well with neurologic symptoms when the demyelinating lesions involve the parieto-occipital white matter. However, lesions in the frontal white matter can produce severe symptoms (especially behavioral), while the Loes score is still low." }
  ]

def st_inflammatoryCerebralDemyelination_dementia : Statement where
  id := "st_inflammatoryCerebralDemyelination_dementia"
  text := "inflammatory cerebral demyelination raises dementia"
  claim := .effect s_inflammatoryCerebralDemyelination .pos (.phenotype p_dementia)
  evidence := [
    { pmid := 24020038, year := 2013, kind := .observational, polarity := .supports, note := "The classic form, childhood cerebral ALD, onsets in childhood between the ages of 4 and 6, with rapidly progressive cerebral demyelination leading to spastic tetraparesis, dementia, seizure, visual and auditory dysfunction, although the clinical features may also become manifest in adolescence or adulthood." },
    { pmid := 30467211, year := 2019, kind := .review, polarity := .supports, note := "CALD usually only affects men and presents with rapidly progressive inflammatory demyelination in the brain, leading to rapid cognitive and neurological decline, dementia, ataxia, seizures and death." }
  ]

-- st_adrenocorticalDysfunction_adrenocorticalAbnormality: no sound quote, no statement.

-- st_adrenocorticalDysfunction_abnormalSkinPigmentation: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_spasticity : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_spasticity"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises spasticity"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 32752260, year := 2020, kind := .review, polarity := .supports, note := "Adrenomyeloneuropathy is the most common phenotype, with spinal cord disease leading to chronic progressive spasticity, neuropathy, and incontinence [31,32]." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_spasticParaplegia: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_hemiparesis: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_spasticGait: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_progressiveMyelopathy: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_paraparesis: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_abnormalPeriventricularWhiteMatterMorphology: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_bowelIncontinence : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_bowelIncontinence"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises bowel incontinence"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_bowelIncontinence)
  evidence := [
    { pmid := 41373793, year := 2025, kind := .review, polarity := .supports, note := "Adrenomyeloneuropathy (AMN) is characterized by dying-back axonopathy, leading to a range of neurological manifestations. These include chronic pain, spastic paraparesis, bladder and bowel incontinence, and sexual dysfunction." }
  ]

def st_adrenocorticalDysfunction_increasedCirculatingACTHLevel : Statement where
  id := "st_adrenocorticalDysfunction_increasedCirculatingACTHLevel"
  text := "adrenocortical dysfunction raises increased circulating acth level"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_increasedCirculatingACTHLevel)
  evidence := [
    { pmid := 34489864, year := 2021, kind := .review, polarity := .supports, note := "Primary adrenal insufficiency (PAI) is characterized by adrenal failure, leading to insufficient cortisol secretion and increased ACTH levels (118)." },
    { pmid := 42082491, year := 2026, kind := .observational, polarity := .supports, note := "Of course, NH600001 may also have a very weak, transient adrenocortical suppression, which triggers a feedback plasma ACTH increase, and this suppression is then overcome." },
    { pmid := 42898843, year := 2026, kind := .observational, polarity := .supports, note := "Biochemically, primary adrenal insufficiency is characterised by elevated serum ACTH due to loss of negative feedback, whereas secondary adrenal insufficiency demonstrates inappropriately low or suppressed serum ACTH levels; both will present with low serum cortisol levels [15]." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_atrophyOfTheSpinalCord: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_diffuseDemyelinationOfTheCerebralWhiteMatter: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_cerebralDysmyelination: no sound quote, no statement.

def st_adrenocorticalDysfunction_decreasedCirculatingCortisolLevel : Statement where
  id := "st_adrenocorticalDysfunction_decreasedCirculatingCortisolLevel"
  text := "adrenocortical dysfunction raises decreased circulating cortisol level"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_decreasedCirculatingCortisolLevel)
  evidence := [
    { pmid := 40428412, year := 2025, kind := .review, polarity := .supports, note := "Over time, this chronic accumulation is thought to trigger apoptosis and adrenal cortex shrinkage, leading to markedly decreased cortisol production [423]." }
  ]

def st_adrenocorticalDysfunction_primaryAdrenalInsufficiency : Statement where
  id := "st_adrenocorticalDysfunction_primaryAdrenalInsufficiency"
  text := "adrenocortical dysfunction raises primary adrenal insufficiency"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_primaryAdrenalInsufficiency)
  evidence := [
    { pmid := 42996728, year := 2026, kind := .review, polarity := .supports, note := "Etiologically, AI is classified into primary AI (PAI), resulting from intrinsic adrenal dysfunction, and secondary AI (SAI), arising from hypothalamic-pituitary impairment (1)." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "In certain leukodystrophies, involvement of the adrenal cortex may lead to the development of primary adrenal insufficiency and consequent cortisol deficiency." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_peripheralNeuropathy: no sound quote, no statement.

def st_veryLongChainFattyAcidAccumulation_peripheralNeuropathy : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_peripheralNeuropathy"
  text := "very long-chain fatty acid accumulation raises peripheral neuropathy"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 31909500, year := 2020, kind := .review, polarity := .supports, note := "In the peripheral nerves of the Abcd1 mouse, Kleinecke demonstrated lysosomal storage and increased VLCFA in gangliosides of lipid rafts causing altered axonal Kv1 channels in Schwann cells leading to peripheral neuropathy which was age dependent (Islinger et al., 2018; Kleinecke et al., 2017)." }
  ]

-- st_adrenocorticalDysfunction_abnormalityOfAdrenalPhysiology: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_impairedContinence : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_impairedContinence"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises impaired continence"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_impairedContinence)
  evidence := [
    { pmid := 32752260, year := 2020, kind := .review, polarity := .supports, note := "Adrenomyeloneuropathy is the most common phenotype, with spinal cord disease leading to chronic progressive spasticity, neuropathy, and incontinence [31,32]." }
  ]

-- st_inflammatoryCerebralDemyelination_cognitiveImpairment: no sound quote, no statement.

-- st_adrenocorticalDysfunction_lipHyperpigmentation: no sound quote, no statement.

end BioLean.Diseases.Adrenoleukodystrophy
