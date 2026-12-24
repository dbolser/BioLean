import BioLean
import BioLean.Lib.Diseases.CoronaryArteryDisease

/-!
# Entities for joining coronary artery disease's checklist items to its model (task G3.17m)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/coronary_artery_disease_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/CoronaryArteryDisease.lean`.
-/

namespace BioLean.Diseases.CoronaryArteryDisease

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_abca1 : Entity .gene := ⟨"HGNC:29", "ABCA1"⟩
def g_abcg5 : Entity .gene := ⟨"HGNC:13886", "ABCG5"⟩
def g_abcg8 : Entity .gene := ⟨"HGNC:13887", "ABCG8"⟩
def g_adamts7 : Entity .gene := ⟨"HGNC:223", "ADAMTS7"⟩
def g_apoa5 : Entity .gene := ⟨"HGNC:17288", "APOA5"⟩
def g_apob : Entity .gene := ⟨"HGNC:603", "APOB"⟩
def g_apoc3 : Entity .gene := ⟨"HGNC:610", "APOC3"⟩
def g_cdh13 : Entity .gene := ⟨"HGNC:1753", "CDH13"⟩
def g_cela2a : Entity .gene := ⟨"HGNC:24609", "CELA2A"⟩
def g_cetp : Entity .gene := ⟨"HGNC:1869", "CETP"⟩
def g_col4a1 : Entity .gene := ⟨"HGNC:2202", "COL4A1"⟩
def g_col4a2 : Entity .gene := ⟨"HGNC:2203", "COL4A2"⟩
def g_fn1 : Entity .gene := ⟨"HGNC:3778", "FN1"⟩
def g_foxc1 : Entity .gene := ⟨"HGNC:3800", "FOXC1"⟩
def g_fto : Entity .gene := ⟨"HGNC:24678", "FTO"⟩
def g_furin : Entity .gene := ⟨"HGNC:8568", "FURIN"⟩
def g_hgfac : Entity .gene := ⟨"HGNC:4894", "HGFAC"⟩
def g_il6r : Entity .gene := ⟨"HGNC:6019", "IL6R"⟩
def g_lipc : Entity .gene := ⟨"HGNC:6619", "LIPC"⟩
def g_lipg : Entity .gene := ⟨"HGNC:6623", "LIPG"⟩
def g_loxl4 : Entity .gene := ⟨"HGNC:17171", "LOXL4"⟩
def g_lpl : Entity .gene := ⟨"HGNC:6677", "LPL"⟩
def g_phb1 : Entity .gene := ⟨"HGNC:8912", "PHB1"⟩
def g_plg : Entity .gene := ⟨"HGNC:9071", "PLG"⟩
def g_pparg : Entity .gene := ⟨"HGNC:9236", "PPARG"⟩
def g_scarb1 : Entity .gene := ⟨"HGNC:1664", "SCARB1"⟩
def g_serpinh1 : Entity .gene := ⟨"HGNC:1546", "SERPINH1"⟩
def g_sh2b3 : Entity .gene := ⟨"HGNC:29605", "SH2B3"⟩
def g_smad3 : Entity .gene := ⟨"HGNC:6769", "SMAD3"⟩
def g_st3gal4 : Entity .gene := ⟨"HGNC:10864", "ST3GAL4"⟩
def g_svep1 : Entity .gene := ⟨"HGNC:15985", "SVEP1"⟩
def g_tgfb1 : Entity .gene := ⟨"HGNC:11766", "TGFB1"⟩
def g_ubash3b : Entity .gene := ⟨"HGNC:29884", "UBASH3B"⟩

-- Checklist treatments placed on a step by ChEMBL mechanism (data/diseases/joins/chembl_target_steps.tsv, G3.21a).
-- Rivaroxaban (factor Xa inhibitor) on the thrombosis step; bempedoic acid (ACLY inhibitor, lowers LDL-C) on the
-- subendothelial LDL-retention step.
def rivaroxaban : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL198362", "rivaroxaban"⟩
def bempedoicAcid : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3545313", "bempedoic acid"⟩

-- Checklist gene placed on step 6 (Plaque Rupture and Thrombosis) by hand, Reactome Hemostasis route only (task G3.17o).
def g_procr : Entity .gene := ⟨"HGNC:9452", "PROCR"⟩

-- Checklist genes and the metabolic signs their mouse knockouts show (MGI, data/diseases/joins/mouse_phenotype_seeds.tsv;
-- task G3.21a-d-i-t-d-a). Each link is gene -> sign, the knockout's sign reversed.
def g_irs1 : Entity .gene := ⟨"HGNC:6125", "IRS1"⟩
def g_tcf7l2 : Entity .gene := ⟨"HGNC:11641", "TCF7L2"⟩
def g_hnf1a : Entity .gene := ⟨"HGNC:11621", "HNF1A"⟩
-- Task G3.21a-d-i-t-d-a-c: two more knockout-seed genes, gene -> sign as above.
def g_lipa : Entity .gene := ⟨"HGNC:6617", "LIPA"⟩
def g_trib1 : Entity .gene := ⟨"HGNC:16891", "TRIB1"⟩
-- Task G3.21a-d-i-t-d-a-c-a: COL6A3 (through endotrophin) and CDKN1A, gene -> sign as above.
def g_col6a3 : Entity .gene := ⟨"HGNC:2213", "COL6A3"⟩
def g_cdkn1a : Entity .gene := ⟨"HGNC:1784", "CDKN1A"⟩
def p_hypercholesterolemia : Entity .phenotype := ⟨"HP:0003124", "Hypercholesterolemia"⟩
def p_hypertriglyceridemia : Entity .phenotype := ⟨"HP:0002155", "Hypertriglyceridemia"⟩
def p_glucoseIntolerance : Entity .phenotype := ⟨"HP:0001952", "Glucose intolerance"⟩
def p_impairedGlucoseTolerance : Entity .phenotype := ⟨"HP:0040270", "Impaired glucose tolerance"⟩
def p_hypertension : Entity .phenotype := ⟨"HP:0000822", "Hypertension"⟩
-- Task G3.21a-d-i-t-d-c-d-a-a: a checklist sign the skeleton lacks, reached from LDLR (Ldlr knockout mice, uPheno seed).
def p_elevatedCirculatingLDLCConcentration : Entity .phenotype := ⟨"HP:0003141", "Elevated circulating LDL-C concentration"⟩

end BioLean.Diseases.CoronaryArteryDisease
