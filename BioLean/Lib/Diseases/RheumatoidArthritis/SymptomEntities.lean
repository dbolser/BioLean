import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis

/-!
# Entities for joining rheumatoid arthritis's checklist symptoms to its model (task G3.10b)

One phenotype entity per checklist symptom that the DisMech skeleton lacks (HPO id and label from
`data/diseases/checklists/rheumatoid_arthritis/symptoms.tsv`), for the links in
`data/evidence/rheumatoid_arthritis_symptom_links.json`. The 8 checklist symptoms the skeleton has
(`p_jointSwelling`, ...) and the 16 steps (`s_synovialHyperplasia`, ...) come from
`BioLean/Lib/Diseases/RheumatoidArthritis.lean`. The coverage script finds a symptom by its HPO id.
-/

namespace BioLean.Diseases.RheumatoidArthritis

def arthralgia : Entity .phenotype := ⟨"HP:0002829", "Arthralgia"⟩
def elevatedCRP : Entity .phenotype := ⟨"HP:0011227", "Elevated circulating C-reactive protein concentration"⟩
def acpaPositivity : Entity .phenotype := ⟨"HP:0033034", "Anti-citrullinated protein antibody positivity"⟩
def rheumatoidFactorPositive : Entity .phenotype := ⟨"HP:0002923", "Rheumatoid factor positive"⟩
def jointStiffness : Entity .phenotype := ⟨"HP:0001387", "Joint stiffness"⟩
def weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def elevatedESR : Entity .phenotype := ⟨"HP:0003565", "Elevated erythrocyte sedimentation rate"⟩
def polyarticularArthritis : Entity .phenotype := ⟨"HP:0005764", "Polyarticular arthritis"⟩
def synovitis : Entity .phenotype := ⟨"HP:0100769", "Synovitis"⟩
def interphalangealJointErosions : Entity .phenotype := ⟨"HP:0006252", "Interphalangeal joint erosions"⟩
def digitalFlexorTenosynovitis : Entity .phenotype := ⟨"HP:0012276", "Digital flexor tenosynovitis"⟩
def osteolysis : Entity .phenotype := ⟨"HP:0002797", "Osteolysis"⟩
def limitationOfJointMobility : Entity .phenotype := ⟨"HP:0001376", "Limitation of joint mobility"⟩
def subcutaneousNodule : Entity .phenotype := ⟨"HP:0001482", "Subcutaneous nodule"⟩
def neutropenia : Entity .phenotype := ⟨"HP:0001875", "Decreased total neutrophil count"⟩

end BioLean.Diseases.RheumatoidArthritis
