import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Malaria.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Malaria
open BioLean.Disease

/-! ## Steps -/

def s_mosquitoInoculationAndSporozoiteSkinToLiverMigration : Entity .phenotype := ⟨"BIOLEAN:malaria.mosquito_inoculation_and_sporozoite_skin_to_liver_migration", "Mosquito inoculation and sporozoite skin-to-liver migration"⟩
def s_cspMediatedHepatocyteInvasionAndHepaticSchizogony : Entity .phenotype := ⟨"BIOLEAN:malaria.csp_mediated_hepatocyte_invasion_and_hepatic_schizogony", "CSP-mediated hepatocyte invasion and hepatic schizogony"⟩
def s_erythrocyticSchizontRuptureAndMalariaParoxysm : Entity .phenotype := ⟨"BIOLEAN:malaria.erythrocytic_schizont_rupture_and_malaria_paroxysm", "Erythrocytic schizont rupture and malaria paroxysm"⟩
def s_infectedErythrocyteSequestrationAndCytoadherence : Entity .process := (⟨"GO:0007155", "cell adhesion"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0000178", "blood"⟩ : Entity .anatomy) }
def s_bloodBrainBarrierDysfunctionInCerebralMalaria : Entity .process := (⟨"GO:0006954", "inflammatory response"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0000955", "brain"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000115", "endothelial cell"⟩ : Entity .cellType) }
def s_epcrAssociatedEndothelialPathology : Entity .process := (⟨"GO:0006954", "inflammatory response"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000115", "endothelial cell"⟩ : Entity .cellType) }
def s_cerebrovascularCD8PositiveTCellEngagement : Entity .process := (⟨"GO:0006954", "inflammatory response"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0000955", "brain"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000084", "T cell"⟩ : Entity .cellType) }
def s_aboDependentRosettingAndSevereMalariaRisk : Entity .process := (⟨"GO:0007155", "cell adhesion"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0000178", "blood"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000232", "erythrocyte"⟩ : Entity .cellType) }
def s_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia : Entity .process := (⟨"GO:0006909", "phagocytosis"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002106", "spleen"⟩ : Entity .anatomy) }
def s_hypnozoitePersistenceAndVivaxRelapse : Entity .phenotype := ⟨"BIOLEAN:malaria.hypnozoite_persistence_and_vivax_relapse", "Hypnozoite persistence and vivax relapse"⟩
def s_reducedK13AbundanceAndHemoglobinEndocytosis : Entity .process := ⟨"GO:0006897", "endocytosis"⟩
def s_raisedBaselineParasiteStressResponse : Entity .process := ⟨"GO:0033554", "cellular response to stress"⟩
def s_artemisininPartialResistance : Entity .phenotype := ⟨"BIOLEAN:malaria.artemisinin_partial_resistance", "Artemisinin Partial Resistance"⟩
def s_placentalSequestrationViaVAR2CSACSABinding : Entity .phenotype := ⟨"BIOLEAN:malaria.placental_sequestration_via_var2csa_csa_binding", "Placental Sequestration via VAR2CSA-CSA Binding"⟩

/-! ## Symptoms and other link targets -/

def p_relapsingVivaxFeverEpisodes : Entity .phenotype := ⟨"HP:0001954", "Recurrent fever"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_chills : Entity .phenotype := ⟨"HP:0025143", "Chills"⟩
def p_headache : Entity .phenotype := ⟨"HP:0002315", "Headache"⟩
def p_vomiting : Entity .phenotype := ⟨"HP:0002013", "Vomiting"⟩
def p_myalgia : Entity .phenotype := ⟨"HP:0003326", "Myalgia"⟩
def p_anemia : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_thrombocytopenia : Entity .phenotype := ⟨"HP:0001873", "Thrombocytopenia"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_coma : Entity .phenotype := ⟨"HP:0001259", "Coma"⟩
def p_seizure : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩

/-! ## Genes -/

def g_hbb : Entity .gene := ⟨"HGNC:4827", "HBB"⟩
def g_g6pd : Entity .gene := ⟨"HGNC:4057", "G6PD"⟩
def g_ackr1 : Entity .gene := ⟨"HGNC:4035", "ACKR1"⟩
def g_abo : Entity .gene := ⟨"HGNC:79", "ABO"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Mosquito inoculation and sporozoite skin-to-liver migration", target := .phenotype s_mosquitoInoculationAndSporozoiteSkinToLiverMigration, curie := s_mosquitoInoculationAndSporozoiteSkinToLiverMigration.curie,
    grounding := .noTerm, annotations := [] },
  { name := "CSP-mediated hepatocyte invasion and hepatic schizogony", target := .phenotype s_cspMediatedHepatocyteInvasionAndHepaticSchizogony, curie := s_cspMediatedHepatocyteInvasionAndHepaticSchizogony.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000182", label := "hepatocyte" }, { slot := "locations", curie := "UBERON:0002107", label := "liver" }] },
  { name := "Erythrocytic schizont rupture and malaria paroxysm", target := .phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm, curie := s_erythrocyticSchizontRuptureAndMalariaParoxysm.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "locations", curie := "UBERON:0000178", label := "blood" }] },
  { name := "Infected erythrocyte sequestration and cytoadherence", target := .process s_infectedErythrocyteSequestrationAndCytoadherence, curie := s_infectedErythrocyteSequestrationAndCytoadherence.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0007155", label := "cell adhesion" }, { slot := "locations", curie := "UBERON:0000178", label := "blood" }] },
  { name := "Blood-brain barrier dysfunction in cerebral malaria", target := .process s_bloodBrainBarrierDysfunctionInCerebralMalaria, curie := s_bloodBrainBarrierDysfunctionInCerebralMalaria.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "locations", curie := "UBERON:0000955", label := "brain" }] },
  { name := "EPCR-associated endothelial pathology", target := .process s_epcrAssociatedEndothelialPathology, curie := s_epcrAssociatedEndothelialPathology.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }] },
  { name := "Cerebrovascular CD8-positive T-cell engagement", target := .process s_cerebrovascularCD8PositiveTCellEngagement, curie := s_cerebrovascularCD8PositiveTCellEngagement.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "locations", curie := "UBERON:0000955", label := "brain" }] },
  { name := "ABO-dependent rosetting and severe malaria risk", target := .process s_aboDependentRosettingAndSevereMalariaRisk, curie := s_aboDependentRosettingAndSevereMalariaRisk.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "biological_processes", curie := "GO:0007155", label := "cell adhesion" }, { slot := "locations", curie := "UBERON:0000178", label := "blood" }] },
  { name := "Bystander Destruction of Uninfected Erythrocytes in Severe Malarial Anemia", target := .process s_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia, curie := s_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0006909", label := "phagocytosis" }, { slot := "locations", curie := "UBERON:0002106", label := "spleen" }] },
  { name := "Hypnozoite persistence and vivax relapse", target := .phenotype s_hypnozoitePersistenceAndVivaxRelapse, curie := s_hypnozoitePersistenceAndVivaxRelapse.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002107", label := "liver" }] },
  { name := "Reduced K13 Abundance and Hemoglobin Endocytosis", target := .process s_reducedK13AbundanceAndHemoglobinEndocytosis, curie := s_reducedK13AbundanceAndHemoglobinEndocytosis.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006897", label := "endocytosis", modifier := "DECREASED" }] },
  { name := "Raised Baseline Parasite Stress Response", target := .process s_raisedBaselineParasiteStressResponse, curie := s_raisedBaselineParasiteStressResponse.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0033554", label := "cellular response to stress", modifier := "INCREASED" }] },
  { name := "Artemisinin Partial Resistance", target := .phenotype s_artemisininPartialResistance, curie := s_artemisininPartialResistance.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Placental Sequestration via VAR2CSA-CSA Binding", target := .phenotype s_placentalSequestrationViaVAR2CSACSABinding, curie := s_placentalSequestrationViaVAR2CSACSABinding.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }] }
]

def links : List UnsignedLink := [
  { id := "mosquitoInoculationAndSporozoiteSkinToLiverMigration__cspMediatedHepatocyteInvasionAndHepaticSchizogony", agent := s_mosquitoInoculationAndSporozoiteSkinToLiverMigration, target := .phenotype s_cspMediatedHepatocyteInvasionAndHepaticSchizogony, targetKind := .step },
  { id := "cspMediatedHepatocyteInvasionAndHepaticSchizogony__infectedErythrocyteSequestrationAndCytoadherence", agent := s_cspMediatedHepatocyteInvasionAndHepaticSchizogony, target := .process s_infectedErythrocyteSequestrationAndCytoadherence, targetKind := .step },
  { id := "cspMediatedHepatocyteInvasionAndHepaticSchizogony__hypnozoitePersistenceAndVivaxRelapse", agent := s_cspMediatedHepatocyteInvasionAndHepaticSchizogony, target := .phenotype s_hypnozoitePersistenceAndVivaxRelapse, targetKind := .step },
  { id := "cspMediatedHepatocyteInvasionAndHepaticSchizogony__erythrocyticSchizontRuptureAndMalariaParoxysm", agent := s_cspMediatedHepatocyteInvasionAndHepaticSchizogony, target := .phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm, targetKind := .step },
  { id := "erythrocyticSchizontRuptureAndMalariaParoxysm__fever", agent := s_erythrocyticSchizontRuptureAndMalariaParoxysm, target := .phenotype p_fever, targetKind := .symptom,
    candidates := [
      { pmid := 21499691, polarity := .supports, snippet := "The rupture of the schizont and release of merozoites give rise to the so-called malaria paroxysms with spiking fever and rigors." }] },
  { id := "erythrocyticSchizontRuptureAndMalariaParoxysm__chills", agent := s_erythrocyticSchizontRuptureAndMalariaParoxysm, target := .phenotype p_chills, targetKind := .symptom,
    candidates := [
      { pmid := 21499691, polarity := .supports, snippet := "The rupture of the schizont and release of merozoites give rise to the so-called malaria paroxysms with spiking fever and rigors." }] },
  { id := "infectedErythrocyteSequestrationAndCytoadherence__bloodBrainBarrierDysfunctionInCerebralMalaria", agent := s_infectedErythrocyteSequestrationAndCytoadherence, target := .process s_bloodBrainBarrierDysfunctionInCerebralMalaria, targetKind := .step },
  { id := "infectedErythrocyteSequestrationAndCytoadherence__epcrAssociatedEndothelialPathology", agent := s_infectedErythrocyteSequestrationAndCytoadherence, target := .process s_epcrAssociatedEndothelialPathology, targetKind := .step,
    candidates := [
      { pmid := 27939609, polarity := .supports, snippet := "The recent discovery that parasite binding to endothelial protein C receptor (EPCR) is associated with severe disease has suggested new mechanisms of pathology" }] },
  { id := "bloodBrainBarrierDysfunctionInCerebralMalaria__coma", agent := s_bloodBrainBarrierDysfunctionInCerebralMalaria, target := .phenotype p_coma, targetKind := .symptom },
  { id := "bloodBrainBarrierDysfunctionInCerebralMalaria__seizure", agent := s_bloodBrainBarrierDysfunctionInCerebralMalaria, target := .phenotype p_seizure, targetKind := .symptom },
  { id := "aboDependentRosettingAndSevereMalariaRisk__infectedErythrocyteSequestrationAndCytoadherence", agent := s_aboDependentRosettingAndSevereMalariaRisk, target := .process s_infectedErythrocyteSequestrationAndCytoadherence, targetKind := .step,
    candidates := [
      { pmid := 37708213, polarity := .supports, snippet := "Blood group O is associated with protection against severe malaria and reduced size and stability of P. falciparum-host red blood cell (RBC) rosettes compared to non-O blood groups." }] },
  { id := "bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia__anemia", agent := s_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia, target := .phenotype p_anemia, targetKind := .symptom },
  { id := "hypnozoitePersistenceAndVivaxRelapse__relapsingVivaxFeverEpisodes", agent := s_hypnozoitePersistenceAndVivaxRelapse, target := .phenotype p_relapsingVivaxFeverEpisodes, targetKind := .symptom },
  { id := "reducedK13AbundanceAndHemoglobinEndocytosis__artemisininPartialResistance", agent := s_reducedK13AbundanceAndHemoglobinEndocytosis, target := .phenotype s_artemisininPartialResistance, targetKind := .step },
  { id := "raisedBaselineParasiteStressResponse__artemisininPartialResistance", agent := s_raisedBaselineParasiteStressResponse, target := .phenotype s_artemisininPartialResistance, targetKind := .step }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0005136", "malaria"⟩
  source := "DisMech Malaria.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_relapsingVivaxFeverEpisodes, p_fever, p_chills, p_headache, p_vomiting, p_myalgia, p_anemia, p_thrombocytopenia, p_splenomegaly, p_coma, p_seizure]
  genes := [g_hbb, g_g6pd, g_ackr1, g_abo]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.sharedIds,
    skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (14, 8, 6, 0, 0, 0, 11, 0, 4)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (15, 9, 6, 0, 0, 4, 11)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Malaria
