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

def st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalStenosisWithReducedInterpedicularDistance : Statement where
  id := "st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalStenosisWithReducedInterpedicularDistance"
  text := "congenital spinal-canal constraint with superimposed degeneration raises spinal stenosis with reduced interpedicular distance"
  claim := .effect s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration .pos (.phenotype p_spinalStenosisWithReducedInterpedicularDistance)
  evidence := [
    { pmid := 35908138, year := 2022, kind := .observational, polarity := .supports, note := "Foramen magnum compression due to accelerated ossification and spinal canal stenosis secondary to reduced interpedicular distance is a hallmark of achondroplasia, driven by G380R nucleotide pair substitution." },
    { pmid := 36814258, year := 2023, kind := .observational, polarity := .supports, note := "The spinal canal is congenitally narrow in all people with achondroplasia, due to the short pedicles and reduced interpedicular distance [4, 11, 12]. The narrow canal, combined with thoracolumbar kyphosis, lumbar hyperlordosis, and acquired age-related degenerative changes, give a high lifetime risk in achondroplasia for developing symptomatic spinal stenosis [4, 11, 13–15]." },
    { pmid := 37280669, year := 2023, kind := .observational, polarity := .supports, note := "Spinal stenosis results from combination of shortened pedicle length leading to a diminished sagittal canal length as well as decreased interpedicular distance leading to a diminished coronal canal length [9, 16, 18]." },
    { pmid := 40900855, year := 2025, kind := .review, polarity := .supports, note := "Spinal manifestations of achondroplasia include the following: (1) Foramen magnum stenosis and short clivus; (2) Craniocervical spinal canal stenosis resulting in cervicomedullary compression; (3) Posterior vertebral scalloping; (4) Thoracic spine stenosis; (5) Thoracolumbar kyphosis and lumbar hyperlordosis; and (6) Reduced pedicle length and interpedicular distance particularly in the lumbar spine causing spinal stenosis[9-12]." }
  ]

def st_cranialBaseAndVertebralSynchondrosisDysplasia_narrowVertebralInterpedicularDistance : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_narrowVertebralInterpedicularDistance"
  text := "cranial-base and vertebral synchondrosis dysplasia raises narrow vertebral interpedicular distance"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_narrowVertebralInterpedicularDistance)
  evidence := [
    { pmid := 21221226, year := 2011, kind := .observational, polarity := .supports, note := "The cause of narrow spinal canal in achondroplasia is a disorder of enchondral ossification, which results in early fusion of the pedicles to the vertebral bodies at the neurocentral synchrondosis.1–7 Therefore, the cross-sectional area of spinal canal is consequently narrowed by shortened pedicles and decreased interpedicular distance, which leaves a reduced space available for the neural elements.89" },
    { pmid := 31903369, year := 2019, kind := .observational, polarity := .supports, note := "Achondroplasia is an autosomal dominant genetic disease that affects the fibroblast growth factor receptor 3 (FGFR3) gene but also can be found as a new mutation in certain populations.[1] The effect on intracartilaginous ossification during the development of the spine can result in an unusual anatomy such as thoracolumbar kyphosis, short pedicles, and a progressive decrease in the interpedicular distance in a craniocaudal direction, resulting in a narrow spinal canal.[23] Other findings include an underdeveloped and narrow sacrum." },
    { pmid := 36362274, year := 2022, kind := .review, polarity := .supports, note := "This leads to the formation of short, thickened vertebrae, which decreases interpedicular distance in the caudal direction." }
  ]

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
    { pmid := 33761804, year := 2021, kind := .other, polarity := .supports, note := "Stenosis of the foramen magnum has the potential to compromise the neural and vascular structures passing through this region and poses significant medical risks to all children born with this condition. Compression of vital brainstem structures including central respiratory centers, cranial nerve nuclei and cranial nerves can occur resulting in disordered breathing." },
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

def st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_shortRibs : Statement where
  id := "st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_shortRibs"
  text := "prolonged fgfr3 signaling in growth-plate chondrocytes raises short ribs"
  claim := .effect s_prolongedFGFR3SignalingInGrowthPlateChondrocytes .pos (.phenotype p_shortRibs)
  evidence := [
    { pmid := 28895939, year := 2017, kind := .review, polarity := .supports, note := "Typical physical characteristics of individuals with achondroplasia are considered to be an effect of increased FGFR3 signaling on endochondral bone and include short stature, rhizomelic shortening of the ribs, frontal bossing, macrocephaly, midface hypoplasia, lumbar lordosis, limitation of elbow extension, genu varum, and trident hand [69]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_shortRibs: no sound quote, no statement.

-- st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_generalizedJointHypermobility: no sound quote, no statement.

-- st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_kneeJointHypermobility: no sound quote, no statement.

-- st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_hipJointHypermobility: no sound quote, no statement.

def st_upperAirwayObstruction_respiratoryDistress : Statement where
  id := "st_upperAirwayObstruction_respiratoryDistress"
  text := "upper airway obstruction raises respiratory distress"
  claim := .effect p_upperAirwayObstruction .pos (.phenotype p_respiratoryDistress)
  evidence := [
    { pmid := 37230968, year := 2023, kind := .review, polarity := .supports, note := "OSAS is a sleep-related breathing disorder associated with an obstruction in the upper airway that results in an increased breathing effort and inadequate ventilation." },
    { pmid := 42607588, year := 2026, kind := .observational, polarity := .supports, note := "Upper airway obstruction (UAO) often remains undetected in infants and may result in an increased work of breathing, failure to thrive and fragmented sleep, potentially impairing neurocognitive development." }
  ]

def st_floppyInfant_feedingDifficulties : Statement where
  id := "st_floppyInfant_feedingDifficulties"
  text := "floppy infant raises feeding difficulties"
  claim := .effect p_floppyInfant .pos (.phenotype p_feedingDifficulties)
  evidence := [
    { pmid := 28895939, year := 2017, kind := .review, polarity := .supports, note := "Young patients with DS may have hypotonia that contributes to poor motor development, feeding difficulties during infancy, and sleep disordered breathing." },
    { pmid := 30606190, year := 2019, kind := .review, polarity := .supports, note := "Early in life feeding difficulties may arise because of tachypnea, gastroesophageal reflux, oromotor hypotonia or some combination of these." }
  ]

def st_thoracicHypoplasia_pulmonaryHypoplasia : Statement where
  id := "st_thoracicHypoplasia_pulmonaryHypoplasia"
  text := "thoracic hypoplasia raises pulmonary hypoplasia"
  claim := .effect p_thoracicHypoplasia .pos (.phenotype p_pulmonaryHypoplasia)
  evidence := [
    { pmid := 34223453, year := 2020, kind := .observational, polarity := .supports, note := "We hypothesize that this is due to a combination of upper airway obstruction, tracheomalacia, abnormal pulmonary anatomy, and pulmonary hypoplasia due to small ribs and a narrow chest.16 Although we suspect that infants with TD who are unable to be ventilated despite all interventions are in the majority, we note that there is a subset of patients who have the potential to survive when offered respiratory support." },
    { pmid := 34597445, year := 2022, kind := .observational, polarity := .supports, note := "Respiratory failure in TD is attributed to pulmonary hypoplasia secondary to thoracic cage hypoplasia." },
    { pmid := 37315079, year := 2023, kind := .observational, polarity := .supports, note := "The pulmonary hypoplasia is thought to be a consequence of lung growth restriction in utero caused by the abnormally small thoracic cavity due to the shortened ribs; however, lung-patterning defects may contribute." },
    { pmid := 41869141, year := 2026, kind := .observational, polarity := .supports, note := "It is characterized by marked rhizomelic limb shortening, a narrow thoracic cage resulting in pulmonary hypoplasia, macrocephaly with frontal bossing, bowed femora, and platyspondyly [1]." },
    { pmid := 42596956, year := 2026, kind := .review, polarity := .supports, note := "Thoracic evaluation is critical, as a narrowed chest may lead to pulmonary hypoplasia, which is the major cause of perinatal mortality in severe skeletal dysplasias." }
  ]

-- st_thoracicHypoplasia_polyhydramnios: no sound quote, no statement.

def st_floppyInfant_kyphosis : Statement where
  id := "st_floppyInfant_kyphosis"
  text := "floppy infant raises kyphosis"
  claim := .effect p_floppyInfant .pos (.phenotype p_kyphosis)
  evidence := [
    { pmid := 35986266, year := 2022, kind := .review, polarity := .supports, note := "Pauli [3] has proposed that appearance of kyphosis is related to hypotonia, macrocephaly and ligamentous laxity, causing a C-sitting posture." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_kyphosis : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_kyphosis"
  text := "impaired endochondral ossification and chondrodysplasia raises kyphosis"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_kyphosis)
  evidence := [
    { pmid := 32580780, year := 2020, kind := .review, polarity := .supports, note := "Pathology of the spinal column appears where there is physeal growth, including the skull base (foramen magnum), odontoid process, neuro-central synchondrosis and vertebral endplates. Growth disturbance in these areas of the spine results in foramen magnum stenosis, atlantoaxial instability, spinal stenosis, kyphosis and scoliosis." },
    { pmid := 38832540, year := 2024, kind := .observational, polarity := .supports, note := "The result is a slowdown of bone growth at the growth plate, causing characteristic craniofacial and spinal abnormalities: macrocephaly with limited neck extension, midfacial retrusion, large tongue, severe kyphosis, and scoliosis[1‒2]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_severePlatyspondyly: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_shortFemoralNeck : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_shortFemoralNeck"
  text := "impaired endochondral ossification and chondrodysplasia raises short femoral neck"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_shortFemoralNeck)
  evidence := [
    { pmid := 42888238, year := 2026, kind := .mechanistic, polarity := .supports, note := "Similar to other long bones, the femoral necks were shorter due to abnormal endochondral ossification." }
  ]

def st_craniofacialAndUpperAirwayRestriction_choanalStenosis : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_choanalStenosis"
  text := "craniofacial and upper-airway restriction raises choanal stenosis"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_choanalStenosis)
  evidence := [
    { pmid := 39484187, year := 2023, kind := .observational, polarity := .supports, note := "The combination of midface hypoplasia, micrognathia, and depressed nasal bridge causing narrow nasal passages or choanal stenosis, relative adenoid and tonsillar hyper-trophy, relative macroglossia, a high palate and decreased temporomandibular joint mobility and airway muscle hypotonia predisposes these patients to upper airway obstruction and OSA." }
  ]

def st_depressedNasalBridge_choanalStenosis : Statement where
  id := "st_depressedNasalBridge_choanalStenosis"
  text := "depressed nasal bridge raises choanal stenosis"
  claim := .effect p_depressedNasalBridge .pos (.phenotype p_choanalStenosis)
  evidence := [
    { pmid := 39484187, year := 2023, kind := .observational, polarity := .supports, note := "The combination of midface hypoplasia, micrognathia, and depressed nasal bridge causing narrow nasal passages or choanal stenosis, relative adenoid and tonsillar hyper-trophy, relative macroglossia, a high palate and decreased temporomandibular joint mobility and airway muscle hypotonia predisposes these patients to upper airway obstruction and OSA." }
  ]

def st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_femoralBowing : Statement where
  id := "st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_femoralBowing"
  text := "fgfr3 p.gly380arg gain-of-function with impaired receptor down-regulation raises femoral bowing"
  claim := .effect s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation .pos (.phenotype p_femoralBowing)
  evidence := [
    { pmid := 28230213, year := 2017, kind := .mechanistic, polarity := .supports, note := "Furthermore, the femurs were short, curved, and thick with widened diaphyses and flared metaphyses in FGFR3ACH mice (Fig. 4J), which are very similar to phenotypes observed in ACH patients." }
  ]

def st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_flaredMetaphysis : Statement where
  id := "st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_flaredMetaphysis"
  text := "fgfr3 p.gly380arg gain-of-function with impaired receptor down-regulation raises flared metaphysis"
  claim := .effect s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation .pos (.phenotype p_flaredMetaphysis)
  evidence := [
    { pmid := 28230213, year := 2017, kind := .mechanistic, polarity := .supports, note := "Furthermore, the femurs were short, curved, and thick with widened diaphyses and flared metaphyses in FGFR3ACH mice (Fig. 4J), which are very similar to phenotypes observed in ACH patients." }
  ]

def st_lumbarHyperlordosis_limitedHipExtension : Statement where
  id := "st_lumbarHyperlordosis_limitedHipExtension"
  text := "lumbar hyperlordosis raises limited hip extension"
  claim := .effect p_lumbarHyperlordosis .pos (.phenotype p_limitedHipExtension)
  evidence := [
    { pmid := 38610900, year := 2024, kind := .observational, polarity := .supports, note := "Additionally, hip flexion contractures occur in children with achondroplasia, which is believed to be due to uncorrected lumbosacral lordosis [26]. This postural deviation in the hip joint could be a contributing factor to reducing hip extension in children with achondroplasia." }
  ]

def st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_shortFemur : Statement where
  id := "st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_shortFemur"
  text := "fgfr3 p.gly380arg gain-of-function with impaired receptor down-regulation raises short femur"
  claim := .effect s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation .pos (.phenotype p_shortFemur)
  evidence := [
    { pmid := 28230213, year := 2017, kind := .mechanistic, polarity := .supports, note := "Femur length was reduced by 15% in FGFR3ACH/+ mice and 42% in FGFR3ACH/ACH mice compared with WT mice (Fig. 2C)." },
    { pmid := 32929070, year := 2020, kind := .mechanistic, polarity := .supports, note := "The skull of the Fgfr3G369C del/+ mouse was significantly returned to normal size compared with the mutant skull, and the significantly shortened femur and tibia were returned to the same level with wild-type mouse (Fig. 4f, g, Supplementary Fig. 8c)." },
    { pmid := 33784257, year := 2021, kind := .mechanistic, polarity := .supports, note := "Interestingly, we observed that tibias and femurs from 2-week-old mice expressing 2 FGFR3-G380R alleles were only shorter in male mice." }
  ]

def st_growthPlateChondrocyteDysregulation_neonatalShortLimbShortStature : Statement where
  id := "st_growthPlateChondrocyteDysregulation_neonatalShortLimbShortStature"
  text := "growth-plate chondrocyte dysregulation raises neonatal short-limb short stature"
  claim := .effect s_growthPlateChondrocyteDysregulation .pos (.phenotype p_neonatalShortLimbShortStature)
  evidence := [
    { pmid := 42098082, year := 2026, kind := .review, polarity := .supports, note := "Inactivation of a gene that targets PTHrP or its receptor can lead to premature hypertrophy of chondrocytes, leading to fatal short-limb dwarfism in newborn mice.[53] Overexpression of PTHrP in chondrocytes significantly delays the process of chondrocyte hypertrophy and endochondral ossification, resulting in newborn mice with only cartilaginous endoskeletons.[54] Mutations in the Pth1r gene cause achondroplasia, which is characterized by later bone maturation, shortened long bones, and increased bone density.[55] Furthermore, the negative feedback loop formed by Ihh and PTHrP is a key signaling pathway regulating cartilage development.[56] Ihh is mainly synthesized and secreted by prehypertrophic chondrocytes and early hypertrophic chondrocytes, and is involved in the regulation of chondrocyte differentiation, playing an important role in bone development and metabolism.[57] Ihh promotes the transformation of chondrocytes from proliferative to hypertrophic states.[56] Increasing Ihh levels also promote the secretion of PTHrP by the perichondrium, and PTHrP bind to its receptor PTH1R to inhibit the hypertrophy and maturation of chondrocytes, thus forming a PTHrP–Ihh negative feedback loop to dynamically regulate the endochondral ossification process.[17,58,59]" }
  ]

def st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_shortNasalBridge : Statement where
  id := "st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_shortNasalBridge"
  text := "fgfr3 p.gly380arg gain-of-function with impaired receptor down-regulation raises short nasal bridge"
  claim := .effect s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation .pos (.phenotype p_shortNasalBridge)
  evidence := [
    { pmid := 31371388, year := 2019, kind := .mechanistic, polarity := .supports, note := "Mice with activating FGFR3 mutations have a smaller body size, kinky tails, dorsal kyphosis, a dome-shaped skull, shorter long bones encompassing disorganized chondrocyte columns in growth plates, shortening of the nasal and frontal bones of the skull, misaligned closure of the upper/lower incisors, and delayed formation of secondary ossification centers (Wang et al., 1999), traits seen in the quadruple TIMP knockouts." }
  ]

-- st_craniofacialAndUpperAirwayRestriction_malarFlattening: no sound quote, no statement.

def st_floppyInfant_polyhydramnios : Statement where
  id := "st_floppyInfant_polyhydramnios"
  text := "floppy infant raises polyhydramnios"
  claim := .effect p_floppyInfant .pos (.phenotype p_polyhydramnios)
  evidence := [
    { pmid := 26377239, year := 2016, kind := .review, polarity := .supports, note := "For Deletion-6, polyhydramnios would be explained by body factors, because one of two siblings with Deletion-6 manifests feeding difficulty and both siblings have muscular hypotonia that can cause polyhydramnios.5, 48 In addition, placentomegaly is not described in the two siblings with Deletion-6, although no description of a particular phenotype does not necessarily indicate the lack of a corresponding phenotype." },
    { pmid := 27099744, year := 2016, kind := .observational, polarity := .supports, note := "This early presentation of polyhydramnios is most likely caused by hypotonia and diminished fetal movements." },
    { pmid := 29553044, year := 2018, kind := .observational, polarity := .supports, note := "Intrauterine hypotonia causes polyhydramnios, malpresentation and reduced FMs leading to an increased prevalence of operative delivery." },
    { pmid := 33681108, year := 2021, kind := .observational, polarity := .supports, note := "Intrauterine hypotonia causes polyhydramnios, malpresentation, and reduced fetal movements, leading to a higher probability of cesarean." }
  ]

def st_polyhydramnios_prematureRuptureOfMembranes : Statement where
  id := "st_polyhydramnios_prematureRuptureOfMembranes"
  text := "polyhydramnios raises premature rupture of membranes"
  claim := .effect p_polyhydramnios .pos (.phenotype p_prematureRuptureOfMembranes)
  evidence := [
    { pmid := 39902326, year := 2025, kind := .observational, polarity := .supports, note := "Although the causes of PROM remain unclear, several factors have been implicated, including age, previous preterm birth, smoking, polyhydramnios, urinary and sexually transmitted infections, previous PROM, caesarean section and cervical incompetence (ACOG Committee on Practice Bulletins-Obstetrics, 2007; Kaye, 2001; Kilpatrick et al., 2006; Puji Astuti, Ariyani & Mahayati, 2022)." },
    { pmid := 39926690, year := 2025, kind := .observational, polarity := .supports, note := "Both insulin resistance and inflammatory responses may contribute to the decreased ability of alveolar cells to synthesize PS, thereby increasing the risk of NRDS.18-20 Causes of PROM include infection, polyhydramnios, and incompetence of the internal orifice of the uterus." },
    { pmid := 42004520, year := 2026, kind := .observational, polarity := .supports, note := "Several factors elevate the risk of PROM; including a previous history of preterm delivery; genital tract infection; lower socioeconomic status; cigarette smoking; uterine over-distension (e.g.; polyhydramnios or multiple pregnancy); cervical procedures (e.g.; cerclage) or amniocentesis; cervical insufficiency; extremes of maternal age; multiparity; antepartum hemorrhage; and history of abortion(Addisu et al., 2020; Jena et al., 2022)." }
  ]

end BioLean.Diseases.Achondroplasia
