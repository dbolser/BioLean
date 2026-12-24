import BioLean
import BioLean.Lib.Diseases.Phenylketonuria.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/phenylketonuria/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Phenylketonuria

def st_impairedMelaninBiosynthesis_blueIrides : Statement where
  id := "st_impairedMelaninBiosynthesis_blueIrides"
  text := "impaired melanin biosynthesis raises blue irides"
  claim := .effect s_impairedMelaninBiosynthesis .pos (.phenotype p_blueIrides)
  evidence := [
    { pmid := 33790381, year := 2021, kind := .mechanistic, polarity := .supports, note := "Patients have fair skin, blond hair, and blue eyes, while their unaffected parents and siblings have pigmented skin, hair and brown eyes41. This hypopigmentation has been attributed to lack of melanin production." },
    { pmid := 29083759, year := 2025, kind := .review, polarity := .supports, note := "As a result, individuals with phenylketonuria often exhibit fair skin, light hair, and blue eyes due to impaired melanin production." }
  ]

-- st_neurocognitiveDysfunction_aggressiveBehavior: no sound quote, no statement.

-- st_neurocognitiveDysfunction_compulsiveBehaviors: no sound quote, no statement.

-- st_neurocognitiveDysfunction_selfMutilation: no sound quote, no statement.

-- st_neurocognitiveDysfunction_hyperactivity: no sound quote, no statement.

def st_brainPhenylalanineToxicity_hyperactivity : Statement where
  id := "st_brainPhenylalanineToxicity_hyperactivity"
  text := "brain phenylalanine toxicity raises hyperactivity"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype p_hyperactivity)
  evidence := [
    { pmid := 42353313, year := 2026, kind := .observational, polarity := .supports, note := "Elevated concentrations of phenylalanine in the blood and in the brain lead to activation of minor metabolic routes, which results in damage to the central nervous system, global developmental delay, attention deficits, and hyperactivity [3]." }
  ]

def st_whiteMatterAndSubcorticalStructuralInjury_hyperreflexia : Statement where
  id := "st_whiteMatterAndSubcorticalStructuralInjury_hyperreflexia"
  text := "white matter and subcortical structural injury raises hyperreflexia"
  claim := .effect s_whiteMatterAndSubcorticalStructuralInjury .pos (.phenotype p_hyperreflexia)
  evidence := [
    { pmid := 38524039, year := 2024, kind := .observational, polarity := .supports, note := "The clinical spectrum of cocaine-induced toxic leukoencephalopathy presentation varies widely with various symptoms ranging from confusion, ataxia, inattention, hyperreflexia, psychomotor retardation, stupor, spasticity, weakness, hemiparesis, headache, fever, delirium or coma due to its particular involvement of white matter tracts [1-5]." },
    { pmid := 41443861, year := 2026, kind := .observational, polarity := .supports, note := "In our case, the transient rigidity and hyperreflexia observed in the acute phase may be explained by disruption of corticospinal and frontal-subcortical motor circuits due to diffuse white-matter hyperintensities and frontal hypoperfusion on SPECT." },
    { pmid := 42538472, year := 2026, kind := .review, polarity := .supports, note := "Beyond cognitive decline, widespread damage to white matter, including the corticospinal tract, is likely to clinically manifest with upper motor neuron signs (UMN), such as spasticity and hyperreflexia." }
  ]

def st_impairedMelaninBiosynthesis_fairHair : Statement where
  id := "st_impairedMelaninBiosynthesis_fairHair"
  text := "impaired melanin biosynthesis raises fair hair"
  claim := .effect s_impairedMelaninBiosynthesis .pos (.phenotype p_fairHair)
  evidence := [
    { pmid := 24023426, year := 2013, kind := .review, polarity := .supports, note := "The deficient melanin synthesis in infants with phenylketonuria results in very fair skin and hair." },
    { pmid := 35854334, year := 2022, kind := .review, polarity := .supports, note := "Because Tyr is a precursor of neurotransmitters in the brain's prefrontal cortex, Tyr deficiencies have been associated with cognitive dysfunction and ADHD in PKU patients [42, 59] and with decreased melanin synthesis, which contributes to light skin and hair [60]." },
    { pmid := 29083759, year := 2025, kind := .review, polarity := .supports, note := "As a result, individuals with phenylketonuria often exhibit fair skin, light hair, and blue eyes due to impaired melanin production." }
  ]

-- st_brainPhenylalanineToxicity_cerebralCalcification: no sound quote, no statement.

-- st_hyperphenylalaninemia_phenylpyruvicAcidemia: no sound quote, no statement.

def st_hepaticPAHEnzymeDeficiency_phenylpyruvicAcidemia : Statement where
  id := "st_hepaticPAHEnzymeDeficiency_phenylpyruvicAcidemia"
  text := "hepatic pah enzyme deficiency raises phenylpyruvic acidemia"
  claim := .effect s_hepaticPAHEnzymeDeficiency .pos (.phenotype p_phenylpyruvicAcidemia)
  evidence := [
    { pmid := 36397260, year := 2023, kind := .review, polarity := .supports, note := "Furthermore, the absence or insufficiency of PAH enzymes secreted by the liver makes affected patients unable to metabolize Phe, an essential amino acid. It also leads to increased phenylpyruvic acid, phenylacetic acid, and phenyllactic acid levels as a result of Phe and transamination in the blood and brain tissue [13,17,21,26]." }
  ]

def st_biallelicPAHPathogenicVariantBurden_reducedPhenylalanineHydroxylaseLevel : Statement where
  id := "st_biallelicPAHPathogenicVariantBurden_reducedPhenylalanineHydroxylaseLevel"
  text := "biallelic pah pathogenic variant burden raises reduced phenylalanine hydroxylase level"
  claim := .effect s_biallelicPAHPathogenicVariantBurden .pos (.phenotype p_reducedPhenylalanineHydroxylaseLevel)
  evidence := [
    { pmid := 32679806, year := 2020, kind := .review, polarity := .supports, note := "Diseases such as phenylketonuria (PKU) and hereditary tyrosinemia-I (HT1) are caused due to mutations in PAH and FAH gene, resulting in reduced protein stability, misfolding, accelerated degradation, and deficiency in functional proteins." },
    { pmid := 35987969, year := 2022, kind := .inVitro, polarity := .supports, note := "Moreover, the misfolding-associated mutation in PAH acts as a trigger for rapid protein degradation, leading to insufficient availability of cellular PAH10,18,37,38." },
    { pmid := 42497073, year := 2026, kind := .other, polarity := .supports, note := "PKU is associated with pathogenic variants in PAH, mostly causing misfolding and instability, leading to decreased levels of PAH protein and activity." }
  ]

-- st_neurocognitiveDysfunction_attentionDeficitHyperactivityDisorder: no sound quote, no statement.

-- st_reducedDopamineBiosynthesis_attentionDeficitHyperactivityDisorder: no sound quote, no statement.

-- st_brainPhenylalanineToxicity_attentionDeficitHyperactivityDisorder: no sound quote, no statement.

def st_impairedMelaninBiosynthesis_generalizedHypopigmentation : Statement where
  id := "st_impairedMelaninBiosynthesis_generalizedHypopigmentation"
  text := "impaired melanin biosynthesis raises generalized hypopigmentation"
  claim := .effect s_impairedMelaninBiosynthesis .pos (.phenotype p_generalizedHypopigmentation)
  evidence := [
    { pmid := 42845200, year := 2026, kind := .review, polarity := .supports, note := "Phenylketonuria102, homocystinuria103, Menkes disease104, histidinemia105, and tyrosinemia type II106 are known to manifest with generalized hypopigmentation due to their respective metabolic interference with melanogenesis." }
  ]

def st_neurocognitiveDysfunction_severeIntellectualDisability : Statement where
  id := "st_neurocognitiveDysfunction_severeIntellectualDisability"
  text := "neurocognitive dysfunction raises severe intellectual disability"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_severeIntellectualDisability)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction. If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }
  ]

def st_brainPhenylalanineToxicity_severeIntellectualDisability : Statement where
  id := "st_brainPhenylalanineToxicity_severeIntellectualDisability"
  text := "brain phenylalanine toxicity raises severe intellectual disability"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype p_severeIntellectualDisability)
  evidence := [
    { pmid := 29025426, year := 2017, kind := .review, polarity := .supports, note := "If left untreated, PKU results in increased phenylalanine concentrations in blood and brain, which cause severe intellectual disability, epilepsy and behavioural problems." },
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction. If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." },
    { pmid := 35327772, year := 2022, kind := .observational, polarity := .supports, note := "If PKU is not detected during the first week after birth or left untreated, Phe will accumulate in the blood and brain, leading to severe intellectual disability, psychological and behavioral problems, epilepsy, eczema, and light pigmentation of the hair and skin [4]." },
    { pmid := 41214739, year := 2025, kind := .other, polarity := .supports, note := "In untreated PKU, elevated phenylalanine levels in blood and brain cause severe intellectual disability, epilepsy, and behavioural problems." }
  ]

def st_hyperphenylalaninemia_elevatedUrinaryPhenylpyruvicAcidLevel : Statement where
  id := "st_hyperphenylalaninemia_elevatedUrinaryPhenylpyruvicAcidLevel"
  text := "hyperphenylalaninemia raises elevated urinary phenylpyruvic acid level"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype p_elevatedUrinaryPhenylpyruvicAcidLevel)
  evidence := [
    { pmid := 35854334, year := 2022, kind := .review, polarity := .supports, note := "In untreated patients with PKU, blood Phe concentrations significantly increase, resulting in phenylpyruvic acid excreted in the urine." },
    { pmid := 41228482, year := 2025, kind := .observational, polarity := .supports, note := "In PKU, excess Phe is diverted to form phenylketone bodies (e.g., phenylpyruvate), which are excreted in the urine [2,3]." },
    { pmid := 41464651, year := 2025, kind := .review, polarity := .supports, note := "In PKU, accumulated Phe is converted to phenylpyruvic acid and phenyllactic acid, which are excreted in the urine." }
  ]

-- st_hyperphenylalaninemia_increasedLevelOfHippuricAcidInUrine: no sound quote, no statement.

-- st_hyperphenylalaninemia_elevatedUrinaryGammaGlutamylphenylalanineLevel: no sound quote, no statement.

def st_hyperphenylalaninemia_psychosis : Statement where
  id := "st_hyperphenylalaninemia_psychosis"
  text := "hyperphenylalaninemia raises psychosis"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype p_psychosis)
  evidence := [
    { pmid := 40129777, year := 2025, kind := .observational, polarity := .supports, note := "Persistently high phenylalanine levels from untreated PKU lead to profound neuropsychiatric disturbances, including behavioral issues, aggression, and severe psychiatric conditions such as psychosis and depression." },
    { pmid := 42024169, year := 2026, kind := .observational, polarity := .supports, note := "They also show more psychosis, reduced activity, and wandering behavior, possibly due to lower IQ and brain injury from prolonged high Phe levels [23]." }
  ]

def st_hyperphenylalaninemia_aggressiveBehavior : Statement where
  id := "st_hyperphenylalaninemia_aggressiveBehavior"
  text := "hyperphenylalaninemia raises aggressive behavior"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype p_aggressiveBehavior)
  evidence := [
    { pmid := 40129777, year := 2025, kind := .observational, polarity := .supports, note := "Persistently high phenylalanine levels from untreated PKU lead to profound neuropsychiatric disturbances, including behavioral issues, aggression, and severe psychiatric conditions such as psychosis and depression." },
    { pmid := 41228482, year := 2025, kind := .observational, polarity := .supports, note := "High blood Phe can lead to a range of neurological symptoms including intellectual disability, hyperactivity, autistic-like behaviours, seizures, movement abnormalities, and aggression [4]." }
  ]

def st_hyperphenylalaninemia_irritability : Statement where
  id := "st_hyperphenylalaninemia_irritability"
  text := "hyperphenylalaninemia raises irritability"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype p_irritability)
  evidence := [
    { pmid := 31551819, year := 2019, kind := .review, polarity := .supports, note := "High Phe levels may in some cases result in irritability, impacting on adaptive social skills." },
    { pmid := 39484072, year := 2024, kind := .observational, polarity := .supports, note := "When adults with PKU have elevated Phe levels due to poor dietary management or non-compliance, they can experience cognitive and psychological issues that may include irritability, mood swings, anxiety, depression, difficulty in concentration and fatigue [7]." },
    { pmid := 41228482, year := 2025, kind := .observational, polarity := .supports, note := "Moreover, there may be inadequate disease-related knowledge and low awareness of how high blood Phe levels may contribute to symptoms such as fatigue, irritability, or headaches." },
    { pmid := 30570999, year := 2026, kind := .review, polarity := .supports, note := "Affected newborns typically appear normal at birth; however, without treatment, progressive manifestations emerge over the first months of life and may include a musty odor of the skin or urine, irritability, tremors, seizures, microcephaly, and neurocognitive impairment. These neurological and developmental features reflect the developing brain's vulnerability to sustained hyperphenylalaninemia (HPA)." }
  ]

-- st_hyperphenylalaninemia_hyperreflexia: no sound quote, no statement.

-- st_hyperphenylalaninemia_scleroderma: no sound quote, no statement.

def st_reducedSerotoninBiosynthesis_compulsiveBehaviors : Statement where
  id := "st_reducedSerotoninBiosynthesis_compulsiveBehaviors"
  text := "serotonin biosynthetic process lowers compulsive behaviors"
  claim := .effect s_reducedSerotoninBiosynthesis .neg (.phenotype p_compulsiveBehaviors)
  evidence := [
    { pmid := 28280881, year := 2017, kind := .mechanistic, polarity := .supports, note := "Mice lacking the gene encoding brain tryptophan hydroxylase 2 (Tph2−/−), the initial and rate-limiting enzyme in 5-HT synthesis, showed intense impulsive and compulsive behaviours to include extreme aggression (Angoa-Pérez et al. 2012)." },
    { pmid := 40888014, year := 2025, kind := .review, polarity := .supports, note := "An initial deficiency in serotonin synthesis may affect extensive brain regions, contributing to mood alterations, impaired social interaction, sleep disturbances, aggression, and obsessive-compulsive behaviors reported in ASD [64–66]." },
    { pmid := 42151641, year := 2026, kind := .review, polarity := .supports, note := "In contrast to transporter-related alterations, experimental models demonstrate that direct depletion of brain serotonin is sufficient to induce ASD-like phenotypes, as Tph2 knockout mice, which lack central serotonin synthesis, exhibit deficits in social interaction and communication, increased repetitive and compulsive behaviors, delayed developmental milestones, and reduced neonatal preference for maternal scent (Kane et al., 2012)." }
  ]

-- st_reducedSerotoninBiosynthesis_selfMutilation: no sound quote, no statement.

end BioLean.Diseases.Phenylketonuria
