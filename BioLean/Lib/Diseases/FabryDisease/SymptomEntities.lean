import BioLean.Lib.Diseases.FabryDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.FabryDisease

def p_ischaemicOpticNeuropathy : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.ischaemic_optic_neuropathy", "Ischaemic optic neuropathy"⟩
def p_renalInsufficiency : Entity .phenotype := ⟨"HP:0000083", "Renal insufficiency"⟩
def p_abnormalRenalTubuleMorphology : Entity .phenotype := ⟨"HP:0000091", "Abnormal renal tubule morphology"⟩
def p_nephropathy : Entity .phenotype := ⟨"HP:0000112", "Nephropathy"⟩
def p_opticAtrophy : Entity .phenotype := ⟨"HP:0000648", "Optic atrophy"⟩
def p_hematuria : Entity .phenotype := ⟨"HP:0000790", "Hematuria"⟩
def p_delayedPuberty : Entity .phenotype := ⟨"HP:0000823", "Delayed puberty"⟩
def p_hyperkeratosis : Entity .phenotype := ⟨"HP:0000962", "Hyperkeratosis"⟩
def p_angiokeratomaCorporisDiffusum : Entity .phenotype := ⟨"HP:0001071", "Angiokeratoma corporis diffusum"⟩
def p_cornealDystrophy : Entity .phenotype := ⟨"HP:0001131", "Corneal dystrophy"⟩
def p_subcutaneousNodule : Entity .phenotype := ⟨"HP:0001482", "Subcutaneous nodule"⟩
def p_abnormalAorticValveMorphology : Entity .phenotype := ⟨"HP:0001646", "Abnormal aortic valve morphology"⟩
def p_mitralRegurgitation : Entity .phenotype := ⟨"HP:0001653", "Mitral regurgitation"⟩
def p_myocardialInfarction : Entity .phenotype := ⟨"HP:0001658", "Myocardial infarction"⟩
def p_atrioventricularBlock : Entity .phenotype := ⟨"HP:0001678", "Atrioventricular block"⟩
def p_anemia : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_vomiting : Entity .phenotype := ⟨"HP:0002013", "Vomiting"⟩
def p_diarrhea : Entity .phenotype := ⟨"HP:0002014", "Diarrhea"⟩
def p_nausea : Entity .phenotype := ⟨"HP:0002018", "Nausea"⟩
def p_malabsorption : Entity .phenotype := ⟨"HP:0002024", "Malabsorption"⟩
def p_anorexia : Entity .phenotype := ⟨"HP:0002039", "Anorexia"⟩
def p_arthralgia : Entity .phenotype := ⟨"HP:0002829", "Arthralgia"⟩
def p_hyperlipidemia : Entity .phenotype := ⟨"HP:0003077", "Hyperlipidemia"⟩
def p_abnormalCirculatingLipidConcentration : Entity .phenotype := ⟨"HP:0003119", "Abnormal circulating lipid concentration"⟩
def p_myalgia : Entity .phenotype := ⟨"HP:0003326", "Myalgia"⟩
def p_paresthesia : Entity .phenotype := ⟨"HP:0003401", "Paresthesia"⟩
def p_exerciseIntolerance : Entity .phenotype := ⟨"HP:0003546", "Exercise intolerance"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_abnormalGlycosphingolipidMetabolism : Entity .phenotype := ⟨"HP:0004343", "Abnormal glycosphingolipid metabolism"⟩
def p_ventricularSeptalHypertrophy : Entity .phenotype := ⟨"HP:0005144", "Ventricular septal hypertrophy"⟩
def p_airwayObstruction : Entity .phenotype := ⟨"HP:0006536", "Airway obstruction"⟩
def p_bundleBranchBlock : Entity .phenotype := ⟨"HP:0011710", "Bundle branch block"⟩
def p_abnormalAutonomicNervousSystemPhysiology : Entity .phenotype := ⟨"HP:0012332", "Abnormal autonomic nervous system physiology"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_chronicPain : Entity .phenotype := ⟨"HP:0012532", "Chronic pain"⟩
def p_lipiduria : Entity .phenotype := ⟨"HP:0032567", "Lipiduria"⟩
def p_urinaryMulberryCells : Entity .phenotype := ⟨"HP:0032568", "Urinary mulberry cells"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_mucosalTelangiectasiae : Entity .phenotype := ⟨"HP:0100579", "Mucosal telangiectasiae"⟩
def p_telangiectasiaOfTheSkin : Entity .phenotype := ⟨"HP:0100585", "Telangiectasia of the skin"⟩

end BioLean.Diseases.FabryDisease
