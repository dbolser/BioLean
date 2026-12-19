import BioLean
import BioLean.Lib.Diseases.Achondroplasia.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/achondroplasia/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Achondroplasia

-- st_craniofacialAndUpperAirwayRestriction_abnormalMidfaceMorphology: no sound quote, no statement.

def st_craniofacialAndUpperAirwayRestriction_hearingImpairment : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_hearingImpairment"
  text := "craniofacial and upper-airway restriction raises hearing impairment"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_hearingImpairment)
  evidence := [
    { pmid := 41516936, year := 2025, kind := .observational, polarity := .supports, note := "These complications arise from the unique craniofacial morphology that characterizes the disorder—short cranial base, midface hypoplasia, and narrow nasopharyngeal space—which together alter ventilation of the middle ear and upper airway [3]. The resulting mechanical and functional impairments predispose to chronic otitis media, recurrent effusions, Eustachian-tube dysfunction, and progressive hearing loss." }
  ]

def st_reducedLongitudinalGrowthOfEndochondralBones_motorDelay : Statement where
  id := "st_reducedLongitudinalGrowthOfEndochondralBones_motorDelay"
  text := "reduced longitudinal growth of endochondral bones raises motor delay"
  claim := .effect s_reducedLongitudinalGrowthOfEndochondralBones .pos (.phenotype p_motorDelay)
  evidence := [
    { pmid := 36628540, year := 2023, kind := .review, polarity := .supports, note := "Motor development is typically delayed, 12 , 13 likely because of the biomechanical challenges resulting from rhizomelic shortening, hypotonia, macrocephaly and ligamentous laxity." },
    { pmid := 41764752, year := 2026, kind := .observational, polarity := .supports, note := "It is caused by gain-of-function mutations in the fibroblast growth factor receptor 3 gene (FGFR3), which lead to an impaired endochondral ossification resulting in a disproportionate short stature[3–5]. The disproportionality, alongside a macrocephaly and a generalized muscular hypotonia – whose underlying cause remains unclear – contribute to atypical motor development and delayed motor milestones in children with achondroplasia compared to unaffected peers[5,6]." }
  ]

def st_craniofacialAndUpperAirwayRestriction_upperAirwayObstruction : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_upperAirwayObstruction"
  text := "craniofacial and upper-airway restriction raises upper airway obstruction"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_upperAirwayObstruction)
  evidence := [
    { pmid := 41516936, year := 2025, kind := .observational, polarity := .supports, note := "Children with achondroplasia frequently develop early otologic disease, upper airway obstruction, and sleep-disordered breathing. These complications arise from the unique craniofacial morphology that characterizes the disorder—short cranial base, midface hypoplasia, and narrow nasopharyngeal space—which together alter ventilation of the middle ear and upper airway [3]." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Most are related to craniofacial anatomy, including midface hypoplasia, short and narrow Eustachian tubes, and relative adenotonsillar hypertrophy, which predispose to middle ear dysfunction and upper airway obstruction [21,24]." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_genuVarum : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_genuVarum"
  text := "impaired endochondral ossification and chondrodysplasia raises genu varum"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_genuVarum)
  evidence := [
    { pmid := 41140768, year := 2025, kind := .observational, polarity := .supports, note := "Abnormal endochondral ossification leads to shortened proximal long bones and characteristic genu varum [2]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_femoralBowing: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_shortLongBone : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_shortLongBone"
  text := "impaired endochondral ossification and chondrodysplasia raises short long bone"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_shortLongBone)
  evidence := [
    { pmid := 42306228, year := 2026, kind := .review, polarity := .supports, note := "Hyperactivation of MAPK/ERK signaling induces cell cycle arrest and premature differentiation of growth plate chondrocytes, thereby impairing endochondral ossification. Experimental models with constitutive activation of MAPK/ERK signaling in chondrocytes closely recapitulate the ACH phenotype, underscoring the central role of this pathway in growth plate failure [8-10]. Clinically, this manifests as shortened long bones with rhizomelic limb disproportion, macrocephaly with frontal bossing, and narrowing of the skull base and spinal canal [2]." }
  ]

def st_reducedLongitudinalGrowthOfEndochondralBones_disproportionateShortStature_2 : Statement where
  id := "st_reducedLongitudinalGrowthOfEndochondralBones_disproportionateShortStature_2"
  text := "reduced longitudinal growth of endochondral bones raises disproportionate short stature"
  claim := .effect s_reducedLongitudinalGrowthOfEndochondralBones .pos (.phenotype p_disproportionateShortStature_2)
  evidence := [
    { pmid := 42028063, year := 2026, kind := .review, polarity := .supports, note := "Symptoms include macrocephaly, frontal bossing, spinal stenosis, cervicomedullary compression, thoracolumbar kyphosis, lumbar lordosis, reduced elbow range of motion, genu varum, and rhizomelic shortening of the limbs, leading to disproportionate short stature." }
  ]

-- st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalStenosisWithReducedInterpedicularDistance: no sound quote, no statement.

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_narrowVertebralInterpedicularDistance: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_neonatalShortLimbShortStature: no sound quote, no statement.

def st_craniofacialAndUpperAirwayRestriction_recurrentOtitisMedia : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_recurrentOtitisMedia"
  text := "craniofacial and upper-airway restriction raises recurrent otitis media"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_recurrentOtitisMedia)
  evidence := [
    { pmid := 24653923, year := 2013, kind := .observational, polarity := .supports, note := "High rates of otitis media have been considered secondary to the orientation and size of the Eustachian tube as well as impairment of nasal airflow and temporal bone abnormalities." },
    { pmid := 40821249, year := 2025, kind := .review, polarity := .supports, note := "It is characterized by rhizomelic limb shortening, macrocephaly, and midface hypoplasia, which can lead to significant medical complications, including foramen magnum and spinal stenoses, sleep apnea, and recurrent otitis media [1]." }
  ]

def st_foramenMagnumStenosis_brainStemCompression : Statement where
  id := "st_foramenMagnumStenosis_brainStemCompression"
  text := "small foramen magnum raises brain stem compression"
  claim := .effect p_foramenMagnumStenosis .pos (.phenotype p_brainStemCompression)
  evidence := [
    { pmid := 33761804, year := 2021, kind := .review, polarity := .supports, note := "Stenosis of the foramen magnum has the potential to compromise the neural and vascular structures passing through this region and poses significant medical risks to all children born with this condition. Compression of vital brainstem structures including central respiratory centers, cranial nerve nuclei and cranial nerves can occur resulting in disordered breathing." },
    { pmid := 33827611, year := 2021, kind := .observational, polarity := .supports, note := "In infants, foramen magnum stenosis is the most severe complication, potentially causing compression of the brain stem, hydrocephalus, central sleep apnea and sudden death [1, 3, 4]." },
    { pmid := 37501185, year := 2023, kind := .review, polarity := .supports, note := "Narrowing of the foramen magnum can lead to compression of the brainstem and spinal cord, and result in sleep apnoea and sudden death." },
    { pmid := 38623108, year := 2024, kind := .observational, polarity := .supports, note := "Foramen magnum stenosis is one of the most severe complications in infants with achondroplasia and can potentially lead to brainstem compression, sleep-disordered breathing (SDB), and even sudden death [5]." },
    { pmid := 39590755, year := 2024, kind := .observational, polarity := .supports, note := "A small and misshapen foramen magnum can result in compression of the brainstem and spinal cord, leading to frequent apnea episodes which greatly increase the risk of sudden infant death syndrome in infancy [15,16]." },
    { pmid := 40178985, year := 2025, kind := .mechanistic, polarity := .supports, note := "The size of the foramen magnum is of particular clinical importance, as its reduced size can cause compression of the brain stem and spinal cord, resulting in significant morbidity and mortality in infants with ACH (37–40)." }
  ]

def st_floppyInfant_motorDelay : Statement where
  id := "st_floppyInfant_motorDelay"
  text := "floppy infant raises motor delay"
  claim := .effect p_floppyInfant .pos (.phenotype p_motorDelay)
  evidence := [
    { pmid := 28224446, year := 2017, kind := .review, polarity := .supports, note := "Children with achondroplasia present motor delays notably to acquire standing position and walking due to muscle hypotonia and ligamentous laxity." },
    { pmid := 29972438, year := 2018, kind := .observational, polarity := .supports, note := "Motor development is constantly delayed in achondroplasic patients due to the large head size compared to the small body and the transient hypotonia 6,7." },
    { pmid := 32144686, year := 2020, kind := .review, polarity := .supports, note := "Hyperextensibility of joints and mild–moderate muscular hypotonia lead to delayed motor milestones and worsening of hyperlordosis [10]." },
    { pmid := 36628540, year := 2023, kind := .review, polarity := .supports, note := "Motor development is typically delayed, 12 , 13 likely because of the biomechanical challenges resulting from rhizomelic shortening, hypotonia, macrocephaly and ligamentous laxity." },
    { pmid := 41764752, year := 2026, kind := .observational, polarity := .supports, note := "The disproportionality, alongside a macrocephaly and a generalized muscular hypotonia – whose underlying cause remains unclear – contribute to atypical motor development and delayed motor milestones in children with achondroplasia compared to unaffected peers[5,6]." }
  ]

def st_foramenMagnumStenosis_motorDelay : Statement where
  id := "st_foramenMagnumStenosis_motorDelay"
  text := "small foramen magnum raises motor delay"
  claim := .effect p_foramenMagnumStenosis .pos (.phenotype p_motorDelay)
  evidence := [
    { pmid := 29972438, year := 2018, kind := .observational, polarity := .supports, note := "Reduced foramen magnum size might cause compression of the brainstem at the craniocervical junction and therefore results in elevated frequency of hypotonia, tetraparesia, motor developmental delay, central apnea, and sudden death 5." },
    { pmid := 34597445, year := 2022, kind := .observational, polarity := .supports, note := "Hydrocephalus and stenosis of the foramen magnum may be partly responsible for this developmental delay, particularly for motor delay." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "In infancy, the major concern is foramen magnum stenosis with cervicomedullary compression. This may present with central apnea, generalized hypotonia, delayed motor development, or, in severe cases, life-threatening neurological compromise." }
  ]

def st_cranialBaseAndVertebralSynchondrosisDysplasia_craniocervicalJunctionConstriction : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_craniocervicalJunctionConstriction"
  text := "cranial-base and vertebral synchondrosis dysplasia raises craniocervical junction constriction"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_craniocervicalJunctionConstriction)
  evidence := [
    { pmid := 41354855, year := 2025, kind := .observational, polarity := .supports, note := "It is often associated with spinal canal stenosis in children, such as craniocervical junction stenosis due to a shortened skull base, thoracolumbar kyphosis due to wedge-shaped vertebrae, and lumbar spinal canal stenosis (LSCS) [7]." }
  ]

end BioLean.Diseases.Achondroplasia
