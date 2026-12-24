import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `X-linked_Lymphoproliferative_Disease_Due_To_SH2D1A_Deficiency.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.XLinkedLymphoproliferativeDiseaseDueToSh2d1aDeficiency
open BioLean.Disease

/-! ## Steps -/

def s_sapAdaptorDeficiency : Entity .function := ⟨"GO:0035591", "signaling adaptor activity"⟩
def s_slamFamilyReceptorSignalingFailure : Entity .function := ⟨"GO:0042169", "SH2 domain binding"⟩
def s_2b4NTBAInhibitorySwitchOnNKCells : Entity .process := (⟨"GO:0042267", "natural killer cell mediated cytotoxicity"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000623", "natural killer cell"⟩ : Entity .cellType) }
def s_defectiveEBVSpecificCD8TCellCytotoxicity : Entity .process := (⟨"GO:0001913", "T cell mediated cytotoxicity"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000625", "CD8-positive, alpha-beta T cell"⟩ : Entity .cellType) }
def s_absentInvariantNKTCellDevelopment : Entity .process := (⟨"GO:0001865", "NK T cell differentiation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000921", "type I NK T cell"⟩ : Entity .cellType) }
def s_uncontrolledEBVDrivenBCellProliferation : Entity .process := (⟨"GO:0030890", "positive regulation of B cell proliferation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000236", "B cell"⟩ : Entity .cellType) }
def s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_sh2d1a_deficiency.unterminated_hyperinflammatory_response_to_primary_ebv_infection", "Unterminated Hyperinflammatory Response to Primary EBV Infection"⟩
def s_defectiveTBCellHelpAndGerminalCenterFormation : Entity .process := ⟨"GO:0002467", "germinal center formation"⟩
def s_failedClassSwitchingAndAntibodyProduction : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_sh2d1a_deficiency.failed_class_switching_and_antibody_production", "Failed Class Switching and Antibody Production"⟩
def s_impairedImmuneSurveillanceAndBCellLymphomagenesis : Entity .process := (⟨"GO:0002418", "immune response to tumor cell"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000236", "B cell"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_fulminantInfectiousMononucleosisWithHemophagocyticLymphohistiocytosis : Entity .phenotype := ⟨"HP:0031693", "Severe Epstein Barr virus infection"⟩
def p_hemophagocytosis : Entity .phenotype := ⟨"HP:0012156", "Hemophagocytosis"⟩
def p_prolongedHighFever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_biOrTrilineageCytopenias : Entity .phenotype := ⟨"HP:0001876", "Pancytopenia"⟩
def p_dysgammaglobulinemia : Entity .phenotype := ⟨"HP:0010701", "Abnormal circulating immunoglobulin concentration"⟩
def p_decreasedCirculatingImmunoglobulinConcentration : Entity .phenotype := ⟨"HP:0004313", "Decreased circulating immunoglobulin concentration"⟩
def p_bCellLymphoma : Entity .phenotype := ⟨"HP:0012191", "B-cell lymphoma"⟩
def p_hepatitis : Entity .phenotype := ⟨"HP:0012115", "Hepatitis"⟩
def p_hepaticFailure : Entity .phenotype := ⟨"HP:0001399", "Hepatic failure"⟩
def p_aplasticAnemia : Entity .phenotype := ⟨"HP:0001915", "Aplastic anemia"⟩
def p_vasculitis : Entity .phenotype := ⟨"HP:0002633", "Vasculitis"⟩
def p_recurrentRespiratoryInfectionsAndBronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_decreasedNaturalKillerCellInducedKillingOfTargetCells : Entity .phenotype := ⟨"HP:0025808", "Decreased natural killer cell-induced killing of target cells"⟩
def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_hepatosplenomegaly : Entity .phenotype := ⟨"HP:0001433", "Hepatosplenomegaly"⟩

/-! ## Genes -/

def g_sh2d1a : Entity .gene := ⟨"HGNC:10820", "SH2D1A"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "SAP Adaptor Deficiency", target := .activity s_sapAdaptorDeficiency, curie := s_sapAdaptorDeficiency.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0035591", label := "signaling adaptor activity", modifier := "LOSS_OF_FUNCTION" }] },
  { name := "SLAM-Family Receptor Signaling Failure", target := .activity s_slamFamilyReceptorSignalingFailure, curie := s_slamFamilyReceptorSignalingFailure.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0042169", label := "SH2 domain binding", modifier := "LOSS_OF_FUNCTION" }] },
  { name := "2B4/NTB-A Inhibitory Switch on NK Cells", target := .process s_2b4NTBAInhibitorySwitchOnNKCells, curie := s_2b4NTBAInhibitorySwitchOnNKCells.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000623", label := "natural killer cell" }, { slot := "biological_processes", curie := "GO:0042267", label := "natural killer cell mediated cytotoxicity", modifier := "DECREASED" }] },
  { name := "Defective EBV-Specific CD8+ T Cell Cytotoxicity", target := .process s_defectiveEBVSpecificCD8TCellCytotoxicity, curie := s_defectiveEBVSpecificCD8TCellCytotoxicity.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000625", label := "CD8-positive, alpha-beta T cell" }, { slot := "biological_processes", curie := "GO:0001913", label := "T cell mediated cytotoxicity", modifier := "DECREASED" }] },
  { name := "Absent Invariant NKT Cell Development", target := .process s_absentInvariantNKTCellDevelopment, curie := s_absentInvariantNKTCellDevelopment.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000921", label := "type I NK T cell" }, { slot := "biological_processes", curie := "GO:0001865", label := "NK T cell differentiation", modifier := "DECREASED" }] },
  { name := "Uncontrolled EBV-Driven B Cell Proliferation", target := .process s_uncontrolledEBVDrivenBCellProliferation, curie := s_uncontrolledEBVDrivenBCellProliferation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0030890", label := "positive regulation of B cell proliferation", modifier := "INCREASED" }] },
  { name := "Unterminated Hyperinflammatory Response to Primary EBV Infection", target := .phenotype s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, curie := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000542", label := "lymphocyte" }, { slot := "biological_processes", curie := "GO:0002367", label := "cytokine production involved in immune response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }] },
  { name := "Defective T-B Cell Help and Germinal Center Formation", target := .process s_defectiveTBCellHelpAndGerminalCenterFormation, curie := s_defectiveTBCellHelpAndGerminalCenterFormation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002038", label := "T follicular helper cell" }, { slot := "cell_types", curie := "CL:0000787", label := "memory B cell" }, { slot := "biological_processes", curie := "GO:0002467", label := "germinal center formation", modifier := "DECREASED" }] },
  { name := "Failed Class Switching and Antibody Production", target := .phenotype s_failedClassSwitchingAndAntibodyProduction, curie := s_failedClassSwitchingAndAntibodyProduction.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0045190", label := "isotype switching", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0002377", label := "immunoglobulin production", modifier := "DYSREGULATED" }] },
  { name := "Impaired Immune Surveillance and B Cell Lymphomagenesis", target := .process s_impairedImmuneSurveillanceAndBCellLymphomagenesis, curie := s_impairedImmuneSurveillanceAndBCellLymphomagenesis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0002418", label := "immune response to tumor cell", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "sapAdaptorDeficiency__slamFamilyReceptorSignalingFailure", agent := s_sapAdaptorDeficiency, target := .activity s_slamFamilyReceptorSignalingFailure, targetKind := .step, linkType := "DIRECT" },
  { id := "slamFamilyReceptorSignalingFailure__2b4NTBAInhibitorySwitchOnNKCells", agent := s_slamFamilyReceptorSignalingFailure, target := .process s_2b4NTBAInhibitorySwitchOnNKCells, targetKind := .step, linkType := "DIRECT" },
  { id := "slamFamilyReceptorSignalingFailure__defectiveEBVSpecificCD8TCellCytotoxicity", agent := s_slamFamilyReceptorSignalingFailure, target := .process s_defectiveEBVSpecificCD8TCellCytotoxicity, targetKind := .step, linkType := "DIRECT" },
  { id := "slamFamilyReceptorSignalingFailure__absentInvariantNKTCellDevelopment", agent := s_slamFamilyReceptorSignalingFailure, target := .process s_absentInvariantNKTCellDevelopment, targetKind := .step, linkType := "DIRECT" },
  { id := "slamFamilyReceptorSignalingFailure__defectiveTBCellHelpAndGerminalCenterFormation", agent := s_slamFamilyReceptorSignalingFailure, target := .process s_defectiveTBCellHelpAndGerminalCenterFormation, targetKind := .step, linkType := "DIRECT" },
  { id := "2b4NTBAInhibitorySwitchOnNKCells__uncontrolledEBVDrivenBCellProliferation", agent := s_2b4NTBAInhibitorySwitchOnNKCells, target := .process s_uncontrolledEBVDrivenBCellProliferation, targetKind := .step, linkType := "DIRECT" },
  { id := "2b4NTBAInhibitorySwitchOnNKCells__decreasedNaturalKillerCellInducedKillingOfTargetCells", agent := s_2b4NTBAInhibitorySwitchOnNKCells, target := .phenotype p_decreasedNaturalKillerCellInducedKillingOfTargetCells, targetKind := .symptom, linkType := "DIRECT" },
  { id := "defectiveEBVSpecificCD8TCellCytotoxicity__uncontrolledEBVDrivenBCellProliferation", agent := s_defectiveEBVSpecificCD8TCellCytotoxicity, target := .process s_uncontrolledEBVDrivenBCellProliferation, targetKind := .step, linkType := "DIRECT" },
  { id := "absentInvariantNKTCellDevelopment__impairedImmuneSurveillanceAndBCellLymphomagenesis", agent := s_absentInvariantNKTCellDevelopment, target := .process s_impairedImmuneSurveillanceAndBCellLymphomagenesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "absentInvariantNKTCellDevelopment__failedClassSwitchingAndAntibodyProduction", agent := s_absentInvariantNKTCellDevelopment, target := .phenotype s_failedClassSwitchingAndAntibodyProduction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "uncontrolledEBVDrivenBCellProliferation__unterminatedHyperinflammatoryResponseToPrimaryEBVInfection", agent := s_uncontrolledEBVDrivenBCellProliferation, target := .phenotype s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, targetKind := .step, linkType := "DIRECT" },
  { id := "uncontrolledEBVDrivenBCellProliferation__impairedImmuneSurveillanceAndBCellLymphomagenesis", agent := s_uncontrolledEBVDrivenBCellProliferation, target := .process s_impairedImmuneSurveillanceAndBCellLymphomagenesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__fulminantInfectiousMononucleosisWithHemophagocyticLymphohistiocytosis", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_fulminantInfectiousMononucleosisWithHemophagocyticLymphohistiocytosis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__hemophagocytosis", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_hemophagocytosis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__prolongedHighFever", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_prolongedHighFever, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__biOrTrilineageCytopenias", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_biOrTrilineageCytopenias, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__hepatitis", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_hepatitis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__hepatosplenomegaly", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_hepatosplenomegaly, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__lymphadenopathy", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_lymphadenopathy, targetKind := .symptom, linkType := "DIRECT" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__aplasticAnemia", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_aplasticAnemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "unterminatedHyperinflammatoryResponseToPrimaryEBVInfection__vasculitis", agent := s_unterminatedHyperinflammatoryResponseToPrimaryEBVInfection, target := .phenotype p_vasculitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "defectiveTBCellHelpAndGerminalCenterFormation__failedClassSwitchingAndAntibodyProduction", agent := s_defectiveTBCellHelpAndGerminalCenterFormation, target := .phenotype s_failedClassSwitchingAndAntibodyProduction, targetKind := .step, linkType := "DIRECT" },
  { id := "failedClassSwitchingAndAntibodyProduction__dysgammaglobulinemia", agent := s_failedClassSwitchingAndAntibodyProduction, target := .phenotype p_dysgammaglobulinemia, targetKind := .symptom, linkType := "DIRECT" },
  { id := "failedClassSwitchingAndAntibodyProduction__decreasedCirculatingImmunoglobulinConcentration", agent := s_failedClassSwitchingAndAntibodyProduction, target := .phenotype p_decreasedCirculatingImmunoglobulinConcentration, targetKind := .symptom, linkType := "DIRECT" },
  { id := "failedClassSwitchingAndAntibodyProduction__recurrentRespiratoryInfectionsAndBronchiectasis", agent := s_failedClassSwitchingAndAntibodyProduction, target := .phenotype p_recurrentRespiratoryInfectionsAndBronchiectasis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedImmuneSurveillanceAndBCellLymphomagenesis__bCellLymphoma", agent := s_impairedImmuneSurveillanceAndBCellLymphomagenesis, target := .phenotype p_bCellLymphoma, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0024551", "X-linked lymphoproliferative disease due to SH2D1A deficiency"⟩
  source := "DisMech X-linked_Lymphoproliferative_Disease_Due_To_SH2D1A_Deficiency.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_fulminantInfectiousMononucleosisWithHemophagocyticLymphohistiocytosis, p_hemophagocytosis, p_prolongedHighFever, p_biOrTrilineageCytopenias, p_dysgammaglobulinemia, p_decreasedCirculatingImmunoglobulinConcentration, p_bCellLymphoma, p_hepatitis, p_hepaticFailure, p_aplasticAnemia, p_vasculitis, p_recurrentRespiratoryInfectionsAndBronchiectasis, p_decreasedNaturalKillerCellInducedKillingOfTargetCells, p_lymphadenopathy, p_hepatosplenomegaly]
  genes := [g_sh2d1a]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (10, 8, 0, 2, 0, 0, 0, 15, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (26, 12, 14, 0, 0, 0, 26)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.XLinkedLymphoproliferativeDiseaseDueToSh2d1aDeficiency
