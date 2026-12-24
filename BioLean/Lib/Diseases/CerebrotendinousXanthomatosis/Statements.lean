import BioLean
import BioLean.Lib.Diseases.CerebrotendinousXanthomatosis

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cerebrotendinous_xanthomatosis/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CerebrotendinousXanthomatosis

def st_cyp27a1Sterol27HydroxylaseDeficiency_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis : Statement where
  id := "st_cyp27a1Sterol27HydroxylaseDeficiency_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis"
  text := "cyp27a1 sterol 27-hydroxylase deficiency raises chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis"
  claim := .effect s_cyp27a1Sterol27HydroxylaseDeficiency .pos (.phenotype s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis)
  evidence := [
    { pmid := 42725135, year := 2026, kind := .observational, polarity := .supports, note := "Cerebrotendinous xanthomatosis (CTX; OMIM213700) is a genetic disorder associated with deficiency of the sterol 27‐hydroxylase enzyme (CYP27A1), that is important in bile acid synthesis. The resulting lack of chenodeoxycholic acid (CDCA) in CTX leads to high activation of the cholesterol 7α‐hydroxylase enzyme (CYP7A1), that catalyzes the first step in neutral bile acid synthesis (Figure 1). This results in a high rate of bile acid precursor synthesis, and includes elevation of 7α‐hydroxy‐4‐cholesten‐3‐one (7αC4) and 7α,12α‐dihydroxy‐4‐cholesten‐3‐one (7α12αC4)." }
  ]

-- st_cyp27a1Sterol27HydroxylaseDeficiency_abnormalEnzymeCoenzymeActivity: no sound quote, no statement.

def st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_cholestanolAndBileAlcoholAccumulation : Statement where
  id := "st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_cholestanolAndBileAlcoholAccumulation"
  text := "chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis raises cholestanol and bile alcohol accumulation"
  claim := .effect s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis .pos (.phenotype s_cholestanolAndBileAlcoholAccumulation)
  evidence := [
    { pmid := 41324091, year := 2025, kind := .review, polarity := .supports, note := "CDCA exerts a negative feedback and decreases the formation of cholestanol, a cholesterol metabolite. However, due to reduced CDCA, formation of cholestanol is increased and it deposits in multiple tissues, including eye lenses, tendons, and brain, leading to disease manifestations such as cataract, xanthomas, and progressive neurological dysfunction, including peripheral neuropathy, cognitive impairment, and cerebellar ataxia [1, 2]." },
    { pmid := 41793373, year := 2026, kind := .observational, polarity := .supports, note := "In CTX, the negative feedback loop is absent due to decreased endogenous CDCA levels, resulting in increased production of toxic bile acids and generation of atypical bile acids, bile alcohols and cholestanol." },
    { pmid := 42725135, year := 2026, kind := .observational, polarity := .supports, note := "The resulting lack of chenodeoxycholic acid (CDCA) in CTX leads to high activation of the cholesterol 7α‐hydroxylase enzyme (CYP7A1), that catalyzes the first step in neutral bile acid synthesis (Figure 1). This results in a high rate of bile acid precursor synthesis, and includes elevation of 7α‐hydroxy‐4‐cholesten‐3‐one (7αC4) and 7α,12α‐dihydroxy‐4‐cholesten‐3‐one (7α12αC4). 1 , 2 These precursors are metabolized to form cholestanol and bile alcohols, 2 the accumulation of which is thought to play a role in the progressive pathophysiology of disease." }
  ]

-- st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_chenodeoxycholicAcid: no sound quote, no statement.

def st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_prolongedNeonatalJaundice : Statement where
  id := "st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_prolongedNeonatalJaundice"
  text := "chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis raises prolonged neonatal jaundice"
  claim := .effect s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis .pos (.phenotype p_prolongedNeonatalJaundice)
  evidence := [
    { pmid := 3198770, year := 1988, kind := .observational, polarity := .supports, note := "A new inborn error in bile acid synthesis, manifest in identical infant twins as severe intrahepatic cholestasis, is described involving the delta 4-3-oxosteroid 5 beta-reductase catalyzed conversion of the key intermediates, 7 alpha-hydroxy-4-cholesten-3-one and 7 alpha,12 alpha-dihydroxy-4-cholesten-3-one for chenodeoxycholic and cholic acid synthesis, to the respective 3 alpha-hydroxy-5 beta (H) products." },
    { pmid := 42889787, year := 2026, kind := .observational, polarity := .supports, note := "Congenital bile acid synthesis defects (CBASDs) are rare autosomal recessive inborn errors of metabolism that can manifest as neonatal cholestasis." }
  ]

-- st_cholestanolAndBileAlcoholAccumulation_plasmaAndTissueCholestanol: no sound quote, no statement.

-- st_cholestanolAndBileAlcoholAccumulation_bileAlcoholsAndGlyconjugates: no sound quote, no statement.

-- st_cholestanolAndBileAlcoholAccumulation_sterolDepositionInTendons: no sound quote, no statement.

def st_cholestanolAndBileAlcoholAccumulation_cnsSterolDepositionAndWhiteMatterInjury : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_cnsSterolDepositionAndWhiteMatterInjury"
  text := "cholestanol and bile alcohol accumulation raises cns sterol deposition and white-matter injury"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype s_cnsSterolDepositionAndWhiteMatterInjury)
  evidence := [
    { pmid := 9265653, year := 1997, kind := .inVitro, polarity := .supports, note := "Cholestanol accumulates in patients because of overproduction in the liver as a consequence of a genetic defect in bile acid synthesis (Salem and Grundy, 1973). Consequently, the abnormal sterol deposits in the brain of patients with cerebrotendinuous xanthomatosis are believed to derive from plasma lipoproteins passing through the BBB." },
    { pmid := 41952854, year := 2026, kind := .observational, polarity := .supports, note := "This dysfunction leads to a decrease of chenodeoxycholic acid and an increase in bile acid precursors, including 7α,12α-dihydroxy-4-cholesten-3-one, and derived cholestanol and bile alcohols (1–4). These metabolites deposit diffusely in tissues but are particularly enriched in tendons, the lenses of eyes, and neuronal tissue (1)." }
  ]

def st_cholestanolAndBileAlcoholAccumulation_peripheralNerveInvolvement : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_peripheralNerveInvolvement"
  text := "cholestanol and bile alcohol accumulation lowers transmission of nerve impulse"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .neg (.process s_peripheralNerveInvolvement)
  evidence := [
    { pmid := 39595922, year := 2024, kind := .review, polarity := .supports, note := "Studies suggest that CTX patients often exhibit features of demyelination, possibly related to the toxic effects of cholestanol on Schwann cells, which maintain and produce the myelin sheath." },
    { pmid := 41324091, year := 2025, kind := .review, polarity := .supports, note := "However, due to reduced CDCA, formation of cholestanol is increased and it deposits in multiple tissues, including eye lenses, tendons, and brain, leading to disease manifestations such as cataract, xanthomas, and progressive neurological dysfunction, including peripheral neuropathy, cognitive impairment, and cerebellar ataxia [1, 2]." }
  ]

-- st_cholestanolAndBileAlcoholAccumulation_ocularCholestanolDepositionAndCataractogenesis: no sound quote, no statement.

def st_cholestanolAndBileAlcoholAccumulation_skeletalBoneDensityAndAppendicularInvolvement : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_skeletalBoneDensityAndAppendicularInvolvement"
  text := "cholestanol and bile alcohol accumulation raises skeletal, bone-density, and appendicular involvement"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype s_skeletalBoneDensityAndAppendicularInvolvement)
  evidence := [
    { pmid := 23682184, year := 2013, kind := .review, polarity := .supports, note := "Cholestanol also gets deposited in the bones, leading to early osteoporosis, and the risk of pathological fractures increases manifold.6" }
  ]

def st_cholestanolAndBileAlcoholAccumulation_chronicDiarrhea : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_chronicDiarrhea"
  text := "cholestanol and bile alcohol accumulation raises chronic diarrhea"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_chronicDiarrhea)
  evidence := [
    { pmid := 41793373, year := 2026, kind := .observational, polarity := .supports, note := "In CTX, the negative feedback loop is absent due to decreased endogenous CDCA levels, resulting in increased production of toxic bile acids and generation of atypical bile acids, bile alcohols and cholestanol. This leads to various severe symptoms such as infantile‐onset diarrhea, juvenile cataracts and tendon xanthomas, and adult onset of progressive neurological dysfunction [3]." }
  ]

def st_sterolDepositionInTendons_tendonXanthomatosis : Statement where
  id := "st_sterolDepositionInTendons_tendonXanthomatosis"
  text := "sterol deposition in tendons raises tendon xanthomatosis"
  claim := .effect s_sterolDepositionInTendons .pos (.phenotype p_tendonXanthomatosis)
  evidence := [
    { pmid := 2019602, year := 1991, kind := .observational, polarity := .supports, note := "The sterol storage disorder cerebrotendinous xanthomatosis (CTX) is characterized by abnormal deposition of cholesterol and cholestanol in multiple tissues. Deposition in the central nervous system leads to neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia. Deposition in other tissues causes tendon xanthomas, premature atherosclerosis, and cataracts." },
    { pmid := 27809439, year := 2000, kind := .review, polarity := .supports, note := "CYP27A1 mutation leads to decreased synthesis of bile acid, excess production of cholestanol, and consequent accumulation of cholestanol in tissues, including brain, leading to progressive neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia. Deposition in other tissues causes tendon xanthomas, premature atherosclerosis, and cataracts." },
    { pmid := 41677490, year := 2026, kind := .observational, polarity := .supports, note := "Achilles tendon xanthomas are observed in up to 50% of patients with FH, with prevalence influenced by age, genotype, and cumulative LDL cholesterol exposure.1 These lesions result from extracellular cholesterol deposition that triggers chronic inflammatory responses including macrophage infiltration, foam cell formation, and extracellular matrix remodeling." }
  ]

def st_sterolDepositionInTendons_abnormalityOfTheAchillesTendon : Statement where
  id := "st_sterolDepositionInTendons_abnormalityOfTheAchillesTendon"
  text := "sterol deposition in tendons raises abnormal achilles tendon morphology"
  claim := .effect s_sterolDepositionInTendons .pos (.phenotype p_abnormalityOfTheAchillesTendon)
  evidence := [
    { pmid := 41139505, year := 2026, kind := .observational, polarity := .supports, note := "The Achilles tendon is the most typical location for tendon xanthomas to develop, which result from lipid accumulation in peripheral tissues, where long-term exposure to elevated LDL-C from early childhood increases cholesterol deposition in tendons, particularly those subject to mechanical stress and inflammation 1 , 2) ." },
    { pmid := 41677490, year := 2026, kind := .observational, polarity := .supports, note := "Achilles tendon xanthomas are observed in up to 50% of patients with FH, with prevalence influenced by age, genotype, and cumulative LDL cholesterol exposure.1 These lesions result from extracellular cholesterol deposition that triggers chronic inflammatory responses including macrophage infiltration, foam cell formation, and extracellular matrix remodeling." },
    { pmid := 42519746, year := 2026, kind := .observational, polarity := .supports, note := "AT xanthoma (ATX) is considered to develop as a consequence of prolonged exposure to elevated low-density lipoprotein cholesterol (LDL-C) leading to cholesterol deposition within extravascular tissues [2]." }
  ]

def st_skeletalBoneDensityAndAppendicularInvolvement_osteoporosis : Statement where
  id := "st_skeletalBoneDensityAndAppendicularInvolvement_osteoporosis"
  text := "skeletal, bone-density, and appendicular involvement raises osteoporosis"
  claim := .effect s_skeletalBoneDensityAndAppendicularInvolvement .pos (.phenotype p_osteoporosis)
  evidence := [
    { pmid := 23682184, year := 2013, kind := .review, polarity := .supports, note := "Cholestanol also gets deposited in the bones, leading to early osteoporosis, and the risk of pathological fractures increases manifold.6" },
    { pmid := 38336741, year := 2024, kind := .review, polarity := .supports, note := "The abnormal bile acid synthesis in CTX patients leads to marked alterations in calcium malabsorption, therefore resulting in an increase in bone resorption and causing osteoporosis." }
  ]

-- st_skeletalBoneDensityAndAppendicularInvolvement_abnormalFingerMorphology: no sound quote, no statement.

-- st_skeletalBoneDensityAndAppendicularInvolvement_abnormalTibiaMorphology: no sound quote, no statement.

-- st_skeletalBoneDensityAndAppendicularInvolvement_abnormalityOfThePlantarSkinOfFoot: no sound quote, no statement.

def st_cnsSterolDepositionAndWhiteMatterInjury_cerebellarCorticospinalAndBulbarPathwayDysfunction : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_cerebellarCorticospinalAndBulbarPathwayDysfunction"
  text := "cns sterol deposition and white-matter injury raises cerebellar, corticospinal, and bulbar pathway dysfunction"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype s_cerebellarCorticospinalAndBulbarPathwayDysfunction)
  evidence := [
    { pmid := 27809439, year := 2000, kind := .review, polarity := .supports, note := "CYP27A1 mutation leads to decreased synthesis of bile acid, excess production of cholestanol, and consequent accumulation of cholestanol in tissues, including brain, leading to progressive neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia." },
    { pmid := 42318201, year := 2026, kind := .observational, polarity := .supports, note := "The disease is characterized by autonomic dysfunction, motor impairment, and cerebellar ataxia, which result from white matter dystrophy in the brain and spinal cord, including the corticospinal tracts and middle cerebellar peduncles (Guaraldi et al., 2011; Finnsson et al., 2015; Terlizzi et al., 2016)." }
  ]

def st_cnsSterolDepositionAndWhiteMatterInjury_extrapyramidalAndNeuropsychiatricInvolvement : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_extrapyramidalAndNeuropsychiatricInvolvement"
  text := "cns sterol deposition and white-matter injury raises extrapyramidal and neuropsychiatric involvement"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype s_extrapyramidalAndNeuropsychiatricInvolvement)
  evidence := [
    { pmid := 38476584, year := 2024, kind := .review, polarity := .supports, note := "Reduction of the activity of this enzyme leads to increased formation and storage of abnormal lipid content with deposition of cholestanol in the eyes, tendons, soft tissues and brain and spinal cord, leading to early cataracts, tendon and soft tissue xanthomas, and various neuropsychiatric manifestations in the form of cognitive impairment, seizures, psychiatric disturbances, pyramidal and/or cerebellar signs, dystonia, atypical parkinsonism, and peripheral neuropathy." }
  ]

def st_cnsSterolDepositionAndWhiteMatterInjury_ctxNeuronalAxonopathy : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_ctxNeuronalAxonopathy"
  text := "cns sterol deposition and white-matter injury raises ctx neuronal axonopathy"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype s_ctxNeuronalAxonopathy)
  evidence := [
    { pmid := 20602799, year := 2010, kind := .review, polarity := .supports, note := "The toxic accumulation of cholestanol, crystalline clefts, and the presence of gliosis and macrophages may cause axonal damage and further neuronal degeneration." }
  ]

def st_cnsSterolDepositionAndWhiteMatterInjury_cognitiveImpairment : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_cognitiveImpairment"
  text := "cns sterol deposition and white-matter injury raises cognitive impairment"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 27809439, year := 2000, kind := .review, polarity := .supports, note := "CYP27A1 mutation leads to decreased synthesis of bile acid, excess production of cholestanol, and consequent accumulation of cholestanol in tissues, including brain, leading to progressive neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia." }
  ]

def st_cnsSterolDepositionAndWhiteMatterInjury_ataxia : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_ataxia"
  text := "cns sterol deposition and white-matter injury raises ataxia"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype p_ataxia)
  evidence := [
    { pmid := 2019602, year := 1991, kind := .review, polarity := .supports, note := "Deposition in the central nervous system leads to neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia." },
    { pmid := 27809439, year := 2000, kind := .review, polarity := .supports, note := "CYP27A1 mutation leads to decreased synthesis of bile acid, excess production of cholestanol, and consequent accumulation of cholestanol in tissues, including brain, leading to progressive neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia." }
  ]

-- st_cnsSterolDepositionAndWhiteMatterInjury_spasticity: no sound quote, no statement.

def st_cnsSterolDepositionAndWhiteMatterInjury_seizure : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_seizure"
  text := "cns sterol deposition and white-matter injury raises seizure"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype p_seizure)
  evidence := [
    { pmid := 38476584, year := 2024, kind := .review, polarity := .supports, note := "Reduction of the activity of this enzyme leads to increased formation and storage of abnormal lipid content with deposition of cholestanol in the eyes, tendons, soft tissues and brain and spinal cord, leading to early cataracts, tendon and soft tissue xanthomas, and various neuropsychiatric manifestations in the form of cognitive impairment, seizures, psychiatric disturbances, pyramidal and/or cerebellar signs, dystonia, atypical parkinsonism, and peripheral neuropathy." }
  ]

def st_cnsSterolDepositionAndWhiteMatterInjury_hyperintensityOfCerebralWhiteMatterOnMRI : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_hyperintensityOfCerebralWhiteMatterOnMRI"
  text := "cns sterol deposition and white-matter injury raises hyperintensity of cerebral white matter on mri"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype p_hyperintensityOfCerebralWhiteMatterOnMRI)
  evidence := [
    { pmid := 33313117, year := 2020, kind := .observational, polarity := .supports, note := "In some cases, diffuse or focal hyperintense ischemic-like lesions (T2W/T2FLAIR) were found in subcortical and periventricular white matter, reflecting a process of demyelination or gliosis in the CNS (43)." }
  ]

-- st_cnsSterolDepositionAndWhiteMatterInjury_abnormalAuditoryEvokedPotentials: no sound quote, no statement.

-- st_cnsSterolDepositionAndWhiteMatterInjury_abnormalityOfSomatosensoryEvokedPotentials: no sound quote, no statement.

def st_ocularCholestanolDepositionAndCataractogenesis_juvenileCataract : Statement where
  id := "st_ocularCholestanolDepositionAndCataractogenesis_juvenileCataract"
  text := "ocular cholestanol deposition and cataractogenesis raises juvenile cataract"
  claim := .effect s_ocularCholestanolDepositionAndCataractogenesis .pos (.phenotype p_juvenileCataract)
  evidence := [
    { pmid := 27299000, year := 2014, kind := .review, polarity := .supports, note := "Juvenile cataracts seen as early as 5-6 years of age, may be the presenting sign [13], resulting in vision abnormalities due to accumulation of cholestanol in lens tissues." },
    { pmid := 33269283, year := 2020, kind := .review, polarity := .supports, note := "Patients with CYP27A1 deficiency show symptoms related to excessive accumulation of cholesterol and cholestanol in lipophilic tissues such as the brain, eyes, tendons, and vessels, resulting in juvenile cataracts, tendon xanthoma, chronic diarrhea, cognitive impairment, ataxia, spastic paraplegia, and peripheral neuropathy." }
  ]

-- st_ocularCholestanolDepositionAndCataractogenesis_visualImpairment: no sound quote, no statement.

-- st_ocularCholestanolDepositionAndCataractogenesis_opticNeuropathy: no sound quote, no statement.

-- st_ocularCholestanolDepositionAndCataractogenesis_opticDiscPallor: no sound quote, no statement.

-- st_ocularCholestanolDepositionAndCataractogenesis_abnormalityOfVisualEvokedPotentials: no sound quote, no statement.

-- st_ocularCholestanolDepositionAndCataractogenesis_abnormalRetinalVascularMorphology: no sound quote, no statement.

-- st_cerebellarCorticospinalAndBulbarPathwayDysfunction_ataxia: no sound quote, no statement.

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_nystagmus : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_nystagmus"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises nystagmus"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_nystagmus)
  evidence := [
    { pmid := 21188152, year := 2010, kind := .review, polarity := .supports, note := "Dysfunction of gaze-holding mechanisms in the brainstem and cerebellum may lead to the drifting of the eyes away from a target followed by involuntary corrective saccades, defined as nystagmus." },
    { pmid := 23251840, year := 2012, kind := .review, polarity := .supports, note := "Gait ataxia, dysarthria, intention tremor, gaze-evoked nystagmus, dysmetria and adiadochokinesia can all result from cerebellar dysfunction [13]." },
    { pmid := 28701995, year := 2017, kind := .review, polarity := .supports, note := "Cerebellar pathology may lead to limb, gait, and truncal ataxia, dependent on precise lesional site, as well as other cerebellar features such as gaze-evoked nystagmus, dysarthria, and tremor." },
    { pmid := 34581223, year := 2022, kind := .review, polarity := .supports, note := "Central vestibular symptoms and signs such as nausea, vertigo, conjugate nystagmus in any direction, gait and hemi-ataxia are also characteristic of brainstem and cerebellar strokes.2,3 Lesions of the lower brainstem and cerebellum commonly cause true vertigo and conjugate horizontal/rotatory nystagmus, whereas strokes of the upper brainstem and cerebellum cause unsteadiness and gait ataxia." },
    { pmid := 35158895, year := 2022, kind := .review, polarity := .supports, note := "The most concerning toxicity caused by cytarabine is cerebellar dysfunction, or pancerebellar syndrome, which causes nystagmus, dysarthria, and ataxia." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_gaitDisturbance : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_gaitDisturbance"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises gait disturbance"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 33967188, year := 2021, kind := .review, polarity := .supports, note := "Pyramidal and/or cerebellar signs typically emerge in the third or fourth decade and lead to gait disturbance in CTX patients 2 , 4 , 9) ." },
    { pmid := 36676973, year := 2022, kind := .review, polarity := .supports, note := "Dysfunction of the cerebellar vermis manifests as trunk imbalance, nystagmus, and head waddling, while impairment of the cerebellar hemispheres results in a gait that veers toward the affected side, with asymmetry of the ipsilateral extremities and a high-stepping gait [1,8,11]." },
    { pmid := 42371281, year := 2026, kind := .observational, polarity := .supports, note := "Hereditary ataxias (HAs) comprise a phenotypically and genetically heterogeneous set of progressive neurodegenerative disorders in which cerebellar and brainstem dysfunction leads to gait and limb incoordination, dysarthria, and abnormal eye movements [1, 2]." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_dysarthria : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_dysarthria"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises dysarthria"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_dysarthria)
  evidence := [
    { pmid := 23251840, year := 2012, kind := .review, polarity := .supports, note := "Gait ataxia, dysarthria, intention tremor, gaze-evoked nystagmus, dysmetria and adiadochokinesia can all result from cerebellar dysfunction [13]." },
    { pmid := 28701995, year := 2017, kind := .review, polarity := .supports, note := "Cerebellar pathology may lead to limb, gait, and truncal ataxia, dependent on precise lesional site, as well as other cerebellar features such as gaze-evoked nystagmus, dysarthria, and tremor." },
    { pmid := 32526057, year := 2020, kind := .review, polarity := .supports, note := "Bulbar UMN dysfunction results in spastic dysarthria, which is characterized by slow, laboured and distorted speech." },
    { pmid := 35158895, year := 2022, kind := .review, polarity := .supports, note := "The most concerning toxicity caused by cytarabine is cerebellar dysfunction, or pancerebellar syndrome, which causes nystagmus, dysarthria, and ataxia." },
    { pmid := 35364683, year := 2022, kind := .observational, polarity := .supports, note := "Cerebellar disease results in well-known motor problems, including disordered limb coordination, dysarthria, impaired balance, and oculomotor dysfunction." },
    { pmid := 42371281, year := 2026, kind := .observational, polarity := .supports, note := "Hereditary ataxias (HAs) comprise a phenotypically and genetically heterogeneous set of progressive neurodegenerative disorders in which cerebellar and brainstem dysfunction leads to gait and limb incoordination, dysarthria, and abnormal eye movements [1, 2]." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_spasticity : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_spasticity"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises spasticity"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 41122781, year := 2025, kind := .review, polarity := .supports, note := "Damage to the corticospinal tract can present as spasticity, clonus, hyperreflexia, and Babinski sign, and spastic paraparesis." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_hyperreflexia : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_hyperreflexia"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises hyperreflexia"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_hyperreflexia)
  evidence := [
    { pmid := 41122781, year := 2025, kind := .review, polarity := .supports, note := "Damage to the corticospinal tract can present as spasticity, clonus, hyperreflexia, and Babinski sign, and spastic paraparesis." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_abnormalPyramidalSign : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_abnormalPyramidalSign"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises abnormal pyramidal sign"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_abnormalPyramidalSign)
  evidence := [
    { pmid := 41122781, year := 2025, kind := .review, polarity := .supports, note := "Damage to the corticospinal tract can present as spasticity, clonus, hyperreflexia, and Babinski sign, and spastic paraparesis. Damage to the corticobulbar tract can present as pseudobulbar palsy. In this study, 73% of individuals showed signs of pyramidal tract dysfunction, all of which were signs of corticospinal tract dysfunction." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_babinskiSign : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_babinskiSign"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises babinski sign"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_babinskiSign)
  evidence := [
    { pmid := 41122781, year := 2025, kind := .review, polarity := .supports, note := "The pyramidal tract is comprised of the corticospinal tract and corticobulbar tracts. Damage to the corticospinal tract can present as spasticity, clonus, hyperreflexia, and Babinski sign, and spastic paraparesis." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_paraparesis : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_paraparesis"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises paraparesis"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_paraparesis)
  evidence := [
    { pmid := 41122781, year := 2025, kind := .review, polarity := .supports, note := "Damage to the corticospinal tract can present as spasticity, clonus, hyperreflexia, and Babinski sign, and spastic paraparesis." }
  ]

-- st_cerebellarCorticospinalAndBulbarPathwayDysfunction_abnormalCerebellumMorphology: no sound quote, no statement.

-- st_cerebellarCorticospinalAndBulbarPathwayDysfunction_abnormalityOfTheDentateNucleus: no sound quote, no statement.

-- st_cerebellarCorticospinalAndBulbarPathwayDysfunction_abnormalCerebellarPeduncleMorphology: no sound quote, no statement.

-- st_cerebellarCorticospinalAndBulbarPathwayDysfunction_abnormalMotorEvokedPotentials: no sound quote, no statement.

def st_extrapyramidalAndNeuropsychiatricInvolvement_dystonia : Statement where
  id := "st_extrapyramidalAndNeuropsychiatricInvolvement_dystonia"
  text := "extrapyramidal and neuropsychiatric involvement raises dystonia"
  claim := .effect s_extrapyramidalAndNeuropsychiatricInvolvement .pos (.phenotype p_dystonia)
  evidence := [
    { pmid := 38476584, year := 2024, kind := .review, polarity := .supports, note := "Reduction of the activity of this enzyme leads to increased formation and storage of abnormal lipid content with deposition of cholestanol in the eyes, tendons, soft tissues and brain and spinal cord, leading to early cataracts, tendon and soft tissue xanthomas, and various neuropsychiatric manifestations in the form of cognitive impairment, seizures, psychiatric disturbances, pyramidal and/or cerebellar signs, dystonia, atypical parkinsonism, and peripheral neuropathy." },
    { pmid := 38476584, year := 2024, kind := .observational, polarity := .refutes, note := "Even in our study, none of the three patients with dystonia had basal ganglia involvement, while all had cerebellar abnormality." }
  ]

def st_extrapyramidalAndNeuropsychiatricInvolvement_parkinsonism : Statement where
  id := "st_extrapyramidalAndNeuropsychiatricInvolvement_parkinsonism"
  text := "extrapyramidal and neuropsychiatric involvement raises parkinsonism"
  claim := .effect s_extrapyramidalAndNeuropsychiatricInvolvement .pos (.phenotype p_parkinsonism)
  evidence := [
    { pmid := 40863986, year := 2025, kind := .review, polarity := .supports, note := "Functional dopaminergic imaging revealed the loss of presynaptic dopaminergic neurons in the substantia nigra which points to neurodegeneration of the dopaminergic system as the underlying pathophysiology for parkinsonism in CTX." }
  ]

-- st_extrapyramidalAndNeuropsychiatricInvolvement_abnormalityOfExtrapyramidalMotorFunction: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_abnormalGlobusPallidusMorphology: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_orofacialDyskinesia: no sound quote, no statement.

def st_extrapyramidalAndNeuropsychiatricInvolvement_atypicalBehavior : Statement where
  id := "st_extrapyramidalAndNeuropsychiatricInvolvement_atypicalBehavior"
  text := "extrapyramidal and neuropsychiatric involvement raises atypical behavior"
  claim := .effect s_extrapyramidalAndNeuropsychiatricInvolvement .pos (.phenotype p_atypicalBehavior)
  evidence := [
    { pmid := 24002088, year := 2013, kind := .review, polarity := .supports, note := "Thus, both demyelination and inevitable neuronal loss ultimately lead to the neurologic and complex psychiatric manifestations of CTX." }
  ]

-- st_extrapyramidalAndNeuropsychiatricInvolvement_depression: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_cognitiveImpairment: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_intellectualDisability: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_neurodevelopmentalDelay: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_specificLearningDisability: no sound quote, no statement.

-- st_extrapyramidalAndNeuropsychiatricInvolvement_progressivePsychomotorDeterioration: no sound quote, no statement.

-- st_peripheralNerveInvolvement_peripheralNeuropathy: no sound quote, no statement.

def st_peripheralNerveInvolvement_decreasedNerveConductionVelocity : Statement where
  id := "st_peripheralNerveInvolvement_decreasedNerveConductionVelocity"
  text := "transmission of nerve impulse lowers decreased nerve conduction velocity"
  claim := .effect s_peripheralNerveInvolvement .neg (.phenotype p_decreasedNerveConductionVelocity)
  evidence := [
    { pmid := 39595922, year := 2024, kind := .review, polarity := .supports, note := "Studies suggest that CTX patients often exhibit features of demyelination, possibly related to the toxic effects of cholestanol on Schwann cells, which maintain and produce the myelin sheath. This can be reflected in the slowing of nerve conduction velocities seen in electrodiagnostic studies, a hallmark of demyelinating polyneuropathy [26]." }
  ]

def st_peripheralNerveInvolvement_distalAmyotrophy : Statement where
  id := "st_peripheralNerveInvolvement_distalAmyotrophy"
  text := "transmission of nerve impulse lowers distal amyotrophy"
  claim := .effect s_peripheralNerveInvolvement .neg (.phenotype p_distalAmyotrophy)
  evidence := [
    { pmid := 30018047, year := 2019, kind := .review, polarity := .supports, note := "Patients typically exhibit a slowly progressive and length-dependent degeneration of their peripheral nerves resulting in muscle weakness, atrophy in the feet and legs which extend later to the hands, causing reduced tendon reflexes and slight to moderate distal sensory impairment.4 Foot deformities like pes cavus (high-arched foot deformity) is among the frequently reported manifestations of CMT, with patients sometimes also exhibiting hearing loss and hip dysplasia.5 6 These and other additional symptoms that mark the different CMT subtypes may cause a significant decrease in the quality of life of affected individuals.7 8" },
    { pmid := 36983025, year := 2023, kind := .review, polarity := .supports, note := "Axonal motor neuropathy causing distal amyotrophia and areflexia with pes cavus can be present." }
  ]

def st_peripheralNerveInvolvement_pesCavus : Statement where
  id := "st_peripheralNerveInvolvement_pesCavus"
  text := "transmission of nerve impulse lowers pes cavus"
  claim := .effect s_peripheralNerveInvolvement .neg (.phenotype p_pesCavus)
  evidence := [
    { pmid := 34768982, year := 2021, kind := .review, polarity := .supports, note := "Muscle atrophy, foot deformity (Charcot arthropathy, claw foot, pes cavus, hallux valgus), and gait abnormalities are caused by motor neuropathy resulting from the loss of myelinated fibers [18]." },
    { pmid := 35205380, year := 2022, kind := .review, polarity := .supports, note := "The occurrence of peripheral neuropathy, once reported in about 75% of patients [9] and more recently estimated at 38% [25], may produce reduced deep tendon reflexes, a peculiar profile of lower limbs (i.e., the inverted champagne bottle appearance), abnormal gait (flapping feet, toe walking), pes cavus or pes planus [9,15]; moreover, the decreased sensitivity to temperature and pain may worsen the consequences of self-injurious behaviors and polyembolokoilamania [19]." }
  ]

def st_peripheralNerveInvolvement_gaitDisturbance : Statement where
  id := "st_peripheralNerveInvolvement_gaitDisturbance"
  text := "transmission of nerve impulse lowers gait disturbance"
  claim := .effect s_peripheralNerveInvolvement .neg (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 24041033, year := 2013, kind := .observational, polarity := .supports, note := "Our patient showed typical symptoms of this generalized, primarily demyelinating neuropathy with reduced nerve conduction velocities, distal hypoesthesia and distal muscle atrophy leading to steppage gait and foot deformities like pes cavus und claw toes [1]." },
    { pmid := 34768982, year := 2021, kind := .review, polarity := .supports, note := "Muscle atrophy, foot deformity (Charcot arthropathy, claw foot, pes cavus, hallux valgus), and gait abnormalities are caused by motor neuropathy resulting from the loss of myelinated fibers [18]." },
    { pmid := 35205380, year := 2022, kind := .review, polarity := .supports, note := "The occurrence of peripheral neuropathy, once reported in about 75% of patients [9] and more recently estimated at 38% [25], may produce reduced deep tendon reflexes, a peculiar profile of lower limbs (i.e., the inverted champagne bottle appearance), abnormal gait (flapping feet, toe walking), pes cavus or pes planus [9,15]; moreover, the decreased sensitivity to temperature and pain may worsen the consequences of self-injurious behaviors and polyembolokoilamania [19]." }
  ]

def st_cholestanolAndBileAlcoholAccumulation_peripheralNeuropathy : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_peripheralNeuropathy"
  text := "cholestanol and bile alcohol accumulation raises peripheral neuropathy"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 33269283, year := 2020, kind := .review, polarity := .supports, note := "Patients with CYP27A1 deficiency show symptoms related to excessive accumulation of cholesterol and cholestanol in lipophilic tissues such as the brain, eyes, tendons, and vessels, resulting in juvenile cataracts, tendon xanthoma, chronic diarrhea, cognitive impairment, ataxia, spastic paraplegia, and peripheral neuropathy." },
    { pmid := 35050183, year := 2022, kind := .review, polarity := .supports, note := "The latter is a Mendelian disorder consisting of an accumulation of cholestanol leading to progressive neurological dysfunction, including ataxia, dystonia, dementia, epilepsy, psychiatric disorders, peripheral neuropathy and myopathy [27]." },
    { pmid := 38476584, year := 2024, kind := .review, polarity := .supports, note := "Reduction of the activity of this enzyme leads to increased formation and storage of abnormal lipid content with deposition of cholestanol in the eyes, tendons, soft tissues and brain and spinal cord, leading to early cataracts, tendon and soft tissue xanthomas, and various neuropsychiatric manifestations in the form of cognitive impairment, seizures, psychiatric disturbances, pyramidal and/or cerebellar signs, dystonia, atypical parkinsonism, and peripheral neuropathy." },
    { pmid := 41324091, year := 2025, kind := .review, polarity := .supports, note := "However, due to reduced CDCA, formation of cholestanol is increased and it deposits in multiple tissues, including eye lenses, tendons, and brain, leading to disease manifestations such as cataract, xanthomas, and progressive neurological dysfunction, including peripheral neuropathy, cognitive impairment, and cerebellar ataxia [1, 2]." }
  ]

def st_ctxNeuronalAxonopathy_spasticity : Statement where
  id := "st_ctxNeuronalAxonopathy_spasticity"
  text := "ctx neuronal axonopathy raises spasticity"
  claim := .effect s_ctxNeuronalAxonopathy .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 37709208, year := 2023, kind := .review, polarity := .supports, note := "Spastic paraplegia type 11 (SPG11) is a common autosomal recessive form of hereditary spastic paraplegia (HSP) characterized by the degeneration of cortical motor neuron axons, leading to muscle spasticity and weakness." },
    { pmid := 39503232, year := 2024, kind := .review, polarity := .supports, note := "Axon degeneration of the corticospinal motor neurons in a length-dependent manner is the prime cause of spasticity and locomotion defects in HSP patients [2,3,6,9,10]." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_dystonia : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_dystonia"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises dystonia"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_dystonia)
  evidence := [
    { pmid := 25374766, year := 2014, kind := .review, polarity := .supports, note := "Lehéricy et al.28 proposed that dystonia may be caused by dysfunction of the cerebellum, whereas ataxia is the result of destruction." },
    { pmid := 28515949, year := 2017, kind := .review, polarity := .supports, note := "By using conditional genetic manipulations to regionally limit cerebellar dysfunction, Raike et al. [29] observed that the abnormalities restricted to Purkinje cells cause dystonia and that the extent of cerebellar dysfunction determines the severity of abnormal movements." },
    { pmid := 38476584, year := 2024, kind := .review, polarity := .supports, note := "In this regard, abnormal cerebellar outflow due to dentate abnormality or dysfunction of networks involved in sensorimotor integration due to the involvement of various tracts could play a role in the pathogenesis of dystonia in CTX." }
  ]

def st_cholestanolAndBileAlcoholAccumulation_intellectualDisability : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_intellectualDisability"
  text := "cholestanol and bile alcohol accumulation raises intellectual disability"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_intellectualDisability)
  evidence := [
    { pmid := 27225395, year := 2016, kind := .observational, polarity := .supports, note := "Pathogenic variants in CYP27A1 cause elevated cholestanol levels in the body, which leads to a variable clinical presentation that often includes cataracts, intellectual disability, neurological features, tendon xanthomas, and chronic diarrhea." },
    { pmid := 36959818, year := 2023, kind := .observational, polarity := .supports, note := "Due to the disruption of bile acid synthesis leading to cholesterol and cholestanol accumulation, CTX manifests as premature cataracts, chronic diarrhea, and intellectual disability in childhood and adolescence." }
  ]

end BioLean.Diseases.CerebrotendinousXanthomatosis
