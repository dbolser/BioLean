import BioLean.Lib.Diseases.Achondroplasia

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Achondroplasia

def p_malarFlattening : Entity .phenotype := ⟨"HP:0000272", "Malar flattening"⟩
def p_abnormalMidfaceMorphology : Entity .phenotype := ⟨"HP:0000309", "Abnormal midface morphology"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩
def p_recurrentOtitisMedia : Entity .phenotype := ⟨"HP:0000403", "Recurrent otitis media"⟩
def p_choanalStenosis : Entity .phenotype := ⟨"HP:0000452", "Choanal stenosis"⟩
def p_shortRibs : Entity .phenotype := ⟨"HP:0000773", "Short ribs"⟩
def p_motorDelay : Entity .phenotype := ⟨"HP:0001270", "Motor delay"⟩
def p_polyhydramnios : Entity .phenotype := ⟨"HP:0001561", "Polyhydramnios"⟩
def p_prematureRuptureOfMembranes : Entity .phenotype := ⟨"HP:0001788", "Premature rupture of membranes"⟩
def p_pulmonaryHypoplasia : Entity .phenotype := ⟨"HP:0002089", "Pulmonary hypoplasia"⟩
def p_respiratoryDistress : Entity .phenotype := ⟨"HP:0002098", "Respiratory distress"⟩
def p_brainStemCompression : Entity .phenotype := ⟨"HP:0002512", "Brain stem compression"⟩
def p_generalizedJointHypermobility : Entity .phenotype := ⟨"HP:0002761", "Generalized joint hypermobility"⟩
def p_upperAirwayObstruction : Entity .phenotype := ⟨"HP:0002781", "Upper airway obstruction"⟩
def p_kyphosis : Entity .phenotype := ⟨"HP:0002808", "Kyphosis"⟩
def p_genuVarum : Entity .phenotype := ⟨"HP:0002970", "Genu varum"⟩
def p_femoralBowing : Entity .phenotype := ⟨"HP:0002980", "Femoral bowing"⟩
def p_flaredMetaphysis : Entity .phenotype := ⟨"HP:0003015", "Flared metaphysis"⟩
def p_shortLongBone : Entity .phenotype := ⟨"HP:0003026", "Short long bone"⟩
def p_limitedHipExtension : Entity .phenotype := ⟨"HP:0003093", "Limited hip extension"⟩
def p_shortFemur : Entity .phenotype := ⟨"HP:0003097", "Short femur"⟩
def p_shortNasalBridge : Entity .phenotype := ⟨"HP:0003194", "Short nasal bridge"⟩
def p_disproportionateShortStature_2 : Entity .phenotype := ⟨"HP:0003498", "Disproportionate short stature"⟩
def p_severePlatyspondyly : Entity .phenotype := ⟨"HP:0004565", "Severe platyspondyly"⟩
def p_spinalStenosisWithReducedInterpedicularDistance : Entity .phenotype := ⟨"HP:0005733", "Spinal stenosis with reduced interpedicular distance"⟩
def p_narrowVertebralInterpedicularDistance : Entity .phenotype := ⟨"HP:0008450", "Narrow vertebral interpedicular distance"⟩
def p_neonatalShortLimbShortStature : Entity .phenotype := ⟨"HP:0008921", "Neonatal short-limb short stature"⟩
def p_feedingDifficulties : Entity .phenotype := ⟨"HP:0011968", "Feeding difficulties"⟩
def p_shortFemoralNeck : Entity .phenotype := ⟨"HP:0100864", "Short femoral neck"⟩
def p_craniocervicalJunctionConstriction : Entity .phenotype := ⟨"HP:6000920", "Craniocervical junction constriction"⟩

end BioLean.Diseases.Achondroplasia
