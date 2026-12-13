import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Sickle_Cell_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.SickleCellDisease
open BioLean.Disease

/-! ## Steps -/

def s_hemoglobinPolymerization : Entity .phenotype := ⟨"BIOLEAN:sickle_cell_disease.hemoglobin_polymerization", "Hemoglobin Polymerization"⟩
def s_redBloodCellSickling : Entity .phenotype := ⟨"BIOLEAN:sickle_cell_disease.red_blood_cell_sickling", "Red Blood Cell Sickling"⟩
def s_erythrocyteDehydration : Entity .process := (⟨"GO:0006813", "potassium ion transport"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000232", "erythrocyte"⟩ : Entity .cellType) }
def s_endothelialActivationAndLeukocyteRecruitment : Entity .phenotype := ⟨"BIOLEAN:sickle_cell_disease.endothelial_activation_and_leukocyte_recruitment", "Endothelial Activation and Leukocyte Recruitment"⟩
def s_vasoOcclusion : Entity .phenotype := ⟨"BIOLEAN:sickle_cell_disease.vaso_occlusion", "Vaso-Occlusion"⟩
def s_chronicHemolysis : Entity .phenotype := ⟨"BIOLEAN:sickle_cell_disease.chronic_hemolysis", "Chronic Hemolysis"⟩
def s_chronicOrganDamage : Entity .phenotype := ⟨"BIOLEAN:sickle_cell_disease.chronic_organ_damage", "Chronic Organ Damage"⟩

/-! ## Symptoms and other link targets -/

def p_painCrises : Entity .phenotype := ⟨"HP:0012531", "Pain"⟩
def p_chronicHemolyticAnemia : Entity .phenotype := ⟨"HP:0004870", "Chronic hemolytic anemia"⟩
def p_jaundice : Entity .phenotype := ⟨"HP:0000952", "Jaundice"⟩
def p_splenicSequestration : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_abnormalityOfTheSpleen : Entity .phenotype := ⟨"HP:0001743", "Abnormality of the spleen"⟩
def p_acuteChestSyndrome : Entity .phenotype := ⟨"HP:0002098", "Respiratory distress"⟩
def p_chestPain : Entity .phenotype := ⟨"HP:0100749", "Chest pain"⟩
def p_stroke : Entity .phenotype := ⟨"HP:0002140", "Ischemic stroke"⟩
def p_priapism : Entity .phenotype := ⟨"HP:0200023", "Priapism"⟩
def p_legUlcers : Entity .phenotype := ⟨"HP:0200042", "Skin ulcer"⟩
def p_recurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩
def p_pigmentGallstones : Entity .phenotype := ⟨"HP:0011981", "Pigment gallstones"⟩
def p_thrombocytosis : Entity .phenotype := ⟨"HP:0001894", "Thrombocytosis"⟩
def p_reticulocytosis : Entity .phenotype := ⟨"HP:0001923", "Reticulocytosis"⟩
def p_avascularNecrosis : Entity .phenotype := ⟨"HP:0010885", "Avascular necrosis"⟩
def p_osteoporosis : Entity .phenotype := ⟨"HP:0000939", "Osteoporosis"⟩
def p_osteomyelitis : Entity .phenotype := ⟨"HP:0002754", "Osteomyelitis"⟩
def p_chronicKidneyDisease : Entity .phenotype := ⟨"HP:0012622", "Chronic kidney disease"⟩
def p_retinopathy : Entity .phenotype := ⟨"HP:0000488", "Retinopathy"⟩
def p_pulmonaryArterialHypertension : Entity .phenotype := ⟨"HP:0002092", "Pulmonary arterial hypertension"⟩
def p_fingerDactylitis : Entity .phenotype := ⟨"HP:0031090", "Finger dactylitis"⟩

/-! ## Genes -/

def g_hbb : Entity .gene := ⟨"HGNC:4827", "HBB"⟩
def g_bcl11a : Entity .gene := ⟨"HGNC:13221", "BCL11A"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Hemoglobin Polymerization", target := .phenotype s_hemoglobinPolymerization, curie := s_hemoglobinPolymerization.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0051258", label := "protein polymerization" }, { slot := "biological_processes", curie := "GO:0001666", label := "response to hypoxia" }] },
  { name := "Red Blood Cell Sickling", target := .phenotype s_redBloodCellSickling, curie := s_redBloodCellSickling.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "biological_processes", curie := "GO:0034101", label := "erythrocyte homeostasis" }, { slot := "biological_processes", curie := "GO:0034108", label := "positive regulation of erythrocyte clearance" }] },
  { name := "Erythrocyte Dehydration", target := .process s_erythrocyteDehydration, curie := s_erythrocyteDehydration.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "biological_processes", curie := "GO:0006813", label := "potassium ion transport" }] },
  { name := "Endothelial Activation and Leukocyte Recruitment", target := .phenotype s_endothelialActivationAndLeukocyteRecruitment, curie := s_endothelialActivationAndLeukocyteRecruitment.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0061756", label := "leukocyte adhesion to vascular endothelial cell" }, { slot := "biological_processes", curie := "GO:0050900", label := "leukocyte migration" }] },
  { name := "Vaso-Occlusion", target := .phenotype s_vasoOcclusion, curie := s_vasoOcclusion.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0061756", label := "leukocyte adhesion to vascular endothelial cell" }, { slot := "biological_processes", curie := "GO:0045785", label := "positive regulation of cell adhesion" }] },
  { name := "Chronic Hemolysis", target := .phenotype s_chronicHemolysis, curie := s_chronicHemolysis.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0046209", label := "nitric oxide metabolic process" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }] },
  { name := "Chronic Organ Damage", target := .phenotype s_chronicOrganDamage, curie := s_chronicOrganDamage.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0002931", label := "response to ischemia" }, { slot := "biological_processes", curie := "GO:0034599", label := "cellular response to oxidative stress" }] }
]

def links : List UnsignedLink := [
  { id := "hemoglobinPolymerization__redBloodCellSickling", agent := s_hemoglobinPolymerization, target := .phenotype s_redBloodCellSickling, targetKind := .step },
  { id := "redBloodCellSickling__vasoOcclusion", agent := s_redBloodCellSickling, target := .phenotype s_vasoOcclusion, targetKind := .step },
  { id := "redBloodCellSickling__chronicHemolysis", agent := s_redBloodCellSickling, target := .phenotype s_chronicHemolysis, targetKind := .step },
  { id := "redBloodCellSickling__erythrocyteDehydration", agent := s_redBloodCellSickling, target := .process s_erythrocyteDehydration, targetKind := .step },
  { id := "redBloodCellSickling__endothelialActivationAndLeukocyteRecruitment", agent := s_redBloodCellSickling, target := .phenotype s_endothelialActivationAndLeukocyteRecruitment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "erythrocyteDehydration__hemoglobinPolymerization", agent := s_erythrocyteDehydration, target := .phenotype s_hemoglobinPolymerization, targetKind := .step },
  { id := "erythrocyteDehydration__chronicHemolysis", agent := s_erythrocyteDehydration, target := .phenotype s_chronicHemolysis, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "endothelialActivationAndLeukocyteRecruitment__vasoOcclusion", agent := s_endothelialActivationAndLeukocyteRecruitment, target := .phenotype s_vasoOcclusion, targetKind := .step },
  { id := "vasoOcclusion__painCrises", agent := s_vasoOcclusion, target := .phenotype p_painCrises, targetKind := .symptom },
  { id := "vasoOcclusion__chronicOrganDamage", agent := s_vasoOcclusion, target := .phenotype s_chronicOrganDamage, targetKind := .step },
  { id := "vasoOcclusion__acuteChestSyndrome", agent := s_vasoOcclusion, target := .phenotype p_acuteChestSyndrome, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__chestPain", agent := s_vasoOcclusion, target := .phenotype p_chestPain, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__stroke", agent := s_vasoOcclusion, target := .phenotype p_stroke, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__priapism", agent := s_vasoOcclusion, target := .phenotype p_priapism, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__legUlcers", agent := s_vasoOcclusion, target := .phenotype p_legUlcers, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__avascularNecrosis", agent := s_vasoOcclusion, target := .phenotype p_avascularNecrosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__osteomyelitis", agent := s_vasoOcclusion, target := .phenotype p_osteomyelitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "vasoOcclusion__fingerDactylitis", agent := s_vasoOcclusion, target := .phenotype p_fingerDactylitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicHemolysis__chronicOrganDamage", agent := s_chronicHemolysis, target := .phenotype s_chronicOrganDamage, targetKind := .step },
  { id := "chronicHemolysis__chronicHemolyticAnemia", agent := s_chronicHemolysis, target := .phenotype p_chronicHemolyticAnemia, targetKind := .symptom },
  { id := "chronicHemolysis__endothelialActivationAndLeukocyteRecruitment", agent := s_chronicHemolysis, target := .phenotype s_endothelialActivationAndLeukocyteRecruitment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicHemolysis__jaundice", agent := s_chronicHemolysis, target := .phenotype p_jaundice, targetKind := .symptom, linkType := "DIRECT" },
  { id := "chronicHemolysis__pigmentGallstones", agent := s_chronicHemolysis, target := .phenotype p_pigmentGallstones, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicHemolysis__reticulocytosis", agent := s_chronicHemolysis, target := .phenotype p_reticulocytosis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "chronicHemolysis__pulmonaryArterialHypertension", agent := s_chronicHemolysis, target := .phenotype p_pulmonaryArterialHypertension, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__splenicSequestration", agent := s_chronicOrganDamage, target := .phenotype p_splenicSequestration, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__abnormalityOfTheSpleen", agent := s_chronicOrganDamage, target := .phenotype p_abnormalityOfTheSpleen, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__recurrentInfections", agent := s_chronicOrganDamage, target := .phenotype p_recurrentInfections, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__thrombocytosis", agent := s_chronicOrganDamage, target := .phenotype p_thrombocytosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__chronicKidneyDisease", agent := s_chronicOrganDamage, target := .phenotype p_chronicKidneyDisease, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__retinopathy", agent := s_chronicOrganDamage, target := .phenotype p_retinopathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__pulmonaryArterialHypertension", agent := s_chronicOrganDamage, target := .phenotype p_pulmonaryArterialHypertension, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicOrganDamage__osteoporosis", agent := s_chronicOrganDamage, target := .phenotype p_osteoporosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0011382", "sickle cell disease"⟩
  source := "DisMech Sickle_Cell_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_painCrises, p_chronicHemolyticAnemia, p_jaundice, p_splenicSequestration, p_abnormalityOfTheSpleen, p_acuteChestSyndrome, p_chestPain, p_stroke, p_priapism, p_legUlcers, p_recurrentInfections, p_pigmentGallstones, p_thrombocytosis, p_reticulocytosis, p_avascularNecrosis, p_osteoporosis, p_osteomyelitis, p_chronicKidneyDisease, p_retinopathy, p_pulmonaryArterialHypertension, p_fingerDactylitis]
  genes := [g_hbb, g_bcl11a]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.sharedIds,
    skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (7, 1, 0, 6, 0, 0, 21, 0, 2)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (33, 11, 22, 0, 0, 0, 33)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.SickleCellDisease
