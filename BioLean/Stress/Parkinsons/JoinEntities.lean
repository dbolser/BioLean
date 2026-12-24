import BioLean
import BioLean.Stress.Parkinsons.Entities

/-!
# Entities for joining Parkinson's genes and treatments to the model (task G3.8)

One entity per checklist gene (HGNC id, `data/diseases/checklists/parkinsons/genes.tsv`) and per
checklist treatment (ChEMBL compound id, `treatments.tsv`), for the links in
`data/evidence/parkinsons_join_links.json`.

The design (`docs/g3-joins.md`):

* a gene joins the model by one statement, "gene has a signed effect on a step". The statement is
  about the gene's normal product, so loss-of-function evidence that worsens a step gives a
  positive effect on the step's normal-sense process;
* a treatment joins by one statement, "drug has a signed effect on the step it acts on", or by two
  when it acts through another drug ("entacapone raises the amount of levodopa", then levodopa's
  own statement, joined by `viaAmount`).

Dopamine agonists and levodopa act on dopaminergic transmission; the quotes seldom name the
striatum, so their target is the GO term without the striatum context. It is the same GO term as
step 2 (`striatalDopamine`), which is how the coverage script finds the step.
-/

namespace BioLean.Stress.Parkinsons

/-! ## Genes -/

def g_SNCA : Entity .gene := ⟨"HGNC:11138", "SNCA"⟩
def g_GBA1 : Entity .gene := ⟨"HGNC:4177", "GBA1"⟩
def g_LRRK2 : Entity .gene := ⟨"HGNC:18618", "LRRK2"⟩
def g_PINK1 : Entity .gene := ⟨"HGNC:14581", "PINK1"⟩
def g_PRKN : Entity .gene := ⟨"HGNC:8607", "PRKN"⟩
def g_PARK7 : Entity .gene := ⟨"HGNC:16369", "PARK7"⟩
def g_VPS35 : Entity .gene := ⟨"HGNC:13487", "VPS35"⟩
def g_ATP13A2 : Entity .gene := ⟨"HGNC:30213", "ATP13A2"⟩
def g_CHCHD2 : Entity .gene := ⟨"HGNC:21645", "CHCHD2"⟩
def g_FBXO7 : Entity .gene := ⟨"HGNC:13586", "FBXO7"⟩
def g_PLA2G6 : Entity .gene := ⟨"HGNC:9039", "PLA2G6"⟩
def g_DNAJC6 : Entity .gene := ⟨"HGNC:15469", "DNAJC6"⟩
def g_SYNJ1 : Entity .gene := ⟨"HGNC:11503", "SYNJ1"⟩
def g_VPS13C : Entity .gene := ⟨"HGNC:23594", "VPS13C"⟩
def g_MAPT : Entity .gene := ⟨"HGNC:6893", "MAPT"⟩

/-! ## Treatments -/

def levodopa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1009", "levodopa"⟩
def apomorphine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL53", "apomorphine"⟩
def bromocriptine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL493", "bromocriptine"⟩
def cabergoline : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201087", "cabergoline"⟩
def pergolide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL531", "pergolide"⟩
def piribedil : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1371770", "piribedil"⟩
def pramipexole : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL301265", "pramipexole"⟩
def ropinirole : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL589", "ropinirole"⟩
def rotigotine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1303", "rotigotine"⟩
def rasagiline : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL887", "rasagiline"⟩
def selegiline : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL972", "selegiline"⟩
def safinamide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL396778", "safinamide"⟩
def amantadine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL660", "amantadine"⟩
def entacapone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL953", "entacapone"⟩
def opicapone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1089318", "opicapone"⟩
def tolcapone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1324", "tolcapone"⟩
def carbidopa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201236", "carbidopa"⟩
def istradefylline : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL431770", "istradefylline"⟩
def trihexyphenidyl : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1490", "trihexyphenidyl"⟩
def benztropine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201203", "benztropine"⟩
def biperiden : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1101", "biperiden"⟩
def pimavanserin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2111101", "pimavanserin"⟩
def rivastigmine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL636", "rivastigmine"⟩

/-! ## Targets not already in `Entities.lean` -/

def dopaminergicTransmission : Entity .process := ⟨"GO:0001963", "synaptic transmission, dopaminergic"⟩
def hallucinations : Entity .phenotype := ⟨"HP:0000738", "Hallucinations"⟩
def dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_apoe : Entity .gene := ⟨"HGNC:613", "APOE"⟩
def g_fyn : Entity .gene := ⟨"HGNC:4037", "FYN"⟩
def g_gak : Entity .gene := ⟨"HGNC:4113", "GAK"⟩
def g_gpnmb : Entity .gene := ⟨"HGNC:4462", "GPNMB"⟩
def g_hip1r : Entity .gene := ⟨"HGNC:18415", "HIP1R"⟩
def g_rab29 : Entity .gene := ⟨"HGNC:9789", "RAB29"⟩
def g_rit2 : Entity .gene := ⟨"HGNC:10017", "RIT2"⟩
def g_sh3gl2 : Entity .gene := ⟨"HGNC:10831", "SH3GL2"⟩
def g_stk39 : Entity .gene := ⟨"HGNC:17717", "STK39"⟩

-- Checklist genes with no curated GO row on a step, placed by hand (G3.17s).
def g_bst1 : Entity .gene := ⟨"HGNC:1118", "BST1"⟩
def g_cd38 : Entity .gene := ⟨"HGNC:1667", "CD38"⟩
def g_ctsb : Entity .gene := ⟨"HGNC:2527", "CTSB"⟩
def g_itpkb : Entity .gene := ⟨"HGNC:6179", "ITPKB"⟩
def g_nr4a2 : Entity .gene := ⟨"HGNC:7981", "NR4A2"⟩
def g_pacrg : Entity .gene := ⟨"HGNC:19152", "PACRG"⟩
def g_tmem175 : Entity .gene := ⟨"HGNC:28709", "TMEM175"⟩

end BioLean.Stress.Parkinsons
