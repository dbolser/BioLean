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

end BioLean.Diseases.AlphaMannosidosis
