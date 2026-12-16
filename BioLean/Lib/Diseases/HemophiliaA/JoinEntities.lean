import BioLean
import BioLean.Lib.Diseases.HemophiliaA

/-!
# Entities for joining hemophilia A's checklist treatments to its model (task G3.12h)

One chemical entity per checklist drug, carrying its ChEMBL compound id as
`CHEMBL.COMPOUND:<id>` (as G3.8 and G3.12e), for the links in
`data/evidence/hemophilia_a_join_links.json`. The coverage script finds a drug by its ChEMBL id.
The gene F8 and the six DisMech steps come from `BioLean/Lib/Diseases/HemophiliaA.lean`.
-/

namespace BioLean.Diseases.HemophiliaA

-- Factor VIII replacement / stabilising / gene-therapy products (act on step 1, Factor VIII Deficiency)
def antihemophilicFactorPegylated : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4594584", "antihemophilic factor, pegylated"⟩
def damoctocogAlfaPegol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL5315069", "damoctocog alfa pegol"⟩
def efanesoctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL5095275", "efanesoctocog alfa"⟩
def efmoroctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297945", "efmoroctocog alfa"⟩
def humanCoagulationFactorVIII : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108175", "human coagulation factor VIII"⟩
def lonoctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4594603", "lonoctocog alfa"⟩
def moroctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2109137", "moroctocog alfa"⟩
def octocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297873", "octocog alfa"⟩
def simoctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108319", "simoctocog alfa"⟩
def susoctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL5315075", "susoctocog alfa"⟩
def turoctocogAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108286", "turoctocog alfa"⟩
def turoctocogAlfaPegol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL5315071", "turoctocog alfa pegol"⟩
def valoctocogeneRoxaparvovec : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297579", "valoctocogene roxaparvovec"⟩
def vonWillebrandFactorHuman : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4298126", "von Willebrand factor (human)"⟩

-- FVIII-mimetic (acts on step 5, Intrinsic Tenase Dysfunction)
def emicizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3833393", "emicizumab"⟩

-- Bypassing / rebalancing agents (act on step 3, Impaired Thrombin Generation)
def eptacogAlfaActivated : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108334", "eptacog alfa (activated)"⟩
def eptacogBetaActivated : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL5315078", "eptacog beta (activated)"⟩
def marstacimab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3990039", "marstacimab"⟩

-- Antifibrinolytic (acts on step 4, Defective TAFI Activation and Premature Fibrinolysis)
def tranexamicAcid : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL877", "tranexamic acid"⟩

end BioLean.Diseases.HemophiliaA
