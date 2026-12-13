import BioLean.ProteinForm

/-!
# Tests for protein forms (decision D11)

One form, one curie; the curie reads back; residue order does not matter; a modified form, a fragment
and the bare protein are three entities; the bare form is the protein itself.
-/

namespace BioLean.ProteinForm.Tests
open BioLean ProteinForm

def STAT6 : Entity .protein := ⟨"UniProtKB:P42226", "STAT6"⟩
def CASP1 : Entity .protein := ⟨"UniProtKB:P29466", "CASP1"⟩
def phosphoSer : Entity .chemical := ⟨"MOD:00046", "O-phospho-L-serine"⟩
def phosphoThr : Entity .chemical := ⟨"MOD:00047", "O-phospho-L-threonine"⟩

def pS407 : ProteinForm := { protein := STAT6, residues := [⟨phosphoSer, some 407⟩] }
def pS407pT645 : ProteinForm := { protein := STAT6, residues := [⟨phosphoSer, some 407⟩, ⟨phosphoThr, some 645⟩] }
def pT645pS407 : ProteinForm := { protein := STAT6, residues := [⟨phosphoThr, some 645⟩, ⟨phosphoSer, some 407⟩] }
def p20 : ProteinForm := { protein := CASP1, range := some (120, 297) }
def p10 : ProteinForm := { protein := CASP1, range := some (317, 404) }

-- the canonical curie and label
example : pS407.entity.curie = "UniProtKB:P42226+MOD:00046@407" := by decide
example : pS407.entity.label = "STAT6 with O-phospho-L-serine at 407" := by decide
example : p20.entity = ⟨"UniProtKB:P29466[120-297]", "CASP1(120-297)"⟩ := by decide
example : pT645pS407.curie = "UniProtKB:P42226+MOD:00046@407+MOD:00047@645" := by decide
-- positioned residues come first, then the unpositioned by PSI-MOD id
example : ({ protein := STAT6, residues := [⟨phosphoThr, none⟩, ⟨phosphoSer, none⟩, ⟨phosphoThr, some 9⟩] }
    : ProteinForm).curie = "UniProtKB:P42226+MOD:00047@9+MOD:00046+MOD:00047" := by decide

-- round trip: the curie reads back to the form's key
-- (`String.splitOn` does not reduce in the kernel, so these run compiled, as `#guard`)
#guard ofCurie? pS407.curie == some pS407.key
#guard ofCurie? pT645pS407.curie == some pT645pS407.key
#guard ofCurie? p20.curie == some p20.key
#guard ofCurie? (ProteinForm.mk STAT6 (some (1, 300)) [⟨phosphoSer, none⟩, ⟨phosphoSer, none⟩]).curie ==
    some ("UniProtKB:P42226", some (1, 300), [("MOD:00046", none), ("MOD:00046", none)])
#guard ofCurie? STAT6.curie == some ("UniProtKB:P42226", none, [])
#guard ofCurie? "UniProtKB:P42226[12]" == none
#guard ofCurie? "UniProtKB:P42226+MOD:00046@x" == none

-- two spellings of one form give one entity
-- (the kernel compares two computed strings slowly, so each side is pinned to one literal first)
def pS407pT645Entity : Entity .protein :=
  ⟨"UniProtKB:P42226+MOD:00046@407+MOD:00047@645", "STAT6 with O-phospho-L-serine at 407, O-phospho-L-threonine at 645"⟩
theorem pS407pT645_entity : pS407pT645.entity = pS407pT645Entity := by decide
theorem pT645pS407_entity : pT645pS407.entity = pS407pT645Entity := by decide
example : pS407pT645.entity = pT645pS407.entity := pS407pT645_entity.trans pT645pS407_entity.symm
#guard pS407pT645.canonical == pT645pS407.canonical
-- ... but not one structure: equality of forms is up to residue order, through `entity`
example : pS407pT645 ≠ pT645pS407 := by decide

-- a modified form is not the unmodified protein, and neither is a fragment
example : pS407.entity ≠ STAT6 := by decide
example : p20.entity ≠ CASP1 := by decide
example : p20.entity ≠ p10.entity := by decide
-- the position matters: Ser407 and Ser172 phosphoforms are two entities (the probe's loss)
example : pS407.entity ≠ ({ protein := STAT6, residues := [⟨phosphoSer, some 172⟩] } : ProteinForm).entity := by decide
-- and a known position differs from an unknown one
example : pS407.entity ≠ ({ protein := STAT6, residues := [⟨phosphoSer, none⟩] } : ProteinForm).entity := by decide
-- residues are a multiset: two phosphoserines at unknown positions are not one
example : ({ protein := STAT6, residues := [⟨phosphoSer, none⟩] } : ProteinForm).entity ≠
    ({ protein := STAT6, residues := [⟨phosphoSer, none⟩, ⟨phosphoSer, none⟩] } : ProteinForm).entity := by decide

-- the bare form is the protein itself, and every form knows its accession
example : ({ protein := STAT6 } : ProteinForm).entity = STAT6 := by decide
example : pS407.base = STAT6 := rfl

-- well formed
example : pS407.valid ∧ p20.valid ∧ pS407pT645.valid := by decide
example : ¬ ({ protein := CASP1, range := some (297, 120) } : ProteinForm).valid := by decide
example : ¬ ({ protein := CASP1, range := some (120, 297), residues := [⟨phosphoSer, some 400⟩] } : ProteinForm).valid := by decide
example : ¬ ({ protein := STAT6, residues := [⟨phosphoSer, some 407⟩, ⟨phosphoThr, some 407⟩] } : ProteinForm).valid := by decide

end BioLean.ProteinForm.Tests
