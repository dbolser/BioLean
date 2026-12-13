import BioLean.Examples.ReactomeProbe
import BioLean.ProteinForm

/-!
# Reactome with protein forms (decision D11): two of the probe's reactions without their loss

`BioLean/Examples/ReactomeProbe.lean` states R-HSA-3249371 (TBK1 phosphorylates STAT6 at Ser407) and
R-HSA-448702 (caspase-1 tetramer formation) with loss: the residue position and the fragment ranges.
With `ProteinForm` both are stated in full. The protein terms below are the ones
`protein_form` in `scripts/immunology/import_reactome.py` emits from Reactome's BioPAX file
(`tests/test_protein_form.py` checks they match); the rest is the probe's, unchanged.
-/

namespace BioLean.ReactomeForms
open BioLean BioLean.ReactomeProbe

/-- A protein form as an entity: accession, optional residue range, modified residues. -/
def form (p : E .protein) (range : Option (Nat × Nat)) (rs : List ModResidue) : E .protein :=
  (ProteinForm.mk p range rs).entity

def MOD_00046 : E .chemical := ⟨"MOD:00046", "O-phospho-L-serine"⟩

/-! ## R-HSA-3249371, TBK1 phosphorylates STAT6 at Ser407. In full. -/

def pS407_STAT6 := at_ (form (⟨"UniProtKB:P42226", "STAT6"⟩ : E .protein) none [⟨MOD_00046, some 407⟩]) cytosol
def pS172_TBK1 := at_ (form (⟨"UniProtKB:Q9UHD2", "TBK1"⟩ : E .protein) none [⟨MOD_00046, some 172⟩]) cytosol
-- the unmodified STAT6 is the bare form: the probe's `STAT6`, unchanged
example : form ⟨"UniProtKB:P42226", "STAT6"⟩ none [] = ⟨"UniProtKB:P42226", "STAT6"⟩ := by decide

def rSTAT6 : Reaction :=
  let r := rxn "R-HSA-3249371" "TBK1 phosphorylates STAT6 at Ser407"
  ⟨r, [ref 22000020 2011],
   [inX r STING_TBK1_STAT6, inC r (at_ ATP cytosol), .consumes r (at_ ATP cytosol) 2,
    outP r pS407_STAT6, .produces r pS407_STAT6 2, outC r (at_ ADP cytosol), .produces r (at_ ADP cytosol) 2,
    outX r STING_TBK1,
    partP STING_TBK1_STAT6 pS172_TBK1, .count STING_TBK1_STAT6 pS172_TBK1 2,
    partP STING_TBK1_STAT6 STAT6, .count STING_TBK1_STAT6 STAT6 2, partX STING_TBK1_STAT6 STINGdimer,
    partP STING_TBK1 pS172_TBK1, .count STING_TBK1 pS172_TBK1 2, partX STING_TBK1 STINGdimer,
    enablesP pS172_TBK1 r, isFunction r serThrKinase]⟩

-- the probe's loss, gone: STAT6 phosphorylated at 407 is not STAT6 phosphorylated at an unsaid serine
example : (form ⟨"UniProtKB:P42226", "STAT6"⟩ none [⟨MOD_00046, some 407⟩]).curie = "UniProtKB:P42226+MOD:00046@407" := by decide
example : form ⟨"UniProtKB:P42226", "STAT6"⟩ none [⟨MOD_00046, some 407⟩] ≠ phospho ⟨"UniProtKB:P42226", "STAT6"⟩ phosphoSer := by decide
example : (form ⟨"UniProtKB:Q9UHD2", "TBK1"⟩ none [⟨MOD_00046, some 172⟩]).curie = "UniProtKB:Q9UHD2+MOD:00046@172" := by decide

/-! ## R-HSA-448702, caspase-1 tetramer formation. In full: the two chains are forms of P29466 with
their ranges, not Reactome ids. -/

def p20 := at_ (form (⟨"UniProtKB:P29466", "CASP1"⟩ : E .protein) (some (120, 297)) []) cytosol
def p10 := at_ (form (⟨"UniProtKB:P29466", "CASP1"⟩ : E .protein) (some (317, 404)) []) cytosol

def rCASP1 : Reaction :=
  let r := rxn "R-HSA-448702" "Caspase-1 active tetramer formation"
  ⟨r, [ref 8044845 1994],
   [inX r CASP1_dimer, .consumes r CASP1_dimer 2, outX r CASP1_tetramer, occursIn r cytosol,
    partX CASP1_tetramer CASP1_dimer, .count CASP1_tetramer CASP1_dimer 2,
    partP CASP1_dimer p20, partP CASP1_dimer p10,
    fragmentOf p20 CASP1, fragmentOf p10 CASP1]⟩

example : (form ⟨"UniProtKB:P29466", "CASP1"⟩ (some (120, 297)) []).curie = "UniProtKB:P29466[120-297]" := by decide
example : (form ⟨"UniProtKB:P29466", "CASP1"⟩ (some (317, 404)) []).curie = "UniProtKB:P29466[317-404]" := by decide
example : (form ⟨"UniProtKB:P29466", "CASP1"⟩ (some (120, 297)) []).label = "CASP1(120-297)" := by decide

/-! Same statements as the probe's versions, one for one. -/

#guard rSTAT6.claims.length == ReactomeProbe.r3249371.claims.length
#guard rCASP1.claims.length == ReactomeProbe.r448702.claims.length
#guard (rSTAT6.statements ++ rCASP1.statements).all fun s => s.evidence.any (·.pmid != 0)

end BioLean.ReactomeForms
