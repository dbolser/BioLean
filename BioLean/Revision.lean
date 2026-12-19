import BioLean.Rivalry

/-!
# Revision: a hypothesis once held and since replaced (task G1.9l)

"Scientists once held H; evidence replaced it with H′" is a fact about the history of ideas, not
about biology, so it is not a `Claim` constructor: no derivation rule should chain through what
is no longer believed. A `Revision` sits beside the core, as `Rivalry` does. It is a `Statement`
of the current view (`claim`, with its `evidence`) plus the claim it replaced (`old`, with the
evidence entered for the old view, `oldEvidence`).

Nothing new carries the evidence: what told against `old` is refuting `Evidence` on it, what
supports `claim` is supporting `Evidence` on it, each with its year, and the two are rivals
(`Revision.rivalry`). `settledBy` reads the record: by that year the current view is established
and the old one refuted. That the old view was once *held* is the curator's statement (supersession
is curation, `STATUS.md`): a hypothesis can be held with no evidence at all, as Slater's was.

The old claim lives only inside the revision, never as a `Statement` of its own, so no reader
takes it for something we assert.
-/

namespace BioLean

/-- The current view `claim` replaced the view `old`. -/
structure Revision extends Statement where
  /-- The claim once held. -/
  old : Claim
  /-- The evidence entered for the old view: what supported it then, what refuted it later. -/
  oldEvidence : List Evidence := []

namespace Revision

/-- The old view as a statement, for reading its opinion; it is not asserted. -/
def superseded (r : Revision) : Statement where
  id := r.id ++ " (superseded)"
  text := r.text
  claim := r.old
  evidence := r.oldEvidence

/-- The two views as rivals: the current one first. -/
def rivalry (r : Revision) : Rivalry := ⟨[r.toStatement, r.superseded], Nat.le_refl 2⟩

/-- By the end of `year` the record bears the revision out: under the rivalry the current view is
established and the old one refuted. -/
def settledBy [EvidenceModel] (r : Revision) (year : Nat) : Bool :=
  ((r.rivalry.asOf year).verdicts.map (·.2)) == [.established, .refuted]

instance : ToString Revision := ⟨fun r => s!"once: {r.old}; now: {r.claim}"⟩

end Revision
end BioLean
