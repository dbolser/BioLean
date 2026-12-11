import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Cystic_Fibrosis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.CysticFibrosis
open BioLean.Disease

/-! ## Steps -/

def s_cftrDysfunction : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.cftr_dysfunction", "CFTR Dysfunction"⟩
def s_enacHyperactivityAndSodiumHyperabsorption : Entity .process := (⟨"GO:0006814", "sodium ion transport"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002328", "bronchial epithelial cell"⟩ : Entity .cellType) }
def s_airwaySurfaceLiquidDepletion : Entity .process := (⟨"GO:0070254", "mucus secretion"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002048", "lung"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002328", "bronchial epithelial cell"⟩ : Entity .cellType) }
def s_airwaySurfaceLiquidAcidification : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.airway_surface_liquid_acidification", "Airway Surface Liquid Acidification"⟩
def s_impairedMucociliaryClearance : Entity .process := ⟨"GO:0120197", "mucociliary clearance"⟩
def s_mucusPlugging : Entity .process := (⟨"GO:0070254", "mucus secretion"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002328", "bronchial epithelial cell"⟩ : Entity .cellType) }
def s_smallAirwayObstruction : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.small_airway_obstruction", "Small-Airway Obstruction"⟩
def s_chronicBacterialInfection : Entity .process := ⟨"GO:0042742", "defense response to bacterium"⟩
def s_macrophageCFTRDysfunction : Entity .process := (⟨"GO:0006909", "phagocytosis"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000235", "macrophage"⟩ : Entity .cellType) }
def s_neutrophilicAirwayInflammation : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.neutrophilic_airway_inflammation", "Neutrophilic Airway Inflammation"⟩
def s_neutrophilElastaseMediatedTissueInjury : Entity .process := ⟨"GO:0006508", "proteolysis"⟩
def s_airwayRemodeling : Entity .process := (⟨"GO:0030198", "extracellular matrix organization"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002048", "lung"⟩ : Entity .anatomy) }
def s_bronchiectasis : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.bronchiectasis", "Bronchiectasis"⟩
def s_respiratoryFailure : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.respiratory_failure", "Respiratory Failure"⟩
def s_impairedPancreaticOrganogenesis : Entity .process := (⟨"GO:0031016", "pancreas development"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0001264", "pancreas"⟩ : Entity .anatomy) }
def s_pancreaticDuctObstruction : Entity .process := (⟨"GO:0015701", "bicarbonate transport"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0001264", "pancreas"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002079", "pancreatic ductal cell"⟩ : Entity .cellType) }
def s_exocrinePancreaticTissueDestruction : Entity .process := (⟨"GO:0006508", "proteolysis"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0001264", "pancreas"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002064", "pancreatic acinar cell"⟩ : Entity .cellType) }
def s_exocrinePancreaticInsufficiency : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.exocrine_pancreatic_insufficiency", "Exocrine Pancreatic Insufficiency"⟩
def s_fatMalabsorption : Entity .process := ⟨"GO:0044241", "lipid digestion"⟩
def s_fatSolubleVitaminDeficiency : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.fat_soluble_vitamin_deficiency", "Fat-Soluble Vitamin Deficiency"⟩
def s_proteinCalorieMalnutrition : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.protein_calorie_malnutrition", "Protein-Calorie Malnutrition"⟩
def s_cfRelatedDiabetes : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.cf_related_diabetes", "CF-Related Diabetes"⟩
def s_intestinalObstruction : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.intestinal_obstruction", "Intestinal Obstruction"⟩
def s_hepatobiliaryObstruction : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.hepatobiliary_obstruction", "Hepatobiliary Obstruction"⟩
def s_sweatGlandDysfunction : Entity .process := ⟨"GO:0006821", "chloride transport"⟩
def s_hyponatremicDehydration : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.hyponatremic_dehydration", "Hyponatremic Dehydration"⟩
def s_vasDeferensAgenesis : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.vas_deferens_agenesis", "Vas Deferens Agenesis"⟩
def s_sinonasalDisease : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.sinonasal_disease", "Sinonasal Disease"⟩
def s_cfBoneDisease : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.cf_bone_disease", "CF Bone Disease"⟩

/-! ## Symptoms and other link targets -/

def p_chronicProductiveCough : Entity .phenotype := ⟨"HP:0031245", "Productive cough"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_bronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_hemoptysis : Entity .phenotype := ⟨"HP:0002105", "Hemoptysis"⟩
def p_pneumothorax : Entity .phenotype := ⟨"HP:0002107", "Pneumothorax"⟩
def p_allergicBronchopulmonaryAspergillosis : Entity .phenotype := ⟨"BIOLEAN:cystic_fibrosis.symptom.allergic_bronchopulmonary_aspergillosis", "Allergic Bronchopulmonary Aspergillosis"⟩
def p_digitalClubbing : Entity .phenotype := ⟨"HP:0001217", "Clubbing"⟩
def p_nasalPolyposis : Entity .phenotype := ⟨"HP:0100582", "Nasal polyposis"⟩
def p_chronicSinusitis : Entity .phenotype := ⟨"HP:0011109", "Chronic sinusitis"⟩
def p_exocrinePancreaticInsufficiency : Entity .phenotype := ⟨"HP:0001738", "Exocrine pancreatic insufficiency"⟩
def p_steatorrhea : Entity .phenotype := ⟨"HP:0002570", "Steatorrhea"⟩
def p_meconiumIleus : Entity .phenotype := ⟨"HP:0004401", "Meconium ileus"⟩
def p_distalIntestinalObstructionSyndrome : Entity .phenotype := ⟨"HP:0005214", "Intestinal obstruction"⟩
def p_rectalProlapse : Entity .phenotype := ⟨"HP:0002035", "Rectal prolapse"⟩
def p_gastroesophagealReflux : Entity .phenotype := ⟨"HP:0002020", "Gastroesophageal reflux"⟩
def p_focalBiliaryCirrhosis : Entity .phenotype := ⟨"HP:0002613", "Biliary cirrhosis"⟩
def p_portalHypertension : Entity .phenotype := ⟨"HP:0001409", "Portal hypertension"⟩
def p_cfRelatedDiabetes : Entity .phenotype := ⟨"HP:0000819", "Diabetes mellitus"⟩
def p_delayedPuberty : Entity .phenotype := ⟨"HP:0000823", "Delayed puberty"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_maleInfertility : Entity .phenotype := ⟨"HP:0003251", "Male infertility"⟩
def p_reducedFemaleFertility : Entity .phenotype := ⟨"HP:0008222", "Female infertility"⟩
def p_hyponatremicDehydration : Entity .phenotype := ⟨"HP:0002902", "Hyponatremia"⟩
def p_fatSolubleVitaminDeficiency : Entity .phenotype := ⟨"HP:0002024", "Malabsorption"⟩
def p_osteoporosis : Entity .phenotype := ⟨"HP:0000939", "Osteoporosis"⟩

/-! ## Genes -/

def g_cftr : Entity .gene := ⟨"HGNC:1884", "CFTR"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "CFTR Dysfunction", target := .phenotype s_cftrDysfunction, curie := s_cftrDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000066", label := "epithelial cell" }, { slot := "molecular_functions", curie := "GO:0005254", label := "chloride channel activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006821", label := "chloride transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0015701", label := "bicarbonate transport", modifier := "DECREASED" }] },
  { name := "ENaC Hyperactivity and Sodium Hyperabsorption", target := .process s_enacHyperactivityAndSodiumHyperabsorption, curie := s_enacHyperactivityAndSodiumHyperabsorption.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "biological_processes", curie := "GO:0006814", label := "sodium ion transport", modifier := "INCREASED" }] },
  { name := "Airway Surface Liquid Depletion", target := .process s_airwaySurfaceLiquidDepletion, curie := s_airwaySurfaceLiquidDepletion.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "biological_processes", curie := "GO:0070254", label := "mucus secretion", modifier := "ABNORMAL" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Airway Surface Liquid Acidification", target := .phenotype s_airwaySurfaceLiquidAcidification, curie := s_airwaySurfaceLiquidAcidification.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "biological_processes", curie := "GO:0015701", label := "bicarbonate transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0042742", label := "defense response to bacterium", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Impaired Mucociliary Clearance", target := .process s_impairedMucociliaryClearance, curie := s_impairedMucociliaryClearance.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0120197", label := "mucociliary clearance", modifier := "DECREASED" }] },
  { name := "Mucus Plugging", target := .process s_mucusPlugging, curie := s_mucusPlugging.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "biological_processes", curie := "GO:0070254", label := "mucus secretion", modifier := "ABNORMAL" }] },
  { name := "Small-Airway Obstruction", target := .phenotype s_smallAirwayObstruction, curie := s_smallAirwayObstruction.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Chronic Bacterial Infection", target := .process s_chronicBacterialInfection, curie := s_chronicBacterialInfection.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0042742", label := "defense response to bacterium", modifier := "DYSREGULATED" }] },
  { name := "Macrophage CFTR Dysfunction", target := .process s_macrophageCFTRDysfunction, curie := s_macrophageCFTRDysfunction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0006909", label := "phagocytosis", modifier := "DECREASED" }] },
  { name := "Neutrophilic Airway Inflammation", target := .phenotype s_neutrophilicAirwayInflammation, curie := s_neutrophilicAirwayInflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0030593", label := "neutrophil chemotaxis", modifier := "INCREASED" }] },
  { name := "Neutrophil Elastase-Mediated Tissue Injury", target := .process s_neutrophilElastaseMediatedTissueInjury, curie := s_neutrophilElastaseMediatedTissueInjury.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006508", label := "proteolysis", modifier := "INCREASED" }] },
  { name := "Airway Remodeling", target := .process s_airwayRemodeling, curie := s_airwayRemodeling.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization", modifier := "ABNORMAL" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Bronchiectasis", target := .phenotype s_bronchiectasis, curie := s_bronchiectasis.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Respiratory Failure", target := .phenotype s_respiratoryFailure, curie := s_respiratoryFailure.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Impaired Pancreatic Organogenesis", target := .process s_impairedPancreaticOrganogenesis, curie := s_impairedPancreaticOrganogenesis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002079", label := "pancreatic ductal cell" }, { slot := "cell_types", curie := "CL:0002064", label := "pancreatic acinar cell" }, { slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0031016", label := "pancreas development", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }] },
  { name := "Pancreatic Duct Obstruction", target := .process s_pancreaticDuctObstruction, curie := s_pancreaticDuctObstruction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002079", label := "pancreatic ductal cell" }, { slot := "biological_processes", curie := "GO:0015701", label := "bicarbonate transport", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }] },
  { name := "Exocrine Pancreatic Tissue Destruction", target := .process s_exocrinePancreaticTissueDestruction, curie := s_exocrinePancreaticTissueDestruction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002064", label := "pancreatic acinar cell" }, { slot := "biological_processes", curie := "GO:0006508", label := "proteolysis", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }] },
  { name := "Exocrine Pancreatic Insufficiency", target := .phenotype s_exocrinePancreaticInsufficiency, curie := s_exocrinePancreaticInsufficiency.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Fat Malabsorption", target := .process s_fatMalabsorption, curie := s_fatMalabsorption.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0044241", label := "lipid digestion", modifier := "DECREASED" }] },
  { name := "Fat-Soluble Vitamin Deficiency", target := .phenotype s_fatSolubleVitaminDeficiency, curie := s_fatSolubleVitaminDeficiency.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Protein-Calorie Malnutrition", target := .phenotype s_proteinCalorieMalnutrition, curie := s_proteinCalorieMalnutrition.curie,
    grounding := .noTerm, annotations := [] },
  { name := "CF-Related Diabetes", target := .phenotype s_cfRelatedDiabetes, curie := s_cfRelatedDiabetes.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }] },
  { name := "Intestinal Obstruction", target := .phenotype s_intestinalObstruction, curie := s_intestinalObstruction.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Hepatobiliary Obstruction", target := .phenotype s_hepatobiliaryObstruction, curie := s_hepatobiliaryObstruction.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:1000488", label := "cholangiocyte" }, { slot := "locations", curie := "UBERON:0002107", label := "liver" }] },
  { name := "Sweat Gland Dysfunction", target := .process s_sweatGlandDysfunction, curie := s_sweatGlandDysfunction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006821", label := "chloride transport", modifier := "DECREASED" }] },
  { name := "Hyponatremic Dehydration", target := .phenotype s_hyponatremicDehydration, curie := s_hyponatremicDehydration.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Vas Deferens Agenesis", target := .phenotype s_vasDeferensAgenesis, curie := s_vasDeferensAgenesis.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Sinonasal Disease", target := .phenotype s_sinonasalDisease, curie := s_sinonasalDisease.curie,
    grounding := .noTerm, annotations := [] },
  { name := "CF Bone Disease", target := .phenotype s_cfBoneDisease, curie := s_cfBoneDisease.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "cftrDysfunction__airwaySurfaceLiquidDepletion", agent := s_cftrDysfunction, target := .process s_airwaySurfaceLiquidDepletion, targetKind := .step,
    candidates := [
      { pmid := 23878362, polarity := .supports, snippet := "CF lungs are characterized by viscous, dehydrated mucus, persistent neutrophilia and chronic infections. ENaC is negatively regulated by CFTR and, in patients with CF, the absence of CFTR results in a double hit of reduced Cl-/HCO3- and H2O secretion as well as ENaC hyperactivity and increased Na+ and H2O absorption." }] },
  { id := "cftrDysfunction__airwaySurfaceLiquidAcidification", agent := s_cftrDysfunction, target := .phenotype s_airwaySurfaceLiquidAcidification, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22763554, polarity := .supports, snippet := "These results directly link the initial host defence defect to the loss of CFTR, an anion channel that facilitates HCO(3)(-) transport." }] },
  { id := "cftrDysfunction__macrophageCFTRDysfunction", agent := s_cftrDysfunction, target := .process s_macrophageCFTRDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36265882, polarity := .supports, snippet := "ETI treatment was associated with increased CF MDM CFTR expression, function and localisation to the plasma membrane." }] },
  { id := "cftrDysfunction__enacHyperactivityAndSodiumHyperabsorption", agent := s_cftrDysfunction, target := .process s_enacHyperactivityAndSodiumHyperabsorption, targetKind := .step,
    candidates := [
      { pmid := 23878362, polarity := .supports, snippet := "CF lungs are characterized by viscous, dehydrated mucus, persistent neutrophilia and chronic infections. ENaC is negatively regulated by CFTR and, in patients with CF, the absence of CFTR results in a double hit of reduced Cl-/HCO3- and H2O secretion as well as ENaC hyperactivity and increased Na+ and H2O absorption." }] },
  { id := "cftrDysfunction__impairedPancreaticOrganogenesis", agent := s_cftrDysfunction, target := .process s_impairedPancreaticOrganogenesis, targetKind := .step,
    candidates := [
      { pmid := 42262528, polarity := .supports, snippet := "people with CF present with pancreatic pathology and glucose abnormalities as early as in utero. This therefore suggests that the CF transmembrane conductance regulator (CFTR) gene mutations that cause CF may impair pancreatic organogenesis, thus leading to CFRD." }] },
  { id := "cftrDysfunction__pancreaticDuctObstruction", agent := s_cftrDysfunction, target := .process s_pancreaticDuctObstruction, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "cftrDysfunction__intestinalObstruction", agent := s_cftrDysfunction, target := .phenotype s_intestinalObstruction, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Other complications include sinusitis, diabetes mellitus, bowel obstruction, hepatobiliary disease, hyponatremic dehydration, and infertility." }] },
  { id := "cftrDysfunction__sweatGlandDysfunction", agent := s_cftrDysfunction, target := .process s_sweatGlandDysfunction, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Diagnosis of CF is confirmed by demonstration of elevated sweat chloride." }] },
  { id := "cftrDysfunction__vasDeferensAgenesis", agent := s_cftrDysfunction, target := .phenotype s_vasDeferensAgenesis, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "cftrDysfunction__hepatobiliaryObstruction", agent := s_cftrDysfunction, target := .phenotype s_hepatobiliaryObstruction, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Other complications include sinusitis, diabetes mellitus, bowel obstruction, hepatobiliary disease, hyponatremic dehydration, and infertility." }] },
  { id := "cftrDysfunction__sinonasalDisease", agent := s_cftrDysfunction, target := .phenotype s_sinonasalDisease, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Other complications include sinusitis, diabetes mellitus, bowel obstruction, hepatobiliary disease, hyponatremic dehydration, and infertility." }] },
  { id := "cftrDysfunction__reducedFemaleFertility", agent := s_cftrDysfunction, target := .phenotype p_reducedFemaleFertility, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "enacHyperactivityAndSodiumHyperabsorption__airwaySurfaceLiquidDepletion", agent := s_enacHyperactivityAndSodiumHyperabsorption, target := .process s_airwaySurfaceLiquidDepletion, targetKind := .step,
    candidates := [
      { pmid := 23878362, polarity := .supports, snippet := "CF lungs are characterized by viscous, dehydrated mucus, persistent neutrophilia and chronic infections. ENaC is negatively regulated by CFTR and, in patients with CF, the absence of CFTR results in a double hit of reduced Cl-/HCO3- and H2O secretion as well as ENaC hyperactivity and increased Na+ and H2O absorption." }] },
  { id := "airwaySurfaceLiquidDepletion__impairedMucociliaryClearance", agent := s_airwaySurfaceLiquidDepletion, target := .process s_impairedMucociliaryClearance, targetKind := .step,
    candidates := [
      { pmid := 23878362, polarity := .supports, snippet := "Together, these effects are hypothesized to trigger mucus dehydration, resulting in a failure to clear mucus." }] },
  { id := "airwaySurfaceLiquidAcidification__chronicBacterialInfection", agent := s_airwaySurfaceLiquidAcidification, target := .process s_chronicBacterialInfection, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22763554, polarity := .supports, snippet := "Without CFTR, airway epithelial HCO(3)(-) secretion is defective, the ASL pH falls and inhibits antimicrobial function, and thereby impairs the killing of bacteria that enter the newborn lung." }] },
  { id := "impairedMucociliaryClearance__mucusPlugging", agent := s_impairedMucociliaryClearance, target := .process s_mucusPlugging, targetKind := .step,
    candidates := [
      { pmid := 27140670, polarity := .supports, snippet := "Functional failure of CFTR results in mucus retention and chronic infection and subsequently in local airway inflammation that is harmful to the lungs." }] },
  { id := "impairedMucociliaryClearance__chronicProductiveCough", agent := s_impairedMucociliaryClearance, target := .phenotype p_chronicProductiveCough, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "mucusPlugging__smallAirwayObstruction", agent := s_mucusPlugging, target := .phenotype s_smallAirwayObstruction, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "mucusPlugging__chronicBacterialInfection", agent := s_mucusPlugging, target := .process s_chronicBacterialInfection, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Cystic fibrosis (CF) is an autosomal recessive disease characterized by pancreatic insufficiency and chronic endobronchial airway infection." }] },
  { id := "mucusPlugging__allergicBronchopulmonaryAspergillosis", agent := s_mucusPlugging, target := .phenotype p_allergicBronchopulmonaryAspergillosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "smallAirwayObstruction__bronchiectasis", agent := s_smallAirwayObstruction, target := .phenotype s_bronchiectasis, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "This latter feature results in progressive bronchiectasis and ultimately respiratory failure, which is the leading cause of death in patients with CF." }] },
  { id := "chronicBacterialInfection__neutrophilicAirwayInflammation", agent := s_chronicBacterialInfection, target := .phenotype s_neutrophilicAirwayInflammation, targetKind := .step,
    candidates := [
      { pmid := 23878362, polarity := .supports, snippet := "CF lungs are characterized by viscous, dehydrated mucus, persistent neutrophilia and chronic infections. ENaC is negatively regulated by CFTR and, in patients with CF, the absence of CFTR results in a double hit of reduced Cl-/HCO3- and H2O secretion as well as ENaC hyperactivity and increased Na+ and H2O absorption." },
      { pmid := 40769150, polarity := .supports, snippet := "Furthermore, neutrophilic inflammation completely resolves where Pa clears but remains elevated where Pa persists. These data indicate that post-modulator infections are not limited to severely diseased segments and that Pa infections drive persistent lung inflammation after modulators." }] },
  { id := "chronicBacterialInfection__bronchiectasis", agent := s_chronicBacterialInfection, target := .phenotype s_bronchiectasis, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "This latter feature results in progressive bronchiectasis and ultimately respiratory failure, which is the leading cause of death in patients with CF." }] },
  { id := "chronicBacterialInfection__recurrentRespiratoryInfections", agent := s_chronicBacterialInfection, target := .phenotype p_recurrentRespiratoryInfections, targetKind := .symptom, linkType := "DIRECT" },
  { id := "macrophageCFTRDysfunction__chronicBacterialInfection", agent := s_macrophageCFTRDysfunction, target := .process s_chronicBacterialInfection, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36265882, polarity := .supports, snippet := "However, MDM CFTR function correlated with clinical outcomes better than sweat chloride." }] },
  { id := "neutrophilicAirwayInflammation__neutrophilElastaseMediatedTissueInjury", agent := s_neutrophilicAirwayInflammation, target := .process s_neutrophilElastaseMediatedTissueInjury, targetKind := .step,
    candidates := [
      { pmid := 29258516, polarity := .supports, snippet := "The role of neutrophil elastase (NE) is poorly understood in bronchiectasis because of the lack of preclinical data and so most of the assumptions made about NE inhibitor potential benefit is based on data from CF." }] },
  { id := "neutrophilElastaseMediatedTissueInjury__airwayRemodeling", agent := s_neutrophilElastaseMediatedTissueInjury, target := .process s_airwayRemodeling, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "This latter feature results in progressive bronchiectasis and ultimately respiratory failure, which is the leading cause of death in patients with CF." }] },
  { id := "airwayRemodeling__bronchiectasis", agent := s_airwayRemodeling, target := .phenotype s_bronchiectasis, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "This latter feature results in progressive bronchiectasis and ultimately respiratory failure, which is the leading cause of death in patients with CF." }] },
  { id := "bronchiectasis__respiratoryFailure", agent := s_bronchiectasis, target := .phenotype s_respiratoryFailure, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "This latter feature results in progressive bronchiectasis and ultimately respiratory failure, which is the leading cause of death in patients with CF." }] },
  { id := "bronchiectasis__hemoptysis", agent := s_bronchiectasis, target := .phenotype p_hemoptysis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "bronchiectasis__pneumothorax", agent := s_bronchiectasis, target := .phenotype p_pneumothorax, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "respiratoryFailure__digitalClubbing", agent := s_respiratoryFailure, target := .phenotype p_digitalClubbing, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedPancreaticOrganogenesis__cfRelatedDiabetes", agent := s_impairedPancreaticOrganogenesis, target := .phenotype s_cfRelatedDiabetes, targetKind := .step,
    candidates := [
      { pmid := 42262528, polarity := .supports, snippet := "An emerging body of evidence supports that CFRD may have developmental origins, as people with CF present with pancreatic pathology and glucose abnormalities as early as in utero." }] },
  { id := "pancreaticDuctObstruction__exocrinePancreaticTissueDestruction", agent := s_pancreaticDuctObstruction, target := .process s_exocrinePancreaticTissueDestruction, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "pancreaticDuctObstruction__exocrinePancreaticInsufficiency", agent := s_pancreaticDuctObstruction, target := .phenotype s_exocrinePancreaticInsufficiency, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Cystic fibrosis (CF) is an autosomal recessive disease characterized by pancreatic insufficiency and chronic endobronchial airway infection." }] },
  { id := "exocrinePancreaticTissueDestruction__exocrinePancreaticInsufficiency", agent := s_exocrinePancreaticTissueDestruction, target := .phenotype s_exocrinePancreaticInsufficiency, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Cystic fibrosis (CF) is an autosomal recessive disease characterized by pancreatic insufficiency and chronic endobronchial airway infection." }] },
  { id := "exocrinePancreaticTissueDestruction__cfRelatedDiabetes", agent := s_exocrinePancreaticTissueDestruction, target := .phenotype s_cfRelatedDiabetes, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Other complications include sinusitis, diabetes mellitus, bowel obstruction, hepatobiliary disease, hyponatremic dehydration, and infertility." }] },
  { id := "exocrinePancreaticInsufficiency__fatMalabsorption", agent := s_exocrinePancreaticInsufficiency, target := .process s_fatMalabsorption, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "exocrinePancreaticInsufficiency__fatSolubleVitaminDeficiency", agent := s_exocrinePancreaticInsufficiency, target := .phenotype s_fatSolubleVitaminDeficiency, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "exocrinePancreaticInsufficiency__proteinCalorieMalnutrition", agent := s_exocrinePancreaticInsufficiency, target := .phenotype s_proteinCalorieMalnutrition, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "fatMalabsorption__fatSolubleVitaminDeficiency", agent := s_fatMalabsorption, target := .phenotype s_fatSolubleVitaminDeficiency, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "fatMalabsorption__proteinCalorieMalnutrition", agent := s_fatMalabsorption, target := .phenotype s_proteinCalorieMalnutrition, targetKind := .step,
    candidates := [
      { pmid := 33178516, polarity := .supports, snippet := "It classically presents in childhood with chronic productive cough, malabsorption causing steatorrhea, and failure to thrive." }] },
  { id := "fatMalabsorption__steatorrhea", agent := s_fatMalabsorption, target := .phenotype p_steatorrhea, targetKind := .symptom, linkType := "DIRECT" },
  { id := "fatSolubleVitaminDeficiency__cfBoneDisease", agent := s_fatSolubleVitaminDeficiency, target := .phenotype s_cfBoneDisease, targetKind := .step,
    candidates := [
      { pmid := 15613415, polarity := .supports, snippet := "Prevention and treatment of CF-related bone disease must address the myriad risk factors (decreased absorption of fat-soluble vitamins due to pancreatic insufficiency" }] },
  { id := "proteinCalorieMalnutrition__cfBoneDisease", agent := s_proteinCalorieMalnutrition, target := .phenotype s_cfBoneDisease, targetKind := .step,
    candidates := [
      { pmid := 33526571, polarity := .supports, snippet := "Clinical characteristics include progressive obstructive lung disease, sinusitis, exocrine pancreatic insufficiency leading to malabsorption and malnutrition, liver and pancreatic dysfunction, and male infertility." }] },
  { id := "proteinCalorieMalnutrition__rectalProlapse", agent := s_proteinCalorieMalnutrition, target := .phenotype p_rectalProlapse, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "proteinCalorieMalnutrition__gastroesophagealReflux", agent := s_proteinCalorieMalnutrition, target := .phenotype p_gastroesophagealReflux, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "proteinCalorieMalnutrition__delayedPuberty", agent := s_proteinCalorieMalnutrition, target := .phenotype p_delayedPuberty, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "proteinCalorieMalnutrition__failureToThrive", agent := s_proteinCalorieMalnutrition, target := .phenotype p_failureToThrive, targetKind := .symptom, linkType := "DIRECT" },
  { id := "proteinCalorieMalnutrition__shortStature", agent := s_proteinCalorieMalnutrition, target := .phenotype p_shortStature, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "intestinalObstruction__meconiumIleus", agent := s_intestinalObstruction, target := .phenotype p_meconiumIleus, targetKind := .symptom, linkType := "DIRECT" },
  { id := "intestinalObstruction__distalIntestinalObstructionSyndrome", agent := s_intestinalObstruction, target := .phenotype p_distalIntestinalObstructionSyndrome, targetKind := .symptom, linkType := "DIRECT" },
  { id := "hepatobiliaryObstruction__focalBiliaryCirrhosis", agent := s_hepatobiliaryObstruction, target := .phenotype p_focalBiliaryCirrhosis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "hepatobiliaryObstruction__portalHypertension", agent := s_hepatobiliaryObstruction, target := .phenotype p_portalHypertension, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "sweatGlandDysfunction__hyponatremicDehydration", agent := s_sweatGlandDysfunction, target := .phenotype s_hyponatremicDehydration, targetKind := .step,
    candidates := [
      { pmid := 30986316, polarity := .supports, snippet := "Other complications include sinusitis, diabetes mellitus, bowel obstruction, hepatobiliary disease, hyponatremic dehydration, and infertility." }] },
  { id := "vasDeferensAgenesis__maleInfertility", agent := s_vasDeferensAgenesis, target := .phenotype p_maleInfertility, targetKind := .symptom, linkType := "DIRECT" },
  { id := "sinonasalDisease__nasalPolyposis", agent := s_sinonasalDisease, target := .phenotype p_nasalPolyposis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "sinonasalDisease__chronicSinusitis", agent := s_sinonasalDisease, target := .phenotype p_chronicSinusitis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "cfBoneDisease__osteoporosis", agent := s_cfBoneDisease, target := .phenotype p_osteoporosis, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009061", "cystic fibrosis"⟩
  source := "DisMech Cystic_Fibrosis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_chronicProductiveCough, p_recurrentRespiratoryInfections, p_bronchiectasis, p_hemoptysis, p_pneumothorax, p_allergicBronchopulmonaryAspergillosis, p_digitalClubbing, p_nasalPolyposis, p_chronicSinusitis, p_exocrinePancreaticInsufficiency, p_steatorrhea, p_meconiumIleus, p_distalIntestinalObstructionSyndrome, p_rectalProlapse, p_gastroesophagealReflux, p_focalBiliaryCirrhosis, p_portalHypertension, p_cfRelatedDiabetes, p_delayedPuberty, p_failureToThrive, p_shortStature, p_maleInfertility, p_reducedFemaleFertility, p_hyponatremicDehydration, p_fatSolubleVitaminDeficiency, p_osteoporosis]
  genes := [g_cftr]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.sharedIds, skeleton.symptoms.length,
    skeleton.localSymptoms, skeleton.genes.length) ==
  (29, 13, 13, 3, 0, 26, 1, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (59, 38, 21, 0, 0, 39, 21)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.CysticFibrosis
