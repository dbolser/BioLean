import BioLean.Revision
import BioLean.Examples.Chemiosmosis

/-!
# Tests: `Revision` (task G1.9l)

The chemiosmotic history as a revision: Slater's chemical intermediate was once held, and Mitchell's
proton gradient replaced it. Each rival keeps the evidence `Examples/Chemiosmosis.lean` gives it; the
revision adds only the order. The record does not bear it out in 1965 and does by 1974, the two
years of `contested_1965` and `settled_1974`.
-/

namespace BioLean.Tests.Revision
open BioLean.Examples.Chemiosmosis

def coupling : Revision :=
  { chemiosmotic with old := chemicalIntermediate.claim, oldEvidence := chemicalIntermediate.evidence }

example : coupling.settledBy 1965 = false := by decide +kernel
example : coupling.settledBy 1974 = true := by decide +kernel
-- The old view is read, never asserted: it has its own id, and the current view is the statement.
example : coupling.superseded.id = "chemiosmotic (superseded)" := by decide
example : coupling.toStatement = chemiosmotic := rfl
-- `Claim.toString` is partial, so this is checked by running it, not in the kernel.
#guard toString coupling ==
  "once: respiratory electron transport chain [GO:0022904] →+ oxidative phosphorylation [GO:0006119]  via  amount of C~I, non-phosphorylated high-energy intermediate (hypothetical) [BLN:C~I]; now: respiratory electron transport chain [GO:0022904] →+ oxidative phosphorylation [GO:0006119]  via  amount of hydron [CHEBI:15378]"

end BioLean.Tests.Revision
