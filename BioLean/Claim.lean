import BioLean.Ontology
import BioLean.RO

/-!
# Claims

A `Claim` is the formal counterpart of one sentence in a paper. The vocabulary is
deliberately small and close to INDRA / Biolink: an agent has a signed effect on a
target. Signs compose, so a chain of effects has a well-defined overall sign. A
second constructor records a *mechanistic* claim: that an effect runs via some
intermediate target. Competing hypotheses are usually competing `mediatedBy` claims.
-/

namespace BioLean

/-- Direction of an effect. -/
inductive Sign
  | pos
  | neg
  deriving DecidableEq, Repr

namespace Sign

/-- Composition of signs along a causal chain. -/
def mul : Sign → Sign → Sign
  | .pos, s => s
  | .neg, .pos => .neg
  | .neg, .neg => .pos

instance : Mul Sign := ⟨mul⟩

@[simp] theorem pos_mul (s : Sign) : pos * s = s := rfl
@[simp] theorem neg_mul_pos : neg * pos = neg := rfl
@[simp] theorem neg_mul_neg : neg * neg = pos := rfl

theorem mul_comm (s t : Sign) : s * t = t * s := by
  cases s <;> cases t <;> rfl

theorem mul_assoc (s t v : Sign) : s * t * v = s * (t * v) := by
  cases s <;> cases t <;> cases v <;> rfl

def arrow : Sign → String
  | .pos => "→+"
  | .neg => "→−"

end Sign

/-- What an effect acts on. -/
inductive Target
  /-- The activity of a protein, or a GO molecular function itself (the honest grounding for
  "enzymes", "receptors", "channels" when no specific protein is named). -/
  | activity {k : Kind} (p : Entity k) (h : k = .protein ∨ k = .function := by decide)
  /-- The abundance of a molecule (a chemical or a protein). -/
  | amount {k : Kind} (m : Entity k)
  /-- A biological process. -/
  | process (p : Entity .process)
  /-- A phenotype or quality. -/
  | phenotype (p : Entity .phenotype)
  /-- An anatomical site at which an effect is exerted. -/
  | site (a : Entity .anatomy)
  /-- The risk or severity of a disease: "the MUC5B promoter variant raises the risk of IPF". -/
  | disease (d : Entity .disease)

instance : ToString Target where
  toString
    | .activity p _ => s!"activity of {p}"
    | .amount m => s!"amount of {m}"
    | .process p => s!"{p}"
    | .phenotype p => s!"{p}"
    | .site a => s!"site {a}"
    | .disease d => s!"{d}"

instance : Repr Target := ⟨fun t _ => toString t⟩

namespace Rel

/-- Does relation `r` admit subject kind `k₁` and object kind `k₂`, by RO's rdfs:domain and
rdfs:range? Relations with no declared domain or range accept anything. Inverses swap the two. -/
def accepts (r : Rel) (k₁ k₂ : Kind) : Bool :=
  let base := { r with inv := false }
  let (d, g) := if r.inv then (RO.ranges, RO.domains) else (RO.domains, RO.ranges)
  (match d.lookup base with | some s => s == k₁.sort | none => true) &&
  (match g.lookup base with | some s => s == k₂.sort | none => true)

def label (r : Rel) : String :=
  let base := { r with inv := false }
  let l := match RO.labels.lookup base with
    | some l => l
    | none => if r.ns == .rdfs then "is_a" else r.curie
  if r.inv then s!"inverse({l})" else l

instance : ToString Rel := ⟨label⟩

end Rel

/-- Context as refinement (M2): `e.refine r f` is the class `e ⊓ ∃r.f`, description-logic style,
of the same kind as `e`. "Hepatocyte in mouse" has curie `CL:0000182&RO:0002162=(NCBITaxon:10090)`.
The filler is bracketed so that a refined filler (aged mouse) cannot collide with a second
refinement of the subject. The kinds must fit RO's domain and range, as for `Claim.rel`. Build
contexts with `Entity.inCtx` (`BioLean/Context.lean`), which fixes relation and order. -/
def Entity.refine {k k' : Kind} (e : Entity k) (r : Rel) (f : Entity k')
    (_h : r.accepts k k' = true := by decide) : Entity k where
  curie := s!"{e.curie}&{r.curie}=({f.curie})"
  label := s!"{e.label} ⊓ {r} ({f.label})"

/-- How many of a class a sentence is about. A bare claim is universal ("every neuron ...");
`some` and `most` are weaker. "Some neurons have no axons" does not contradict "most neurons have
axons"; it would contradict "every neuron has an axon". -/
inductive Quantifier
  | some
  | most
  deriving DecidableEq, Repr

/-- A quantity written out of other quantities and numbers: a named quantity, a number, a sum,
a difference, a product or a quotient. `N = I - (F + R)` is `.sub (.of I) (.add (.of F) (.of R))`;
the ratio of surface area to volume is `.div (.of SA) (.of V)`; a cube's ratio is
`.div (.num 6) (.of L)`. -/
inductive Formula
  | of (q : Entity .phenotype)
  | num (n : Rat)
  | add (a b : Formula)
  | sub (a b : Formula)
  | mul (a b : Formula)
  | div (a b : Formula)
  deriving DecidableEq, Repr

namespace Formula

/-- Binding strength, for brackets: sums and differences 1, products and quotients 2, a named
quantity or a whole number 3. A fraction such as `1/2` prints as a quotient, so it binds as one. -/
def prec : Formula → Nat
  | .add .. | .sub .. => 1
  | .mul .. | .div .. => 2
  | .num n => if n.den == 1 then 3 else 2
  | .of _ => 3

/-- The usual precedence: an operand is bracketed when it binds more loosely than its operator, and
the right-hand side of a difference or a quotient also when it binds equally (`A - (B + C)`,
`A / (B × C)`). -/
def toString : Formula → String
  | .of q => s!"{q}"
  | .num n => s!"{n}"
  | .add a b => bin " + " 1 false a.prec b.prec a.toString b.toString
  | .sub a b => bin " − " 1 true a.prec b.prec a.toString b.toString
  | .mul a b => bin " × " 2 false a.prec b.prec a.toString b.toString
  | .div a b => bin " / " 2 true a.prec b.prec a.toString b.toString
where
  bin (op : String) (p : Nat) (strictRight : Bool) (pa pb : Nat) (a b : String) : String :=
    let br (x : String) (yes : Bool) := if yes then s!"({x})" else x
    br a (pa < p) ++ op ++ br b (pb < p || (strictRight && pb == p))

instance : ToString Formula := ⟨toString⟩

/-- True when the formula is positive whenever every named quantity in it is: positive numbers,
and sums, products and quotients of such formulas. A difference may be negative. -/
def positive : Formula → Bool
  | .of _ => true
  | .num n => decide (0 < n)
  | .add a b | .mul a b | .div a b => a.positive && b.positive
  | .sub .. => false

/-- The named quantities of a formula, each with the sign it enters by: `A - (B + C)` gives
`+A`, `-B`, `-C`; `A / B` gives `+A`, `-B`. A quantity that enters twice is listed twice; a number
gives no term. The sign is the direction `q` moves as that quantity rises, the others held fixed.
Through a sum or difference this always holds. Through a product or quotient it holds only when
every factor is positive (raising `B` lowers `A / B` only when `A` and `B` are positive), so
`signed` must check that before the signs are read as effects. -/
def terms : Formula → List (Sign × Entity .phenotype)
  | .of q => [(.pos, q)]
  | .num _ => []
  | .add a b | .mul a b => a.terms ++ b.terms
  | .sub a b | .div a b => a.terms ++ b.terms.map fun (s, q) => (.neg * s, q)

/-- True when every sign `terms` gives is right, if every named quantity is positive (lengths,
areas, volumes, energies): every factor of a product and both sides of a quotient are `positive`. -/
def signed : Formula → Bool
  | .of _ | .num _ => true
  | .add a b | .sub a b => a.signed && b.signed
  | .mul a b | .div a b => a.positive && b.positive && a.signed && b.signed

/-- True when the signs of `terms` are the effects `q = f` implies: each quantity enters once, `q`
is not on the right, and `f` is `signed`. `Claim.equationEffects` and `Derivation.equationEffect`
both rest on it. -/
def effectsSound (f : Formula) (q : Entity .phenotype) : Bool :=
  let cs := f.terms.map (·.2.curie)
  cs.Nodup && cs.all (· != q.curie) && f.signed

end Formula

/-- A formal claim. -/
inductive Claim
  /-- `agent` has a `sign`ed effect on `target`. -/
  | effect {k : Kind} (agent : Entity k) (sign : Sign) (target : Target)
  /-- The `sign`ed effect of `agent` on `target` runs via `mediator`. -/
  | mediatedBy {k : Kind} (agent : Entity k) (sign : Sign) (target : Target) (mediator : Target)
  /-- `agent` has no effect on `target`: a measured null ("uncouplers leave H+/O unchanged"). This
  is a positive finding. Refuting evidence on `effect agent s target` is not the same thing: it
  says the effect is not `s`, which still allows the opposite sign, and a failure to see an effect
  is not a measurement that there is none. -/
  | noEffect {k : Kind} (agent : Entity k) (target : Target)
  /-- `a r b` for an RO relation `r`: part_of, occurs_in, has_output, is_a, ... The kinds must fit
  RO's declared domain and range (`Rel.accepts`), checked by `decide` at construction. -/
  | rel {k₁ k₂ : Kind} (r : Rel) (a : Entity k₁) (b : Entity k₂)
      (h : r.accepts k₁ k₂ = true := by decide)
  /-- `¬ (a r b)`: a genuine negation, e.g. "a prokaryotic cell has no nucleus as a part".
  OWL EL cannot say this; CL fakes it with a `lacks_part` property. -/
  | notRel {k₁ k₂ : Kind} (r : Rel) (a : Entity k₁) (b : Entity k₂)
      (h : r.accepts k₁ k₂ = true := by decide)
  -- Quantities (M3). Numbers are exact: `ℕ` for counts, `ℚ` for measurements.
  /-- Every `whole` has exactly `n` parts of kind `part`: a codon has 3 nucleotides. -/
  | count {k₁ k₂ : Kind} (whole : Entity k₁) (part : Entity k₂) (n : Nat)
  /-- Every `whole` has at least `n` parts of kind `part`. -/
  | atLeast {k₁ k₂ : Kind} (whole : Entity k₁) (part : Entity k₂) (n : Nat)
  /-- Every `whole` has between `lo` and `hi` parts of kind `part`: an alveolar sac has 20 to 30
  alveoli. `count` is the point case; write `count`, not `countBetween n n`. -/
  | countBetween {k₁ k₂ : Kind} (whole : Entity k₁) (part : Entity k₂) (lo hi : Nat)
  /-- The class `c` has exactly `n` kinds of member: there are 64 codons, 20 amino acids. -/
  | cardinality {k : Kind} (c : Entity k) (n : Nat)
  /-- Quality `q` of every `x` lies in `[lo, hi]` in unit `u`: prokaryotic cell diameter 0.1 to 5 µm. -/
  | measure {k : Kind} (x : Entity k) (q : Entity .phenotype) (lo hi : Rat) (u : String)
  /-- Quality `q` of every `x` is at least `lo` in unit `u`, with no upper bound: the human small
  intestine is over 6 m long. A separate constructor, not an optional `hi`, so `compareIntervals`
  keeps its closed intervals. -/
  | atLeastMeasure {k : Kind} (x : Entity k) (q : Entity .phenotype) (lo : Rat) (u : String)
  /-- Every `a` is below every `b` in quality `q`. -/
  | less {k₁ k₂ : Kind} (a : Entity k₁) (b : Entity k₂) (q : Entity .phenotype)
  /-- One run of process `p` makes `n` of `m`. -/
  | produces {k : Kind} (p : Entity .process) (m : Entity k) (n : Nat)
  /-- One run of process `p` uses `n` of `m`. -/
  | consumes {k : Kind} (p : Entity .process) (m : Entity k) (n : Nat)
  /-- Net change in `m` per run of `p`, made minus used. -/
  | yield {k : Kind} (p : Entity .process) (m : Entity k) (n : Int)
  /-- `regulator` holds `held` near a set point by negative feedback: insulin and blood glucose,
  calcitonin and PTH and blood calcium. A biological concept in its own right, not a pair of effects:
  the two arms ("glucose raises insulin", "insulin lowers glucose") are separate `effect` claims, and
  this claim says they close a loop. Static sign algebra cannot hold a loop, so derivation rules
  must not chain an effect through one as if it were a one-way cascade. No dynamics: set point,
  gain and time scale are out of scope (that is for ODE models, e.g. BioModels). -/
  | homeostasis {k : Kind} (regulator : Entity k) (held : Target)
  /-- Quantity `q` equals the formula `f` over other quantities: net primary production is gross
  primary production minus respiratory losses (NPP = GPP - R). The signed effects such an equation
  implies ("NPP rises with GPP", "NPP falls as R rises") are separate, weaker claims: they give the
  direction of each term and not that the terms add up. `Claim.equationEffects` lists them. -/
  | equation (q : Entity .phenotype) (f : Formula)
  /-- A weaker-than-universal claim. -/
  | quant (q : Quantifier) (c : Claim)

partial def Claim.toString : Claim → String
    | .effect a s t => s!"{a} {s.arrow} {t}"
    | .mediatedBy a s t m => s!"{a} {s.arrow} {t}  via  {m}"
    | .noEffect a t => s!"{a} →0 {t}"
    | .rel r a b _ => s!"{a} {r} {b}"
    | .notRel r a b _ => s!"¬({a} {r} {b})"
    | .count w p n => s!"{w} has {n} × {p}"
    | .atLeast w p n => s!"{w} has ≥ {n} × {p}"
    | .countBetween w p lo hi => s!"{w} has {lo} to {hi} × {p}"
    | .cardinality c n => s!"|{c}| = {n}"
    | .measure x q lo hi u => s!"{q} of {x} ∈ [{lo}, {hi}] {u}"
    | .atLeastMeasure x q lo u => s!"{q} of {x} ≥ {lo} {u}"
    | .less a b q => s!"{a} < {b} in {q}"
    | .produces p m n => s!"{p} makes {n} × {m}"
    | .consumes p m n => s!"{p} uses {n} × {m}"
    | .yield p m n => s!"{p} nets {n} × {m}"
    | .homeostasis r h => s!"{r} holds {h} near a set point"
    | .equation q f => s!"{q} = {f}"
    | .quant Quantifier.some c => s!"some: {c.toString}"
    | .quant Quantifier.most c => s!"most: {c.toString}"

instance : ToString Claim := ⟨Claim.toString⟩

/-- The curie of a claim's subject: the agent, the first relatum, the whole or the process. -/
def Claim.subjectCurie : Claim → String
  | .effect a .. | .mediatedBy a .. | .noEffect a _ | .rel _ a .. | .notRel _ a .. => a.curie
  | .count w .. | .atLeast w .. | .countBetween w .. => w.curie
  | .cardinality c _ | .measure c .. | .atLeastMeasure c .. | .less c .. => c.curie
  | .produces p .. | .consumes p .. | .yield p .. => p.curie
  | .homeostasis r _ => r.curie
  | .equation q _ => q.curie
  | .quant _ c => c.subjectCurie
instance : Repr Claim := ⟨fun c _ => c.toString⟩

/-- The signed effects that `equation q f` implies, one per term of `f`: with the other terms
held fixed, `q` rises with a term that enters by `+` and falls as a term that enters by `-` rises.
Sound only when each quantity enters once (`A - A` implies no effect of `A`), `q` is not on
the right (`q = A - q` is `2q = A`, not a negative effect of `q` on itself) and the formula is
`signed` (every factor of a product or quotient positive, taking named quantities as positive:
`(A - B) / C` gives no effect of `C`, which depends on whether `A > B`); any other formula gives
none (`Formula.effectsSound`). `Derivation.equationEffect` is the rule that proves each of them. -/
def Claim.equationEffects (q : Entity .phenotype) (f : Formula) : List Claim :=
  if f.effectsSound q then f.terms.map fun (s, x) => .effect x s (.phenotype q) else []

end BioLean
