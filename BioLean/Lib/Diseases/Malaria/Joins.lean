import BioLean.Lib.Diseases.Malaria.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/malaria_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Malaria
open Derivation

-- drug_amodiaquine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_chloroquine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_hydroxychloroquine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_halofantrine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_lumefantrine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_mefloquine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_quinine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_artemisinin_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_artemether_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_artemotil_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_artenimol_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_artesunate_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_pyrimethamine_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_proguanil_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_atovaquone_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_doxycycline_erythrocyticSchizontRuptureAndMalariaParoxysm: a treatment stated directly on its target; the statement is the join.
-- drug_primaquine_hypnozoitePersistenceAndVivaxRelapse: a treatment stated directly on its target; the statement is the join.
-- drug_tafenoquine_hypnozoitePersistenceAndVivaxRelapse: a treatment stated directly on its target; the statement is the join.
def join_gene_ABO_aboDependentRosettingAndSevereMalariaRisk : Derivation (.effect g_abo .pos (.phenotype s_aboDependentRosettingAndSevereMalariaRisk)) := lit gene_ABO_aboDependentRosettingAndSevereMalariaRisk

end BioLean.Diseases.Malaria
