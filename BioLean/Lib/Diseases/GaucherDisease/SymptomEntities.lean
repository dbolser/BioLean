import BioLean.Lib.Diseases.GaucherDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.GaucherDisease

def p_boneCrisis : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.bone_crisis", "Bone crisis"⟩
def p_trismus : Entity .phenotype := ⟨"HP:0000211", "Trismus"⟩
def p_highPalate : Entity .phenotype := ⟨"HP:0000218", "High palate"⟩
def p_gingivalBleeding : Entity .phenotype := ⟨"HP:0000225", "Gingival bleeding"⟩
def p_microcephaly : Entity .phenotype := ⟨"HP:0000252", "Microcephaly"⟩
def p_retrognathia : Entity .phenotype := ⟨"HP:0000278", "Retrognathia"⟩
def p_micrognathia : Entity .phenotype := ⟨"HP:0000347", "Micrognathia"⟩
def p_epistaxis : Entity .phenotype := ⟨"HP:0000421", "Epistaxis"⟩
def p_abnormalityOfTheEye : Entity .phenotype := ⟨"HP:0000478", "Abnormality of the eye"⟩
def p_esotropia : Entity .phenotype := ⟨"HP:0000565", "Esotropia"⟩
def p_supranuclearGazePalsy : Entity .phenotype := ⟨"HP:0000605", "Supranuclear gaze palsy"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_abnormalityOfTheSkeletalSystem : Entity .phenotype := ⟨"HP:0000924", "Abnormality of the skeletal system"⟩
def p_osteoporosis : Entity .phenotype := ⟨"HP:0000939", "Osteoporosis"⟩
def p_petechiae : Entity .phenotype := ⟨"HP:0000967", "Petechiae"⟩
def p_bruisingSusceptibility : Entity .phenotype := ⟨"HP:0000978", "Bruising susceptibility"⟩
def p_purpura : Entity .phenotype := ⟨"HP:0000979", "Purpura"⟩
def p_spasticity_2 : Entity .phenotype := ⟨"HP:0001257", "Spasticity"⟩
def p_hypertonia : Entity .phenotype := ⟨"HP:0001276", "Hypertonia"⟩
def p_gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_flexionContracture : Entity .phenotype := ⟨"HP:0001371", "Flexion contracture"⟩
def p_hepatosplenomegaly : Entity .phenotype := ⟨"HP:0001433", "Hepatosplenomegaly"⟩
def p_growthDelay : Entity .phenotype := ⟨"HP:0001510", "Growth delay"⟩
def p_fetalGrowthRestriction : Entity .phenotype := ⟨"HP:0001511", "Fetal growth restriction"⟩
def p_protuberantAbdomen : Entity .phenotype := ⟨"HP:0001538", "Protuberant abdomen"⟩
def p_decreasedFetalMovement : Entity .phenotype := ⟨"HP:0001558", "Decreased fetal movement"⟩
def p_polyhydramnios : Entity .phenotype := ⟨"HP:0001561", "Polyhydramnios"⟩
def p_prematureBirth : Entity .phenotype := ⟨"HP:0001622", "Premature birth"⟩
def p_cardiomegaly : Entity .phenotype := ⟨"HP:0001640", "Cardiomegaly"⟩
def p_mitralRegurgitation : Entity .phenotype := ⟨"HP:0001653", "Mitral regurgitation"⟩
def p_hydropsFetalis : Entity .phenotype := ⟨"HP:0001789", "Hydrops fetalis"⟩
def p_pancytopenia : Entity .phenotype := ⟨"HP:0001876", "Pancytopenia"⟩
def p_decreasedTotalLeukocyteCount : Entity .phenotype := ⟨"HP:0001882", "Decreased total leukocyte count"⟩
def p_abnormalityOfCoagulation : Entity .phenotype := ⟨"HP:0001928", "Abnormality of coagulation"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_hypersplenism : Entity .phenotype := ⟨"HP:0001971", "Hypersplenism"⟩
def p_abdominalPain : Entity .phenotype := ⟨"HP:0002027", "Abdominal pain"⟩
def p_anorexia : Entity .phenotype := ⟨"HP:0002039", "Anorexia"⟩
def p_cerebralAtrophy : Entity .phenotype := ⟨"HP:0002059", "Cerebral atrophy"⟩
def p_rigidity : Entity .phenotype := ⟨"HP:0002063", "Rigidity"⟩
def p_bilateralTonicClonicSeizure : Entity .phenotype := ⟨"HP:0002069", "Bilateral tonic-clonic seizure"⟩
def p_pulmonaryHypoplasia : Entity .phenotype := ⟨"HP:0002089", "Pulmonary hypoplasia"⟩
def p_dyspnea : Entity .phenotype := ⟨"HP:0002094", "Dyspnea"⟩
def p_recurrentAspirationPneumonia : Entity .phenotype := ⟨"HP:0002100", "Recurrent aspiration pneumonia"⟩
def p_apnea : Entity .phenotype := ⟨"HP:0002104", "Apnea"⟩
def p_generalizedMyoclonicSeizure : Entity .phenotype := ⟨"HP:0002123", "Generalized myoclonic seizure"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_akinesia : Entity .phenotype := ⟨"HP:0002304", "Akinesia"⟩
def p_spasticParaparesis : Entity .phenotype := ⟨"HP:0002313", "Spastic paraparesis"⟩
def p_hypokinesia : Entity .phenotype := ⟨"HP:0002375", "Hypokinesia"⟩
def p_increasedSusceptibilityToFractures : Entity .phenotype := ⟨"HP:0002659", "Increased susceptibility to fractures"⟩
def p_recurrentFractures : Entity .phenotype := ⟨"HP:0002757", "Recurrent fractures"⟩
def p_osteolysis : Entity .phenotype := ⟨"HP:0002797", "Osteolysis"⟩
def p_arthrogryposisMultiplexCongenita : Entity .phenotype := ⟨"HP:0002804", "Arthrogryposis multiplex congenita"⟩
def p_arthralgia : Entity .phenotype := ⟨"HP:0002829", "Arthralgia"⟩
def p_increasedCirculatingFerritinConcentration : Entity .phenotype := ⟨"HP:0003281", "Increased circulating ferritin concentration"⟩
def p_abnormalBoneStructure : Entity .phenotype := ⟨"HP:0003330", "Abnormal bone structure"⟩
def p_decreasedBodyWeight : Entity .phenotype := ⟨"HP:0004325", "Decreased body weight"⟩
def p_aorticValveCalcification : Entity .phenotype := ⟨"HP:0004380", "Aortic valve calcification"⟩
def p_mitralValveCalcification : Entity .phenotype := ⟨"HP:0004382", "Mitral valve calcification"⟩
def p_vascularCalcification : Entity .phenotype := ⟨"HP:0004934", "Vascular calcification"⟩
def p_calcificationOfTheAorta : Entity .phenotype := ⟨"HP:0004963", "Calcification of the aorta"⟩
def p_thoracicHypoplasia : Entity .phenotype := ⟨"HP:0005257", "Thoracic hypoplasia"⟩
def p_abnormalPulmonaryInterstitialMorphology : Entity .phenotype := ⟨"HP:0006530", "Abnormal pulmonary interstitial morphology"⟩
def p_slowedHorizontalSaccades : Entity .phenotype := ⟨"HP:0007885", "Slowed horizontal saccades"⟩
def p_hypometricHorizontalSaccades : Entity .phenotype := ⟨"HP:0007975", "Hypometric horizontal saccades"⟩
def p_increasedCirculatingImmunoglobulinConcentration : Entity .phenotype := ⟨"HP:0010702", "Increased circulating immunoglobulin concentration"⟩
def p_increasedBoneMineralDensity : Entity .phenotype := ⟨"HP:0011001", "Increased bone mineral density"⟩
def p_feedingDifficulties : Entity .phenotype := ⟨"HP:0011968", "Feeding difficulties"⟩
def p_cough : Entity .phenotype := ⟨"HP:0012735", "Cough"⟩
def p_elevatedCirculatingAspartateAminotransferaseConcentration : Entity .phenotype := ⟨"HP:0031956", "Elevated circulating aspartate aminotransferase concentration"⟩
def p_elevatedCirculatingCCL18Concentration : Entity .phenotype := ⟨"HP:0032640", "Elevated circulating CCL18 concentration"⟩
def p_abnormalityOfMovement : Entity .phenotype := ⟨"HP:0100022", "Abnormality of movement"⟩
def p_elevatedCirculatingAngiotensinConvertingEnzymeConcentration : Entity .phenotype := ⟨"HP:6000213", "Elevated circulating angiotensin-converting enzyme concentration"⟩

end BioLean.Diseases.GaucherDisease
