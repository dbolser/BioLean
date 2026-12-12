import BioLean
import BioLean.Lib.Diseases.AtypicalHemolyticUremicSyndrome

/-!
# Entities for joining atypical HUS's checklist items to its model (task G3.12e)

One phenotype entity per checklist symptom the DisMech skeleton lacks (HPO id and label from
`data/diseases/checklists/atypical_hemolytic_uremic_syndrome/symptoms.tsv`), for the links added to
`data/evidence/atypical_hemolytic_uremic_syndrome_links.json`, and eculizumab, the one checklist drug, with its
ChEMBL compound id, for `data/evidence/atypical_hemolytic_uremic_syndrome_join_links.json`. The coverage script
finds a symptom by its HPO id and a drug by its ChEMBL id. Steps, the 7 checklist symptoms the skeleton has and the
genes come from `BioLean/Lib/Diseases/AtypicalHemolyticUremicSyndrome.lean`.
-/

namespace BioLean.Diseases.AtypicalHemolyticUremicSyndrome

def p_bloodAbnormality : Entity .phenotype := ⟨"HP:0001871", "Abnormality of blood and blood-forming tissues"⟩
def p_metabolismAbnormality : Entity .phenotype := ⟨"HP:0001939", "Abnormality of metabolism/homeostasis"⟩
def p_anemia : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_increasedBUN : Entity .phenotype := ⟨"HP:0003138", "Increased blood urea nitrogen"⟩
def p_elevatedCreatinine : Entity .phenotype := ⟨"HP:0003259", "Elevated circulating creatinine concentration"⟩
def p_anuria : Entity .phenotype := ⟨"HP:0100519", "Anuria"⟩
def p_abnormalLDH : Entity .phenotype := ⟨"HP:0045040", "Abnormal circulating lactate dehydrogenase concentration"⟩
def p_hemolyticUremicSyndrome : Entity .phenotype := ⟨"HP:0005575", "Hemolytic-uremic syndrome"⟩
def p_complementAbnormality : Entity .phenotype := ⟨"HP:0005339", "Abnormality of complement system"⟩
def p_reducedComplement : Entity .phenotype := ⟨"HP:0004431", "Reduced circulating complement concentration"⟩
def p_decreasedC3 : Entity .phenotype := ⟨"HP:0005421", "Decreased circulating complement C3 concentration"⟩
def p_decreasedFactorB : Entity .phenotype := ⟨"HP:0005416", "Decreased circulating complement factor B concentration"⟩
def p_decreasedFactorI : Entity .phenotype := ⟨"HP:0005356", "Decreased circulating complement factor I concentration"⟩
def p_decreasedThrombomodulin : Entity .phenotype := ⟨"HP:0040229", "Decreased level of thrombomodulin"⟩

def eculizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201828", "eculizumab"⟩

end BioLean.Diseases.AtypicalHemolyticUremicSyndrome
