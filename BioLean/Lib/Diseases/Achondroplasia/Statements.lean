import BioLean
import BioLean.Lib.Diseases.Achondroplasia

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/achondroplasia/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Achondroplasia

def st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_prolongedFGFR3SignalingInGrowthPlateChondrocytes : Statement where
  id := "st_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation_prolongedFGFR3SignalingInGrowthPlateChondrocytes"
  text := "fgfr3 p.gly380arg gain-of-function with impaired receptor down-regulation raises prolonged fgfr3 signaling in growth-plate chondrocytes"
  claim := .effect s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation .pos (.phenotype s_prolongedFGFR3SignalingInGrowthPlateChondrocytes)
  evidence := [
    { pmid := 41148554, year := 2025, kind := .review, polarity := .supports, note := "The underlying genetic etiology of ACH is a defect in the fibroblast growth factor receptor 3 (FGFR3) gene. This defect constitutively activates the mitogen-activated protein kinase (MAPK) extracellular pathway in chondrocytes leading to inhibition of normal endochondral ossification and limiting bone growth [3, 4]." },
    { pmid := 41748604, year := 2026, kind := .mechanistic, polarity := .supports, note := "These genetically modified mice, together with in vitro experiments, revealed that gain-of-function mutations in Fgfr3 inhibit the proliferation of proliferative zone chondrocytes and the hypertrophy of hypertrophic zone chondrocytes by activating the MAPK/ERK18 and STAT signaling pathways19." },
    { pmid := 41954527, year := 2026, kind := .mechanistic, polarity := .supports, note := "ACH is caused by an activating mutation of the fibroblast growth factor receptor 3 (FGFR3) gene, leading to overactivation of the receptor and downstream pathways such as MAPK/ERK, PI3K/AKT, STAT and RAS/MAPK pathways that affect chondrocyte proliferation, differentiation and survival (Ornitz and Marie, 2015)." },
    { pmid := 42650460, year := 2026, kind := .review, polarity := .supports, note := "In most patients, this effect is produced by the recurrent p.Gly380Arg substitution. The variant makes FGFR3 partly ligand-independent and more likely to become activated even without normal fibroblast growth factor stimulation. As a result, signaling remains persistently increased, and chondrocyte proliferation and maturation are chronically suppressed." },
    { pmid := 42877102, year := 2026, kind := .review, polarity := .supports, note := "In this disorder, activating FGFR3 variants suppress chondrocyte proliferation and differentiation, largely through activation of the MAPK pathway (Högler and Ward, 2020)." },
    { pmid := 42883818, year := 2026, kind := .review, polarity := .supports, note := "The achondroplasia-associated p.Gly380Arg substitution increases FGFR3 signaling and shifts growth-plate dynamics toward reduced proliferative zone expansion and impaired hypertrophic maturation [4]." },
    { pmid := 42939685, year := 2026, kind := .review, polarity := .supports, note := "Gain-of-function mutations in FGFR3 cause achondroplasia and related skeletal dysplasias through constitutive activation of MAPK signaling in growth plate chondrocytes, demonstrating the developmental consequences of sustained FGFR3 activity [11,61]." }
  ]

def st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_growthPlateChondrocyteDysregulation : Statement where
  id := "st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_growthPlateChondrocyteDysregulation"
  text := "prolonged fgfr3 signaling in growth-plate chondrocytes raises growth-plate chondrocyte dysregulation"
  claim := .effect s_prolongedFGFR3SignalingInGrowthPlateChondrocytes .pos (.phenotype s_growthPlateChondrocyteDysregulation)
  evidence := [
    { pmid := 14871928, year := 2004, kind := .mechanistic, polarity := .supports, note := "These observations suggest a model in which Fgfr3 signaling inhibits bone growth by inhibiting chondrocyte differentiation through the MAPK pathway and by inhibiting chondrocyte proliferation through Stat1." }
  ]

def st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_primaryCiliumShorteningAndDisruptedCiliarySignaling : Statement where
  id := "st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_primaryCiliumShorteningAndDisruptedCiliarySignaling"
  text := "prolonged fgfr3 signaling in growth-plate chondrocytes raises primary cilium shortening and disrupted ciliary signaling"
  claim := .effect s_prolongedFGFR3SignalingInGrowthPlateChondrocytes .pos (.phenotype s_primaryCiliumShorteningAndDisruptedCiliarySignaling)
  evidence := [
    { pmid := 29040558, year := 2018, kind := .inVitro, polarity := .supports, note := "Here we showed that in chondrocytes from human (ACH, TD) and mouse Fgfr3Y367C/+ cartilage, the constitutively active FGFR3 perturbed PC length and the sorting and trafficking of intraflagellar transport (IFT) 20 to the PC." }
  ]

-- st_primaryCiliumShorteningAndDisruptedCiliarySignaling_growthPlateChondrocyteDysregulation: no sound quote, no statement.

-- st_growthPlateChondrocyteDysregulation_impairedEndochondralOssificationAndChondrodysplasia: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_reducedLongitudinalGrowthOfEndochondralBones : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_reducedLongitudinalGrowthOfEndochondralBones"
  text := "impaired endochondral ossification and chondrodysplasia raises reduced longitudinal growth of endochondral bones"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype s_reducedLongitudinalGrowthOfEndochondralBones)
  evidence := [
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Constitutive activation of fibroblast growth factor receptor 3 impairs chondrocyte proliferation and differentiation and disrupts endochondral ossification, resulting in reduced longitudinal bone growth." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_cranialBaseAndVertebralSynchondrosisDysplasia: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_congenitalSpinalCanalConstraintWithSuperimposedDegeneration : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_congenitalSpinalCanalConstraintWithSuperimposedDegeneration"
  text := "impaired endochondral ossification and chondrodysplasia raises congenital spinal-canal constraint with superimposed degeneration"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration)
  evidence := [
    { pmid := 41783511, year := 2026, kind := .observational, polarity := .supports, note := "In individuals with achondroplasia, disrupted bone ossification causes truncated and thickened spinal pedicles, leading to narrowing of the spinal canal [6-8]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_elbowContracture: no sound quote, no statement.

-- st_impairedEndochondralOssificationAndChondrodysplasia_radialHeadDislocation: no sound quote, no statement.

-- st_impairedEndochondralOssificationAndChondrodysplasia_limitedElbowExtension: no sound quote, no statement.

-- st_impairedEndochondralOssificationAndChondrodysplasia_thoracicHypoplasia: no sound quote, no statement.

-- st_impairedEndochondralOssificationAndChondrodysplasia_restrictiveVentilatoryDefect: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_bowingOfTheLegs : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_bowingOfTheLegs"
  text := "impaired endochondral ossification and chondrodysplasia raises bowing of the legs"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_bowingOfTheLegs)
  evidence := [
    { pmid := 41140768, year := 2025, kind := .observational, polarity := .supports, note := "Abnormal endochondral ossification leads to shortened proximal long bones and characteristic genu varum [2]." }
  ]

-- st_reducedLongitudinalGrowthOfEndochondralBones_disproportionateShortStature: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_rhizomelia: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_limbUndergrowth: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_brachydactyly: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_tridentHand: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_shortMiddlePhalanxOfFinger: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_shortProximalPhalanxOfFinger: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_delayedGrossMotorDevelopment: no sound quote, no statement.

def st_cranialBaseAndVertebralSynchondrosisDysplasia_foramenMagnumStenosis : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_foramenMagnumStenosis"
  text := "cranial-base and vertebral synchondrosis dysplasia raises small foramen magnum"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_foramenMagnumStenosis)
  evidence := [
    { pmid := 2773998, year := 1989, kind := .observational, polarity := .supports, note := "The achondroplastic foramen magnum is small at birth, and during the first year it has a severely impaired rate of growth especially in the transverse dimension. This markedly diminished growth results not only from abnormal endochondral bone growth but also because of abnormal placement and premature fusion of the synchondroses." },
    { pmid := 39423254, year := 2024, kind := .mechanistic, polarity := .supports, note := "We show that premature fusion of the skull base synchondroses occurs immediately after birth and leads to defective cranial development and foramen magnum stenosis in the mouse model to achondroplasia." },
    { pmid := 43044001, year := 2026, kind := .observational, polarity := .supports, note := "Introduction Foramen magnum stenosis (FMS) and ventriculomegaly are frequent in achondroplasia due to cranial base hypoplasia." }
  ]

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_jugularForamenVenousOutflowImpairment: no sound quote, no statement.

def st_cranialBaseAndVertebralSynchondrosisDysplasia_craniofacialAndUpperAirwayRestriction : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_craniofacialAndUpperAirwayRestriction"
  text := "cranial-base and vertebral synchondrosis dysplasia raises craniofacial and upper-airway restriction"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype s_craniofacialAndUpperAirwayRestriction)
  evidence := [
    { pmid := 37072824, year := 2023, kind := .observational, polarity := .supports, note := "Gradual premature fusion of skull base synchondroses contributes to anteroposterior facial growth restriction and subsequent maxillary and midfacial retrusion [19, 20, 39]." }
  ]

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_depressedNasalBridge: no sound quote, no statement.

def st_cranialBaseAndVertebralSynchondrosisDysplasia_cervicalMyelopathy : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_cervicalMyelopathy"
  text := "cranial-base and vertebral synchondrosis dysplasia raises cervical myelopathy"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_cervicalMyelopathy)
  evidence := [
    { pmid := 43044001, year := 2026, kind := .observational, polarity := .supports, note := "Foramen magnum stenosis (FMS) and ventriculomegaly are frequent in achondroplasia due to cranial base hypoplasia. While FMS can cause spinal cord compression, the optimal treatment strategy remains debated." }
  ]

def st_cranialBaseAndVertebralSynchondrosisDysplasia_centralSleepApnea : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_centralSleepApnea"
  text := "cranial-base and vertebral synchondrosis dysplasia raises central sleep apnea"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_centralSleepApnea)
  evidence := [
    { pmid := 30606190, year := 2019, kind := .review, polarity := .supports, note := "Although the interpretation by Tasker et al. [119] of their patients’ signs and symptoms are likely in some ways incorrect, they did demonstrate that basicranial hypoplasia seems not only to cause central apnea but can also result in obstructive apnea [119] (what can be termed centrally mediated obstructive apnea); this might also be the reason for the observations of Sano et al. [120], which are otherwise inexplicable." }
  ]

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_caudalInterpedicularNarrowing: no sound quote, no statement.

def st_jugularForamenVenousOutflowImpairment_hydrocephalus : Statement where
  id := "st_jugularForamenVenousOutflowImpairment_hydrocephalus"
  text := "jugular-foramen venous outflow impairment raises hydrocephalus"
  claim := .effect s_jugularForamenVenousOutflowImpairment .pos (.phenotype p_hydrocephalus)
  evidence := [
    { pmid := 33579320, year := 2021, kind := .observational, polarity := .supports, note := "Other studies described that venous hypertension due to jugular foramen narrowing contributed to the development of hydrocephalus, and the role of CSF flow obstruction by foramen magnum stenosis is relatively small [12, 23, 24]." }
  ]

def st_craniofacialAndUpperAirwayRestriction_midfaceRetrusion : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_midfaceRetrusion"
  text := "craniofacial and upper-airway restriction raises midface retrusion"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_midfaceRetrusion)
  evidence := [
    { pmid := 37072824, year := 2023, kind := .observational, polarity := .supports, note := "Gradual premature fusion of skull base synchondroses contributes to anteroposterior facial growth restriction and subsequent maxillary and midfacial retrusion [19, 20, 39]." }
  ]

def st_craniofacialAndUpperAirwayRestriction_obstructiveSleepApnea : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_obstructiveSleepApnea"
  text := "craniofacial and upper-airway restriction raises obstructive sleep apnea"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_obstructiveSleepApnea)
  evidence := [
    { pmid := 37072824, year := 2023, kind := .observational, polarity := .supports, note := "Obstructive sleep apnea (OSA) [14] in ACH is partially due to midfacial retrusion." }
  ]

def st_craniofacialAndUpperAirwayRestriction_functionalAbnormalityOfTheMiddleEar : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_functionalAbnormalityOfTheMiddleEar"
  text := "craniofacial and upper-airway restriction raises functional abnormality of the middle ear"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_functionalAbnormalityOfTheMiddleEar)
  evidence := [
    { pmid := 41516936, year := 2025, kind := .observational, polarity := .supports, note := "Midface hypoplasia shortens the distance between the nasopharynx and tympanic cavity, leading to a more horizontal Eustachian tube and ineffective clearance of middle-ear secretions." },
    { pmid := 41565440, year := 2026, kind := .review, polarity := .supports, note := "The middle ear clearance function is often affected in ACH due to a shorter and more horizontal eustachian tube.49 This dysfunction can cause middle ear issues, including recurrent or chronic otitis media with effusion (OME), which in turn can cause conductive hearing loss." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Most are related to craniofacial anatomy, including midface hypoplasia, short and narrow Eustachian tubes, and relative adenotonsillar hypertrophy, which predispose to middle ear dysfunction and upper airway obstruction [21,24]." }
  ]

def st_craniofacialAndUpperAirwayRestriction_otitisMediaWithEffusion : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_otitisMediaWithEffusion"
  text := "craniofacial and upper-airway restriction raises otitis media with effusion"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_otitisMediaWithEffusion)
  evidence := [
    { pmid := 34736503, year := 2021, kind := .observational, polarity := .supports, note := "In achondroplasia, midface hypoplasia, short Eustachian tubes, small pharynx, and the relative enlargement of tonsils and/or adenoids, are predisposing factors for recurrent upper airway infections and chronic middle ear effusion [3, 6–9]." }
  ]

-- st_craniofacialAndUpperAirwayRestriction_conductiveHearingImpairment: no sound quote, no statement.

-- st_craniofacialAndUpperAirwayRestriction_delayedSpeechAndLanguageDevelopment: no sound quote, no statement.

def st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalCanalStenosis : Statement where
  id := "st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalCanalStenosis"
  text := "congenital spinal-canal constraint with superimposed degeneration raises spinal canal stenosis"
  claim := .effect s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration .pos (.phenotype p_spinalCanalStenosis)
  evidence := [
    { pmid := 13680315, year := 2003, kind := .review, polarity := .supports, note := "Disc degeneration, facet degeneration and hypertrophy, and ligamentum flavum hypertrophy and calcification usually participate in the genesis of a stenotic condition in the elderly. These changes can lead to symptoms by themselves or decompensate a preexisting narrow canal." },
    { pmid := 40542380, year := 2025, kind := .review, polarity := .supports, note := "Shortened pedicles constitute a core anatomical factor in congenital spinal stenosis (CSS), proportionally reducing spinal canal diameter and cross-sectional area [49]." },
    { pmid := 41281860, year := 2025, kind := .observational, polarity := .supports, note := "Magnetic resonance imaging showed multilevel stenosis (L1-L5) from congenitally short pedicles and ligamentum flavum hypertrophy, without instability." },
    { pmid := 41354855, year := 2025, kind := .observational, polarity := .supports, note := "Achondroplasia-associated lumbar spinal canal stenosis arises from anatomical constraints, such as shortened pedicles and short interpedicular distances." },
    { pmid := 41601153, year := 2026, kind := .observational, polarity := .supports, note := "Lumbar spinal stenosis (LSS) in achondroplasia usually arises from a combination of congenital spinal dysplasia and degenerative changes [1]." },
    { pmid := 41893440, year := 2026, kind := .observational, polarity := .supports, note := "Additionally, degenerative changes are the most common etiology of spinal stenosis, particularly in patients older than 50 years, and spinal stenosis is the most common indication for spine surgery in patients older than 65 years." },
    { pmid := 42074943, year := 2026, kind := .observational, polarity := .supports, note := "Anomalies in achondroplasia include a shortening of vertebral pedicles in the thoracolumbar region and a narrowing of interpedicular distance in the lumbar spine [3,16,17,18]. Skeletal anomalies in achondroplasia lead to an increase in spinal canal stenosis and craniovertebral junction stenosis with cervicomedullary compression [19,20,21,22]." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Although abnormalities of the spine are present early in life, symptomatic thoracolumbar stenosis usually develops later, when congenital narrowing of the spinal canal is compounded by progressive deformity and degenerative change [20,21]." }
  ]

-- st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_cervicalSpinalCanalStenosis: no sound quote, no statement.

end BioLean.Diseases.Achondroplasia
