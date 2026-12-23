import BioLean
import BioLean.Lib.Diseases.AlphaMannosidosis

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alpha_mannosidosis/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AlphaMannosidosis

def st_man2b1LysosomalAlphaMannosidaseDeficiency_mannoseRichOligosaccharideLysosomalStorage : Statement where
  id := "st_man2b1LysosomalAlphaMannosidaseDeficiency_mannoseRichOligosaccharideLysosomalStorage"
  text := "man2b1 lysosomal alpha-mannosidase deficiency lowers glycoprotein catabolic process"
  claim := .effect s_man2b1LysosomalAlphaMannosidaseDeficiency .neg (.process s_mannoseRichOligosaccharideLysosomalStorage)
  evidence := [
    { pmid := 36849760, year := 2023, kind := .observational, polarity := .supports, note := "Alpha-mannosidosis (AM) is a rare, autosomal recessive, lysosomal storage disorder caused by alpha-mannosidase deficiency that leads to the accumulation of mannose-rich oligosaccharides." }
  ]

def st_man2b1LysosomalAlphaMannosidaseDeficiency_reducedAcidAlphaMannosidaseActivity : Statement where
  id := "st_man2b1LysosomalAlphaMannosidaseDeficiency_reducedAcidAlphaMannosidaseActivity"
  text := "man2b1 lysosomal alpha-mannosidase deficiency raises reduced acid alpha-mannosidase activity"
  claim := .effect s_man2b1LysosomalAlphaMannosidaseDeficiency .pos (.phenotype o_reducedAcidAlphaMannosidaseActivity)
  evidence := [
    { pmid := 40774949, year := 2025, kind := .mechanistic, polarity := .supports, note := "Among them, Alpha-mannosidosis (AMD) is an inherited lysosomal storage disorder caused by pathogenic sequence variants in MAN2B1, resulting in loss of lysosomal alpha-mannosidase activity, this blocks degradation of glycoproteins and leads to progressive lysosomal accumulation of soluble mannose-rich oligosaccharides in all tissues, ultimately impairing cellular function21–23." },
    { pmid := 42482083, year := 2026, kind := .review, polarity := .supports, note := "It is caused by an autosomal recessive genetic mutation in the MAN2B1 gene on chromosome 19 (19p13.2-q12). This mutation results in a deficiency of lysosomal alpha-mannosidase, an enzyme essential for breaking down glycoproteins within lysosomes. Consequently, inadequate enzyme activity leads to the buildup of undigested material within lysosomes, disrupting cellular processes [2, 3]." }
  ]

-- st_man2b1LysosomalAlphaMannosidaseDeficiency_infantileFormAbnormalCirculatingEnzymeConcentrationOrActivity: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_neurodevelopmentalAndMotorImpairment: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_immuneDeficiencyAndRecurrentInfections: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_skeletalAndCraniofacialStorageManifestations: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_increasedUrinaryMannoseRichOligosaccharides: no sound quote, no statement.

def st_mannoseRichOligosaccharideLysosomalStorage_oligosacchariduriaInAlphaMannosidosisSubtypes : Statement where
  id := "st_mannoseRichOligosaccharideLysosomalStorage_oligosacchariduriaInAlphaMannosidosisSubtypes"
  text := "glycoprotein catabolic process lowers oligosacchariduria"
  claim := .effect s_mannoseRichOligosaccharideLysosomalStorage .neg (.phenotype p_oligosacchariduriaInAlphaMannosidosisSubtypes)
  evidence := [
    { pmid := 36866557, year := 2023, kind := .observational, polarity := .supports, note := "Due to the mannosidase defect, undigested mannose-rich oligosaccharides (Man2GlcNAc - Man9GlcNAc) accumulating in cells are excreted in large quantities in urine." },
    { pmid := 41235131, year := 2025, kind := .observational, polarity := .supports, note := "Oligosacchariduria, a hallmark of β-mannosidosis,46 results from the accumulation of oligosaccharides from the degradation of N-glycans.47" }
  ]

-- st_mannoseRichOligosaccharideLysosomalStorage_hearingImpairment: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_cataract: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_cornealOpacity: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_infantileFormCataract: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_infantileFormStrabismus: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_infantileFormHypermetropia: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_infantileFormMyopia: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_splenomegaly: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_hepatomegaly: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_infantileFormHepatosplenomegaly: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_generalizedAbnormalityOfSkin: no sound quote, no statement.

-- st_mannoseRichOligosaccharideLysosomalStorage_inguinalHernia: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_intellectualDisability: no sound quote, no statement.

def st_neurodevelopmentalAndMotorImpairment_globalDevelopmentalDelay : Statement where
  id := "st_neurodevelopmentalAndMotorImpairment_globalDevelopmentalDelay"
  text := "neurodevelopmental and motor impairment raises global developmental delay"
  claim := .effect s_neurodevelopmentalAndMotorImpairment .pos (.phenotype p_globalDevelopmentalDelay)
  evidence := [
    { pmid := 41614773, year := 2025, kind := .review, polarity := .supports, note := "The neurological system, with its high metabolic demands and vulnerability to impaired clearance mechanisms, is particularly affected, leading to clinical phenotypes ranging from developmental delay to severe neurodegeneration." }
  ]

-- st_neurodevelopmentalAndMotorImpairment_hypotonia: no sound quote, no statement.

def st_neurodevelopmentalAndMotorImpairment_atypicalBehavior : Statement where
  id := "st_neurodevelopmentalAndMotorImpairment_atypicalBehavior"
  text := "neurodevelopmental and motor impairment raises atypical behavior"
  claim := .effect s_neurodevelopmentalAndMotorImpairment .pos (.phenotype p_atypicalBehavior)
  evidence := [
    { pmid := 42576387, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mucopolysaccharidosis type IIIA (MPS IIIA) is a neuropathic lysosomal storage disorder caused by SGSH mutations leading to heparan sulfate accumulation in the brain. This drives progressive cognitive decline, neuroinflammation, and behavioral abnormalities." }
  ]

-- st_neurodevelopmentalAndMotorImpairment_hallucinations: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_increasedIntracranialPressure: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_infantileFormIntellectualDisability: no sound quote, no statement.

def st_neurodevelopmentalAndMotorImpairment_infantileFormHypotonia : Statement where
  id := "st_neurodevelopmentalAndMotorImpairment_infantileFormHypotonia"
  text := "neurodevelopmental and motor impairment raises hypotonia"
  claim := .effect s_neurodevelopmentalAndMotorImpairment .pos (.phenotype p_infantileFormHypotonia)
  evidence := [
    { pmid := 32867370, year := 2020, kind := .review, polarity := .supports, note := "Individuals with GM2 gangliosidoses have a progressive neurological impairment including motor deficits, progressive weakness, hypotonia, decreased responsiveness, vision deterioration, and seizures [6]." }
  ]

-- st_neurodevelopmentalAndMotorImpairment_infantileFormShortAttentionSpan: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_infantileFormDelayedSpeechAndLanguageDevelopment: no sound quote, no statement.

def st_neurodevelopmentalAndMotorImpairment_ataxiaInAlphaMannosidosisSubtypes : Statement where
  id := "st_neurodevelopmentalAndMotorImpairment_ataxiaInAlphaMannosidosisSubtypes"
  text := "neurodevelopmental and motor impairment raises ataxia"
  claim := .effect s_neurodevelopmentalAndMotorImpairment .pos (.phenotype p_ataxiaInAlphaMannosidosisSubtypes)
  evidence := [
    { pmid := 18651971, year := 2008, kind := .review, polarity := .supports, note := "The development of motor functions in affected patients is generally slow, and the children appear clumsy. This is caused by a combination of factors like muscular weakness, joint abnormalities and ataxia due to cerebral atrophy and cerebral demyelination [37]." }
  ]

-- st_neurodevelopmentalAndMotorImpairment_infantileFormMildIntellectualDisability: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_adultFormMildIntellectualDisability: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_infantileFormMotorDelay: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_infantileFormSpecificLearningDisability: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_infantileFormMyopathy: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_astheniaInAlphaMannosidosisSubtypes: no sound quote, no statement.

def st_immuneDeficiencyAndRecurrentInfections_recurrentRespiratoryInfections : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_recurrentRespiratoryInfections"
  text := "immune deficiency and recurrent infections raises recurrent respiratory infections"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_recurrentRespiratoryInfections)
  evidence := [
    { pmid := 41784637, year := 2026, kind := .observational, polarity := .supports, note := "In our cohort, the most common clinical features in patients diagnosed with IEI were recurrent pneumonia, skin infections, and otitis/sinusitis with bronchiolitis. Similarly, Verma et al. reported that recurrent or persistent lower respiratory tract infections were the most frequent presentation among 27 pediatric IEI cases [13]." }
  ]

def st_immuneDeficiencyAndRecurrentInfections_chronicOtitisMedia : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_chronicOtitisMedia"
  text := "immune deficiency and recurrent infections raises chronic otitis media"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_chronicOtitisMedia)
  evidence := [
    { pmid := 33661975, year := 2021, kind := .other, polarity := .supports, note := "CVID constitutes a heterogeneous group of immune defects characterized by hypogammaglobulinemia and failure of specific antibody production resulting in poor responses to vaccination and increased susceptibility to mainly respiratory infections such as chronic sinusitis, chronic otitis media, bronchitis, and pneumonia." }
  ]

def st_immuneDeficiencyAndRecurrentInfections_infantileFormOtitisMedia : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_infantileFormOtitisMedia"
  text := "immune deficiency and recurrent infections raises otitis media"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_infantileFormOtitisMedia)
  evidence := [
    { pmid := 39525729, year := 2024, kind := .observational, polarity := .supports, note := "The most probable immunodeficiencies that lead to increased otitis media are humoral immune deficiencies." }
  ]

-- st_immuneDeficiencyAndRecurrentInfections_infantileFormMixedHearingImpairment: no sound quote, no statement.

def st_immuneDeficiencyAndRecurrentInfections_infantileFormPneumonia : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_infantileFormPneumonia"
  text := "immune deficiency and recurrent infections raises pneumonia"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_infantileFormPneumonia)
  evidence := [
    { pmid := 42634803, year := 2026, kind := .observational, polarity := .supports, note := "This case illustrates that recurrent pneumonia associated with persistent generalized lymphadenopathy may represent the initial presentation of CVID, even in patients without a previous history of immunodeficiency." },
    { pmid := 43071285, year := 2026, kind := .review, polarity := .supports, note := "Patients with aggressive cancer and complex autoimmune disorders and those who undergo extended organ replacement treatments now develop therapy-induced immunosuppression, which will lead to higher risks of severe bacterial pneumonia, opportunistic infections, invasive fungal infections, and viral reactivation disorders [7]." }
  ]

def st_immuneDeficiencyAndRecurrentInfections_infantileFormRecurrentInfections : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_infantileFormRecurrentInfections"
  text := "immune deficiency and recurrent infections raises recurrent infections"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_infantileFormRecurrentInfections)
  evidence := [
    { pmid := 18651971, year := 2008, kind := .review, polarity := .supports, note := "Main features are immune deficiency (manifested by recurrent infections, especially in the first decade of life), skeletal abnormalities (mild-to-moderate dysostosis multiplex, scoliosis and deformation of the sternum), hearing impairment (moderate-to-severe sensorineural hearing loss), gradual impairment of mental functions and speech, and often, periods of psychosis." },
    { pmid := 42482083, year := 2026, kind := .review, polarity := .supports, note := "AM is characterized by nonspecific, multisystemic manifestations, including sensorineural hearing loss and frequent infections due to an underlying immune deficiency." }
  ]

def st_immuneDeficiencyAndRecurrentInfections_adultFormRecurrentInfections : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_adultFormRecurrentInfections"
  text := "immune deficiency and recurrent infections raises recurrent infections"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_adultFormRecurrentInfections)
  evidence := [
    { pmid := 18651971, year := 2008, kind := .review, polarity := .supports, note := "Main features are immune deficiency (manifested by recurrent infections, especially in the first decade of life), skeletal abnormalities (mild-to-moderate dysostosis multiplex, scoliosis and deformation of the sternum), hearing impairment (moderate-to-severe sensorineural hearing loss), gradual impairment of mental functions and speech, and often, periods of psychosis." },
    { pmid := 42482083, year := 2026, kind := .review, polarity := .supports, note := "AM is characterized by nonspecific, multisystemic manifestations, including sensorineural hearing loss and frequent infections due to an underlying immune deficiency." }
  ]

def st_immuneDeficiencyAndRecurrentInfections_infantileFormImmunodeficiency : Statement where
  id := "st_immuneDeficiencyAndRecurrentInfections_infantileFormImmunodeficiency"
  text := "immune deficiency and recurrent infections raises immunodeficiency"
  claim := .effect s_immuneDeficiencyAndRecurrentInfections .pos (.phenotype p_infantileFormImmunodeficiency)
  evidence := [
    { pmid := 39628046, year := 2024, kind := .review, polarity := .supports, note := "Patients afflicted with α-mannosidosis typically exhibit immunocompromised states, characterised by impaired leukocyte chemotaxis, diminished phagocytic capabilities and disruptions within the IL-2 signalling pathway [41]." },
    { pmid := 43081529, year := 2026, kind := .observational, polarity := .supports, note := "Severe Combined Immunodeficiency (SCID) is a heterogeneous group of rare genetic disorders characterized by profound defects in T-cell development and function, resulting in severe impairment of both cellular and humoral immunity." }
  ]

-- st_immuneDeficiencyAndRecurrentInfections_infantileFormRecurrentGastroenteritis: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_coarseFacialFeatures: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_skeletalDysplasia : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_skeletalDysplasia"
  text := "skeletal and craniofacial storage manifestations raises skeletal dysplasia"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_skeletalDysplasia)
  evidence := [
    { pmid := 42587015, year := 2026, kind := .mechanistic, polarity := .supports, note := "Pathogenic variants in GALNS result in deficient enzyme activity, leading to lysosomal accumulation of undegraded keratan sulfate (KS) and chondroitin-6-sulfate (C6S), particularly in chondrocytes and other connective tissue cells, causing systemic progressive skeletal dysplasia and multi-organ manifestations [1]." }
  ]

def st_skeletalAndCraniofacialStorageManifestations_scoliosis : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_scoliosis"
  text := "skeletal and craniofacial storage manifestations raises scoliosis"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_scoliosis)
  evidence := [
    { pmid := 40400824, year := 2025, kind := .observational, polarity := .supports, note := "One of the most obvious phenotypes of this defect is the skeletal system, which is characteristically affected by dysostosis multiplex. This includes short stature due to impaired bone growth, scoliosis and kyphosis due to vertebral abnormalities, and pectus carinatum and retrognathia due to rib and mandibular deformities." }
  ]

def st_skeletalAndCraniofacialStorageManifestations_macroglossia : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_macroglossia"
  text := "skeletal and craniofacial storage manifestations raises macroglossia"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_macroglossia)
  evidence := [
    { pmid := 41430730, year := 2025, kind := .observational, polarity := .supports, note := "The clinical features that are most frequently reported include macroglossia, thickened lips, gingival hyperplasia, anterior open bite, delayed eruptions and malocclusion. These findings are the result of both soft tissue infiltration and skeletal abnormalities." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_narrowPalate: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_gingivalOvergrowth: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_macrocephaly : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_macrocephaly"
  text := "skeletal and craniofacial storage manifestations raises macrocephaly"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_macrocephaly)
  evidence := [
    { pmid := 18038146, year := 2008, kind := .review, polarity := .supports, note := "Thickening of the calvaria results in macrocephaly." },
    { pmid := 19232111, year := 2009, kind := .review, polarity := .supports, note := "The increased bone mass can result in phenotypic features such as macrocephaly and altered craniofacial morphology, but more importantly impacts on other organs and tissues, notably the bone marrow and nervous systems." },
    { pmid := 43082607, year := 2026, kind := .review, polarity := .supports, note := "In addition, skeletal dysplasias are important causes of familial macrocephaly, reflecting variations in the density, size, and shape of the skull; achondroplasia is the most common cause of short stature worldwide and is constantly associated with disproportionate neurocranium, typical macrocephaly and also megalencephaly, giving rise to highly specific facial features like frontal bossing and midface hypoplasia, combined with thoracic kyphosis, lumbar lordosis, short stature, and brachydactyly [34]." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_mandibularPrognathia: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_hypertelorism: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_prominentSupraorbitalRidges: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_macrotia: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_shortNeck: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_widelySpacedTeeth: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_dentalMalocclusion : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_dentalMalocclusion"
  text := "skeletal and craniofacial storage manifestations raises dental malocclusion"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_dentalMalocclusion)
  evidence := [
    { pmid := 41430730, year := 2025, kind := .observational, polarity := .supports, note := "The clinical features that are most frequently reported include macroglossia, thickened lips, gingival hyperplasia, anterior open bite, delayed eruptions and malocclusion. These findings are the result of both soft tissue infiltration and skeletal abnormalities." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_arthritis: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_hipDysplasia : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_hipDysplasia"
  text := "skeletal and craniofacial storage manifestations raises hip dysplasia"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_hipDysplasia)
  evidence := [
    { pmid := 38800253, year := 2024, kind := .observational, polarity := .supports, note := "Hypoplastic inferior aspects of the iliac bones led to acetabular dysplasia and the possibility of developmental dysplasia of the hip (DDH)." },
    { pmid := 42997816, year := 2026, kind := .review, polarity := .supports, note := "The orthopaedic clinician and multidisciplinary team must recognize a wide array of pathology due to accumulation within bones, joints, the tenosynovium, and growth plates. The sequelae can include growth deficiency, carpal tunnel compression, trigger finger, hip dysplasia, limb malalignment, C1-2 instability, and thoracolumbar kyphosis with possible spinal cord compression or tracheal obstruction." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_delayedSkeletalMaturation: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_kyphosis : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_kyphosis"
  text := "skeletal and craniofacial storage manifestations raises kyphosis"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_kyphosis)
  evidence := [
    { pmid := 40989062, year := 2025, kind := .observational, polarity := .supports, note := "Changes in the intervertebral discs may include disc space widening, dehydration, bulging, or herniation, all of which can contribute to spinal deformities like scoliosis and thoracolumbar kyphosis, potentially reducing spinal canal caliber and causing cord compression." },
    { pmid := 42597981, year := 2026, kind := .observational, polarity := .supports, note := "In MPS IV, lysosomal accumulation of glycosaminoglycans (GAGs) within chondrocytes and osteocytes disrupts normal skeletal development, leading to systemic dysplasia. This primarily affects long bones, resulting in short stature and limb length discrepancies; the pelvis and proximal joints, contributing to femoral head dysplasia and functional limitations; and the spine, increasing the risk of lordosis, kyphosis, and potential spinal cord compression [3,2]." },
    { pmid := 42997816, year := 2026, kind := .review, polarity := .supports, note := "The orthopaedic clinician and multidisciplinary team must recognize a wide array of pathology due to accumulation within bones, joints, the tenosynovium, and growth plates. The sequelae can include growth deficiency, carpal tunnel compression, trigger finger, hip dysplasia, limb malalignment, C1-2 instability, and thoracolumbar kyphosis with possible spinal cord compression or tracheal obstruction." }
  ]

def st_skeletalAndCraniofacialStorageManifestations_craniofacialHyperostosis : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_craniofacialHyperostosis"
  text := "skeletal and craniofacial storage manifestations raises craniofacial hyperostosis"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_craniofacialHyperostosis)
  evidence := [
    { pmid := 25025000, year := 2014, kind := .review, polarity := .supports, note := "The excessive focal bone formation in Paget's results in the generation of weak woven bone, with collagen fibers laid down in an irregular mosaic pattern, rather than normal lamellar bone.[3] The pagetic bone that is formed can bow and result in bone deformity or fracture, skull thickening, bone pain, secondary osteoarthritis, and nerve root compression.[4]" },
    { pmid := 42438770, year := 2026, kind := .mechanistic, polarity := .supports, note := "Biochemically, serum markers of both bone formation (elevated ALP and procollagen propeptides) and bone resorption (elevated tartrate-resistant acid phosphatase 5b) were raised in AnkKI/KI mice, indicating a high bone turnover state that drives the progressive craniofacial hyperostosis characteristic of CMD." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_depressedNasalBridge: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_bowingOfTheLongBones: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_hypoplasticInferiorIlia: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_openBite : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_openBite"
  text := "skeletal and craniofacial storage manifestations raises open bite"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_openBite)
  evidence := [
    { pmid := 41430730, year := 2025, kind := .observational, polarity := .supports, note := "The clinical features that are most frequently reported include macroglossia, thickened lips, gingival hyperplasia, anterior open bite, delayed eruptions and malocclusion. These findings are the result of both soft tissue infiltration and skeletal abnormalities." },
    { pmid := 42382681, year := 2026, kind := .observational, polarity := .supports, note := "Reduced vertical alveolar growth in the posterior molar and anterior incisor regions leads to lateral and even anterior open bite." }
  ]

def st_skeletalAndCraniofacialStorageManifestations_avascularNecrosis : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_avascularNecrosis"
  text := "skeletal and craniofacial storage manifestations raises avascular necrosis"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_avascularNecrosis)
  evidence := [
    { pmid := 22563238, year := 2012, kind := .review, polarity := .supports, note := "Skeletal disease is characterized by diffuse bone pain, punctuated by painful crises, often resulting in osteonecrosis (avascular necrosis) with subsequent joint collapse affecting the proximal and distal femur, proximal tibia, and proximal humerus." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_abnormalityOfTheHelix: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_synostosisOfJoints: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_infantileFormCoarseFacialFeatures: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_infantileFormHypertelorism: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_infantileFormDysostosisMultiplex : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_infantileFormDysostosisMultiplex"
  text := "skeletal and craniofacial storage manifestations raises dysostosis multiplex"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_infantileFormDysostosisMultiplex)
  evidence := [
    { pmid := 42004902, year := 2026, kind := .review, polarity := .supports, note := "GAG accumulation in cartilage and bone disrupts chondrocyte maturation, growth plate formation, and endochondral ossification, leading to progressive deformities of dysostosis multiplex [34]." },
    { pmid := 42997816, year := 2026, kind := .review, polarity := .supports, note := "Orthopaedically, MPS patients exhibit distinct clinical and radiographic findings, termed dysostosis multiplex. This pattern of skeletal abnormalities results from defective endochondral and intramembranous ossification. Because GAGs accumulate in the cartilage and bone matrix, they disrupt the normal maturation of chondrocytes." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_infantileFormFacialShapeDeformation: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_infantileFormAbnormalSkeletalMorphology: no sound quote, no statement.

def st_infantileFormHypotonia_infantileFormMotorDelay : Statement where
  id := "st_infantileFormHypotonia_infantileFormMotorDelay"
  text := "hypotonia raises motor delay"
  claim := .effect p_infantileFormHypotonia .pos (.phenotype p_infantileFormMotorDelay)
  evidence := [
    { pmid := 41550404, year := 2026, kind := .observational, polarity := .supports, note := "Hypotonia and poor balance caused a worldwide delay in motor development." },
    { pmid := 41854802, year := 2026, kind := .observational, polarity := .supports, note := "In severe MDC1A, newborns are characterized by a weak cry, hypotonia and muscle weakness, which lead to delayed motor developmental milestones [10–11]." },
    { pmid := 42026594, year := 2026, kind := .observational, polarity := .supports, note := "Hypotonia likely contributes to impaired sucking strength and delayed motor development." },
    { pmid := 42589715, year := 2026, kind := .review, polarity := .supports, note := "In the original Beck et al. (2016) cohort all four patients showed clinically significant hypotonia, with severity from mild to profound; Sommerville (2017), Ozaki (2020), Kadhim (2023), and Marco (2025) similarly described severe generalised hypotonia from early infancy contributing to motor delay [2,9,12,15,18,22]." },
    { pmid := 42638108, year := 2026, kind := .observational, polarity := .supports, note := "Muscular hypotonia was observed in the majority of individuals (69%), likely contributing to delayed motor milestones and feeding difficulties." }
  ]

def st_chronicOtitisMedia_hearingImpairment : Statement where
  id := "st_chronicOtitisMedia_hearingImpairment"
  text := "chronic otitis media raises hearing impairment"
  claim := .effect p_chronicOtitisMedia .pos (.phenotype p_hearingImpairment)
  evidence := [
    { pmid := 9121782, year := 1997, kind := .mechanistic, polarity := .supports, note := "The mechanisms that regulate mucin release in chronic otitis media with effusion, a leading cause of hearing loss in children, remain largely unknown." },
    { pmid := 11812191, year := 2002, kind := .other, polarity := .supports, note := "Otosclerosis and chronic otitis media are two of the most frequent causes of hearing loss of the Western world and both benefit from middle ear surgery." },
    { pmid := 12544034, year := 2003, kind := .observational, polarity := .supports, note := "The patient was a 52-year-old man with profound hearing loss in the right ear caused by chronic otitis media and deafness in the left ear caused by removal of an acoustic neuroma." },
    { pmid := 14961849, year := 2004, kind := .observational, polarity := .supports, note := "Discharge, hearing loss and aural polyp, although commonly because of chronic otitis media, should prompt urgent investigation and biopsy, particularly if associated with facial palsy, lymphadenopathy or an obvious mass." },
    { pmid := 15057424, year := 2005, kind := .observational, polarity := .supports, note := "In addition to multiple cardiac and renal deformities, our 3 year old patient has a hearing impairment due to chronic otitis media with chronic otorrhea, and requires a hearing aid." },
    { pmid := 15776988, year := 2005, kind := .review, polarity := .supports, note := "Hearing impairment, much of it attributable to chronic otitis media, is the most common health problem in parts of the arctic, and conductive hearing loss among children may affect as many as two-thirds." },
    { pmid := 16872101, year := 2006, kind := .observational, polarity := .supports, note := "Hearing loss secondary to chronic otitis media with effusion and upper airway obstruction are frequent pathologies in patients with Down syndrome." },
    { pmid := 18984261, year := 2008, kind := .observational, polarity := .supports, note := "Objective To investigate the effects of hearing loss caused by chronic otitis media (COM) on acquiring social skills." },
    { pmid := 21171318, year := 2010, kind := .observational, polarity := .supports, note := "Cochlear implantation was possible in five patients: two of them after cranium fracture, two with deafness caused by chronic otitis media and one with deafness caused by osteoradionecrosis." },
    { pmid := 23512431, year := 2014, kind := .observational, polarity := .supports, note := "It is concluded that direct round window stimulation without interposed fascia is an alternative for patients with hearing impairment caused by chronic otitis media and/or lack of ossicles, especially after modified radical mastoidectomy." },
    { pmid := 26471094, year := 2015, kind := .mechanistic, polarity := .supports, note := "The Jeff mouse mutant carries a mutation in the Fbxo11 gene, a member of the F-box family, and develops deafness due to a chronic proliferative OM." },
    { pmid := 27790476, year := 2016, kind := .observational, polarity := .supports, note := "Chronic otitis media is the most common cause of hearing impairment in the developing countries." },
    { pmid := 30905438, year := 2019, kind := .mechanistic, polarity := .supports, note := "These findings suggest cleaved cochlin LCCL constitutes a critical factor in innate immunity and auditory function and may be a potential therapeutic target to treat chronic otitis media-induced hearing loss." },
    { pmid := 31360244, year := 2019, kind := .observational, polarity := .supports, note := "Chronic otitis media is a widely prevalent condition in developing countries and is a cause of correctable hearing loss." },
    { pmid := 31750150, year := 2019, kind := .observational, polarity := .supports, note := "Chronic Otitis Media (COM) is a major cause of acquired hearing impairment especially in developing countries." },
    { pmid := 34860720, year := 2022, kind := .observational, polarity := .supports, note := "Cholesteatoma is a potential sequela of chronic otitis media with effusion, a commonly observed auditory pathology that can contribute to hearing loss in children." }
  ]

def st_hearingImpairment_infantileFormDelayedSpeechAndLanguageDevelopment : Statement where
  id := "st_hearingImpairment_infantileFormDelayedSpeechAndLanguageDevelopment"
  text := "hearing impairment raises delayed speech and language development"
  claim := .effect p_hearingImpairment .pos (.phenotype p_infantileFormDelayedSpeechAndLanguageDevelopment)
  evidence := [
    { pmid := 38488524, year := 2024, kind := .observational, polarity := .supports, note := "Speech and language delay are reported as the most frequent initial symptoms of MPS IIIB, and hearing impairment, also observed in a significant fraction of our patients, may contribute to the speech and language delay (Shapiro et al., 2017)." },
    { pmid := 38962342, year := 2024, kind := .observational, polarity := .supports, note := "Undiagnosed hearing loss of any severity or unilateral, can lead to delays in speech and language development in children 3,18." },
    { pmid := 39830545, year := 2024, kind := .observational, polarity := .supports, note := "The role of early and intact hearing in the development of language and speech is critical, as hearing loss during early childhood can lead to significant delays in speech and language skills." },
    { pmid := 42272992, year := 2026, kind := .observational, polarity := .supports, note := "49 One well-established cause of speech delay is hearing loss." },
    { pmid := 42758704, year := 2026, kind := .observational, polarity := .supports, note := "Even mild hearing loss can lead to delays in the development of speech and language skills, academic challenges, and a lack of vocational and employment opportunities later in life." },
    { pmid := 42819540, year := 2026, kind := .observational, polarity := .supports, note := "Hearing impairment is an important and potentially manageable cause of speech and language delay." },
    { pmid := 42990643, year := 2026, kind := .review, polarity := .supports, note := "If left untreated, hearing loss may lead to a range of adverse health outcomes, including delayed speech and language development in children,2 as well as cognitive impairment and psychiatric disorders in adults.3 The etiology of hearing loss is multifactorial, involving genetic susceptibility, noise exposure, age-related degeneration, ototoxic medications, and comorbid or secondary diseases.4,5 Due to its complex pathophysiological mechanisms, no effective targeted pharmacological treatment has been established to date." }
  ]

end BioLean.Diseases.AlphaMannosidosis
