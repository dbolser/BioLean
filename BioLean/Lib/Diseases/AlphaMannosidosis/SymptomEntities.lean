import BioLean.Lib.Diseases.AlphaMannosidosis

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.AlphaMannosidosis

def p_malarFlattening : Entity .phenotype := ⟨"HP:0000272", "Malar flattening"⟩
def p_cerebellarAtrophy : Entity .phenotype := ⟨"HP:0001272", "Cerebellar atrophy"⟩
def p_generalizedHypotonia : Entity .phenotype := ⟨"HP:0001290", "Generalized hypotonia"⟩
def p_abnormalRibCageMorphology : Entity .phenotype := ⟨"HP:0001547", "Abnormal rib cage morphology"⟩
def p_frontalBossing : Entity .phenotype := ⟨"HP:0002007", "Frontal bossing"⟩
def p_gaitAtaxia : Entity .phenotype := ⟨"HP:0002066", "Gait ataxia"⟩
def p_limbAtaxia : Entity .phenotype := ⟨"HP:0002070", "Limb ataxia"⟩
def p_cerebralCorticalAtrophy : Entity .phenotype := ⟨"HP:0002120", "Cerebral cortical atrophy"⟩
def p_enlargedCisternaMagna : Entity .phenotype := ⟨"HP:0002280", "Enlarged cisterna magna"⟩
def p_recurrentBacterialInfections : Entity .phenotype := ⟨"HP:0002718", "Recurrent bacterial infections"⟩
def p_femoralBowing : Entity .phenotype := ⟨"HP:0002980", "Femoral bowing"⟩
def p_spondylolisthesis : Entity .phenotype := ⟨"HP:0003302", "Spondylolisthesis"⟩
def p_decreasedCirculatingImmunoglobulinConcentration : Entity .phenotype := ⟨"HP:0004313", "Decreased circulating immunoglobulin concentration"⟩
def p_increasedVertebralHeight : Entity .phenotype := ⟨"HP:0004570", "Increased vertebral height"⟩
def p_flatOcciput : Entity .phenotype := ⟨"HP:0005469", "Flat occiput"⟩
def p_thoracolumbarKyphosis : Entity .phenotype := ⟨"HP:0005619", "Thoracolumbar kyphosis"⟩
def p_decreasedCirculatingAlphaMannosidaseActivity : Entity .phenotype := ⟨"HP:0034712", "Decreased circulating alpha-mannosidase activity"⟩

end BioLean.Diseases.AlphaMannosidosis
