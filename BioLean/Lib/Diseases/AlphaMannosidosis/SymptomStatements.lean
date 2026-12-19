import BioLean
import BioLean.Lib.Diseases.AlphaMannosidosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alpha_mannosidosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AlphaMannosidosis

-- st_skeletalAndCraniofacialStorageManifestations_malarFlattening: no sound quote, no statement.

-- st_neurodevelopmentalAndMotorImpairment_cerebellarAtrophy: no sound quote, no statement.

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

-- st_man2b1LysosomalAlphaMannosidaseDeficiency_decreasedCirculatingAlphaMannosidaseActivity: no sound quote, no statement.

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

end BioLean.Diseases.AlphaMannosidosis
