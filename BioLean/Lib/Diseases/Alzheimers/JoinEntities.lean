import BioLean
import BioLean.Lib.Diseases.Alzheimers

/-!
# Entities for joining Alzheimer's disease's checklist items to its model (task G3.17m)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/alzheimers_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/Alzheimers.lean`.
-/

namespace BioLean.Diseases.Alzheimers

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_abca1 : Entity .gene := ⟨"HGNC:29", "ABCA1"⟩
def g_abi3 : Entity .gene := ⟨"HGNC:29859", "ABI3"⟩
def g_ace : Entity .gene := ⟨"HGNC:2707", "ACE"⟩
def g_aph1b : Entity .gene := ⟨"HGNC:24080", "APH1B"⟩
def g_cass4 : Entity .gene := ⟨"HGNC:15878", "CASS4"⟩
def g_cd2ap : Entity .gene := ⟨"HGNC:14258", "CD2AP"⟩
def g_ctsh : Entity .gene := ⟨"HGNC:2535", "CTSH"⟩
def g_grn : Entity .gene := ⟨"HGNC:4601", "GRN"⟩
def g_hfe : Entity .gene := ⟨"HGNC:4886", "HFE"⟩
def g_il34 : Entity .gene := ⟨"HGNC:28529", "IL34"⟩
def g_mme : Entity .gene := ⟨"HGNC:7154", "MME"⟩
def g_nectin2 : Entity .gene := ⟨"HGNC:9707", "NECTIN2"⟩
def g_ptk2b : Entity .gene := ⟨"HGNC:9612", "PTK2B"⟩
def g_tspoap1 : Entity .gene := ⟨"HGNC:16831", "TSPOAP1"⟩
def g_usp6nl : Entity .gene := ⟨"HGNC:16858", "USP6NL"⟩

-- Checklist genes with a reported CNS/AD mechanism, placed on a step by hand in G3.21a-d-i-b
-- (`g_ms4a6a` and `g_epha1` are already in `Alzheimers.lean`; see `gene_link_decisions.tsv`).
def g_apoc1 : Entity .gene := ⟨"HGNC:607", "APOC1"⟩
def g_sharpin : Entity .gene := ⟨"HGNC:25321", "SHARPIN"⟩
def g_ctsb : Entity .gene := ⟨"HGNC:2527", "CTSB"⟩
def g_pilra : Entity .gene := ⟨"HGNC:20396", "PILRA"⟩
def g_mpo : Entity .gene := ⟨"HGNC:7218", "MPO"⟩
def g_rin3 : Entity .gene := ⟨"HGNC:18751", "RIN3"⟩
def g_dock4 : Entity .gene := ⟨"HGNC:19192", "DOCK4"⟩
def g_tspan14 : Entity .gene := ⟨"HGNC:23303", "TSPAN14"⟩

-- Placed by hand in G3.21a-d-i-t on its mouse ortholog Siglec-E (`gene_link_decisions.tsv`).
def g_siglec9 : Entity .gene := ⟨"HGNC:10878", "SIGLEC9"⟩

-- Checklist treatments placed on the step their ChEMBL mechanism acts on (task G3.21a-b).
-- Carries the ChEMBL compound id as `CHEMBL.COMPOUND:<id>` (as G3.8, G3.12h, G3.12r-a, G3.15z).
def aducanumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3039540", "aducanumab"⟩
def donanemab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297245", "donanemab"⟩
def lecanemab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3833321", "lecanemab"⟩
def donepezil : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL502", "donepezil"⟩
def galantamine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL659", "galantamine"⟩
def rivastigmine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL636", "rivastigmine"⟩
def memantine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL807", "memantine"⟩

end BioLean.Diseases.Alzheimers
