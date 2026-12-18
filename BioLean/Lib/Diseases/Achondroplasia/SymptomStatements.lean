import BioLean
import BioLean.Lib.Diseases.Achondroplasia.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/achondroplasia/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Achondroplasia

-- st_craniofacialAndUpperAirwayRestriction_abnormalMidfaceMorphology: no sound quote, no statement.

-- st_craniofacialAndUpperAirwayRestriction_hearingImpairment: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_motorDelay: no sound quote, no statement.

def st_craniofacialAndUpperAirwayRestriction_upperAirwayObstruction : Statement where
  id := "st_craniofacialAndUpperAirwayRestriction_upperAirwayObstruction"
  text := "craniofacial and upper-airway restriction raises upper airway obstruction"
  claim := .effect s_craniofacialAndUpperAirwayRestriction .pos (.phenotype p_upperAirwayObstruction)
  evidence := [
    { pmid := 41516936, year := 2025, kind := .observational, polarity := .supports, note := "Children with achondroplasia frequently develop early otologic disease, upper airway obstruction, and sleep-disordered breathing. These complications arise from the unique craniofacial morphology that characterizes the disorder—short cranial base, midface hypoplasia, and narrow nasopharyngeal space—which together alter ventilation of the middle ear and upper airway [3]." },
    { pmid := 41565440, year := 2026, kind := .review, polarity := .supports, note := "Up to 80% of children with ACH experience sleep-disordered breathing (eg, central apnoea, upper airway obstruction and laryngomalacia) which can arise from structural changes such as midface hypoplasia and adenotonsillar hypertrophy or central causes such as FMS.10 47" },
    { pmid := 42651392, year := 2026, kind := .review, polarity := .supports, note := "Most are related to craniofacial anatomy, including midface hypoplasia, short and narrow Eustachian tubes, and relative adenotonsillar hypertrophy, which predispose to middle ear dysfunction and upper airway obstruction [21,24]." }
  ]

-- st_impairedEndochondralOssificationAndChondrodysplasia_genuVarum: no sound quote, no statement.

-- st_impairedEndochondralOssificationAndChondrodysplasia_femoralBowing: no sound quote, no statement.

def st_impairedEndochondralOssificationAndChondrodysplasia_shortLongBone : Statement where
  id := "st_impairedEndochondralOssificationAndChondrodysplasia_shortLongBone"
  text := "impaired endochondral ossification and chondrodysplasia raises short long bone"
  claim := .effect s_impairedEndochondralOssificationAndChondrodysplasia .pos (.phenotype p_shortLongBone)
  evidence := [
    { pmid := 42306228, year := 2026, kind := .review, polarity := .supports, note := "Hyperactivation of MAPK/ERK signaling induces cell cycle arrest and premature differentiation of growth plate chondrocytes, thereby impairing endochondral ossification. Experimental models with constitutive activation of MAPK/ERK signaling in chondrocytes closely recapitulate the ACH phenotype, underscoring the central role of this pathway in growth plate failure [8-10]. Clinically, this manifests as shortened long bones with rhizomelic limb disproportion, macrocephaly with frontal bossing, and narrowing of the skull base and spinal canal [2]." }
  ]

-- st_reducedLongitudinalGrowthOfEndochondralBones_disproportionateShortStature_2: no sound quote, no statement.

-- st_congenitalSpinalCanalConstraintWithSuperimposedDegeneration_spinalStenosisWithReducedInterpedicularDistance: no sound quote, no statement.

-- st_cranialBaseAndVertebralSynchondrosisDysplasia_narrowVertebralInterpedicularDistance: no sound quote, no statement.

-- st_reducedLongitudinalGrowthOfEndochondralBones_neonatalShortLimbShortStature: no sound quote, no statement.

end BioLean.Diseases.Achondroplasia
