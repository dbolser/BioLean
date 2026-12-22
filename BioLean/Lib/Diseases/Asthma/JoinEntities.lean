import BioLean
import BioLean.Lib.Diseases.Asthma

/-!
# Entities for joining asthma's checklist treatments and genes to its model (task G3.8c)

One chemical entity per checklist drug with a link in `data/evidence/asthma_join_links.json`, carrying its ChEMBL
compound id (`data/diseases/checklists/asthma/treatments.tsv`), and one gene entity per linked checklist gene the
DisMech skeleton lacks. The coverage script finds a treatment by that id. Steps, symptoms and the skeleton's genes
come from `Asthma.lean`.
-/

namespace BioLean.Diseases.Asthma

def albuterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL714", "albuterol"⟩
def pirbuterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1094966", "pirbuterol"⟩
def formoterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1256786", "formoterol"⟩
def salmeterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1263", "salmeterol"⟩
def vilanterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1198857", "vilanterol"⟩
def epinephrine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL679", "epinephrine"⟩
def tiotropium : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1900528", "tiotropium"⟩
def theophylline : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL190", "theophylline anhydrous"⟩
def montelukast : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL787", "montelukast"⟩
def zileuton : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL93", "zileuton"⟩
def cromolyn : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL428880", "cromolyn"⟩
def methacholine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL978", "methacholine"⟩
def omalizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201589", "omalizumab"⟩
def mepolizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108429", "mepolizumab"⟩
def reslizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2107884", "reslizumab"⟩
def benralizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1742991", "benralizumab"⟩
def dupilumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108675", "dupilumab"⟩
def tezepelumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3707229", "tezepelumab"⟩
def beclomethasoneDipropionate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1200500", "beclomethasone dipropionate"⟩
def budesonide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1370", "budesonide"⟩
def ciclesonide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2040682", "ciclesonide"⟩
def dexamethasone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL384467", "dexamethasone"⟩
def dexamethasonePhosphate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201302", "dexamethasone phosphoric acid"⟩
def flunisolide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1512", "flunisolide"⟩
def fluticasoneFuroate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1676", "fluticasone furoate"⟩
def fluticasonePropionate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1473", "fluticasone propionate"⟩
def hydrocortisone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL389621", "hydrocortisone"⟩
def hydrocortisoneHemisuccinate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL977", "hydrocortisone hemisuccinate anhydrous"⟩
def methylprednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL650", "methylprednisolone"⟩
def methylprednisoloneHemisuccinate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201265", "methylprednisolone hemisuccinate"⟩
def mometasoneFuroate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1161", "mometasone furoate"⟩
def prednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL131", "prednisolone"⟩
def prednisolonePhosphate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201231", "prednisolone phosphoric acid"⟩
def prednisone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL635", "prednisone"⟩
def triamcinoloneAcetonide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1504", "triamcinolone acetonide"⟩
def g_il4r : Entity .gene := ⟨"HGNC:6015", "IL4R"⟩
def g_stat6 : Entity .gene := ⟨"HGNC:11368", "STAT6"⟩
def g_il5 : Entity .gene := ⟨"HGNC:6016", "IL5"⟩
def g_gata3 : Entity .gene := ⟨"HGNC:4172", "GATA3"⟩
def g_tnfsf4 : Entity .gene := ⟨"HGNC:11934", "TNFSF4"⟩
def g_il33 : Entity .gene := ⟨"HGNC:16028", "IL33"⟩
def g_fcer1g : Entity .gene := ⟨"HGNC:3611", "FCER1G"⟩
def g_prkcq : Entity .gene := ⟨"HGNC:9410", "PRKCQ"⟩
def g_rora : Entity .gene := ⟨"HGNC:10258", "RORA"⟩
def g_nod2 : Entity .gene := ⟨"HGNC:5331", "NOD2"⟩
def g_il6 : Entity .gene := ⟨"HGNC:6018", "IL6"⟩
def g_tbx21 : Entity .gene := ⟨"HGNC:11599", "TBX21"⟩
def g_ptprc : Entity .gene := ⟨"HGNC:9666", "PTPRC"⟩
def g_adora1 : Entity .gene := ⟨"HGNC:262", "ADORA1"⟩
def g_tpcn2 : Entity .gene := ⟨"HGNC:20820", "TPCN2"⟩
def g_il2ra : Entity .gene := ⟨"HGNC:6008", "IL2RA"⟩
def g_il18r1 : Entity .gene := ⟨"HGNC:5988", "IL18R1"⟩
def g_apoe : Entity .gene := ⟨"HGNC:613", "APOE"⟩
def g_sharpin : Entity .gene := ⟨"HGNC:25321", "SHARPIN"⟩
def g_slc39a8 : Entity .gene := ⟨"HGNC:20862", "SLC39A8"⟩
def g_pparg : Entity .gene := ⟨"HGNC:9236", "PPARG"⟩
def g_il2 : Entity .gene := ⟨"HGNC:6001", "IL2"⟩
def g_hdac7 : Entity .gene := ⟨"HGNC:14067", "HDAC7"⟩
def g_irf1 : Entity .gene := ⟨"HGNC:6116", "IRF1"⟩
def g_traf3 : Entity .gene := ⟨"HGNC:12033", "TRAF3"⟩

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_runx1 : Entity .gene := ⟨"HGNC:10471", "RUNX1"⟩
def g_tnfrsf11a : Entity .gene := ⟨"HGNC:11908", "TNFRSF11A"⟩

-- Checklist genes placed on a step by hand (G3.21a-d-i-t-b-a-a-a-c, sentence search).
def g_ndfip1 : Entity .gene := ⟨"HGNC:17592", "NDFIP1"⟩
def g_tslp : Entity .gene := ⟨"HGNC:30743", "TSLP"⟩
def g_il33r : Entity .gene := ⟨"HGNC:5998", "IL33R"⟩
def g_runx3 : Entity .gene := ⟨"HGNC:10473", "RUNX3"⟩
def g_alox15 : Entity .gene := ⟨"HGNC:433", "ALOX15"⟩

end BioLean.Diseases.Asthma
