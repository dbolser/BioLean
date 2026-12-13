import BioLean.Ontology

/-!
# Protein forms (decision D11)

A protein form is a protein entity named by a UniProt accession, an optional residue range (a
fragment, such as one chain of active caspase-1), and a list of PSI-MOD modified residues, each with
its position when known (STAT6 phosphorylated at Ser407). `ProteinForm.entity` turns one into an
ordinary `Entity .protein` with one canonical curie, so the rest of the core sees a protein like any
other. Nothing else changes: no new relation, claim or derivation rule. A form is a kind of its
accession only when a claim says so (`is_a`), as the Reactome import already states for fragments.

The curie extends the accession's: `UniProtKB:P29466[120-297]` for a fragment, then one `+MOD:n@pos`
for each residue (`+MOD:n` when the position is not known), positioned residues first by position,
then the rest by PSI-MOD id. Positions count from the start of the full-length UniProt sequence, as
Reactome and UniProt count them, also inside a fragment. The residues are a multiset: two
phosphoserines at unknown positions are not one. A form with no range and no residue is the bare
protein, curie and label alike. Design and the sample it lifts: `docs/g2-reactome-probe.md`, "Core
changes".
-/

namespace BioLean

/-- A modified residue: a PSI-MOD term (filed under kind `chemical`, as the probe and the Reactome
import do) and its position in the full-length sequence, if known. -/
structure ModResidue where
  mod : Entity .chemical
  pos : Option Nat := none
  deriving DecidableEq, Repr

/-- A protein form: an accession (`UniProtKB:...`), an optional residue range (first and last
residue, inclusive), and modified residues in any order. -/
structure ProteinForm where
  protein : Entity .protein
  range : Option (Nat × Nat) := none
  residues : List ModResidue := []
  deriving DecidableEq, Repr

namespace ProteinForm

/-- Lexicographic `≤` on strings by character code, by structural recursion so the kernel can run it. -/
def charsLe : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a.val < b.val || (a == b && charsLe as bs)

/-- The canonical order of residues: positioned ones first by position, then by PSI-MOD id. -/
def residueLe (a b : ModResidue) : Bool :=
  match a.pos, b.pos with
  | some x, some y => x < y || (x == y && charsLe a.mod.curie.toList b.mod.curie.toList)
  | some _, none => true
  | none, some _ => false
  | none, none => charsLe a.mod.curie.toList b.mod.curie.toList

/-- Insertion sort, structural, so `decide` can run it. Lists here are a handful long. -/
def insert (r : ModResidue) : List ModResidue → List ModResidue
  | [] => [r]
  | s :: rs => if residueLe r s then r :: s :: rs else s :: insert r rs

def sortResidues : List ModResidue → List ModResidue
  | [] => []
  | r :: rs => insert r (sortResidues rs)

/-- The same form with its residues in canonical order. -/
def canonical (f : ProteinForm) : ProteinForm := { f with residues := sortResidues f.residues }

def residueCurie (r : ModResidue) : String :=
  match r.pos with
  | some p => s!"{r.mod.curie}@{p}"
  | none => r.mod.curie

def residueLabel (r : ModResidue) : String :=
  match r.pos with
  | some p => s!"{r.mod.label} at {p}"
  | none => r.mod.label

def rangeCurie : Option (Nat × Nat) → String
  | some (a, b) => s!"[{a}-{b}]"
  | none => ""

def rangeLabel : Option (Nat × Nat) → String
  | some (a, b) => s!"({a}-{b})"
  | none => ""

/-- The canonical curie: accession, range, then each residue in canonical order. -/
def curie (f : ProteinForm) : String :=
  (sortResidues f.residues).foldl (fun s r => s ++ "+" ++ residueCurie r)
    (f.protein.curie ++ rangeCurie f.range)

/-- A readable label in Reactome's style: `CASP1(120-297)`, `STAT6 with O-phospho-L-serine at 407`. -/
def label (f : ProteinForm) : String :=
  let base := f.protein.label ++ rangeLabel f.range
  match sortResidues f.residues with
  | [] => base
  | r :: rs => rs.foldl (fun s r => s ++ ", " ++ residueLabel r) (base ++ " with " ++ residueLabel r)

/-- The form as a protein entity. Equal forms up to the order of residues give one entity. -/
def entity (f : ProteinForm) : Entity .protein := ⟨f.curie, f.label⟩

/-- The unmodified, full-length protein a form is a form of. -/
def base (f : ProteinForm) : Entity .protein := f.protein

/-- What a form's curie names: accession curie, range, and (PSI-MOD curie, position) per residue. -/
abbrev Key := String × Option (Nat × Nat) × List (String × Option Nat)

/-- The key of a form, residues in canonical order. -/
def key (f : ProteinForm) : Key :=
  (f.protein.curie, f.range, (sortResidues f.residues).map fun r => (r.mod.curie, r.pos))

/-- Well formed: a range runs forward from residue 1, every position lies in the range (when there is
one), and no two residues share a position. Not enforced in the type; check it in tests and lints. -/
def valid (f : ProteinForm) : Bool :=
  let ps := f.residues.filterMap (·.pos)
  (match f.range with
    | some (a, b) => 1 ≤ a && a ≤ b && ps.all fun p => a ≤ p && p ≤ b
    | none => true) &&
  ps.all (fun p => 1 ≤ p) && ps.eraseDups.length == ps.length

/-! ## Reading a curie back

For round-trip checks and lints only: the kernel never parses curies. -/

def natOf? (s : String) : Option Nat := if s.isEmpty then none else s.toNat?

/-- `UniProtKB:P29466[120-297]` to the accession curie and range. -/
def parseHead (s : String) : Option (String × Option (Nat × Nat)) :=
  match s.splitOn "[" with
  | [acc] => some (acc, none)
  | [acc, r] =>
    if r.endsWith "]" then
      match ((r.dropEnd 1).toString).splitOn "-" with
      | [a, b] => do some (acc, some (← natOf? a, ← natOf? b))
      | _ => none
    else none
  | _ => none

/-- `MOD:00046@407` or `MOD:00046`. -/
def parseResidue (s : String) : Option (String × Option Nat) :=
  match s.splitOn "@" with
  | [m] => if m.isEmpty then none else some (m, none)
  | [m, p] => do some (m, some (← natOf? p))
  | _ => none

/-- The key a form curie names, or `none` if it is not one. -/
def ofCurie? (c : String) : Option Key :=
  match c.splitOn "+" with
  | [] => none
  | h :: rs => do
    let (acc, range) ← parseHead h
    some (acc, range, ← rs.mapM parseResidue)

end ProteinForm

end BioLean
