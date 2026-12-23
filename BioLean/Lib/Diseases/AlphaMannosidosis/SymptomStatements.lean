import BioLean
import BioLean.Lib.Diseases.AlphaMannosidosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alpha_mannosidosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AlphaMannosidosis

-- st_skeletalAndCraniofacialStorageManifestations_malarFlattening: no sound quote, no statement.

def st_neurodevelopmentalAndMotorImpairment_cerebellarAtrophy : Statement where
  id := "st_neurodevelopmentalAndMotorImpairment_cerebellarAtrophy"
  text := "neurodevelopmental and motor impairment raises cerebellar atrophy"
  claim := .effect s_neurodevelopmentalAndMotorImpairment .pos (.phenotype p_cerebellarAtrophy)
  evidence := [
    { pmid := 35628533, year := 2022, kind := .review, polarity := .supports, note := "Neuronal loss is profound and extensive in most patients with NCL, leading to cortical gray matter atrophy, cerebellar atrophy, and secondary ventricular enlargement, all of which progress throughout the course of the disease [3,22,23]." },
    { pmid := 39932116, year := 2025, kind := .review, polarity := .supports, note := "For example, cerebellar hypoplasia is a condition in which the cerebellum fails to reach its normal size during development, whereas cerebellar atrophy is a condition in which the cerebellum decreases in size due to neuronal loss." },
    { pmid := 41465794, year := 2025, kind := .observational, polarity := .supports, note := "In MSS, severe cerebellar atrophy is observed, primarily due to the loss of Purkinje and granule cells in all cerebellar lobules except the vestibulocerebellum, with remaining Purkinje cells often vacuolated or binucleated." },
    { pmid := 42358771, year := 2026, kind := .mechanistic, polarity := .supports, note := "In mutant mice, cerebellar atrophy resulting from Purkinje cell degeneration is observed, likely due to increased tubulin polyglutamylation in the affected brain regions [3]." },
    { pmid := 42512530, year := 2026, kind := .review, polarity := .supports, note := "In the cerebellum, the accumulation of proteins with extended polyglutamine causes degeneration of Purkinje cells, resulting in motor coordination loss and cerebellar atrophy [1,8,11,16,17,25,29,32,34,35,36,37,66]." },
    { pmid := 42924413, year := 2026, kind := .observational, polarity := .supports, note := "While cerebellar atrophy is traditionally attributed to neuronal degeneration, the neurometabolic profile we observed raises the possibility that glial rather than neuronal loss may be a contributing factor." }
  ]

-- st_neurodevelopmentalAndMotorImpairment_generalizedHypotonia: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_abnormalRibCageMorphology: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_frontalBossing : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_frontalBossing"
  text := "skeletal and craniofacial storage manifestations raises frontal bossing"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_frontalBossing)
  evidence := [
    { pmid := 42382681, year := 2026, kind := .observational, polarity := .supports, note := "Regarding craniofacial dysmorphia, this was particularly evident in a larger‐than‐average head with frontal bossing. Such a distinctive skull shape is caused by a delay in or failure of the cranial sutures to close [10]." },
    { pmid := 43082607, year := 2026, kind := .review, polarity := .supports, note := "In addition, skeletal dysplasias are important causes of familial macrocephaly, reflecting variations in the density, size, and shape of the skull; achondroplasia is the most common cause of short stature worldwide and is constantly associated with disproportionate neurocranium, typical macrocephaly and also megalencephaly, giving rise to highly specific facial features like frontal bossing and midface hypoplasia, combined with thoracic kyphosis, lumbar lordosis, short stature, and brachydactyly [34]." }
  ]

-- st_neurodevelopmentalAndMotorImpairment_gaitAtaxia: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_limbAtaxia: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_cerebralCorticalAtrophy: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_enlargedCisternaMagna: no sound quote, no statement.

-- st_immuneDeficiencyAndRecurrentInfections_recurrentBacterialInfections: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_femoralBowing: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_spondylolisthesis: no sound quote, no statement.

-- st_man2b1LysosomalAlphaMannosidaseDeficiency_decreasedCirculatingImmunoglobulinConcentration: no sound quote, no statement.

def st_mannoseRichOligosaccharideLysosomalStorage_decreasedCirculatingImmunoglobulinConcentration : Statement where
  id := "st_mannoseRichOligosaccharideLysosomalStorage_decreasedCirculatingImmunoglobulinConcentration"
  text := "glycoprotein catabolic process lowers decreased circulating immunoglobulin concentration"
  claim := .effect s_mannoseRichOligosaccharideLysosomalStorage .neg (.phenotype p_decreasedCirculatingImmunoglobulinConcentration)
  evidence := [
    { pmid := 29725868, year := 2018, kind := .observational, polarity := .supports, note := "Since the accumulation of mannose-rich oligosaccharides is considered the causative mechanism of cellular dysfunction and hypogammaglobulinaemia in AM, alongside with oligosaccharide accumulation in lymphocytes, and is suspected to be the cause of the increase in rate and severity of infections in AM patients (Malm et al 2000), these changes are assumed to produce a therapeutic benefit (Malm et al 2014; Muenzer 2014)." }
  ]

-- st_skeletalAndCraniofacialStorageManifestations_increasedVertebralHeight: no sound quote, no statement.

-- st_skeletalAndCraniofacialStorageManifestations_flatOcciput: no sound quote, no statement.

def st_skeletalAndCraniofacialStorageManifestations_thoracolumbarKyphosis : Statement where
  id := "st_skeletalAndCraniofacialStorageManifestations_thoracolumbarKyphosis"
  text := "skeletal and craniofacial storage manifestations raises thoracolumbar kyphosis"
  claim := .effect s_skeletalAndCraniofacialStorageManifestations .pos (.phenotype p_thoracolumbarKyphosis)
  evidence := [
    { pmid := 40989062, year := 2025, kind := .observational, polarity := .supports, note := "Thoracolumbar kyphosis, often presenting as a gibbus deformity, is particularly suggestive of MPS I. It results from defective growth of the anterosuperior vertebral bodies, leading to wedge-shaped vertebral deformities." },
    { pmid := 42997816, year := 2026, kind := .review, polarity := .supports, note := "Vertebral body hypoplasia, wedging, and anterolisthesis (typically L1 on L2) result in a thoracolumbar kyphosis deformity (Fig. 2) that can occasionally be misdiagnosed as congenital kyphosis [16]." }
  ]

def st_infantileFormImmunodeficiency_recurrentBacterialInfections : Statement where
  id := "st_infantileFormImmunodeficiency_recurrentBacterialInfections"
  text := "immunodeficiency raises recurrent bacterial infections"
  claim := .effect p_infantileFormImmunodeficiency .pos (.phenotype p_recurrentBacterialInfections)
  evidence := [
    { pmid := 36199862, year := 2022, kind := .observational, polarity := .supports, note := "Children with primary immunodeficiency (PID) are prone to recurrent bacterial infections, and these patients generally require lifelong IgG replacement therapy [1, 2] as a result." },
    { pmid := 37834089, year := 2023, kind := .observational, polarity := .supports, note := "Pathogenic variants in CD19 are responsible for common variable immunodeficiency type 3, which shows autosomal recessive inheritance (OMIM #613493) and conditions a severe hypogammaglobulinemia that causes recurrent bacterial infections [17]." },
    { pmid := 38800171, year := 2024, kind := .observational, polarity := .supports, note := "Patients have hypogammaglobulinemia, particularly low amounts of IgG, that increases susceptibility to recurrent bacterial infections, autoimmunity, lymphoproliferation, and malignancy [1]." },
    { pmid := 40322360, year := 2025, kind := .observational, polarity := .supports, note := "Most often, the hypogammaglobulinemia characteristic of this disease leads to recurrent bacterial infections due to a defect in antibody production." },
    { pmid := 40963632, year := 2025, kind := .observational, polarity := .supports, note := "While the clinical phenotype is dominated by recurrent bacterial infections due to humoral immunodeficiency, BTK expression in myeloid and dendritic cell lineages also implicates this kinase in broader immune regulation, including Toll-like receptor signaling and innate antiviral responses (2)." },
    { pmid := 41776486, year := 2026, kind := .observational, polarity := .supports, note := "Bruton disease is a primary immunodeficiency characterized by an absence of mature B lymphocytes (and consequently very low immunoglobulin levels), leading to recurrent bacterial infections from infancy." }
  ]

def st_cerebellarAtrophy_nystagmus : Statement where
  id := "st_cerebellarAtrophy_nystagmus"
  text := "cerebellar atrophy raises nystagmus"
  claim := .effect p_cerebellarAtrophy .pos (.phenotype p_nystagmus)
  evidence := [
    { pmid := 29535429, year := 2018, kind := .review, polarity := .supports, note := "SAMD9L mutations have been reported in a few families with balance problems and nystagmus due to cerebellar atrophy, and may lead to similar hematological disease as seen in SAMD9 mutation carriers, from early childhood to adult years." },
    { pmid := 39416683, year := 2024, kind := .observational, polarity := .supports, note := "Spinocerebellar ataxia type 13 (SCA13) is an autosomal dominant neurodegenerative disorder characterized by cerebellar atrophy, particularly affecting the cerebellar vermis, resulting in a cerebellar syndrome with ataxia, dysarthria and nystagmus (Middlebrooks et al., 2013)." },
    { pmid := 42805613, year := 2026, kind := .review, polarity := .supports, note := "Thirty-one underlying causes of acquired nystagmus were defined with the most common being multiple sclerosis (23 studies), cerebellar degeneration (13 studies) and brainstem infarction/haemorrhage (9 studies)." }
  ]

def st_cerebellarAtrophy_dysarthria : Statement where
  id := "st_cerebellarAtrophy_dysarthria"
  text := "cerebellar atrophy raises dysarthria"
  claim := .effect p_cerebellarAtrophy .pos (.phenotype p_dysarthria)
  evidence := [
    { pmid := 28761810, year := 2017, kind := .observational, polarity := .supports, note := "Cerebellar degeneration leads to symptoms such as limb ataxia, ataxia of stance and gait, dysarthria, and oculomotor disturbance as well as non-motor deficits in executive functions, working memory, language, visuo-spatial cognition and social behavior (Schmahmann and Sherman, 1998)." },
    { pmid := 34385803, year := 2021, kind := .observational, polarity := .supports, note := "We are reporting an unusual presentation of breast cancer patients, i.e., gait ataxia with dysarthria due to paraneoplastic cerebellar atrophy, without any symptoms of Parkinsonism, cognitive and behavioral changes, and sensorineural deficits." },
    { pmid := 39416683, year := 2024, kind := .observational, polarity := .supports, note := "Spinocerebellar ataxia type 13 (SCA13) is an autosomal dominant neurodegenerative disorder characterized by cerebellar atrophy, particularly affecting the cerebellar vermis, resulting in a cerebellar syndrome with ataxia, dysarthria and nystagmus (Middlebrooks et al., 2013)." },
    { pmid := 40191983, year := 2025, kind := .observational, polarity := .supports, note := "Patients present with progressive atrophy of the cerebellum and brainstem primarily leading to unsteady gait, clumsiness, and dysarthria, but also with variable additional features delineating ataxias into over 35 subtypes." },
    { pmid := 42033631, year := 2026, kind := .observational, polarity := .supports, note := "The hereditary cerebellar ataxias (SCAs) are a clinically and genetically heterogeneous group of neurological disorders characterized by progressive gait ataxia, limb incoordination, and dysarthria due to degeneration of the cerebellum and its connections [1, 2]." },
    { pmid := 42489872, year := 2026, kind := .review, polarity := .supports, note := "Cardinal features—gait instability, appendicular dysmetria, dysarthria, and oculomotor abnormalities—arise from Purkinje cell loss and disruption of cerebellar circuitry regardless of the underlying cause [1, 2]." },
    { pmid := 42703731, year := 2026, kind := .observational, polarity := .supports, note := "In this sense, nearly all patients with PMM2‐CDG experience cerebellar atrophy, which leads to a cerebellar syndrome characterized as axial and peripheral ataxia, abnormal eye movements, dysarthria, and cognitive deficits, and is a key driver of disease burden [6]." }
  ]

end BioLean.Diseases.AlphaMannosidosis
