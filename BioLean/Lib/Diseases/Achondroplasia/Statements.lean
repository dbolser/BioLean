import BioLean
import BioLean.Lib.Diseases.Achondroplasia
import BioLean.Lib.Diseases.Achondroplasia.SymptomEntities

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

def st_primaryCiliumShorteningAndDisruptedCiliarySignaling_growthPlateChondrocyteDysregulation : Statement where
  id := "st_primaryCiliumShorteningAndDisruptedCiliarySignaling_growthPlateChondrocyteDysregulation"
  text := "primary cilium shortening and disrupted ciliary signaling raises growth-plate chondrocyte dysregulation"
  claim := .effect s_primaryCiliumShorteningAndDisruptedCiliarySignaling .pos (.phenotype s_growthPlateChondrocyteDysregulation)
  evidence := [
    { pmid := 35078974, year := 2022, kind := .mechanistic, polarity := .supports, note := "Given the essential role of primary cilia in Hh signaling and the known interactions between members of the FGF and Hh pathways,3 it is likely that inhibition of chondrocyte proliferation by upregulated FGF signaling is caused (at least in part) by inactivation of Ihh signaling.43" },
    { pmid := 40076734, year := 2025, kind := .review, polarity := .supports, note := "The absence of IFT88 in cartilage leads to a decrease in cilia in the growth plate, disrupting chondrocyte differentiation, cartilage resorption, and mineralization [82]." }
  ]

def st_growthPlateChondrocyteDysregulation_impairedEndochondralOssificationAndChondrodysplasia : Statement where
  id := "st_growthPlateChondrocyteDysregulation_impairedEndochondralOssificationAndChondrodysplasia"
  text := "growth-plate chondrocyte dysregulation raises impaired endochondral ossification and chondrodysplasia"
  claim := .effect s_growthPlateChondrocyteDysregulation .pos (.phenotype s_impairedEndochondralOssificationAndChondrodysplasia)
  evidence := [
    { pmid := 42003749, year := 2026, kind := .review, polarity := .supports, note := "Aberrant FGFR3 signaling affects chondrocyte proliferation and alters extracellular matrix synthesis through the MAPK pathway, ultimately leading to structural disruption of the growth plate and limitation of bone growth [108]." },
    { pmid := 42098082, year := 2026, kind := .review, polarity := .supports, note := "In Ptpn11-deficient hypertrophic chondrocytes, the increased expression of Sox9 inhibited their transdifferentiation into osteoblasts, resulting in impaired endochondral ossification." },
    { pmid := 42650460, year := 2026, kind := .review, polarity := .supports, note := "Constitutive activation of FGFR3 exaggerates the physiological inhibitory role of this receptor in skeletal development, suppressing chondrocyte proliferation and hypertrophic differentiation and thereby impairing endochondral ossification." },
    { pmid := 42883818, year := 2026, kind := .review, polarity := .supports, note := "Hyperactive FGFR3 signaling constrains endochondral bone growth by suppressing growth-plate chondrocyte proliferation and hypertrophic differentiation." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_reducedLongitudinalGrowthOfEndochondralBones : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_reducedLongitudinalGrowthOfEndochondralBones"
  text := "impaired endochondral ossification and chondrodysplasia raises reduced longitudinal growth of endochondral bones"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype s_reducedLongitudinalGrowthOfEndochondralBones)
  evidence := [
    { pmid := 42028063, year := 2026, kind := .review, polarity := .supports, note := "Therefore, while disruption of endochondral ossification results in several orthopaedic features including spinal stenosis, cervicomedullary compression, and rhizomelic limb shortening, FGFR3 activation may also exert broader effects on osteogenesis." },
    { pmid := 42157948, year := 2026, kind := .mechanistic, polarity := .supports, note := "Jia et al. previously reported that Piezo1-deficient chondrocytes in early stage of differentiation exhibit increased senescence, leading to defective endochondral ossification 27, a mechanism that may explain the impaired bone growth we previously observed in Piezo1Col2a1-Cre mice 22, 26." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Constitutive activation of fibroblast growth factor receptor 3 impairs chondrocyte proliferation and differentiation and disrupts endochondral ossification, resulting in reduced longitudinal bone growth." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_cranialBaseAndVertebralSynchondrosisDysplasia : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_cranialBaseAndVertebralSynchondrosisDysplasia"
  text := "impaired endochondral ossification and chondrodysplasia raises cranial-base and vertebral synchondrosis dysplasia"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype s_cranialBaseAndVertebralSynchondrosisDysplasia)
  evidence := [
    { pmid := 42074943, year := 2026, kind := .observational, polarity := .supports, note := "The cranial pathology associated with achondroplasia is further intensified by the reduced dimensions of the posterior cranial fossa, which arises from the inhibited growth of the nuchal plane, which is a product of endochondral ossification, in conjunction with the secondary horizontalization of the squamous segments of the occipital bone [9,23,24,25]." },
    { pmid := 42877102, year := 2026, kind := .review, polarity := .supports, note := "In cases of skeletal dysplasias and certain genetic short-stature conditions, disrupted chondrocyte proliferation, hypertrophic differentiation, and extracellular matrix production can result not only in reduced stature but also in disproportionate skeletal development, craniofacial and skull-base deformities, spinal or limb complications, pain, and functional impairments (Maghnie et al., 2023; Yasoda et al., 2004)." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_congenitalSpinalCanalConstraintWithSuperimposedDegeneration : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_congenitalSpinalCanalConstraintWithSuperimposedDegeneration"
  text := "impaired endochondral ossification and chondrodysplasia raises congenital spinal-canal constraint with superimposed degeneration"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration)
  evidence := [
    { pmid := 41783511, year := 2026, kind := .observational, polarity := .supports, note := "In individuals with achondroplasia, disrupted bone ossification causes truncated and thickened spinal pedicles, leading to narrowing of the spinal canal [6-8]." },
    { pmid := 42306228, year := 2026, kind := .review, polarity := .supports, note := "Hyperactivation of MAPK/ERK signaling induces cell cycle arrest and premature differentiation of growth plate chondrocytes, thereby impairing endochondral ossification. Experimental models with constitutive activation of MAPK/ERK signaling in chondrocytes closely recapitulate the ACH phenotype, underscoring the central role of this pathway in growth plate failure [8-10]. Clinically, this manifests as shortened long bones with rhizomelic limb disproportion, macrocephaly with frontal bossing, and narrowing of the skull base and spinal canal [2]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_elbowContracture: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_radialHeadDislocation : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_radialHeadDislocation"
  text := "impaired endochondral ossification and chondrodysplasia raises dislocated radial head"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_radialHeadDislocation)
  evidence := [
    { pmid := 42611687, year := 2026, kind := .review, polarity := .supports, note := "The pathogenesis of CRHD is multifactorial and involves complex genetic, developmental, and structural abnormalities, particularly collagen type I defects, disturbances in endochondral ossification, and disproportionate growth between the ulna and radius." }
  ]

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

def st_reducedLongitudinalGrowthOfEndochondralBones_disproportionateShortStature : Statement where
  id := "st_reducedLongitudinalGrowthOfEndochondralBones_disproportionateShortStature"
  text := "reduced longitudinal growth of endochondral bones raises disproportionate short-limb short stature"
  claim := .effect s_reducedLongitudinalGrowthOfEndochondralBones .pos (.phenotype p_disproportionateShortStature)
  evidence := [
    { pmid := 42028063, year := 2026, kind := .review, polarity := .supports, note := "Symptoms include macrocephaly, frontal bossing, spinal stenosis, cervicomedullary compression, thoracolumbar kyphosis, lumbar lordosis, reduced elbow range of motion, genu varum, and rhizomelic shortening of the limbs, leading to disproportionate short stature." }
  ]

-- st_reducedLongitudinalGrowthOfEndochondralBones_rhizomelia: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_limbUndergrowth: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_brachydactyly: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_tridentHand: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_shortMiddlePhalanxOfFinger: no sound quote, no statement.

def st_reducedLongitudinalGrowthOfEndochondralBones_shortProximalPhalanxOfFinger : Statement where
  id := "st_reducedLongitudinalGrowthOfEndochondralBones_shortProximalPhalanxOfFinger"
  text := "reduced longitudinal growth of endochondral bones raises short proximal phalanx of finger"
  claim := .effect s_reducedLongitudinalGrowthOfEndochondralBones .pos (.phenotype p_shortProximalPhalanxOfFinger)
  evidence := [
    { pmid := 24790341, year := 2007, kind := .observational, polarity := .supports, note := "In some bones cone-shaped epiphyses were not clear, while longitudinal elongation was also disturbed and, as a result, they showed a shortening of the bones (II metacarpal, I and III proximal phalanges)." }
  ]

-- st_reducedLongitudinalGrowthOfEndochondralBones_delayedGrossMotorDevelopment: no sound quote, no statement.

def st_cranialBaseAndVertebralSynchondrosisDysplasia_foramenMagnumStenosis : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_foramenMagnumStenosis"
  text := "cranial-base and vertebral synchondrosis dysplasia raises small foramen magnum"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_foramenMagnumStenosis)
  evidence := [
    { pmid := 2773998, year := 1989, kind := .observational, polarity := .supports, note := "The achondroplastic foramen magnum is small at birth, and during the first year it has a severely impaired rate of growth especially in the transverse dimension. This markedly diminished growth results not only from abnormal endochondral bone growth but also because of abnormal placement and premature fusion of the synchondroses." },
    { pmid := 18923003, year := 2009, kind := .mechanistic, polarity := .supports, note := "Spinal canal and foramen magnum stenosis in heterozygous achondroplasia patients, therefore, may occur through premature synchondrosis closure." },
    { pmid := 30606190, year := 2019, kind := .review, polarity := .supports, note := "It was already known that infants with achondroplasia have decreased growth of the basicranium, which is of cartilaginous origin, and a small foramen magnum [115, 116]. The diminution of foraminal size arises directly from the decreased growth of cartilaginous bone as well as, perhaps, from abnormality of the synchondroses [117]." },
    { pmid := 39423254, year := 2024, kind := .mechanistic, polarity := .supports, note := "We show that premature fusion of the skull base synchondroses occurs immediately after birth and leads to defective cranial development and foramen magnum stenosis in the mouse model to achondroplasia." },
    { pmid := 43044001, year := 2026, kind := .observational, polarity := .supports, note := "Introduction Foramen magnum stenosis (FMS) and ventriculomegaly are frequent in achondroplasia due to cranial base hypoplasia." }
  ]

def st_cranialBaseAndVertebralSynchondrosisDysplasia_jugularForamenVenousOutflowImpairment : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_jugularForamenVenousOutflowImpairment"
  text := "cranial-base and vertebral synchondrosis dysplasia raises jugular-foramen venous outflow impairment"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype s_jugularForamenVenousOutflowImpairment)
  evidence := [
    { pmid := 33579320, year := 2021, kind := .observational, polarity := .supports, note := "Unlike other hydrocephalus patients, the size of the cranial base, which is formed by endochondral ossification, is smaller, and the jugular foramen is also smaller. This condition causes a partial obstruction of venous flow, which increases intracranial venous pressure and causes problems with the venous resorption of cerebrospinal fluid (CSF) [11–13]." },
    { pmid := 39968731, year := 2025, kind := .mechanistic, polarity := .supports, note := "Finally, shortening of the cranial base might predispose to stenosis of the jugular foramina, which might compromise venous outflow from the cranium and cause venous hypertension [39, 40]." }
  ]

def st_cranialBaseAndVertebralSynchondrosisDysplasia_craniofacialAndUpperAirwayRestriction : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_craniofacialAndUpperAirwayRestriction"
  text := "cranial-base and vertebral synchondrosis dysplasia raises craniofacial and upper-airway restriction"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype s_craniofacialAndUpperAirwayRestriction)
  evidence := [
    { pmid := 37072824, year := 2023, kind := .observational, polarity := .supports, note := "Gradual premature fusion of skull base synchondroses contributes to anteroposterior facial growth restriction and subsequent maxillary and midfacial retrusion [19, 20, 39]." }
  ]

def st_cranialBaseAndVertebralSynchondrosisDysplasia_depressedNasalBridge : Statement where
  id := "st_cranialBaseAndVertebralSynchondrosisDysplasia_depressedNasalBridge"
  text := "cranial-base and vertebral synchondrosis dysplasia raises depressed nasal bridge"
  claim := .effect s_cranialBaseAndVertebralSynchondrosisDysplasia .pos (.phenotype p_depressedNasalBridge)
  evidence := [
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Midface hypoplasia is another defining feature. It reflects impaired development of the skull base, which depends partly on endochondral ossification [7,15]. Clinically, this produces a retruded midface and a depressed nasal bridge, contributing to the typical facial profile of achondroplasia." }
  ]

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_cervicalMyelopathy: no sound quote, no statement.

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
    { pmid := 28224446, year := 2017, kind := .review, polarity := .supports, note := "The most frequent complications observed in achondroplasia children are ENT issues: upper airways are anatomically smaller in achondroplasia and as a consequence, middle ear effusions and infections occur frequently, sometimes leading to conductive hearing loss and subsequent speech delay; tonsillectomy and adenoidectomy may be necessary to reduce airway obstruction, especially in the case of obstructive sleep apnea [29]." },
    { pmid := 34736503, year := 2021, kind := .observational, polarity := .supports, note := "In achondroplasia, midface hypoplasia, short Eustachian tubes, small pharynx, and the relative enlargement of tonsils and/or adenoids, are predisposing factors for recurrent upper airway infections and chronic middle ear effusion [3, 6–9]." },
    { pmid := 41516936, year := 2025, kind := .observational, polarity := .supports, note := "These complications arise from the unique craniofacial morphology that characterizes the disorder—short cranial base, midface hypoplasia, and narrow nasopharyngeal space—which together alter ventilation of the middle ear and upper airway [3]. The resulting mechanical and functional impairments predispose to chronic otitis media, recurrent effusions, Eustachian-tube dysfunction, and progressive hearing loss." },
    { pmid := 41565440, year := 2026, kind := .other, polarity := .supports, note := "The middle ear clearance function is often affected in ACH due to a shorter and more horizontal eustachian tube.49 This dysfunction can cause middle ear issues, including recurrent or chronic otitis media with effusion (OME), which in turn can cause conductive hearing loss." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Most are related to craniofacial anatomy, including midface hypoplasia, short and narrow Eustachian tubes, and relative adenotonsillar hypertrophy, which predispose to middle ear dysfunction and upper airway obstruction [21,24]." }
  ]

def st_craniofacialAndUpperAirwayRestriction_otitisMediaWithEffusion : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_otitisMediaWithEffusion"
  text := "craniofacial and upper-airway restriction raises otitis media with effusion"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_otitisMediaWithEffusion)
  evidence := [
    { pmid := 34736503, year := 2021, kind := .observational, polarity := .supports, note := "In achondroplasia, midface hypoplasia, short Eustachian tubes, small pharynx, and the relative enlargement of tonsils and/or adenoids, are predisposing factors for recurrent upper airway infections and chronic middle ear effusion [3, 6–9]." }
  ]

def st_craniofacialAndUpperAirwayRestriction_conductiveHearingImpairment : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_conductiveHearingImpairment"
  text := "craniofacial and upper-airway restriction raises conductive hearing impairment"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_conductiveHearingImpairment)
  evidence := [
    { pmid := 41516936, year := 2025, kind := .observational, polarity := .supports, note := "Subsequent studies have confirmed a high prevalence of conductive hearing loss secondary to middle-ear pathology, suggesting that chronic inflammation and structural crowding in the nasopharynx play central roles [2,4]." },
    { pmid := 41565440, year := 2026, kind := .other, polarity := .supports, note := "The middle ear clearance function is often affected in ACH due to a shorter and more horizontal eustachian tube.49 This dysfunction can cause middle ear issues, including recurrent or chronic otitis media with effusion (OME), which in turn can cause conductive hearing loss." }
  ]

-- st_craniofacialAndUpperAirwayRestriction_delayedSpeechAndLanguageDevelopment: no sound quote, no statement.

def st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalCanalStenosis : Statement where
  id := "st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalCanalStenosis"
  text := "congenital spinal-canal constraint with superimposed degeneration raises spinal canal stenosis"
  claim := .effect s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration .pos (.phenotype p_spinalCanalStenosis)
  evidence := [
    { pmid := 13680315, year := 2003, kind := .review, polarity := .supports, note := "Disc degeneration, facet degeneration and hypertrophy, and ligamentum flavum hypertrophy and calcification usually participate in the genesis of a stenotic condition in the elderly. These changes can lead to symptoms by themselves or decompensate a preexisting narrow canal." },
    { pmid := 28894688, year := 2017, kind := .review, polarity := .supports, note := "Further degenerative processes at the level of the intervertebral disc, facet joints, and capsules, ligamentum flavum can also increase canal encroachment." },
    { pmid := 40542380, year := 2025, kind := .review, polarity := .supports, note := "Shortened pedicles constitute a core anatomical factor in congenital spinal stenosis (CSS), proportionally reducing spinal canal diameter and cross-sectional area [49]." },
    { pmid := 40900855, year := 2025, kind := .review, polarity := .supports, note := "Spinal manifestations of achondroplasia include the following: (1) Foramen magnum stenosis and short clivus; (2) Craniocervical spinal canal stenosis resulting in cervicomedullary compression; (3) Posterior vertebral scalloping; (4) Thoracic spine stenosis; (5) Thoracolumbar kyphosis and lumbar hyperlordosis; and (6) Reduced pedicle length and interpedicular distance particularly in the lumbar spine causing spinal stenosis[9-12]." },
    { pmid := 41281860, year := 2025, kind := .observational, polarity := .supports, note := "Magnetic resonance imaging showed multilevel stenosis (L1-L5) from congenitally short pedicles and ligamentum flavum hypertrophy, without instability." },
    { pmid := 41354855, year := 2025, kind := .observational, polarity := .supports, note := "Achondroplasia-associated lumbar spinal canal stenosis arises from anatomical constraints, such as shortened pedicles and short interpedicular distances." },
    { pmid := 41601153, year := 2026, kind := .observational, polarity := .supports, note := "Lumbar spinal stenosis (LSS) in achondroplasia usually arises from a combination of congenital spinal dysplasia and degenerative changes [1]." },
    { pmid := 41893440, year := 2026, kind := .observational, polarity := .supports, note := "Disc bulge, ligament thickening, or facet joint hypertrophy may contribute to stenosis and could ultimately lead to myelopathy or cauda equina syndrome." },
    { pmid := 42074943, year := 2026, kind := .observational, polarity := .supports, note := "Anomalies in achondroplasia include a shortening of vertebral pedicles in the thoracolumbar region and a narrowing of interpedicular distance in the lumbar spine [3,16,17,18]. Skeletal anomalies in achondroplasia lead to an increase in spinal canal stenosis and craniovertebral junction stenosis with cervicomedullary compression [19,20,21,22]." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Although abnormalities of the spine are present early in life, symptomatic thoracolumbar stenosis usually develops later, when congenital narrowing of the spinal canal is compounded by progressive deformity and degenerative change [20,21]." }
  ]

def st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_cervicalSpinalCanalStenosis : Statement where
  id := "st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_cervicalSpinalCanalStenosis"
  text := "congenital spinal-canal constraint with superimposed degeneration raises cervical spinal canal stenosis"
  claim := .effect s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration .pos (.phenotype p_cervicalSpinalCanalStenosis)
  evidence := [
    { pmid := 31497088, year := 2019, kind := .observational, polarity := .supports, note := "Congenital stenosis of the cervical vertebrae is caused by short peduncles." },
    { pmid := 33747381, year := 2021, kind := .observational, polarity := .supports, note := "Clinically, cervical spinal canal stenosis is caused primarily by disc degeneration with a narrow vertebral body-to-canal ratio, hypertrophic osteoarthropathy, and hypertrophic soft tissue (ligamentum flavum)." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_rhizomelia : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_rhizomelia"
  text := "impaired endochondral ossification and chondrodysplasia raises rhizomelia"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_rhizomelia)
  evidence := [
    { pmid := 42028063, year := 2026, kind := .review, polarity := .supports, note := "Therefore, while disruption of endochondral ossification results in several orthopaedic features including spinal stenosis, cervicomedullary compression, and rhizomelic limb shortening, FGFR3 activation may also exert broader effects on osteogenesis." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "The most evident feature is rhizomelic limb shortening, present in nearly all patients and increasingly apparent with growth [7,15]. This disproportion reflects impaired endochondral ossification and gives the disorder its characteristic short-limbed phenotype." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_limbUndergrowth : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_limbUndergrowth"
  text := "impaired endochondral ossification and chondrodysplasia raises limb undergrowth"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_limbUndergrowth)
  evidence := [
    { pmid := 42028063, year := 2026, kind := .review, polarity := .supports, note := "Therefore, while disruption of endochondral ossification results in several orthopaedic features including spinal stenosis, cervicomedullary compression, and rhizomelic limb shortening, FGFR3 activation may also exert broader effects on osteogenesis." },
    { pmid := 42232456, year := 2026, kind := .review, polarity := .supports, note := "Clinical features include disproportionate short stature, macrocephaly, limb shortening, saddle nose deformity, and trident hand, all attributable to defective endochondral ossification.[2,7]" },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "The most evident feature is rhizomelic limb shortening, present in nearly all patients and increasingly apparent with growth [7,15]. This disproportion reflects impaired endochondral ossification and gives the disorder its characteristic short-limbed phenotype." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_tridentHand : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_tridentHand"
  text := "impaired endochondral ossification and chondrodysplasia raises trident hand"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_tridentHand)
  evidence := [
    { pmid := 42232456, year := 2026, kind := .review, polarity := .supports, note := "Clinical features include disproportionate short stature, macrocephaly, limb shortening, saddle nose deformity, and trident hand, all attributable to defective endochondral ossification.[2,7]" }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_brachydactyly : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_brachydactyly"
  text := "impaired endochondral ossification and chondrodysplasia raises brachydactyly"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_brachydactyly)
  evidence := [
    { pmid := 41036481, year := 2025, kind := .review, polarity := .supports, note := "Genetic mutations underlie brachydactyly, with distinct phenotypes arising from disruptions in endochondral bone formation or skeletal patterning." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_macrocephaly : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_macrocephaly"
  text := "impaired endochondral ossification and chondrodysplasia raises macrocephaly"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_macrocephaly)
  evidence := [
    { pmid := 10587515, year := 1999, kind := .mechanistic, polarity := .supports, note := "The resulting mutant mice exhibited macrocephaly and shortened limbs due to retarded endochondral bone growth and premature closure of cranial base synchondroses." },
    { pmid := 42232456, year := 2026, kind := .observational, polarity := .supports, note := "Clinical features include disproportionate short stature, macrocephaly, limb shortening, saddle nose deformity, and trident hand, all attributable to defective endochondral ossification.[2,7]" },
    { pmid := 42306228, year := 2026, kind := .review, polarity := .supports, note := "Hyperactivation of MAPK/ERK signaling induces cell cycle arrest and premature differentiation of growth plate chondrocytes, thereby impairing endochondral ossification. Experimental models with constitutive activation of MAPK/ERK signaling in chondrocytes closely recapitulate the ACH phenotype, underscoring the central role of this pathway in growth plate failure [8-10]. Clinically, this manifests as shortened long bones with rhizomelic limb disproportion, macrocephaly with frontal bossing, and narrowing of the skull base and spinal canal [2]." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_frontalBossing : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_frontalBossing"
  text := "impaired endochondral ossification and chondrodysplasia raises frontal bossing"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_frontalBossing)
  evidence := [
    { pmid := 42306228, year := 2026, kind := .review, polarity := .supports, note := "Hyperactivation of MAPK/ERK signaling induces cell cycle arrest and premature differentiation of growth plate chondrocytes, thereby impairing endochondral ossification. Experimental models with constitutive activation of MAPK/ERK signaling in chondrocytes closely recapitulate the ACH phenotype, underscoring the central role of this pathway in growth plate failure [8-10]. Clinically, this manifests as shortened long bones with rhizomelic limb disproportion, macrocephaly with frontal bossing, and narrowing of the skull base and spinal canal [2]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_parietalBossing: no sound quote, no statement.

-- st_hydrocephalus_parietalBossing: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_thoracolumbarKyphosis : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_thoracolumbarKyphosis"
  text := "impaired endochondral ossification and chondrodysplasia raises thoracolumbar kyphosis"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_thoracolumbarKyphosis)
  evidence := [
    { pmid := 41783511, year := 2026, kind := .observational, polarity := .supports, note := "Achondroplasia is a skeletal dysplasia condition caused by reduced endochondral ossification resulting in disproportionate short stature and skeletal deformities, including thoracolumbar kyphosis (TLK) and spinal stenosis." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_lumbarHyperlordosis : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_lumbarHyperlordosis"
  text := "impaired endochondral ossification and chondrodysplasia raises lumbar hyperlordosis"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_lumbarHyperlordosis)
  evidence := [
    { pmid := 36061843, year := 2022, kind := .observational, polarity := .supports, note := "In the spine, FGFR3 mutations cause premature syncondrosis closure and interfere with enchondral ossification of the superior and inferior epiphyseal plates. As a result, achondroplasia patients show characteristic morphological features in the spine, including a short pedicle, spinal stenosis, lumbar hyperlordosis, and thoracolumbar kyphosis (TLK) with an occasional anterior wedging vertebra." }
  ]

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_antevertedNares: no sound quote, no statement.

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_floppyInfant: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_antevertedNares : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_antevertedNares"
  text := "impaired endochondral ossification and chondrodysplasia raises anteverted nares"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_antevertedNares)
  evidence := [
    { pmid := 41340868, year := 2025, kind := .observational, polarity := .supports, note := "Achondroplasia is characterized clinically by midface hypoplasia caused by an underdeveloped cranial base due to inhibition of endochondral ossification. This causes a retruded midface appearance, which can contribute to dental malocclusion and sleep apnea in 56% of people with achondroplasia.6 The underdeveloped cartilaginous bones of the midface also result in a concave nasal bridge and a short anteverted nose." }
  ]

def st_foramenMagnumStenosis_floppyInfant : Statement where
  id := "st_foramenMagnumStenosis_floppyInfant"
  text := "small foramen magnum raises floppy infant"
  claim := .effect p_foramenMagnumStenosis .pos (.phenotype p_floppyInfant)
  evidence := [
    { pmid := 39590755, year := 2024, kind := .observational, polarity := .supports, note := "Possible signs of FMS include severe hypotonia, motor delays, feeding and sleep disturbances, and clinical features of myelopathy such as hyperreflexia [17,18]." },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "In infancy, the major concern is foramen magnum stenosis with cervicomedullary compression. This may present with central apnea, generalized hypotonia, delayed motor development, or, in severe cases, life-threatening neurological compromise [12,15]." }
  ]

-- st_radialHeadDislocation_limitedElbowExtension: no sound quote, no statement.

def st_shortRibs_thoracicHypoplasia : Statement where
  id := "st_shortRibs_thoracicHypoplasia"
  text := "short ribs raises thoracic hypoplasia"
  claim := .effect p_shortRibs .pos (.phenotype p_thoracicHypoplasia)
  evidence := [
    { pmid := 33050204, year := 2020, kind := .review, polarity := .supports, note := "Shortened ribs also result in a small chest with a keel-like breastbone that may not allow for proper lung expansion [31]." },
    { pmid := 34597445, year := 2022, kind := .observational, polarity := .supports, note := "The clinical hallmarks include macrocephaly, severe shortening of the limbs, and short ribs leading to thoracic hypoplasia." },
    { pmid := 35238031, year := 2022, kind := .observational, polarity := .supports, note := "We hypothesize that the high rate of hospital admissions in our study may be due to children with achondroplasia having anatomically narrow airways, a small chest due to rib shortening, and lack of respiratory reserve." },
    { pmid := 35986266, year := 2022, kind := .review, polarity := .supports, note := "As the ribs of patients with achondroplasia are shorter, the thoracic cage is smaller and, consequently, lungs are also smaller." },
    { pmid := 37315079, year := 2023, kind := .observational, polarity := .supports, note := "The pulmonary hypoplasia is thought to be a consequence of lung growth restriction in utero caused by the abnormally small thoracic cavity due to the shortened ribs; however, lung-patterning defects may contribute." }
  ]

def st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_limitedElbowExtension : Statement where
  id := "st_prolongedFGFR3SignalingInGrowthPlateChondrocytes_limitedElbowExtension"
  text := "prolonged fgfr3 signaling in growth-plate chondrocytes raises limited elbow extension"
  claim := .effect s_prolongedFGFR3SignalingInGrowthPlateChondrocytes .pos (.phenotype p_limitedElbowExtension)
  evidence := [
    { pmid := 28895939, year := 2017, kind := .review, polarity := .supports, note := "Typical physical characteristics of individuals with achondroplasia are considered to be an effect of increased FGFR3 signaling on endochondral bone and include short stature, rhizomelic shortening of the ribs, frontal bossing, macrocephaly, midface hypoplasia, lumbar lordosis, limitation of elbow extension, genu varum, and trident hand [69]." }
  ]

def st_impairedEndochondralOssificationAndChondrodysplasia_shortMiddlePhalanxOfFinger : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_shortMiddlePhalanxOfFinger"
  text := "impaired endochondral ossification and chondrodysplasia raises short middle phalanx of finger"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_shortMiddlePhalanxOfFinger)
  evidence := [
    { pmid := 41036481, year := 2025, kind := .review, polarity := .supports, note := "These mutations result in a gain‐of‐function effect that disrupts the normal processes of chondrocyte differentiation, joint formation, and bone development.[ 20 ] In toes, this manifests as shortened middle phalanges similar to the changes seen in fingers.[ 20 ] The Ihh pathway, essential for regulating endochondral ossification, is altered by these mutations, impairing the interaction of Ihh with its inhibitors, such as Hip and Ptch.[ 21 ] This leads to abnormal signaling, which affects the growth and structure of phalanges in both digits and toes." }
  ]

def st_growthPlateChondrocyteDysregulation_shortMiddlePhalanxOfFinger : Statement where
  id := "st_growthPlateChondrocyteDysregulation_shortMiddlePhalanxOfFinger"
  text := "growth-plate chondrocyte dysregulation raises short middle phalanx of finger"
  claim := .effect s_growthPlateChondrocyteDysregulation .pos (.phenotype p_shortMiddlePhalanxOfFinger)
  evidence := [
    { pmid := 41036481, year := 2025, kind := .observational, polarity := .supports, note := "These mutations result in a gain‐of‐function effect that disrupts the normal processes of chondrocyte differentiation, joint formation, and bone development.[ 20 ] In toes, this manifests as shortened middle phalanges similar to the changes seen in fingers.[ 20 ] The Ihh pathway, essential for regulating endochondral ossification, is altered by these mutations, impairing the interaction of Ihh with its inhibitors, such as Hip and Ptch.[ 21 ] This leads to abnormal signaling, which affects the growth and structure of phalanges in both digits and toes." }
  ]

end BioLean.Diseases.Achondroplasia
