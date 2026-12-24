import BioLean.Lib.Diseases.CerebrotendinousXanthomatosis

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.CerebrotendinousXanthomatosis

def p_cataract : Entity .phenotype := ⟨"HP:0000518", "Cataract"⟩
def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_xanthomatosis : Entity .phenotype := ⟨"HP:0000991", "Xanthomatosis"⟩
def p_xanthelasma : Entity .phenotype := ⟨"HP:0001114", "Xanthelasma"⟩
def p_cerebellarAtrophy : Entity .phenotype := ⟨"HP:0001272", "Cerebellar atrophy"⟩
def p_diarrhea : Entity .phenotype := ⟨"HP:0002014", "Diarrhea"⟩
def p_cerebralAtrophy : Entity .phenotype := ⟨"HP:0002059", "Cerebral atrophy"⟩
def p_abnormalPeriventricularWhiteMatterMorphology : Entity .phenotype := ⟨"HP:0002518", "Abnormal periventricular white matter morphology"⟩
def p_pseudobulbarParalysis : Entity .phenotype := ⟨"HP:0007024", "Pseudobulbar paralysis"⟩
def p_ankleClonus : Entity .phenotype := ⟨"HP:0011448", "Ankle clonus"⟩
def p_tuberousXanthoma : Entity .phenotype := ⟨"HP:0031290", "Tuberous xanthoma"⟩
def p_delayedSomatosensoryCentralConductionTime : Entity .phenotype := ⟨"HP:0100291", "Delayed somatosensory central conduction time"⟩
def p_elevatedCSFCholestanolConcentration : Entity .phenotype := ⟨"HP:6000203", "Elevated CSF cholestanol concentration"⟩
def p_elevatedCirculatingBileAlcoholConcentration : Entity .phenotype := ⟨"HP:6000821", "Elevated circulating bile alcohol concentration"⟩
def p_elevatedUrinaryBileAlcoholLevel : Entity .phenotype := ⟨"HP:6001007", "Elevated urinary bile alcohol level"⟩

end BioLean.Diseases.CerebrotendinousXanthomatosis
