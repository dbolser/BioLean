import BioLean.Rivalry

/-!
# Prototype (program 11): attacks, not an end year

PROTOTYPE, not core. Written by hand. It imports the core and changes nothing in it. Nothing here is
imported by `BioLean.lean`. It is a root of `BioLeanLib` in `lakefile.toml`, as are the nine case
studies in `BioLean/Stress/Attack/`: check it alone with `lake env lean BioLean/Proto/Attack.lean`.

**Why.** Cumulative fusion never forgets (STATUS, learned 2 and 17): an overturned idea is never
refuted, because its old papers keep voting. Programs 03, 09 and 10a proposed an end year on
`Evidence` (X12 in `docs/formal-system.md`). On 2026-11-14 Dan rejected the end year as arbitrary and
chose this instead: a paper stops counting because of another statement, never because of a date.
This is the argumentation layer listed there as X56, built.

**What an attack is.** A `Statement` in its own right (claim, evidence, opinion) plus an `Aim`:

* `.item sid pmid note`, UNDERCUT one evidence item of statement `sid` (artefact, misidentification,
  retraction, inadequate method). The item's opinion is discounted (`Opinion.discount`) by the
  product over its attackers of `1 - strength`. Support is removed; no disbelief is added.
* `.statement sid`, CONTRADICT the whole statement. The attack's strength enters as disbelief
  (`Opinion.against`), fused in exactly as `Rivalry` does with a rival. Every item keeps its weight.
* `.attack aid`, say that attack `aid` DOES NOT APPLY. Its strength is discounted by `1 - strength`
  of each such attacker.

The **strength** of an attack is the belief of its statement's effective opinion, times the discount
from attacks aimed at the attack itself. So an attack on an attacker (on the attack, on one of its
papers, or on its statement) weakens it and restores the original target: the sign layer. A weak
attack weakens a little. An attacker of kind `hypothesis` weighs 0 and changes nothing. No new
opinion operator is used: only `discount`, `against` and `fuse`.

**Time.** There is no date on an attack. `Statement.asOf` already drops unpublished items, so in
year `y` an attack whose papers are all later than `y` has strength 0. There is no decay, no
half-life and no "abandoned" verdict: an idea nobody attacks stays as it is.

**Evaluation and cycles.** `World.state y n` is round `n`. Round 0 is the un-attacked state (every
strength 0); each round recomputes every strength from the round before. `World.opinionAt` runs
`depth = attacks.length + 1` rounds.

* No cycle (`World.layered`): the rounds stop changing after at most `attacks.length`, so the answer
  is exact and deeper runs agree (`World.state_of_layered`).
* A cycle: the value is the round-`depth` iterate, and it depends on the depth. Two statements that
  each undercut the other's only paper (both 7/10): belief goes 7/10, 21/100, 553/1000, 3129/10000,
  ... swinging in on 7/17 without reaching it; the default, 3 rounds, gives 3129/10000. A self-attack
  is a cycle of one and does the same: strength 7/10, 21/100, ...; the default, 2 rounds, gives
  21/100. `World.cycles` reports cycles, `World.settledAt` says whether the rounds have stopped
  changing in a year, and `World.opinionAtN` takes the depth as an argument.
* A cycle still has a proved interval. Even rounds bound the belief from above, odd rounds from
  below, the bounds only tighten, and every self-consistent answer lies inside
  (`World.opinionAtN_between`, `World.fixed_opinion_between`). `World.bracketAt` computes the two
  ends; for a cyclic world pin that, not one number.
* A cycle needs an attacking statement that is itself a target. Two camps that attack each other's
  papers through separate statements make no cycle.

**Proved**, for any weights and any world unless a hypothesis is named:

* conservative: `World.opinionAt_of_no_attacks`; per statement, `World.opinionAtN_of_not_aimed`;
* never above: `World.opinionAt_belief_le`, when the undercuts hit only supporting items of the
  statement (`World.spares`, decidable). No chain of counter-attacks lifts a statement above the
  belief its own evidence gives. With no hypothesis at all, `World.opinionAt_belief_le_unopposed`:
  never above what its supporting evidence gives with every refutation struck out;
* graded: `World.opinionAtN_of_strength_zero`; one round, `effOn_drop_zero`;
* reinstatement: one round, `effOn_tag_anti` and `attackOpinion_tag_anti` (weaker attackers, belief
  no lower); whole evaluator, `World.reinstate_sided`: adding an attack that is on the target's
  side never lowers the target, at any depth, when every attack that bears on the target is on one
  side only. `World.defends` decides that and `World.reinstate_of_defends` is the form for a case;
  `World.reinstate` is the simplest instance;
* order: `World.opinionAt_perm`, the order of the attacks changes nothing;
* timing: `World.strength_of_unpublished`, `World.opinionAt_before`;
* depth: `World.state_of_layered`, `World.opinionAtN_of_settled`; cycles,
  `World.opinionAtN_between`;
* what a contradiction weighs: `neg_against_of_supports`, an undisputed statement contradicting `T`
  counts exactly as its papers entered on `T` as refuting items;
* years: `World.forall_opinionAt`; rivalry: `World.rival_belief_le`, `World.rival_belief_le_own`.

**What stops holding** (section 5 has the counterexamples):

* monotone: adding a statement lowers a belief (`Example.adding_lowers`, `Example.not_monotone`);
* `Statement.forall_opinionAt`: false as stated, true once the attackers' years are added;
* `Opinion.belief_le_fuse_of_supports`: the operator law is untouched, and holds for an undercut
  item, but a supporting paper added to an attacker lowers the target;
* `Rivalry.belief_le`: true against the effective opinion; against the rival's own evidence it is
  false when a refuting item is undercut, which also shows why "never above" needs `spares`.

**Reviewed 2026-11-14** (a second pass by a reader who did not write it). What it found, each pinned
in section 5:

* answering an attacker can LOWER the target, in a clean world with no cycle, when one statement
  both attacks the target and attacks another of its attackers (`Example.attacker_also_defender`,
  0.668 to 0.359), or when the answer undercuts a refutation of the attacker
  (`Example.attacker_refutation_undercut`). These are needed hypotheses, now stated exactly
  (`World.reinstate_sided`) and decidable (`World.defends`);
* the same attack entered twice counted twice, and two different statements under one id were both
  hit by an aim at that id; neither was reported. `World.problems` now names both;
* strength is the attacker's belief. Disbelief in the attacker counts only through fusion, so an
  attacker disputed one paper to one still has strength 7/17, and one disputed evenly by many
  papers tends to 1/2 (`Example.contested_attacker`). This matches how `Rivalry` reads a rival. It
  is a choice, not a theorem;
* a retraction cannot remove a paper entirely (`keep_pos`): every weight is below 1, so the
  strongest single attacker (kind `definitional`, 999/1000) leaves 1/1000 of the item.

**Cost of moving this into the core.**

1. Three types (`Aim`, `Attack`, `World`) and the evaluator, about 150 lines. No field on
   `Evidence` or `Statement`, no new operator.
2. `Derivation.lit` reads `Statement.opinion`, which sees no attacks. `Derivation.opinion` would take
   a world and a year, and `Derivation.axioms` would have to list the attacks a conclusion rests on.
3. The core stops being monotone (`docs/formal-system.md`, section 5). `forall_opinionAt` and
   `Rivalry.belief_le` are restated as above.
4. `Rivalry` either stays and is read over effective opinions (`World.rivalOpinionsAt`), or becomes
   mutual contradiction: one round of that is today's `Rivalry` (`Example.rivalry_is_round_one`).
5. An aim is curation, like membership of a rivalry. Lean checks that the ids resolve
   (`World.problems`), not that the attacking statement is about its target. `Claim` cannot say
   "that result was an artefact", so the attacker carries whatever claim its own papers establish.
6. The withdrawal emulations in programs 03, 09 and 10a (`withdrawAt`, `retiredIn`) would be re-run
   as attacks.

Case authors: section 4 has the helpers (`verdictAt`, `timeline`, `itemTable`, `report`,
`strengths`, `problems`, `notes`, `cycles`, `bracketAt`, `defends`, `rivalVerdictsAt`); section 5 is
a worked example. Pin `w.problems = []` in every case: the evaluator ignores an aim that picks out
nothing. Write a world with `where` and one field per line; `{ statements := [..],` followed by
`attacks := ..` on the next line does not parse.
-/

namespace BioLean.Proto.Attack
open BioLean

-- The task fixes the namespace, and the structure in it is naturally called `Attack`.
set_option linter.dupNamespace false

/-! ## 1. Opinion algebra used by the evaluator -/

/-- What is left of a target after a list of attackers, each read through its belief:
the product of `1 - belief`. No attackers leaves 1. -/
def keep (os : List Opinion) : ℚ := (os.map fun o => 1 - o.belief).prod

theorem keep_nil : keep [] = 1 := rfl

theorem keep_cons (o : Opinion) (os : List Opinion) : keep (o :: os) = (1 - o.belief) * keep os := by
  simp [keep]

theorem keep_pos (os : List Opinion) : 0 < keep os := by
  induction os with
  | nil => simp [keep]
  | cons o os ih => rw [keep_cons]; exact mul_pos (by linarith [o.belief_lt_one]) ih

theorem keep_le_one (os : List Opinion) : keep os ≤ 1 := by
  induction os with
  | nil => simp [keep]
  | cons o os ih =>
    rw [keep_cons]
    have h := mul_le_mul (show 1 - o.belief ≤ 1 by linarith [o.belief_nonneg]) ih (keep_pos os).le zero_le_one
    simpa using h

/-- Attackers of strength 0 take nothing away. -/
theorem keep_eq_one {os : List Opinion} (h : ∀ o ∈ os, o.belief = 0) : keep os = 1 := by
  induction os with
  | nil => rfl
  | cons o os ih =>
    rw [keep_cons, h o (by simp), ih fun x hx => h x (by simp [hx])]; norm_num

/-- `o` weakened by a list of attackers: `Opinion.discount` by `keep`. Belief and disbelief both
shrink; the mass they lose becomes uncertainty. Nothing is added to either side. -/
def weaken (o : Opinion) (os : List Opinion) : Opinion :=
  o.discount (keep os) (keep_pos os).le (keep_le_one os)

@[simp] theorem weaken_belief (o : Opinion) (os : List Opinion) :
    (weaken o os).belief = keep os * o.belief := rfl

@[simp] theorem weaken_disbelief (o : Opinion) (os : List Opinion) :
    (weaken o os).disbelief = keep os * o.disbelief := rfl

theorem weaken_of_keep_one (o : Opinion) {os : List Opinion} (h : keep os = 1) : weaken o os = o := by
  ext
  · simp [h]
  · simp [h]
  · simp only [weaken, Opinion.discount, h]; linarith [o.sum_eq_one]

theorem weaken_congr {o : Opinion} {os os' : List Opinion} (h : keep os = keep os') :
    weaken o os = weaken o os' := by
  ext <;> simp [weaken, Opinion.discount, h]

@[simp] theorem weaken_nil (o : Opinion) : weaken o [] = o := weaken_of_keep_one o keep_nil

/-- An attacker of belief 0 contradicts nothing: `against` of it is the vacuous opinion. -/
theorem against_of_zero {o : Opinion} (h : o.belief = 0) : o.against = .vacuous := by
  ext <;> simp [Opinion.against, Opinion.ofReliability, Opinion.vacuous, h]

@[simp] theorem against_belief (o : Opinion) : o.against.belief = 0 := rfl
@[simp] theorem against_disbelief (o : Opinion) : o.against.disbelief = o.belief := rfl
@[simp] theorem against_uncertainty (o : Opinion) : o.against.uncertainty = 1 - o.belief := rfl

/-- Evidence for, as a count: belief over uncertainty. Cumulative fusion adds these. -/
def pos (o : Opinion) : ℚ := o.belief / o.uncertainty

/-- Evidence against, as a count: disbelief over uncertainty. Cumulative fusion adds these. -/
def neg (o : Opinion) : ℚ := o.disbelief / o.uncertainty

theorem pos_nonneg (o : Opinion) : 0 ≤ pos o := div_nonneg o.belief_nonneg o.uncertainty_pos.le
theorem neg_nonneg (o : Opinion) : 0 ≤ neg o := div_nonneg o.disbelief_nonneg o.uncertainty_pos.le

@[simp] theorem pos_vacuous : pos .vacuous = 0 := by simp [pos, Opinion.vacuous]
@[simp] theorem neg_vacuous : neg .vacuous = 0 := by simp [neg, Opinion.vacuous]

theorem pos_fuse (x y : Opinion) : pos (x.fuse y) = pos x + pos y := by
  have hk := (Opinion.kappa_pos x y).ne'
  have hx := x.uncertainty_pos.ne'
  have hy := y.uncertainty_pos.ne'
  simp only [pos, Opinion.fuse]
  field_simp

theorem neg_fuse (x y : Opinion) : neg (x.fuse y) = neg x + neg y := by
  have hk := (Opinion.kappa_pos x y).ne'
  have hx := x.uncertainty_pos.ne'
  have hy := y.uncertainty_pos.ne'
  simp only [neg, Opinion.fuse]
  field_simp

/-- More evidence for and no more against: belief no lower. This is the one inequality every
monotonicity result below rests on. -/
theorem belief_le_of_pos_neg {x y : Opinion} (hp : pos x ≤ pos y) (hn : neg y ≤ neg x) :
    x.belief ≤ y.belief := by
  have hx := x.uncertainty_pos
  have hy := y.uncertainty_pos
  have h1 : x.belief * y.uncertainty ≤ y.belief * x.uncertainty := by
    have := hp; simp only [pos] at this; rwa [div_le_div_iff₀ hx hy] at this
  have h2 : y.disbelief * x.uncertainty ≤ x.disbelief * y.uncertainty := by
    have := hn; simp only [neg] at this; rwa [div_le_div_iff₀ hy hx] at this
  have h3 := mul_le_mul h1 h2 (mul_nonneg y.disbelief_nonneg hx.le) (mul_nonneg y.belief_nonneg hx.le)
  have h4 : x.belief * y.disbelief ≤ y.belief * x.disbelief := by
    by_contra hc
    have := mul_lt_mul_of_pos_right (lt_of_not_ge hc) (mul_pos hx hy)
    nlinarith
  have e1 : x.belief = x.belief * y.belief + x.belief * y.disbelief + x.belief * y.uncertainty := by
    linear_combination (-x.belief) * y.sum_eq_one
  have e2 : y.belief = y.belief * x.belief + y.belief * x.disbelief + y.belief * x.uncertainty := by
    linear_combination (-y.belief) * x.sum_eq_one
  nlinarith

theorem pos_discount_mono (o : Opinion) {k k' : ℚ} (h0 : 0 ≤ k) (hk : k ≤ k') (h1 : k' ≤ 1) :
    pos (o.discount k h0 (hk.trans h1)) ≤ pos (o.discount k' (h0.trans hk) h1) := by
  have u1 := (o.discount k h0 (hk.trans h1)).uncertainty_pos
  have u2 := (o.discount k' (h0.trans hk) h1).uncertainty_pos
  simp only [Opinion.discount] at u1 u2
  simp only [pos, Opinion.discount]
  rw [div_le_div_iff₀ u1 u2]
  nlinarith [mul_nonneg (sub_nonneg.2 hk) o.belief_nonneg]

theorem neg_discount_mono (o : Opinion) {k k' : ℚ} (h0 : 0 ≤ k) (hk : k ≤ k') (h1 : k' ≤ 1) :
    neg (o.discount k h0 (hk.trans h1)) ≤ neg (o.discount k' (h0.trans hk) h1) := by
  have u1 := (o.discount k h0 (hk.trans h1)).uncertainty_pos
  have u2 := (o.discount k' (h0.trans hk) h1).uncertainty_pos
  simp only [Opinion.discount] at u1 u2
  simp only [neg, Opinion.discount]
  rw [div_le_div_iff₀ u1 u2]
  nlinarith [mul_nonneg (sub_nonneg.2 hk) o.disbelief_nonneg]

/-- More attackers' worth of weakening: no more evidence for. -/
theorem pos_weaken_mono (o : Opinion) {os os' : List Opinion} (h : keep os' ≤ keep os) :
    pos (weaken o os') ≤ pos (weaken o os) :=
  pos_discount_mono o (keep_pos os').le h (keep_le_one os)

theorem neg_weaken_mono (o : Opinion) {os os' : List Opinion} (h : keep os' ≤ keep os) :
    neg (weaken o os') ≤ neg (weaken o os) :=
  neg_discount_mono o (keep_pos os').le h (keep_le_one os)

theorem pos_weaken_le (o : Opinion) (os : List Opinion) : pos (weaken o os) ≤ pos o := by
  have := pos_weaken_mono o (os := []) (os' := os) (by simpa [keep_nil] using keep_le_one os)
  simpa using this

theorem neg_weaken_le (o : Opinion) (os : List Opinion) : neg (weaken o os) ≤ neg o := by
  have := neg_weaken_mono o (os := []) (os' := os) (by simpa [keep_nil] using keep_le_one os)
  simpa using this

theorem neg_weaken_of_supports (o : Opinion) (os : List Opinion) (h : o.disbelief = 0) :
    neg (weaken o os) = 0 := by simp [neg, h]

@[simp] theorem pos_against (o : Opinion) : pos o.against = 0 := by simp [pos]

/-- A stronger contradiction is more evidence against. -/
theorem neg_against_mono {x y : Opinion} (h : x.belief ≤ y.belief) : neg x.against ≤ neg y.against := by
  have hx := x.belief_lt_one
  have hy := y.belief_lt_one
  simp only [neg, against_disbelief, against_uncertainty]
  rw [div_le_div_iff₀ (by linarith) (by linarith)]
  nlinarith

theorem sum_map_le {α : Type} (l : List α) (f g : α → ℚ) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact add_le_add (h x (by simp)) (ih fun z hz => h z (by simp [hz]))

theorem sum_map_nonneg {α : Type} (l : List α) (f : α → ℚ) (h : ∀ x ∈ l, 0 ≤ f x) :
    0 ≤ (l.map f).sum := by
  have := sum_map_le l (fun _ => 0) f h
  simpa using this

theorem pos_foldl_fuse {α : Type} (f : α → Opinion) (l : List α) (o : Opinion) :
    pos (l.foldl (fun acc x => acc.fuse (f x)) o) = pos o + (l.map fun x => pos (f x)).sum := by
  induction l generalizing o with
  | nil => simp
  | cons x l ih => simp only [List.foldl_cons, ih, pos_fuse, List.map_cons, List.sum_cons]; ring

theorem neg_foldl_fuse {α : Type} (f : α → Opinion) (l : List α) (o : Opinion) :
    neg (l.foldl (fun acc x => acc.fuse (f x)) o) = neg o + (l.map fun x => neg (f x)).sum := by
  induction l generalizing o with
  | nil => simp
  | cons x l ih => simp only [List.foldl_cons, ih, neg_fuse, List.map_cons, List.sum_cons]; ring

theorem foldl_fuse_congr {α : Type} {f g : α → Opinion} {l : List α} (h : ∀ x ∈ l, f x = g x)
    (o : Opinion) :
    l.foldl (fun acc x => acc.fuse (f x)) o = l.foldl (fun acc x => acc.fuse (g x)) o := by
  induction l generalizing o with
  | nil => rfl
  | cons x l ih =>
    simp only [List.foldl_cons, h x (by simp)]
    exact ih (fun z hz => h z (by simp [hz])) _

theorem foldl_fuse_vacuous {α : Type} {f : α → Opinion} {l : List α} (h : ∀ x ∈ l, f x = .vacuous)
    (o : Opinion) : l.foldl (fun acc x => acc.fuse (f x)) o = o := by
  induction l generalizing o with
  | nil => rfl
  | cons x l ih =>
    simp only [List.foldl_cons, h x (by simp), Opinion.fuse_vacuous]
    exact ih (fun z hz => h z (by simp [hz])) _

theorem keep_append (os os' : List Opinion) : keep (os ++ os') = keep os * keep os' := by
  simp [keep]

/-- More attackers keep no more. -/
theorem keep_append_le (os os' : List Opinion) : keep (os ++ os') ≤ keep os := by
  rw [keep_append]; exact mul_le_of_le_one_right (keep_pos os).le (keep_le_one os')

/-- The order of the attackers does not matter. -/
theorem keep_perm {os os' : List Opinion} (h : os.Perm os') : keep os = keep os' :=
  (h.map _).prod_eq

/-- An opinion is fixed by its two evidence counts. This is why nothing in the evaluator depends on
the order in which opinions are fused. -/
theorem ext_of_pos_neg {x y : Opinion} (hp : pos x = pos y) (hn : neg x = neg y) : x = y := by
  have hx := x.uncertainty_pos.ne'
  have hy := y.uncertainty_pos.ne'
  simp only [pos, neg] at hp hn
  rw [div_eq_div_iff hx hy] at hp hn
  have hu : x.uncertainty = y.uncertainty := by
    have e : (x.belief + x.disbelief + x.uncertainty) * y.uncertainty
        = (y.belief + y.disbelief + y.uncertainty) * x.uncertainty := by
      linear_combination hp + hn
    rw [x.sum_eq_one, y.sum_eq_one] at e
    linarith
  rw [← hu] at hp hn
  ext
  · exact mul_right_cancel₀ hx hp
  · exact mul_right_cancel₀ hx hn
  · exact hu

/-- The belief an opinion would have with its disbelief struck out, `b / (1 - d)`: what the
evidence for the claim gives when nothing counts against it. Equal to the belief when there is no
disbelief. -/
def unopposed (o : Opinion) : ℚ := o.belief / (1 - o.disbelief)

theorem unopposed_of_supports {o : Opinion} (h : o.disbelief = 0) : unopposed o = o.belief := by
  simp [unopposed, h]

theorem belief_le_unopposed (o : Opinion) : o.belief ≤ unopposed o := by
  have hd : 0 < 1 - o.disbelief := by linarith [o.disbelief_lt_one]
  unfold unopposed
  rw [le_div_iff₀ hd]
  nlinarith [mul_nonneg o.belief_nonneg o.disbelief_nonneg]

/-- No more evidence for: belief no higher than the other opinion's with its disbelief struck out. -/
theorem belief_le_unopposed_of_pos {x y : Opinion} (h : pos x ≤ pos y) : x.belief ≤ unopposed y := by
  have hx := x.uncertainty_pos
  have hy := y.uncertainty_pos
  have h1 : x.belief * y.uncertainty ≤ y.belief * x.uncertainty := by
    simp only [pos] at h; rwa [div_le_div_iff₀ hx hy] at h
  have hd : 0 < 1 - y.disbelief := by linarith [y.disbelief_lt_one]
  have e : 1 - y.disbelief = y.belief + y.uncertainty := by linarith [y.sum_eq_one]
  have h2 : x.belief + x.uncertainty ≤ 1 := by linarith [x.sum_eq_one, x.disbelief_nonneg]
  unfold unopposed
  rw [le_div_iff₀ hd, e]
  nlinarith [mul_nonneg y.belief_nonneg (sub_nonneg.2 h2)]

/-- WHAT A CONTRADICTION WEIGHS. Fused in as disbelief, a contradicting statement counts against its
target for at most the evidence it has for itself, -/
theorem neg_against_le_pos (o : Opinion) : neg o.against ≤ pos o := by
  have hb : 0 < 1 - o.belief := by linarith [o.belief_lt_one]
  have e : 1 - o.belief = o.uncertainty + o.disbelief := by linarith [o.sum_eq_one]
  simp only [neg, pos, against_disbelief, against_uncertainty]
  rw [div_le_div_iff₀ hb o.uncertainty_pos, e]
  nlinarith [mul_nonneg o.belief_nonneg o.disbelief_nonneg]

/-- and for exactly that when nothing counts against it: contradicting `T` with an undisputed
statement `U` is the same as entering each of `U`'s papers on `T` as a refuting item. So doing both
counts those papers twice (`Example.contradiction_is_refuting_items`). -/
theorem neg_against_of_supports {o : Opinion} (h : o.disbelief = 0) : neg o.against = pos o := by
  have e : 1 - o.belief = o.uncertainty := by linarith [o.sum_eq_one]
  simp only [neg, pos, against_disbelief, against_uncertainty, e]

/-! ## 2. Attacks, targets, worlds -/

/-- What an attack is aimed at. Called `Aim` because `BioLean.Target` is taken (what an effect
acts on). -/
inductive Aim
  /-- Undercut: one evidence item of the statement with this id, found by PMID. When `pmid = 0`
  (non-paper evidence) the item is found by its `note` as well. -/
  | item (statement : String) (pmid : Nat) (note : String := "")
  /-- Contradiction: the whole statement with this id. -/
  | statement (id : String)
  /-- The attack with this id: "that attack does not apply". -/
  | attack (id : String)
  deriving DecidableEq, Repr

/-- An attack: a statement in its own right (claim, evidence, opinion) plus what it is aimed at. -/
structure Attack where
  id : String
  /-- The attacking statement, e.g. "the signal in that preparation comes from a contaminant". -/
  stmt : Statement
  target : Aim

/-- The statement id an aim names, if it names one. -/
def Aim.statementId : Aim → Option String
  | .item sid _ _ => some sid
  | .statement sid => some sid
  | .attack _ => none

/-- Does the aim pick out evidence item `e` of statement `s`? -/
def Aim.hitsItem (t : Aim) (s : Statement) (e : Evidence) : Bool :=
  match t with
  | .item sid pmid note => sid == s.id && pmid == e.pmid && (pmid != 0 || note == e.note)
  | _ => false

/-- Does the aim pick out statement `s` as a whole? -/
def Aim.hitsStatement (t : Aim) (s : Statement) : Bool :=
  match t with
  | .statement sid => sid == s.id
  | _ => false

/-- Does the aim pick out the attack with this id? -/
def Aim.hitsId (t : Aim) (id : String) : Bool :=
  match t with
  | .attack aid => aid == id
  | _ => false

namespace Attack

/-- Undercut one evidence item of statement `sid`. -/
def undercut (id : String) (stmt : Statement) (sid : String) (pmid : Nat) (note : String := "") : Attack :=
  ⟨id, stmt, .item sid pmid note⟩

/-- Contradict statement `sid` as a whole. -/
def contradict (id : String) (stmt : Statement) (sid : String) : Attack := ⟨id, stmt, .statement sid⟩

/-- Attack the attack `aid`: say that it does not apply. -/
def counter (id : String) (stmt : Statement) (aid : String) : Attack := ⟨id, stmt, .attack aid⟩

/-- Is the attack aimed at statement `s` (one of its items, or the whole)? -/
def aimsAt (a : Attack) (s : Statement) : Bool := a.target.statementId == some s.id

/-- Does `b` bear on the strength of `a`? It does when it is aimed at `a` itself or at `a`'s
statement. -/
def feeds (b a : Attack) : Bool := b.target.hitsId a.id || b.aimsAt a.stmt

theorem aimsAt_of_hitsItem {a : Attack} {s : Statement} {e : Evidence}
    (h : a.target.hitsItem s e = true) : a.aimsAt s = true := by
  unfold aimsAt
  cases ht : a.target <;> simp_all [Aim.hitsItem, Aim.statementId]

theorem aimsAt_of_hitsStatement {a : Attack} {s : Statement}
    (h : a.target.hitsStatement s = true) : a.aimsAt s = true := by
  unfold aimsAt
  cases ht : a.target <;> simp_all [Aim.hitsStatement, Aim.statementId]

end Attack

/-- The attacks in play, each with its current strength as an opinion. The strength is that
opinion's belief. -/
abbrev State := List (Attack × Opinion)

/-- The attacks of the state that undercut item `e` of `s`. -/
def itemAttackers (st : State) (s : Statement) (e : Evidence) : State :=
  st.filter fun p => p.1.target.hitsItem s e

/-- The attacks of the state that contradict `s` as a whole. -/
def wholeAttackers (st : State) (s : Statement) : State :=
  st.filter fun p => p.1.target.hitsStatement s

/-- The attacks of the state aimed at attack `a` itself. -/
def linkAttackers (st : State) (a : Attack) : State :=
  st.filter fun p => p.1.target.hitsId a.id

/-- UNDERCUT. One evidence item after its attackers: the item's opinion discounted by the product
of `1 - strength`. Support is removed; no disbelief is added. -/
def itemOpinion [EvidenceModel] (st : State) (s : Statement) (e : Evidence) : Opinion :=
  weaken e.opinion ((itemAttackers st s e).map (·.2))

/-- The effective opinion of `s` in `y`, given the strength of every attack. The published items
are fused as in `Statement.opinionAt`, each one undercut first. Then CONTRADICTION: every attack on
the whole statement is fused in as disbelief, `Opinion.against` of the attack's strength, exactly as
`Rivalry` does with a rival. -/
def effOn [EvidenceModel] (st : State) (y : Nat) (s : Statement) : Opinion :=
  (wholeAttackers st s).foldl (fun acc p => acc.fuse p.2.against)
    ((s.asOf y).distinctEvidence.foldl (fun acc e => acc.fuse (itemOpinion st s e)) .vacuous)

/-- The strength of attack `a` in `y`, as an opinion, given the strength of every attack: the
effective opinion of its statement, discounted by the attacks aimed at `a` itself. -/
def attackOpinion [EvidenceModel] (st : State) (y : Nat) (a : Attack) : Opinion :=
  weaken (effOn st y a.stmt) ((linkAttackers st a).map (·.2))

/-- Statements, the attacks between them, and (optionally) groups of rivals. A statement used only
as an attacker need not be listed in `statements`. -/
structure World where
  statements : List Statement
  attacks : List Attack := []
  rivalries : List Rivalry := []

namespace World

/-- One round: every attack's strength recomputed from the strengths in `st`. -/
def step [EvidenceModel] (w : World) (y : Nat) (st : State) : State :=
  w.attacks.map fun a => (a, attackOpinion st y a)

/-- Round `n` of the evaluation in year `y`. Round 0 is the un-attacked state: every attack has
strength 0. Each later round recomputes every attack's strength from the round before. -/
def state [EvidenceModel] (w : World) (y : Nat) : Nat → State
  | 0 => w.attacks.map fun a => (a, .vacuous)
  | n + 1 => w.step y (w.state y n)

/-- The strength of attack `a` at round `n`, as an opinion. -/
def strength [EvidenceModel] (w : World) (y : Nat) : Nat → Attack → Opinion
  | 0, _ => .vacuous
  | n + 1, a => attackOpinion (w.state y n) y a

/-- The default number of rounds: one more than the number of attacks. An acyclic world has
stopped changing by then (`state_of_layered`). -/
def depth (w : World) : Nat := w.attacks.length + 1

/-- The effective opinion of `s` in `y` after `n` rounds. -/
def opinionAtN [EvidenceModel] (w : World) (n y : Nat) (s : Statement) : Opinion :=
  effOn (w.state y n) y s

/-- The effective opinion of `s` in `y`: `Statement.opinionAt`, with the attacks counted. -/
def opinionAt [EvidenceModel] (w : World) (y : Nat) (s : Statement) : Opinion :=
  w.opinionAtN w.depth y s

/-- The world with one more attack. -/
def add (w : World) (c : Attack) : World := { w with attacks := w.attacks ++ [c] }

/-- Do the undercuts in the world hit only supporting items of `s`? Decidable; the hypothesis of
the "never above the un-attacked value" theorems. -/
def spares (w : World) (s : Statement) : Bool :=
  s.evidence.all fun e => decide (e.polarity = .supports) || w.attacks.all fun a => !a.target.hitsItem s e

/-- Do the undercuts in the world hit only supporting items of every attacking statement? Decidable;
the hypothesis under which a stronger attacker never makes any attack stronger, which is what the
bracket on cyclic worlds (`opinionAtN_between`) rests on. -/
def sparesAttackers (w : World) : Bool := w.attacks.all fun a => w.spares a.stmt

end World

/-! ## 3. Theorems -/

/-- Each attack with its strength under `τ`. Every round of `World.state` has this shape. -/
def tag (l : List Attack) (τ : Attack → Opinion) : State := l.map fun a => (a, τ a)

@[simp] theorem tag_map_fst (l : List Attack) (τ : Attack → Opinion) : (tag l τ).map (·.1) = l := by
  simp [tag, Function.comp_def]

theorem World.state_eq_tag [EvidenceModel] (w : World) (y n : Nat) :
    w.state y n = tag w.attacks (w.strength y n) := by
  cases n <;> rfl

theorem mem_distinctEvidence {s : Statement} {e : Evidence} (h : e ∈ s.distinctEvidence) :
    e ∈ s.evidence := by
  have key : ∀ (l acc : List Evidence),
      e ∈ l.foldl (fun acc e =>
          if e.pmid != 0 && acc.any (fun a => a.pmid == e.pmid && a.polarity == e.polarity) then acc
          else acc ++ [e]) acc →
        e ∈ acc ∨ e ∈ l := by
    intro l
    induction l with
    | nil => intro acc h; exact Or.inl h
    | cons x l ih =>
      intro acc h
      simp only [List.foldl_cons] at h
      rcases ih _ h with h' | h'
      · split at h'
        · exact Or.inl h'
        · rcases List.mem_append.1 h' with h'' | h''
          · exact Or.inl h''
          · exact Or.inr (by simp_all)
      · exact Or.inr (List.mem_cons_of_mem _ h')
  rcases key _ _ h with h' | h'
  · simp at h'
  · exact h'

theorem mem_asOf_distinct {s : Statement} {y : Nat} {e : Evidence}
    (h : e ∈ (s.asOf y).distinctEvidence) : e ∈ s.evidence :=
  (List.mem_filter.1 (mem_distinctEvidence h)).1

/-- Undercuts in the list of attacks hit only supporting items of `s`. -/
def Spares (l : List Attack) (s : Statement) : Prop :=
  ∀ e ∈ s.evidence, e.polarity = .refutes → ∀ a ∈ l, a.target.hitsItem s e = false

theorem World.spares_iff (w : World) (s : Statement) : w.spares s = true ↔ Spares w.attacks s := by
  simp only [World.spares, Spares, List.all_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    Bool.not_eq_true']
  constructor
  · intro h e he hr a ha
    rcases h e he with h' | h'
    · rw [hr] at h'; cases h'
    · exact h' a ha
  · intro h e he
    cases hp : e.polarity
    · exact Or.inl rfl
    · exact Or.inr (h e he hp)

section
variable [EvidenceModel]

theorem opinion_disbelief_of_supports {e : Evidence} (h : e.polarity = .supports) :
    e.opinion.disbelief = 0 := by
  simp [Evidence.opinion, Opinion.ofReliability, h]

theorem itemOpinion_of_nil {st : State} {s : Statement} {e : Evidence}
    (h : itemAttackers st s e = []) : itemOpinion st s e = e.opinion := by
  simp [itemOpinion, h]

omit [EvidenceModel] in
theorem itemAttackers_eq_nil {st : State} {s : Statement} {e : Evidence}
    (h : ∀ a ∈ st.map (·.1), a.target.hitsItem s e = false) : itemAttackers st s e = [] := by
  simp only [itemAttackers, List.filter_eq_nil_iff]
  intro p hp
  simpa using h p.1 (List.mem_map_of_mem hp)

theorem pos_effOn (st : State) (y : Nat) (s : Statement) :
    pos (effOn st y s) = ((s.asOf y).distinctEvidence.map fun e => pos (itemOpinion st s e)).sum := by
  simp [effOn, pos_foldl_fuse]

theorem neg_effOn (st : State) (y : Nat) (s : Statement) :
    neg (effOn st y s) = ((s.asOf y).distinctEvidence.map fun e => neg (itemOpinion st s e)).sum
      + ((wholeAttackers st s).map fun p => neg p.2.against).sum := by
  simp [effOn, neg_foldl_fuse]

/-- The comparison every monotonicity result goes through: no item gains evidence for, no item
loses evidence against, and the contradictions are no weaker, so belief is no higher. -/
theorem effOn_belief_le {st st' : State} {y : Nat} {s : Statement}
    (hp : ∀ e ∈ (s.asOf y).distinctEvidence, pos (itemOpinion st' s e) ≤ pos (itemOpinion st s e))
    (hn : ∀ e ∈ (s.asOf y).distinctEvidence, neg (itemOpinion st s e) ≤ neg (itemOpinion st' s e))
    (hw : ((wholeAttackers st s).map fun p => neg p.2.against).sum
      ≤ ((wholeAttackers st' s).map fun p => neg p.2.against).sum) :
    (effOn st' y s).belief ≤ (effOn st y s).belief := by
  apply belief_le_of_pos_neg
  · rw [pos_effOn, pos_effOn]; exact sum_map_le _ _ _ hp
  · rw [neg_effOn, neg_effOn]; exact add_le_add (sum_map_le _ _ _ hn) hw

/-- GRADED, one round. If every attack aimed at `s` has strength 0, `s` is exactly as its own
evidence leaves it. -/
theorem effOn_of_zero {st : State} (y : Nat) {s : Statement}
    (h : ∀ p ∈ st, p.1.aimsAt s = true → p.2.belief = 0) : effOn st y s = s.opinionAt y := by
  have hw : ∀ p ∈ wholeAttackers st s, p.2.against = .vacuous := by
    intro p hp
    have hp' := List.mem_filter.1 hp
    exact against_of_zero (h p hp'.1 (Attack.aimsAt_of_hitsStatement hp'.2))
  have hi : ∀ e ∈ (s.asOf y).distinctEvidence, itemOpinion st s e = e.opinion := by
    intro e _
    apply weaken_of_keep_one
    apply keep_eq_one
    intro o ho
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 ho
    have hp' := List.mem_filter.1 hp
    exact h p hp'.1 (Attack.aimsAt_of_hitsItem hp'.2)
  unfold effOn
  rw [foldl_fuse_vacuous hw, foldl_fuse_congr hi]
  rfl

/-- CONSERVATIVE, one round: with no attacks in play the effective opinion is `Statement.opinionAt`. -/
theorem effOn_nil (y : Nat) (s : Statement) : effOn [] y s = s.opinionAt y :=
  effOn_of_zero y (by simp)

/-- NEVER ABOVE, one round. Whatever the strengths, if the undercuts hit only supporting items of
`s`, the effective belief is at most the belief from `s`'s own evidence. Contradictions need no
hypothesis: they only add disbelief. -/
theorem effOn_belief_le_opinionAt (st : State) (y : Nat) {s : Statement}
    (h : Spares (st.map (·.1)) s) : (effOn st y s).belief ≤ (s.opinionAt y).belief := by
  rw [← effOn_nil y s]
  apply effOn_belief_le
  · intro e _
    rw [itemOpinion_of_nil (st := []) rfl]
    exact pos_weaken_le _ _
  · intro e he
    cases hp : e.polarity
    · rw [itemOpinion_of_nil (st := []) rfl, show neg e.opinion = 0 by
        simp [neg, opinion_disbelief_of_supports hp]]
      exact neg_nonneg _
    · rw [itemOpinion_of_nil (st := []) rfl,
        itemOpinion_of_nil (itemAttackers_eq_nil (h e (mem_asOf_distinct he) hp))]
  · simpa [wholeAttackers] using sum_map_nonneg _ _ fun p _ => neg_nonneg p.2.against

omit [EvidenceModel] in
theorem keep_map_anti (l : List Attack) (τ τ' : Attack → Opinion)
    (h : ∀ a ∈ l, (τ a).belief ≤ (τ' a).belief) : keep (l.map τ') ≤ keep (l.map τ) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, keep_cons]
    exact mul_le_mul (by linarith [h a (by simp)]) (ih fun b hb => h b (by simp [hb]))
      (keep_pos _).le (by linarith [(τ a).belief_lt_one])

omit [EvidenceModel] in
theorem itemAttackers_tag (l : List Attack) (τ : Attack → Opinion) (s : Statement) (e : Evidence) :
    (itemAttackers (tag l τ) s e).map (·.2) = (l.filter fun a => a.target.hitsItem s e).map τ := by
  simp [itemAttackers, tag, List.filter_map, Function.comp_def]

omit [EvidenceModel] in
theorem wholeAttackers_tag (l : List Attack) (τ : Attack → Opinion) (s : Statement) :
    wholeAttackers (tag l τ) s = tag (l.filter fun a => a.target.hitsStatement s) τ := by
  simp [wholeAttackers, tag, List.filter_map, Function.comp_def]

omit [EvidenceModel] in
theorem linkAttackers_tag (l : List Attack) (τ : Attack → Opinion) (a : Attack) :
    (linkAttackers (tag l τ) a).map (·.2) = (l.filter fun b => b.target.hitsId a.id).map τ := by
  simp [linkAttackers, tag, List.filter_map, Function.comp_def]

/-- REINSTATEMENT, one round. Take two assignments of strengths to the same attacks. If every
attack aimed at `s` is at least as strong under `τ'` as under `τ`, then `s` is believed no more
under `τ'`. Read right to left: weaken the attackers of `s` (which is what an attack on an attacker
does) and the belief in `s` does not fall. Needs the undercuts to hit only supporting items. -/
theorem effOn_tag_anti (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat) {s : Statement}
    (hs : Spares l s) (h : ∀ a ∈ l, a.aimsAt s = true → (τ a).belief ≤ (τ' a).belief) :
    (effOn (tag l τ') y s).belief ≤ (effOn (tag l τ) y s).belief := by
  have hk : ∀ e, keep ((itemAttackers (tag l τ') s e).map (·.2))
      ≤ keep ((itemAttackers (tag l τ) s e).map (·.2)) := by
    intro e
    rw [itemAttackers_tag, itemAttackers_tag]
    apply keep_map_anti
    intro a ha
    have ha' := List.mem_filter.1 ha
    exact h a ha'.1 (Attack.aimsAt_of_hitsItem ha'.2)
  apply effOn_belief_le
  · intro e _
    exact pos_weaken_mono _ (hk e)
  · intro e he
    cases hp : e.polarity
    · simp [itemOpinion, neg_weaken_of_supports _ _ (opinion_disbelief_of_supports hp)]
    · have hnil : ∀ τ, itemAttackers (tag l τ) s e = [] := fun τ =>
        itemAttackers_eq_nil (by simpa using hs e (mem_asOf_distinct he) hp)
      rw [itemOpinion_of_nil (hnil τ), itemOpinion_of_nil (hnil τ')]
  · rw [wholeAttackers_tag, wholeAttackers_tag]
    simp only [tag, List.map_map, Function.comp_def]
    apply sum_map_le
    intro a ha
    have ha' := List.mem_filter.1 ha
    exact neg_against_mono (h a ha'.1 (Attack.aimsAt_of_hitsStatement ha'.2))


/-- The strengths enter `effOn` only through the attacks aimed at `s`. -/
theorem effOn_congr (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat) (s : Statement)
    (h : ∀ a ∈ l, a.aimsAt s = true → τ a = τ' a) : effOn (tag l τ) y s = effOn (tag l τ') y s := by
  have hi : ∀ e, itemOpinion (tag l τ) s e = itemOpinion (tag l τ') s e := by
    intro e
    unfold itemOpinion
    rw [itemAttackers_tag, itemAttackers_tag]
    congr 1
    apply List.map_congr_left
    intro a ha
    have ha' := List.mem_filter.1 ha
    exact h a ha'.1 (Attack.aimsAt_of_hitsItem ha'.2)
  have hw : wholeAttackers (tag l τ) s = wholeAttackers (tag l τ') s := by
    rw [wholeAttackers_tag, wholeAttackers_tag]
    unfold tag
    apply List.map_congr_left
    intro a ha
    have ha' := List.mem_filter.1 ha
    rw [h a ha'.1 (Attack.aimsAt_of_hitsStatement ha'.2)]
  unfold effOn
  rw [hw, foldl_fuse_congr (fun e _ => hi e)]

/-- The strengths enter an attack's own strength only through the attacks that feed it. -/
theorem attackOpinion_congr (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat) (a : Attack)
    (h : ∀ b ∈ l, b.feeds a = true → τ b = τ' b) :
    attackOpinion (tag l τ) y a = attackOpinion (tag l τ') y a := by
  unfold attackOpinion
  rw [linkAttackers_tag, linkAttackers_tag,
    effOn_congr l τ τ' y a.stmt (fun b hb hs => h b hb (by simp [Attack.feeds, hs]))]
  congr 1
  apply List.map_congr_left
  intro b hb
  have hb' := List.mem_filter.1 hb
  exact h b hb'.1 (by simp [Attack.feeds, hb'.2])

/-- Attacks not aimed at `s` can be dropped from the state without changing `s`. -/
theorem effOn_append_of_not_aimed (st₁ st₂ : State) (y : Nat) (s : Statement)
    (h : ∀ p ∈ st₂, p.1.aimsAt s = false) : effOn (st₁ ++ st₂) y s = effOn st₁ y s := by
  have hi : ∀ e, itemAttackers (st₁ ++ st₂) s e = itemAttackers st₁ s e := by
    intro e
    have : st₂.filter (fun p => p.1.target.hitsItem s e) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := Attack.aimsAt_of_hitsItem hh; rw [h p hp] at this; cases this
    simp [itemAttackers, List.filter_append, this]
  have hw : wholeAttackers (st₁ ++ st₂) s = wholeAttackers st₁ s := by
    have : st₂.filter (fun p => p.1.target.hitsStatement s) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := Attack.aimsAt_of_hitsStatement hh; rw [h p hp] at this; cases this
    simp [wholeAttackers, List.filter_append, this]
  simp only [effOn, itemOpinion, hi, hw]

omit [EvidenceModel] in
theorem Spares.of_append_left {l l' : List Attack} {s : Statement} (h : Spares (l ++ l') s) :
    Spares l s := fun e he hr a ha => h e he hr a (List.mem_append_left _ ha)

/-- REINSTATEMENT, one round, for an attack's own strength. If every attack that feeds `a` is at
least as strong under `τ'` as under `τ`, then `a` is no stronger under `τ'`. Needs the undercuts to
hit only supporting items of `a`'s statement. -/
theorem attackOpinion_tag_anti (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat) {a : Attack}
    (hs : Spares l a.stmt) (h : ∀ b ∈ l, b.feeds a = true → (τ b).belief ≤ (τ' b).belief) :
    (attackOpinion (tag l τ') y a).belief ≤ (attackOpinion (tag l τ) y a).belief := by
  simp only [attackOpinion, weaken_belief]
  rw [linkAttackers_tag, linkAttackers_tag]
  apply mul_le_mul
  · apply keep_map_anti
    intro b hb
    have hb' := List.mem_filter.1 hb
    exact h b hb'.1 (by simp [Attack.feeds, hb'.2])
  · exact effOn_tag_anti l τ τ' y hs fun b hb hbs => h b hb (by simp [Attack.feeds, hbs])
  · exact (effOn _ y a.stmt).belief_nonneg
  · exact (keep_pos _).le

/-- More attacks in play: belief no higher. Needs the undercuts to hit only supporting items. -/
theorem effOn_append_belief_le (st₁ st₂ : State) (y : Nat) {s : Statement}
    (hs : Spares ((st₁ ++ st₂).map (·.1)) s) :
    (effOn (st₁ ++ st₂) y s).belief ≤ (effOn st₁ y s).belief := by
  apply effOn_belief_le
  · intro e _
    unfold itemOpinion
    apply pos_weaken_mono
    simp only [itemAttackers, List.filter_append, List.map_append]
    exact keep_append_le _ _
  · intro e he
    cases hp : e.polarity
    · simp [itemOpinion, neg_weaken_of_supports _ _ (opinion_disbelief_of_supports hp)]
    · have hnil : itemAttackers (st₁ ++ st₂) s e = [] :=
        itemAttackers_eq_nil (hs e (mem_asOf_distinct he) hp)
      have hnil₁ : itemAttackers st₁ s e = [] :=
        itemAttackers_eq_nil fun a ha => hs e (mem_asOf_distinct he) hp a
          (by rw [List.map_append]; exact List.mem_append_left _ ha)
      rw [itemOpinion_of_nil hnil, itemOpinion_of_nil hnil₁]
  · simp only [wholeAttackers, List.filter_append, List.map_append, List.sum_append]
    exact le_add_of_nonneg_right (sum_map_nonneg _ _ fun p _ => neg_nonneg p.2.against)

/-- More attacks in play: no attack is stronger. -/
theorem attackOpinion_append_belief_le (st₁ st₂ : State) (y : Nat) {a : Attack}
    (hs : Spares ((st₁ ++ st₂).map (·.1)) a.stmt) :
    (attackOpinion (st₁ ++ st₂) y a).belief ≤ (attackOpinion st₁ y a).belief := by
  have hk : keep ((linkAttackers (st₁ ++ st₂) a).map (·.2)) ≤ keep ((linkAttackers st₁ a).map (·.2)) := by
    simp only [linkAttackers, List.filter_append, List.map_append]
    exact keep_append_le _ _
  simp only [attackOpinion, weaken_belief]
  exact mul_le_mul hk (effOn_append_belief_le st₁ st₂ y hs) (effOn _ y a.stmt).belief_nonneg
    (keep_pos _).le

/-- Attacks that do not feed `a` can be dropped from the state without changing `a`'s strength. -/
theorem attackOpinion_append_of_not_feeds (st₁ st₂ : State) (y : Nat) (a : Attack)
    (h : ∀ p ∈ st₂, p.1.feeds a = false) : attackOpinion (st₁ ++ st₂) y a = attackOpinion st₁ y a := by
  have hl : linkAttackers (st₁ ++ st₂) a = linkAttackers st₁ a := by
    have : st₂.filter (fun p => p.1.target.hitsId a.id) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := h p hp; simp [Attack.feeds, hh] at this
    simp [linkAttackers, List.filter_append, this]
  have he : effOn (st₁ ++ st₂) y a.stmt = effOn st₁ y a.stmt :=
    effOn_append_of_not_aimed _ _ _ _ fun p hp => by
      have := h p hp
      simp only [Attack.feeds, Bool.or_eq_false_iff] at this
      exact this.2
  simp only [attackOpinion, hl, he]

/-- ORDER, one round. The effective opinion does not depend on the order of the attacks. -/
theorem effOn_perm {st st' : State} (h : st.Perm st') (y : Nat) (s : Statement) :
    effOn st y s = effOn st' y s := by
  have hi : ∀ e, itemOpinion st s e = itemOpinion st' s e := fun e =>
    weaken_congr (keep_perm ((h.filter _).map _))
  apply ext_of_pos_neg
  · simp only [pos_effOn, hi]
  · simp only [neg_effOn, hi]
    congr 1
    exact ((h.filter _).map _).sum_eq

/-- ORDER, one round, for an attack's own strength. -/
theorem attackOpinion_perm {st st' : State} (h : st.Perm st') (y : Nat) (a : Attack) :
    attackOpinion st y a = attackOpinion st' y a := by
  unfold attackOpinion
  rw [effOn_perm h]
  exact weaken_congr (keep_perm ((h.filter _).map _))

/-- NEVER ABOVE, with no hypothesis, as a count: no assignment of strengths gives a statement more
evidence for than its own items carry. -/
theorem pos_effOn_le (st : State) (y : Nat) (s : Statement) :
    pos (effOn st y s) ≤ pos (s.opinionAt y) := by
  rw [← effOn_nil y s, pos_effOn, pos_effOn]
  apply sum_map_le
  intro e _
  rw [itemOpinion_of_nil (st := []) rfl]
  exact pos_weaken_le _ _

/-- NEVER ABOVE, with no hypothesis, one round. Whatever the strengths and whatever they are aimed
at, the effective belief is at most the belief the statement's own evidence would give with every
refutation struck out (`unopposed`). -/
theorem effOn_belief_le_unopposed (st : State) (y : Nat) (s : Statement) :
    (effOn st y s).belief ≤ unopposed (s.opinionAt y) :=
  belief_le_unopposed_of_pos (pos_effOn_le st y s)

/-- Does the attack have any strength? -/
def live (p : Attack × Opinion) : Bool := decide (p.2.belief ≠ 0)

omit [EvidenceModel] in
theorem keep_filter_live (l : State) : keep ((l.filter live).map (·.2)) = keep (l.map (·.2)) := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    by_cases h : p.2.belief = 0
    · have hl : ¬ live p = true := by simp [live, h]
      rw [List.filter_cons_of_neg hl, List.map_cons, keep_cons, ih, h]; ring
    · have hl : live p = true := by simp [live, h]
      rw [List.filter_cons_of_pos hl, List.map_cons, List.map_cons, keep_cons, keep_cons, ih]

omit [EvidenceModel] in
theorem foldl_against_filter_live (l : State) (o : Opinion) :
    (l.filter live).foldl (fun acc p => acc.fuse p.2.against) o
      = l.foldl (fun acc p => acc.fuse p.2.against) o := by
  induction l generalizing o with
  | nil => rfl
  | cons p l ih =>
    by_cases h : p.2.belief = 0
    · have hl : ¬ live p = true := by simp [live, h]
      rw [List.filter_cons_of_neg hl, List.foldl_cons, against_of_zero h, Opinion.fuse_vacuous, ih]
    · have hl : live p = true := by simp [live, h]
      rw [List.filter_cons_of_pos hl, List.foldl_cons, List.foldl_cons, ih]

/-- GRADED, one round, in full. Every attack of strength 0 can be deleted from the state, whatever
it is aimed at and whatever else is in play, and no statement's effective opinion changes. -/
theorem effOn_drop_zero (st : State) (y : Nat) (s : Statement) :
    effOn (st.filter live) y s = effOn st y s := by
  have hi : ∀ e, itemOpinion (st.filter live) s e = itemOpinion st s e := by
    intro e
    have hc : itemAttackers (st.filter live) s e = (itemAttackers st s e).filter live := by
      simp only [itemAttackers, List.filter_filter, Bool.and_comm]
    unfold itemOpinion
    apply weaken_congr
    rw [hc, keep_filter_live]
  have hw : wholeAttackers (st.filter live) s = (wholeAttackers st s).filter live := by
    simp only [wholeAttackers, List.filter_filter, Bool.and_comm]
  unfold effOn
  rw [hw, foldl_against_filter_live, foldl_fuse_congr (fun e _ => hi e)]

/-- An attack that nothing feeds is as strong as its statement's own evidence makes it. -/
theorem attackOpinion_unfed {st : State} (y : Nat) {a : Attack}
    (h : ∀ p ∈ st, p.1.feeds a = false) : attackOpinion st y a = a.stmt.opinionAt y := by
  have hl : linkAttackers st a = [] :=
    List.filter_eq_nil_iff.2 fun p hp hh => by
      have := h p hp; simp [Attack.feeds, hh] at this
  have he : effOn st y a.stmt = a.stmt.opinionAt y :=
    effOn_of_zero y fun p hp hs => by
      have := h p hp; simp [Attack.feeds, hs] at this
  simp [attackOpinion, hl, he]

/-- The effective opinion reads the year only through the evidence published by then. -/
theorem effOn_year_congr (st : State) {y y' : Nat} {s : Statement} (h : s.asOf y = s.asOf y') :
    effOn st y s = effOn st y' s := by
  unfold effOn; rw [h]

omit [EvidenceModel] in
/-- SURVIVES (`Opinion.belief_le_fuse_of_supports`). A supporting item, however far it has been
undercut, still never lowers the belief of the statement it is fused into. -/
theorem belief_le_fuse_weakened_support (x y : Opinion) (os : List Opinion) (hy : y.disbelief = 0) :
    x.belief ≤ (x.fuse (weaken y os)).belief :=
  Opinion.belief_le_fuse_of_supports x _ (by simp [hy])

namespace World

theorem mem_state {w : World} {y n : Nat} {p : Attack × Opinion} (h : p ∈ w.state y n) :
    p.1 ∈ w.attacks ∧ p.2 = w.strength y n p.1 := by
  rw [state_eq_tag] at h
  obtain ⟨a, ha, rfl⟩ := List.mem_map.1 h
  exact ⟨ha, rfl⟩

theorem state_map_fst (w : World) (y n : Nat) : (w.state y n).map (·.1) = w.attacks := by
  rw [state_eq_tag, tag_map_fst]

/-- GRADED. If every attack aimed at `s` has strength 0, `s` is unchanged. -/
theorem opinionAtN_of_strength_zero (w : World) (n y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = true → (w.strength y n a).belief = 0) :
    w.opinionAtN n y s = s.opinionAt y := by
  apply effOn_of_zero
  intro p hp hs
  obtain ⟨ha, he⟩ := mem_state hp
  rw [he]; exact h _ ha hs

/-- CONSERVATIVE. With no attacks the effective opinion is `Statement.opinionAt`, at every depth. -/
theorem opinionAtN_of_no_attacks (w : World) (n y : Nat) (s : Statement) (h : w.attacks = []) :
    w.opinionAtN n y s = s.opinionAt y :=
  opinionAtN_of_strength_zero w n y s (by simp [h])

/-- CONSERVATIVE, at the default depth. -/
theorem opinionAt_of_no_attacks (w : World) (y : Nat) (s : Statement) (h : w.attacks = []) :
    w.opinionAt y s = s.opinionAt y :=
  opinionAtN_of_no_attacks w _ y s h

/-- CONSERVATIVE, per statement: a statement nothing is aimed at is unchanged, whatever else the
world holds. -/
theorem opinionAtN_of_not_aimed (w : World) (n y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = false) : w.opinionAtN n y s = s.opinionAt y :=
  opinionAtN_of_strength_zero w n y s fun a ha hs => by rw [h a ha] at hs; cases hs

/-- NEVER ABOVE. If the undercuts in the world hit only supporting items of `s`, the effective
belief in `s` never exceeds the belief from its own evidence: in any year, at any depth, however
many attacks, counter-attacks and cycles the world has. So no chain of attacks on attackers can lift
a statement above its un-attacked value. -/
theorem opinionAtN_belief_le (w : World) (n y : Nat) (s : Statement) (h : w.spares s = true) :
    (w.opinionAtN n y s).belief ≤ (s.opinionAt y).belief := by
  apply effOn_belief_le_opinionAt
  rw [state_map_fst]; exact (spares_iff w s).1 h

theorem opinionAt_belief_le (w : World) (y : Nat) (s : Statement) (h : w.spares s = true) :
    (w.opinionAt y s).belief ≤ (s.opinionAt y).belief :=
  opinionAtN_belief_le w _ y s h

/-- NEVER ABOVE, with no hypothesis. In any world, year and depth the effective belief in `s` is at
most what its own evidence would give with every refutation struck out. When `s` has no refuting
item that bound is its un-attacked belief; when it has, undercutting a refutation can lift `s` above
its un-attacked belief (`Example.refutation_undercut`) but never above this. -/
theorem opinionAtN_belief_le_unopposed (w : World) (n y : Nat) (s : Statement) :
    (w.opinionAtN n y s).belief ≤ unopposed (s.opinionAt y) :=
  effOn_belief_le_unopposed _ y s

theorem opinionAt_belief_le_unopposed (w : World) (y : Nat) (s : Statement) :
    (w.opinionAt y s).belief ≤ unopposed (s.opinionAt y) :=
  opinionAtN_belief_le_unopposed w _ y s

/-- ORDER. Every round of a world is, up to order, the round of the same attacks listed in another
order. -/
theorem state_perm {w w' : World} (h : w.attacks.Perm w'.attacks) (y n : Nat) :
    (w.state y n).Perm (w'.state y n) := by
  induction n with
  | zero => exact h.map _
  | succ n ih =>
    have hf : (fun a => (a, attackOpinion (w.state y n) y a))
        = fun a => (a, attackOpinion (w'.state y n) y a) :=
      funext fun a => by rw [attackOpinion_perm ih]
    show (w.attacks.map fun a => (a, attackOpinion (w.state y n) y a)).Perm
      (w'.attacks.map fun a => (a, attackOpinion (w'.state y n) y a))
    rw [hf]; exact h.map _

/-- ORDER INDEPENDENCE. Two worlds with the same attacks in any order give every statement the same
effective opinion, in every year and at every depth. The lists `statements` and `rivalries` are not
read by the evaluator at all, so their order and content cannot matter either. -/
theorem opinionAtN_perm {w w' : World} (h : w.attacks.Perm w'.attacks) (n y : Nat) (s : Statement) :
    w.opinionAtN n y s = w'.opinionAtN n y s :=
  effOn_perm (state_perm h y n) y s

theorem opinionAt_perm {w w' : World} (h : w.attacks.Perm w'.attacks) (y : Nat) (s : Statement) :
    w.opinionAt y s = w'.opinionAt y s := by
  unfold opinionAt depth
  rw [h.length_eq]; exact opinionAtN_perm h _ y s

/-- TIMING, for one attack. An attack whose evidence is all later than `y` has strength 0 in `y`,
at every depth and whatever is aimed at it. -/
theorem strength_of_unpublished (w : World) (y n : Nat) (a : Attack)
    (h : ∀ e ∈ a.stmt.evidence, y < e.year) : (w.strength y n a).belief = 0 := by
  cases n with
  | zero => rfl
  | succ n =>
    have hev : (a.stmt.asOf y).evidence = [] := by
      simp only [Statement.asOf, List.filter_eq_nil_iff, decide_eq_true_eq]
      intro e he; have := h e he; omega
    have hnil : (a.stmt.asOf y).distinctEvidence = [] := by
      simp [Statement.distinctEvidence, hev]
    have hp := pos_effOn (w.state y n) y a.stmt
    rw [hnil] at hp
    simp only [pos, List.map_nil, List.sum_nil, div_eq_zero_iff] at hp
    have hb : (effOn (w.state y n) y a.stmt).belief = 0 := by
      rcases hp with hp | hp
      · exact hp
      · exact absurd hp (effOn (w.state y n) y a.stmt).uncertainty_pos.ne'
    show (attackOpinion (w.state y n) y a).belief = 0
    simp [attackOpinion, hb]

/-- TIMING. Before the first evidence year of every attack aimed at `s`, `s` is unchanged. No date
is stored on an attack: this is `Statement.asOf` at work on the attacker. -/
theorem opinionAtN_before (w : World) (n y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = true → ∀ e ∈ a.stmt.evidence, y < e.year) :
    w.opinionAtN n y s = s.opinionAt y :=
  opinionAtN_of_strength_zero w n y s fun a ha hs => strength_of_unpublished w y n a (h a ha hs)

theorem opinionAt_before (w : World) (y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = true → ∀ e ∈ a.stmt.evidence, y < e.year) :
    w.opinionAt y s = s.opinionAt y :=
  opinionAtN_before w _ y s h

/-- REINSTATEMENT, in general. Give each attack that bears on `T` a side: `some true` if it works
against `T`, `some false` if it works for `T`, `none` if it does not matter. Suppose the sides are
consistent, in the world with `c` added: every attack aimed at `T` is against it, and whatever feeds
an attack is on the other side from it. Then adding an attack `c` that is not on the side against `T`
never lowers the belief in `T`: every year, every depth, any length of chain, cycles included.

The hypothesis is what fails in `Example.attacker_also_defender`: there one statement both attacks
`T` and attacks another attacker of `T`, so no consistent sides exist, and answering it lowers `T`.
`spares` is needed too (`Example.attacker_refutation_undercut`). `World.defends` decides all of this
with sides read off the graph; `reinstate_of_defends` is the form to use in a case. -/
theorem reinstate_sided (w : World) (c : Attack) (T : Statement) (side : Attack → Option Bool)
    (hc : c.aimsAt T = false) (hcs : side c ≠ some true) (hT : w.spares T = true)
    (hatt : ∀ a ∈ w.attacks, a.aimsAt T = true → side a = some true)
    (hside : ∀ a ∈ w.attacks, ∀ σ, side a = some σ → (w.add c).spares a.stmt = true ∧
      ∀ b ∈ (w.add c).attacks, b.feeds a = true → side b = some (!σ))
    (n y : Nat) : (w.opinionAtN n y T).belief ≤ ((w.add c).opinionAtN n y T).belief := by
  have happ : ∀ m, (w.add c).state y m
      = tag w.attacks ((w.add c).strength y m) ++ tag [c] ((w.add c).strength y m) := by
    intro m; rw [state_eq_tag]; simp [tag, add]
  have hsp : ∀ a ∈ w.attacks, ∀ σ, side a = some σ → Spares (w.attacks ++ [c]) a.stmt :=
    fun a ha σ hσ => (spares_iff (w.add c) a.stmt).1 (hside a ha σ hσ).1
  have hmem : ∀ b ∈ w.attacks, b ∈ (w.add c).attacks := fun b hb => by simp [add, hb]
  have key : ∀ m, ∀ a ∈ w.attacks,
      (side a = some true → ((w.add c).strength y m a).belief ≤ (w.strength y m a).belief) ∧
      (side a = some false → (w.strength y m a).belief ≤ ((w.add c).strength y m a).belief) := by
    intro m
    induction m with
    | zero => intro a _; exact ⟨fun _ => le_rfl, fun _ => le_rfl⟩
    | succ m ih =>
      intro a ha
      constructor
      · intro hσ
        have hs := hsp a ha true hσ
        show (attackOpinion ((w.add c).state y m) y a).belief ≤ (attackOpinion (w.state y m) y a).belief
        rw [happ, state_eq_tag]
        refine (attackOpinion_append_belief_le _ _ y
          (by rw [List.map_append, tag_map_fst, tag_map_fst]; exact hs)).trans ?_
        apply attackOpinion_tag_anti _ _ _ _ hs.of_append_left
        intro b hb hf
        exact (ih b hb).2 (by simpa using (hside a ha true hσ).2 b (hmem b hb) hf)
      · intro hσ
        have hcf : c.feeds a = false := by
          cases hcf : c.feeds a
          · rfl
          · exact absurd (by simpa using (hside a ha false hσ).2 c (by simp [add]) hcf) hcs
        show (attackOpinion (w.state y m) y a).belief ≤ (attackOpinion ((w.add c).state y m) y a).belief
        rw [happ, state_eq_tag,
          attackOpinion_append_of_not_feeds _ _ _ _ (by simpa [tag] using hcf)]
        apply attackOpinion_tag_anti _ _ _ _ (hsp a ha false hσ).of_append_left
        intro b hb hf
        exact (ih b hb).1 (by simpa using (hside a ha false hσ).2 b (hmem b hb) hf)
  unfold opinionAtN
  rw [happ, state_eq_tag, effOn_append_of_not_aimed _ _ _ _ (by simpa [tag] using hc)]
  apply effOn_tag_anti _ _ _ _ ((spares_iff w T).1 hT)
  intro a ha haT
  exact (key n a ha).1 (hatt a ha haT)

/-- REINSTATEMENT, the simplest case of `reinstate_sided`. Add to the world an attack `c` that is not
aimed at `T`. If the attacks on `T` were unchallenged until now (nothing in the old world feeds
them), then the belief in `T` does not fall: same year, same depth. With `opinionAtN_belief_le` it
also does not rise above the un-attacked belief.

Hypotheses: undercuts on `T` hit supporting items only; after `c` is added the same holds for the
statement of each attacker of `T`. -/
theorem reinstate (w : World) (c : Attack) (T : Statement) (n y : Nat)
    (hc : c.aimsAt T = false) (hT : w.spares T = true)
    (hroot : ∀ a ∈ w.attacks, a.aimsAt T = true →
      (∀ b ∈ w.attacks, b.feeds a = false) ∧ (w.add c).spares a.stmt = true) :
    (w.opinionAtN n y T).belief ≤ ((w.add c).opinionAtN n y T).belief := by
  refine reinstate_sided w c T
    (fun b => if b.aimsAt T = true then some true
      else if w.attacks.any (fun a => a.aimsAt T && b.feeds a) = true then some false else none)
    hc ?_ hT ?_ ?_ n y
  · simp only [hc, Bool.false_eq_true, ite_false]; split <;> simp
  · intro a _ haT; simp [haT]
  · intro a ha σ hσ
    by_cases haT : a.aimsAt T = true
    · obtain ⟨hunfed, hsp⟩ := hroot a ha haT
      simp only [haT, ite_true, Option.some.injEq] at hσ
      subst hσ
      refine ⟨hsp, fun b hb hf => ?_⟩
      simp only [add, List.mem_append, List.mem_singleton] at hb
      rcases hb with hb | rfl
      · rw [hunfed b hb] at hf; cases hf
      · have hany : w.attacks.any (fun a => a.aimsAt T && b.feeds a) = true :=
          List.any_eq_true.2 ⟨a, ha, by simp [haT, hf]⟩
        simp [hc, hany]
    · simp only [haT] at hσ
      by_cases hany : w.attacks.any (fun a' => a'.aimsAt T && a.feeds a') = true
      · obtain ⟨a', ha', h'⟩ := List.any_eq_true.1 hany
        simp only [Bool.and_eq_true] at h'
        have := (hroot a' ha' h'.1).1 a ha
        rw [h'.2] at this; cases this
      · simp [hany] at hσ

/-! ### Which side of a statement an attack is on -/

/-- One round of reading sides off the feeding graph: an attack with no side yet takes the side
opposite to an attack it feeds. Keyed by attack id. -/
def sideStep (w : World) (tbl : List (String × Bool)) : List (String × Bool) :=
  tbl ++ w.attacks.filterMap fun b =>
    if (List.lookup b.id tbl).isSome then none else
      (w.attacks.findSome? fun a => if b.feeds a then List.lookup a.id tbl else none).map
        fun σ => (b.id, !σ)

/-- For each attack that bears on `T` through any chain, its side: `true` works against `T` (it is
aimed at `T`, or at an attack that works for `T`), `false` works for `T`. Attacks that do not bear
on `T` are absent. When an attack is on both sides only one is listed; `sidesOK` says so. -/
def sideTable (w : World) (T : Statement) : List (String × Bool) :=
  (List.range w.attacks.length).foldl (fun tbl _ => w.sideStep tbl)
    ((w.attacks.filter (·.aimsAt T)).map fun a => (a.id, true))

/-- The side of attack `a` with respect to `T`, from `sideTable`. -/
def sideOf (w : World) (T : Statement) (a : Attack) : Option Bool := List.lookup a.id (w.sideTable T)

/-- Is attack `a` consistent with the table of sides? If it has a side, the undercuts spare its
statement's refuting items and every attack that feeds it is on the other side. -/
def sideOKAt (w : World) (tbl : List (String × Bool)) (a : Attack) : Bool :=
  match List.lookup a.id tbl with
  | none => true
  | some σ => w.spares a.stmt && w.attacks.all fun b => !b.feeds a || List.lookup b.id tbl == some (!σ)

/-- Does every attack that bears on `T` sit on one side only? False when some statement both
attacks `T` and defends it, and then reinstatement can fail. -/
def sidesOK (w : World) (T : Statement) : Bool :=
  w.attacks.all fun a => (!a.aimsAt T || w.sideOf T a == some true) && w.sideOKAt (w.sideTable T) a

/-- DOES `c` DEFEND `T`? Decidable, so a case can pin it. True when, in the world with `c` added, the
attacks that bear on `T` sit on one side each, `c` is not on the side against `T`, and the undercuts
spare refuting items of `T` and of the attacking statements involved. Then adding `c` never lowers
the belief in `T` (`reinstate_of_defends`). -/
def defends (w : World) (c : Attack) (T : Statement) : Bool :=
  !c.aimsAt T && (w.add c).sideOf T c != some true && w.spares T &&
    w.attacks.all fun a =>
      (!a.aimsAt T || (w.add c).sideOf T a == some true) && (w.add c).sideOKAt ((w.add c).sideTable T) a

/-- REINSTATEMENT, the form for a case: `World.reinstate_of_defends w c T (by decide +kernel) n y`.
If `c` defends `T`, adding `c` to the world never lowers the belief in `T`, in any year, at any
depth. With `opinionAtN_belief_le` it also never lifts `T` above its un-attacked belief. -/
theorem reinstate_of_defends (w : World) (c : Attack) (T : Statement) (h : w.defends c T = true)
    (n y : Nat) : (w.opinionAtN n y T).belief ≤ ((w.add c).opinionAtN n y T).belief := by
  simp only [defends, Bool.and_eq_true, Bool.not_eq_true', bne_iff_ne, ne_eq, List.all_eq_true,
    Bool.or_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨hc, hcs⟩, hT⟩, hall⟩ := h
  refine reinstate_sided w c T ((w.add c).sideOf T) hc hcs hT ?_ ?_ n y
  · intro a ha haT
    rcases (hall a ha).1 with h' | h'
    · rw [haT] at h'; cases h'
    · exact h'
  · intro a ha σ hσ
    have hok := (hall a ha).2
    unfold sideOKAt at hok
    unfold sideOf at hσ
    rw [hσ] at hok
    simp only [Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true',
      beq_iff_eq] at hok
    refine ⟨hok.1, fun b hb hf => ?_⟩
    rcases hok.2 b hb with h' | h'
    · rw [hf] at h'; cases h'
    · exact h'

/-! ### Depth: when the rounds stop changing -/

/-- Once a round repeats, every later round is the same. -/
theorem state_of_fixed (w : World) (y n : Nat) (h : w.state y (n + 1) = w.state y n) :
    ∀ m, n ≤ m → w.state y m = w.state y n := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m _ ih =>
    show w.attacks.map (fun a => (a, attackOpinion (w.state y m) y a)) = _
    rw [ih]; exact h

/-- Belief and disbelief of each attack in the state: enough to compare two rounds. -/
def _root_.BioLean.Proto.Attack.masses (st : State) : List (ℚ × ℚ) :=
  st.map fun p => (p.2.belief, p.2.disbelief)

/-- Has the evaluation in `y` stopped changing by round `n`? Decidable, so a case can pin it. When
true, the depth no longer matters (`opinionAtN_of_settled`). -/
def settledAt (w : World) (y : Nat) (n : Nat := w.depth) : Bool :=
  masses (w.state y n) == masses (w.state y (n + 1))

theorem state_of_settled (w : World) (y n : Nat) (h : w.settledAt y n = true) :
    ∀ m, n ≤ m → w.state y m = w.state y n := by
  apply state_of_fixed
  simp only [settledAt, masses, beq_iff_eq] at h
  rw [state_eq_tag, state_eq_tag] at h ⊢
  simp only [tag, List.map_map, Function.comp_def] at h
  apply List.map_congr_left
  intro a ha
  have := List.map_inj_left.1 h a ha
  simp only [Prod.mk.injEq] at this
  congr 1
  ext
  · exact this.1.symm
  · exact this.2.symm
  · have s1 := (w.strength y n a).sum_eq_one
    have s2 := (w.strength y (n + 1) a).sum_eq_one
    linarith [this.1, this.2]

/-- If the rounds have settled by `n`, every deeper evaluation gives the same opinion. -/
theorem opinionAtN_of_settled (w : World) (y n : Nat) (h : w.settledAt y n = true) (m : Nat)
    (hm : n ≤ m) (s : Statement) : w.opinionAtN m y s = w.opinionAtN n y s := by
  unfold opinionAtN; rw [state_of_settled w y n h m hm]

/-- If the attacks can be ranked so that whatever feeds an attack ranks below it (so there is no
cycle), an attack's strength stops changing one round after its rank. -/
theorem strength_of_rank (w : World) (y : Nat) (rk : Attack → Nat)
    (h : ∀ a ∈ w.attacks, ∀ b ∈ w.attacks, b.feeds a = true → rk b < rk a) :
    ∀ a ∈ w.attacks, ∀ n, rk a < n → w.strength y n a = w.strength y (rk a + 1) a := by
  suffices key : ∀ k, ∀ a ∈ w.attacks, rk a = k → ∀ n, k < n →
      w.strength y n a = w.strength y (k + 1) a from fun a ha n hn => key (rk a) a ha rfl n hn
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro a ha hk n hn
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    show attackOpinion (w.state y m) y a = attackOpinion (w.state y k) y a
    rw [state_eq_tag, state_eq_tag]
    apply attackOpinion_congr
    intro b hb hf
    have hlt := h a ha b hb hf
    rw [ih (rk b) (by omega) b hb rfl m (by omega), ih (rk b) (by omega) b hb rfl k (by omega)]

/-- A rank read from a table keyed by attack id; 0 when absent. -/
def rankOf (tbl : List (String × Nat)) (a : Attack) : Nat := (List.lookup a.id tbl).getD 0

/-- One round of the longest-chain count: 0 for an attack nothing feeds, otherwise one more than
the largest count among the attacks that feed it. -/
def rankStep (w : World) (prev : List (String × Nat)) : List (String × Nat) :=
  w.attacks.map fun a => (a.id, ((w.attacks.filter (·.feeds a)).map fun b => rankOf prev b + 1).foldr max 0)

def rankTable (w : World) : Nat → List (String × Nat)
  | 0 => w.attacks.map fun a => (a.id, 0)
  | n + 1 => w.rankStep (w.rankTable n)

/-- The number of attacks in the longest chain of attacks leading to `a` (not counting `a`),
when the world has no cycle. -/
def rank (w : World) (a : Attack) : Nat := rankOf (w.rankTable w.attacks.length) a

/-- Does the table rank every attack above whatever feeds it, and below `attacks.length`? -/
def layeredBy (w : World) (tbl : List (String × Nat)) : Bool :=
  w.attacks.all fun a => decide (rankOf tbl a < w.attacks.length) &&
    w.attacks.all fun b => !b.feeds a || decide (rankOf tbl b < rankOf tbl a)

/-- Is the world free of cycles, with `rank` as the witness? Decidable. When true, the default
depth is exact (`opinionAtN_of_layered`). False on every cycle; it may also be false when two
attacks share an id. -/
def layered (w : World) : Bool := w.layeredBy (w.rankTable w.attacks.length)

/-- ACYCLIC WORLDS ARE EXACT. In a layered world every round from `attacks.length` on is the same,
so the default depth (`attacks.length + 1`) is not an approximation. -/
theorem state_of_layered (w : World) (h : w.layered = true) (y n : Nat) (hn : w.attacks.length ≤ n) :
    w.state y n = w.state y w.attacks.length := by
  simp only [layered, layeredBy, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    Bool.or_eq_true, Bool.not_eq_true'] at h
  have hrk := strength_of_rank w y w.rank fun a ha b hb hf => by
    rcases (h a ha).2 b hb with h' | h'
    · rw [hf] at h'; cases h'
    · exact h'
  rw [state_eq_tag, state_eq_tag]
  apply List.map_congr_left
  intro a ha
  have hlt : w.rank a < w.attacks.length := (h a ha).1
  rw [hrk a ha n (by omega), hrk a ha w.attacks.length hlt]

theorem opinionAtN_of_layered (w : World) (h : w.layered = true) (y n : Nat)
    (hn : w.attacks.length ≤ n) (s : Statement) : w.opinionAtN n y s = w.opinionAt y s := by
  unfold opinionAt opinionAtN
  rw [state_of_layered w h y n hn, state_of_layered w h y w.depth (by simp [depth])]

/-! ### Cycles: every round is a bound -/

/-- A ROUND TURNS THE ORDER ROUND. If every attack is at least as strong in round `n` as in round
`m`, then in the rounds after them it is the other way about: stronger attackers make every attack
weaker. Needs the undercuts to spare refuting items of the attacking statements. -/
theorem strength_anti (w : World) (h : w.sparesAttackers = true) (y m n : Nat)
    (hmn : ∀ a ∈ w.attacks, (w.strength y m a).belief ≤ (w.strength y n a).belief) :
    ∀ a ∈ w.attacks, (w.strength y (n + 1) a).belief ≤ (w.strength y (m + 1) a).belief := by
  intro a ha
  have hs : w.spares a.stmt = true := by
    unfold sparesAttackers at h; exact List.all_eq_true.1 h a ha
  show (attackOpinion (w.state y n) y a).belief ≤ (attackOpinion (w.state y m) y a).belief
  rw [state_eq_tag, state_eq_tag]
  exact attackOpinion_tag_anti _ _ _ y ((spares_iff w a.stmt).1 hs) fun b hb _ => hmn b hb

theorem strength_steps (w : World) (h : w.sparesAttackers = true) (y k : Nat) :
    (∀ a ∈ w.attacks, (w.strength y (2 * k) a).belief ≤ (w.strength y (2 * k + 1) a).belief) ∧
      (∀ a ∈ w.attacks, (w.strength y (2 * k) a).belief ≤ (w.strength y (2 * k + 2) a).belief) := by
  induction k with
  | zero =>
    exact ⟨fun a _ => by show (0 : ℚ) ≤ _; exact Opinion.belief_nonneg _,
      fun a _ => by show (0 : ℚ) ≤ _; exact Opinion.belief_nonneg _⟩
  | succ k ih =>
    obtain ⟨hA, hB⟩ := ih
    have h1 := strength_anti w h y _ _ hA
    have h2 := strength_anti w h y _ _ h1
    have h3 := strength_anti w h y _ _ hB
    have h4 := strength_anti w h y _ _ h3
    exact ⟨h2, h4⟩

/-- Strengths at even rounds only grow. -/
theorem strength_even_mono (w : World) (h : w.sparesAttackers = true) (y : Nat) {i i' : Nat}
    (hi : i ≤ i') :
    ∀ a ∈ w.attacks, (w.strength y (2 * i) a).belief ≤ (w.strength y (2 * i') a).belief := by
  induction i', hi using Nat.le_induction with
  | base => exact fun a _ => le_rfl
  | succ k _ ih => exact fun a ha => (ih a ha).trans ((strength_steps w h y k).2 a ha)

/-- Strengths at odd rounds only shrink. -/
theorem strength_odd_anti (w : World) (h : w.sparesAttackers = true) (y : Nat) {j j' : Nat}
    (hj : j ≤ j') :
    ∀ a ∈ w.attacks, (w.strength y (2 * j' + 1) a).belief ≤ (w.strength y (2 * j + 1) a).belief := by
  induction j', hj using Nat.le_induction with
  | base => exact fun a _ => le_rfl
  | succ k _ ih =>
    exact fun a ha => (strength_anti w h y _ _ (strength_steps w h y k).2 a ha).trans (ih a ha)

/-- Every even round is a lower bound on every attack's strength and every odd round an upper
bound. -/
theorem strength_even_le_odd (w : World) (h : w.sparesAttackers = true) (y i j : Nat) :
    ∀ a ∈ w.attacks, (w.strength y (2 * i) a).belief ≤ (w.strength y (2 * j + 1) a).belief := by
  intro a ha
  exact (strength_even_mono w h y (le_max_left i j) a ha).trans
    (((strength_steps w h y (max i j)).1 a ha).trans (strength_odd_anti w h y (le_max_right i j) a ha))

/-- Stronger attacks, belief no higher. -/
theorem opinionAtN_belief_anti (w : World) (y : Nat) {s : Statement} (hs : w.spares s = true)
    {m n : Nat} (h : ∀ a ∈ w.attacks, (w.strength y m a).belief ≤ (w.strength y n a).belief) :
    (w.opinionAtN n y s).belief ≤ (w.opinionAtN m y s).belief := by
  unfold opinionAtN
  rw [state_eq_tag, state_eq_tag]
  exact effOn_tag_anti _ _ _ y ((spares_iff w s).1 hs) fun a ha _ => h a ha

/-- CYCLES ARE BRACKETED. Round `2k` gives an upper bound on the belief in `s` and round `2k + 1` a
lower bound, and every later round lies between them, cycle or no cycle. The bounds only tighten as
`k` grows. So a cyclic world has no single answer here but it has a proved interval; `bracketAt`
computes it. Needs the undercuts to spare refuting items of `s` and of the attacking statements. -/
theorem opinionAtN_between (w : World) (h : w.sparesAttackers = true) (y : Nat) {s : Statement}
    (hs : w.spares s = true) (k m : Nat) (hm : 2 * k ≤ m) :
    (w.opinionAtN (2 * k + 1) y s).belief ≤ (w.opinionAtN m y s).belief ∧
      (w.opinionAtN m y s).belief ≤ (w.opinionAtN (2 * k) y s).belief := by
  rcases Nat.even_or_odd' m with ⟨i, rfl | rfl⟩
  · have hi : k ≤ i := by omega
    exact ⟨opinionAtN_belief_anti w y hs (strength_even_le_odd w h y i k),
      opinionAtN_belief_anti w y hs (strength_even_mono w h y hi)⟩
  · have hi : k ≤ i := by omega
    exact ⟨opinionAtN_belief_anti w y hs (strength_odd_anti w h y hi),
      opinionAtN_belief_anti w y hs (strength_even_le_odd w h y k i)⟩

/-- THE BRACKET HOLDS EVERY SELF-CONSISTENT ANSWER. Take any assignment of strengths that explains
itself: each attack is exactly as strong as that assignment makes it. It lies between every even
round and every odd round. -/
theorem fixed_between (w : World) (h : w.sparesAttackers = true) (y : Nat) (τ : Attack → Opinion)
    (hfix : ∀ a ∈ w.attacks, (attackOpinion (tag w.attacks τ) y a).belief = (τ a).belief) (k : Nat) :
    ∀ a ∈ w.attacks, (w.strength y (2 * k) a).belief ≤ (τ a).belief ∧
      (τ a).belief ≤ (w.strength y (2 * k + 1) a).belief := by
  have hsp : ∀ a ∈ w.attacks, Spares w.attacks a.stmt := fun a ha =>
    (spares_iff w a.stmt).1 (by unfold sparesAttackers at h; exact List.all_eq_true.1 h a ha)
  have up : ∀ n, (∀ a ∈ w.attacks, (w.strength y n a).belief ≤ (τ a).belief) →
      ∀ a ∈ w.attacks, (τ a).belief ≤ (w.strength y (n + 1) a).belief := by
    intro n hn a ha
    have := attackOpinion_tag_anti w.attacks (w.strength y n) τ y (hsp a ha) fun b hb _ => hn b hb
    rw [hfix a ha, ← state_eq_tag] at this
    exact this
  have down : ∀ n, (∀ a ∈ w.attacks, (τ a).belief ≤ (w.strength y n a).belief) →
      ∀ a ∈ w.attacks, (w.strength y (n + 1) a).belief ≤ (τ a).belief := by
    intro n hn a ha
    have := attackOpinion_tag_anti w.attacks τ (w.strength y n) y (hsp a ha) fun b hb _ => hn b hb
    rw [hfix a ha, ← state_eq_tag] at this
    exact this
  induction k with
  | zero =>
    exact fun a ha => ⟨by show (0 : ℚ) ≤ _; exact Opinion.belief_nonneg _,
      up 0 (fun b _ => by show (0 : ℚ) ≤ _; exact Opinion.belief_nonneg _) a ha⟩
  | succ k ih =>
    have h1 := down _ fun a ha => (ih a ha).2
    have h2 := up _ h1
    exact fun a ha => ⟨h1 a ha, h2 a ha⟩

/-- So the belief in `s` under any self-consistent strengths lies in the bracket too. -/
theorem fixed_opinion_between (w : World) (h : w.sparesAttackers = true) (y : Nat)
    (τ : Attack → Opinion)
    (hfix : ∀ a ∈ w.attacks, (attackOpinion (tag w.attacks τ) y a).belief = (τ a).belief)
    {s : Statement} (hs : w.spares s = true) (k : Nat) :
    (w.opinionAtN (2 * k + 1) y s).belief ≤ (effOn (tag w.attacks τ) y s).belief ∧
      (effOn (tag w.attacks τ) y s).belief ≤ (w.opinionAtN (2 * k) y s).belief := by
  have hb := fixed_between w h y τ hfix k
  unfold opinionAtN
  rw [state_eq_tag, state_eq_tag]
  exact ⟨effOn_tag_anti _ _ _ y ((spares_iff w s).1 hs) fun a ha _ => (hb a ha).2,
    effOn_tag_anti _ _ _ y ((spares_iff w s).1 hs) fun a ha _ => (hb a ha).1⟩

/-! ### Years -/

theorem state_year_congr (w : World) {y y' : Nat}
    (h : ∀ a ∈ w.attacks, a.stmt.asOf y = a.stmt.asOf y') (n : Nat) : w.state y n = w.state y' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show w.attacks.map (fun a => (a, attackOpinion (w.state y n) y a))
      = w.attacks.map (fun a => (a, attackOpinion (w.state y' n) y' a))
    apply List.map_congr_left
    intro a ha
    simp only [attackOpinion, ih, effOn_year_congr _ (h a ha)]

/-- Every evidence year of `s` and of every attacking statement. -/
def yearsFor (w : World) (s : Statement) : List Nat :=
  (s :: w.attacks.map (·.stmt)).flatMap fun t => t.evidence.map (·.year)

/-- SURVIVES, restated (`Statement.forall_opinionAt`). The effective opinion changes only in a year
in which some item appeared, on `s` or on any attacking statement. So a property holds in every
year once it holds in year 0 and in each of those years. The core theorem, which looks only at
`s`'s own years, is false here (`Example.forall_opinionAt_fails`). -/
theorem forall_opinionAtN (w : World) (n : Nat) {s : Statement} {P : Opinion → Prop}
    (h : ∀ y ∈ 0 :: w.yearsFor s, P (w.opinionAtN n y s)) (year : Nat) : P (w.opinionAtN n year s) := by
  have cut : ∀ l : List Nat, ∃ y ∈ 0 :: l, y ≤ year ∧ ∀ a ∈ l, a ≤ year → a ≤ y := by
    intro l
    induction l with
    | nil => exact ⟨0, by simp, by omega, by simp⟩
    | cons a l ih =>
      obtain ⟨y, hy, hle, hcov⟩ := ih
      by_cases ha : a ≤ year
      · refine ⟨max a y, ?_, by omega, ?_⟩
        · rcases Nat.le_total a y with h' | h'
          · simp only [List.mem_cons] at hy ⊢; rw [Nat.max_eq_right h']; tauto
          · rw [Nat.max_eq_left h']; simp
        · simp only [List.mem_cons, forall_eq_or_imp]
          exact ⟨fun _ => by omega, fun b hb hb' => by have := hcov b hb hb'; omega⟩
      · refine ⟨y, ?_, hle, ?_⟩
        · simp only [List.mem_cons] at hy ⊢; tauto
        · simp only [List.mem_cons, forall_eq_or_imp]
          exact ⟨fun h' => absurd h' ha, hcov⟩
  obtain ⟨y, hy, hle, hcov⟩ := cut (w.yearsFor s)
  have same : ∀ t ∈ s :: w.attacks.map (·.stmt), t.asOf year = t.asOf y := by
    intro t ht
    simp only [Statement.asOf, Statement.mk.injEq, true_and]
    refine List.filter_congr fun e he => ?_
    have := hcov e.year (List.mem_flatMap.2 ⟨t, ht, List.mem_map_of_mem he⟩)
    by_cases h' : e.year ≤ year <;> simp [h'] <;> omega
  have hst : w.state year n = w.state y n :=
    state_year_congr w (fun a ha => same _ (List.mem_cons_of_mem _ (List.mem_map_of_mem ha))) n
  have : w.opinionAtN n year s = w.opinionAtN n y s := by
    unfold opinionAtN
    rw [hst, effOn_year_congr _ (same s (by simp))]
  rw [this]; exact h y hy

theorem forall_opinionAt (w : World) {s : Statement} {P : Opinion → Prop}
    (h : ∀ y ∈ 0 :: w.yearsFor s, P (w.opinionAt y s)) (year : Nat) : P (w.opinionAt year s) :=
  forall_opinionAtN w w.depth h year

/-! ### Rivalry on top of attacks -/

/-- Each rival with its opinion under the rivalry in `y`, read from effective opinions: `Rivalry.opinions`
with `World.opinionAt` in place of `Statement.opinion`. One step, not fed back into attack strengths. -/
def rivalOpinionsAt (w : World) (y : Nat) (r : Rivalry) : List (Statement × Opinion) :=
  (Rivalry.others [] r.rivals).map fun (s, rest) =>
    (s, rest.foldl (fun o t => o.fuse (w.opinionAt y t).against) (w.opinionAt y s))

/-- SURVIVES (`Rivalry.belief_le`), against the effective opinion: a rivalry never raises a rival's
belief above what its evidence and the attacks on it give. -/
theorem rival_belief_le (w : World) (y : Nat) (r : Rivalry) :
    ∀ p ∈ w.rivalOpinionsAt y r, p.2.belief ≤ (w.opinionAt y p.1).belief := by
  have fold : ∀ (rest : List Statement) (o : Opinion),
      (rest.foldl (fun o t => o.fuse (w.opinionAt y t).against) o).belief ≤ o.belief := by
    intro rest
    induction rest with
    | nil => intro o; exact le_rfl
    | cons t rest ih =>
      intro o
      exact (ih _).trans (Opinion.fuse_belief_le_of_refutes _ _ rfl)
  simp only [rivalOpinionsAt, List.mem_map]
  rintro _ ⟨⟨s, rest⟩, -, rfl⟩
  exact fold rest (w.opinionAt y s)

/-- SURVIVES on a hypothesis (`Rivalry.belief_le`), against the rival's own evidence: true when the
undercuts hit only supporting items of that rival. Without the hypothesis it is false
(`Example.rival_above_own`). -/
theorem rival_belief_le_own (w : World) (y : Nat) (r : Rivalry) :
    ∀ p ∈ w.rivalOpinionsAt y r, w.spares p.1 = true → p.2.belief ≤ (p.1.opinionAt y).belief :=
  fun p hp hs => (rival_belief_le w y r p hp).trans (opinionAt_belief_le w y p.1 hs)

end World

end

/-! ## 4. Helpers for case authors -/

/-- A rivalry written as attacks: every rival contradicts every other rival. One round of these
attacks is the core `Rivalry` (`Example.rivalry_is_round_one`); more rounds let the rivals wear
each other down, which the core does not do. -/
def Attack.rivals (r : Rivalry) : List Attack :=
  (Rivalry.others [] r.rivals).flatMap fun (s, rest) =>
    rest.map fun t => Attack.contradict s!"{t.id}>{s.id}" t s.id

/-- The values that occur more than once in a list, once each. -/
def repeated (l : List String) : List String := (l.filter fun x => 1 < l.count x).eraseDups

/-- Every unordered pair of a list. -/
def pairs {α : Type} : List α → List (α × α)
  | [] => []
  | x :: xs => xs.map (fun y => (x, y)) ++ pairs xs

/-- What the evaluator and the reports read of a statement besides its id: its text and evidence.
Two statements under one id with different fingerprints are a mistake, because an aim finds its
target by id. -/
def fingerprint (s : Statement) : String × List (Nat × Nat × EvidenceKind × Opinion.Polarity × String) :=
  (s.text, s.evidence.map fun e => (e.pmid, e.year, e.kind, e.polarity, e.note))

namespace World

/-- Every statement of the world: the listed ones, then attacking statements not listed, one per id. -/
def all (w : World) : List Statement :=
  (w.attacks.map (·.stmt)).foldl
    (fun acc s => if acc.any (·.id == s.id) then acc else acc ++ [s]) w.statements

def find? (w : World) (id : String) : Option Statement := w.all.find? (·.id == id)

/-- The effective opinion of the statement with this id; vacuous if there is none. -/
def opinionOf [EvidenceModel] (w : World) (y : Nat) (id : String) : Opinion :=
  match w.find? id with
  | some s => w.opinionAt y s
  | none => .vacuous

/-- Effective belief and disbelief, for exact pins. -/
def numsAt [EvidenceModel] (w : World) (y : Nat) (s : Statement) : ℚ × ℚ :=
  ((w.opinionAt y s).belief, (w.opinionAt y s).disbelief)

/-- A lower and an upper bound on the effective belief in `s`: rounds `2k + 1` and `2k`. Every
round from `2k` on, and every self-consistent answer, lies between them (`opinionAtN_between`,
`fixed_opinion_between`). In a world with no cycle the two are equal. For a world with a cycle, pin
this rather than one number. By default `k` is half the default depth, so the value of `opinionAt` is
one of the two ends. -/
def bracketAt [EvidenceModel] (w : World) (y : Nat) (s : Statement) (k : Nat := w.depth / 2) : ℚ × ℚ :=
  ((w.opinionAtN (2 * k + 1) y s).belief, (w.opinionAtN (2 * k) y s).belief)

/-- The verdict on `s` in `y`, attacks counted. -/
def verdictAt [EvidenceModel] (w : World) (y : Nat) (s : Statement) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    Derivation.Verdict :=
  (w.opinionAt y s).verdict θ τ

/-- The verdict on every statement of the world in `y`. -/
def verdicts [EvidenceModel] (w : World) (y : Nat) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    List (String × Derivation.Verdict) :=
  w.all.map fun s => (s.id, w.verdictAt y s θ τ)

/-- The verdict on `s` in each of the given years. -/
def timeline [EvidenceModel] (w : World) (s : Statement) (ys : List Nat) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    List (Nat × Derivation.Verdict) :=
  ys.map fun y => (y, w.verdictAt y s θ τ)

/-- Every year in which something in the world can change, in order. -/
def years (w : World) : List Nat :=
  ((w.all.flatMap fun t => t.evidence.map (·.year)).eraseDups).insertionSort (· ≤ ·)

/-- The strength of every attack in `y`: its id and the belief it weakens its target by. -/
def strengths [EvidenceModel] (w : World) (y : Nat) : List (String × ℚ) :=
  (w.state y w.depth).map fun p => (p.1.id, p.2.belief)

/-- One row per published item of `s` in `y`: PMID, original weight, effective weight, and the ids
of the attacks that undercut it. The weight is the mass the item puts on its side (belief for a
supporting item, disbelief for a refuting one). -/
def itemTable [EvidenceModel] (w : World) (y : Nat) (s : Statement) : List (Nat × ℚ × ℚ × List String) :=
  let st := w.state y w.depth
  (s.asOf y).distinctEvidence.map fun e =>
    let o := itemOpinion st s e
    (e.pmid, e.opinion.belief + e.opinion.disbelief, o.belief + o.disbelief,
      (itemAttackers st s e).map (·.1.id))

/-- The ids of the attacks that contradict `s` as a whole, each with its strength in `y`. -/
def contradictions [EvidenceModel] (w : World) (y : Nat) (s : Statement) : List (String × ℚ) :=
  (wholeAttackers (w.state y w.depth) s).map fun p => (p.1.id, p.2.belief)

/-- A readable report on `s` in `y`, for `#eval`. -/
def report [EvidenceModel] (w : World) (y : Nat) (s : Statement) : String :=
  let st := w.state y w.depth
  let strength (id : String) : String :=
    match st.find? (·.1.id == id) with
    | some p => p.2.belief.toDecimal
    | none => "?"
  let rows := (s.asOf y).distinctEvidence.map fun e =>
    let o := itemOpinion st s e
    let by_ := (itemAttackers st s e).map fun p => s!"{p.1.id} ({strength p.1.id})"
    let side := if e.polarity = .supports then "for" else "against"
    s!"  pmid {e.pmid} ({e.year}, {side})  weight {(e.opinion.belief + e.opinion.disbelief).toDecimal} -> " ++
      s!"{(o.belief + o.disbelief).toDecimal}" ++
      (if by_.isEmpty then "" else s!"  undercut by {", ".intercalate by_}") ++
      (if e.note.isEmpty then "" else s!"  [{e.note}]")
  let contra := (w.contradictions y s).map fun (id, b) => s!"  contradicted by {id} ({b.toDecimal})"
  s!"{s.id} in {y}: own {s.opinionAt y}, effective {w.opinionAt y s}, " ++
    s!"{reprStr (w.verdictAt y s)}\n" ++ "\n".intercalate (rows ++ contra)

/-- Each rival's id with its verdict under the rivalry in `y`, attacks counted. -/
def rivalVerdictsAt [EvidenceModel] (w : World) (y : Nat) (r : Rivalry) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    List (String × Derivation.Verdict) :=
  (w.rivalOpinionsAt y r).map fun (s, o) => (s.id, o.verdict θ τ)

/-- The verdicts of every rivalry stored in the world, in `y`. -/
def rivalsAt [EvidenceModel] (w : World) (y : Nat) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    List (List (String × Derivation.Verdict)) :=
  w.rivalries.map fun r => w.rivalVerdictsAt y r θ τ

/-! ### Checks -/

/-- For each attack, the ids of the attacks that feed it. -/
def feederIds (w : World) (a : Attack) : List String := (w.attacks.filter (·.feeds a)).map (·.id)

/-- For each attack id, the ids of every attack that bears on it through any chain. -/
def reach (w : World) : List (String × List String) :=
  (List.range w.attacks.length).foldl
    (fun tbl _ => tbl.map fun (id, r) => (id, (r ++ r.flatMap fun b => (List.lookup b tbl).getD []).eraseDups))
    (w.attacks.map fun a => (a.id, w.feederIds a))

/-- CYCLE CHECKER. Each group is a set of attacks that bear on one another in a ring (a single
attack that feeds itself is a group of one). Empty when the attacks are acyclic. -/
def cycles (w : World) : List (List String) :=
  let r := w.reach
  let onCycle := r.filter fun p => p.2.contains p.1
  (onCycle.map fun p => (r.filter fun q => q.1 == p.1 || (p.2.contains q.1 && q.2.contains p.1)).map (·.1)).eraseDups

/-- Mistakes in the data. Empty when there are none. Checked: an id used twice among the listed
statements or among the attacks; two different statements under one id, among the listed
statements, the attacking statements and the rivals (an aim finds its target by id, so it would hit
both); the same statement entered twice with the same aim (it would count
twice); and aims that pick out nothing. The evaluator itself ignores an aim that picks out nothing,
so pin `w.problems = []` in every case. -/
def problems (w : World) : List String :=
  let aids := w.attacks.map (·.id)
  let sts := w.statements ++ w.attacks.map (·.stmt) ++ w.rivalries.flatMap (·.rivals)
  (repeated (w.statements.map (·.id))).map (fun id => s!"two listed statements share the id {id}") ++
  (repeated aids).map (fun id => s!"two attacks share the id {id}") ++
  (((pairs sts).filter fun p => p.1.id == p.2.id && fingerprint p.1 != fingerprint p.2).map
    (·.1.id)).eraseDups.map (fun id => s!"different statements share the id {id}") ++
  (((pairs w.attacks).filter fun p => p.1.stmt.id == p.2.stmt.id && p.1.target == p.2.target).map
    fun p => s!"attacks {p.1.id} and {p.2.id}: the same statement with the same aim, counted twice") ++
  w.attacks.flatMap fun a =>
    match a.target with
    | .item sid pmid note =>
      match w.find? sid with
      | none => [s!"attack {a.id}: no statement {sid}"]
      | some s =>
        if s.evidence.any (a.target.hitsItem s) then [] else
          [s!"attack {a.id}: statement {sid} has no item with pmid {pmid}" ++
            (if pmid == 0 then s!" and note \"{note}\"" else "")]
    | .statement sid => if (w.find? sid).isSome then [] else [s!"attack {a.id}: no statement {sid}"]
    | .attack aid => if aids.contains aid then [] else [s!"attack {a.id}: no attack {aid}"]

/-- Things to know, not mistakes: cycles; undercuts of refuting items (which raise belief); an
attacking statement with no evidence; an undercut that hits several items; two attacks with one aim
that cite the same paper; and a contradiction between two members of a stored rivalry. -/
def notes (w : World) : List String :=
  (w.cycles.map fun c => s!"cycle: {", ".intercalate c}; the result depends on the depth") ++
  (w.all.filterMap fun s =>
    if w.spares s then none else
      some s!"{s.id}: a refuting item is undercut, so belief can rise above its own evidence") ++
  (w.attacks.filterMap fun a =>
    if a.stmt.evidence.isEmpty then
      some s!"attack {a.id}: its statement has no evidence, so it never has any strength"
    else none) ++
  (w.attacks.filterMap fun a =>
    match w.all.find? (a.aimsAt ·) with
    | some s =>
      if 1 < ((s.evidence.filter (a.target.hitsItem s)).filter (·.pmid == 0)).length then
        some s!"attack {a.id}: it undercuts more than one item of {s.id}"
      else none
    | none => none) ++
  ((pairs w.attacks).filterMap fun p =>
    if p.1.target == p.2.target && p.1.stmt.id != p.2.stmt.id then
      match p.1.stmt.pmids.filter fun n => n != 0 && p.2.stmt.pmids.contains n with
      | [] => none
      | n :: _ => some s!"attacks {p.1.id} and {p.2.id}: one aim, and both cite pmid {n}, which counts twice"
    else none) ++
  w.rivalries.flatMap fun r =>
    let ids := r.rivals.map (·.id)
    w.attacks.filterMap fun a =>
      match a.target with
      | .statement sid =>
        if ids.contains sid && ids.contains a.stmt.id && sid != a.stmt.id then
          some s!"attack {a.id}: {a.stmt.id} contradicts its rival {sid}, and the rivalry does the same"
        else none
      | _ => none

end World

/-! ## 5. Worked example

SYNTHETIC. Every statement and PMID below is invented to exercise the evaluator; none is a real
paper. Weights are the standard ones (mechanistic 7/10, text-mined 3/10, meta-analysis 9/10). -/

namespace Example

def x : Entity .process := ⟨"BLN:toy-x", "toy subject"⟩
def kA : Entity .process := ⟨"BLN:toy-a", "toy class A"⟩
def kB : Entity .process := ⟨"BLN:toy-b", "toy class B"⟩

/-- The original idea: two supporting papers. -/
def T : Statement where
  id := "T"
  text := "X is an A"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 1, year := 1990, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 2, year := 1995, kind := .mechanistic, note := "SYNTHETIC" }]

/-- "The 1990 result was an artefact." A statement in its own right, with its own paper. -/
def artefact : Statement where
  id := "artefact"
  text := "the 1990 signal for X comes from a contaminant"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 3, year := 2000, kind := .mechanistic, note := "SYNTHETIC" }]

/-- "The contaminant story does not apply to the 1990 preparation." -/
def rebuttal : Statement where
  id := "rebuttal"
  text := "the 1990 preparation was free of the contaminant"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 4, year := 2005, kind := .metaAnalysis, note := "SYNTHETIC" }]

/-- A weak doubt about the 1995 paper: one text-mined sentence. -/
def doubt : Statement where
  id := "doubt"
  text := "the 1995 assay may not be specific"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 5, year := 1998, kind := .textMined, note := "SYNTHETIC" }]

/-- A rival idea, used both as a rival and as a contradiction. -/
def U : Statement where
  id := "U"
  text := "X is a B"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 6, year := 2010, kind := .mechanistic, note := "SYNTHETIC" }]

def aArtefact : Attack := .undercut "a1" artefact "T" 1
def aRebuttal : Attack := .counter "a2" rebuttal "a1"
def aDoubt : Attack := .undercut "a3" doubt "T" 2
def aContra : Attack := .contradict "a4" U "T"

/-- No attacks. -/
def w0 : World := { statements := [T] }
/-- The attack. -/
def w1 : World := w0.add aArtefact
/-- The attack, then the attack on the attack. -/
def w2 : World := w1.add aRebuttal
/-- The weak attack alone. -/
def wDoubt : World := w0.add aDoubt
/-- The contradiction alone. -/
def wContra : World := w0.add aContra

/-- Three more ways to answer the artefact claim, besides `aRebuttal` on the attack itself. -/
def aRebutItem : Attack := .undercut "a2" rebuttal "artefact" 3
def aRebutWhole : Attack := .contradict "a2" rebuttal "artefact"
/-- A hypothesis-kind attack: proposed, no data. -/
def hunch : Statement := { artefact with id := "hunch", evidence := [{ pmid := 13, year := 1996, kind := .hypothesis, note := "SYNTHETIC" }] }
def aHunch : Attack := .undercut "a6" hunch "T" 1

/-- Two camps, each undercutting the other's only paper. -/
def P : Statement where
  id := "P"
  text := "camp P"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 7, year := 2000, kind := .mechanistic, note := "SYNTHETIC" }]
def Q : Statement where
  id := "Q"
  text := "camp Q"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 8, year := 2000, kind := .mechanistic, note := "SYNTHETIC" }]
def wCycle : World := { statements := [P, Q], attacks := [.undercut "pq" P "Q" 8, .undercut "qp" Q "P" 7] }

/-- An attack aimed at itself. -/
def wSelf : World := { statements := [P], attacks := [.counter "self" P "self"] }
/-- A statement that undercuts its own evidence. -/
def wSelfItem : World := { statements := [P], attacks := [.undercut "self" P "P" 7] }

/-- A statement with a refuting item, and an undercut of that item. -/
def R : Statement where
  id := "R"
  text := "X is an A (contested)"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 10, year := 1990, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 11, year := 1992, kind := .mechanistic, polarity := .refutes, note := "SYNTHETIC" },
    { pmid := 0, year := 1993, kind := .textbook, polarity := .refutes, note := "SYNTHETIC textbook line" }]
def wRefuted : World :=
  { statements := [R, U],
    attacks := [.undercut "a5" artefact "R" 11, .undercut "a7" rebuttal "R" 0 "SYNTHETIC textbook line"],
    rivalries := [⟨[R, U], by decide⟩] }

/-- "The rebuttal used the wrong preparation": an attack on the attack on the attack. -/
def reply : Statement where
  id := "reply"
  text := "the rebuttal used the wrong preparation"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 14, year := 2008, kind := .mechanistic, note := "SYNTHETIC" }]
def w3 : World := w2.add (.counter "a8" reply "a2")

def rivalry : Rivalry := ⟨[T, U], by decide⟩
def wRivals : World := { statements := [T, U], attacks := [aArtefact], rivalries := [rivalry] }
def wRivalsAsAttacks : World := { statements := [T, U], attacks := Attack.rivals rivalry }

/-! ### The data is clean -/

theorem w2_clean : w2.problems = [] ∧ w2.notes = [] ∧ w2.cycles = [] ∧ w2.layered = true := by
  decide +kernel

/-- The checker names aims that pick out nothing. -/
theorem dangling_aims :
    (w0.add (.undercut "bad" artefact "T" 99)).problems = ["attack bad: statement T has no item with pmid 99"]
      ∧ (w0.add (.contradict "bad" artefact "Z")).problems = ["attack bad: no statement Z"]
      ∧ (w0.add (.counter "bad" artefact "nope")).problems = ["attack bad: no attack nope"] := by
  decide +kernel

/-! ### Attack, then attack on the attack -/

/-- Un-attacked: two mechanistic papers, belief 14/17 (0.824). -/
theorem T_alone : w0.numsAt 2005 T = (14 / 17, 0) := by decide +kernel

/-- 2000: the artefact claim (strength 7/10) undercuts the 1990 paper. Belief 616/853 (0.722). No
disbelief is added. -/
theorem T_attacked : w1.numsAt 2000 T = (616 / 853, 0) := by decide +kernel

/-- 2005: the rebuttal (strength 9/10) cuts the artefact attack to 7/100. Belief returns to
4396/5443 (0.808): most of the way back, and below 14/17. -/
theorem T_restored : w2.numsAt 2005 T = (4396 / 5443, 0) := by decide +kernel

theorem strengths_by_year :
    w2.strengths 1999 = [("a1", 0), ("a2", 0)] ∧ w2.strengths 2000 = [("a1", 7 / 10), ("a2", 0)]
      ∧ w2.strengths 2005 = [("a1", 7 / 100), ("a2", 9 / 10)] := by
  decide +kernel

/-- The per-item table in 2005: PMID, original weight, effective weight, undercut by. -/
theorem T_items : w2.itemTable 2005 T = [(1, 7 / 10, 651 / 1000, ["a1"]), (2, 7 / 10, 7 / 10, [])] := by
  decide +kernel

/-- The verdict by year: established, lost to the attack, established again. -/
theorem T_timeline : w2.timeline T [1989, 1990, 1995, 1999, 2000, 2004, 2005] =
    [(1989, .unsupported), (1990, .unsupported), (1995, .established), (1999, .established),
      (2000, .unsupported), (2004, .unsupported), (2005, .established)] := by
  decide +kernel

/-- Every statement in 2005. "artefact" keeps the opinion its own paper gives it: the rebuttal is
aimed at the attack, not at the statement. -/
theorem verdicts_2005 :
    w2.verdicts 2005 = [("T", .established), ("artefact", .unsupported), ("rebuttal", .established)] := by
  decide +kernel

/-- The same rebuttal aimed three ways. On the attack, or on the attacker's only paper: strength
7/100. As a contradiction of the attacking statement: 7/37, because fused disbelief does not
remove belief in proportion. -/
theorem three_ways_to_rebut :
    [w1.add aRebuttal, w1.add aRebutItem, w1.add aRebutWhole].map (fun w => (w.strengths 2005, w.numsAt 2005 T)) =
      [([("a1", 7 / 100), ("a2", 9 / 10)], 4396 / 5443, 0), ([("a1", 7 / 100), ("a2", 9 / 10)], 4396 / 5443, 0),
        ([("a1", 7 / 37), ("a2", 9 / 10)], 175 / 223, 0)] := by
  decide +kernel

/-- The sign alternates down a chain. 2008: a reply (7/10) to the rebuttal cuts it to 27/100, the
artefact attack recovers to 511/1000, and `T` falls again, to 56308/76039 (0.741). -/
theorem three_links :
    w3.strengths 2008 = [("a1", 511 / 1000), ("a2", 27 / 100), ("a8", 7 / 10)]
      ∧ w3.numsAt 2008 T = (56308 / 76039, 0) ∧ w3.verdictAt 2008 T = .unsupported
      ∧ w3.layered = true := by
  decide +kernel

/-! ### The general theorems, used on the example (every year, every depth) -/

/-- Never above: in no year does `T` exceed what its own papers give. -/
theorem T_never_above (y : Nat) : (w2.opinionAt y T).belief ≤ (T.opinionAt y).belief :=
  World.opinionAt_belief_le w2 y T (by decide)

/-- Reinstatement: adding the rebuttal never lowers `T`, in any year, at any depth. -/
theorem T_reinstated (n y : Nat) : (w1.opinionAtN n y T).belief ≤ (w2.opinionAtN n y T).belief :=
  World.reinstate w1 aRebuttal T n y (by decide) (by decide) (by decide)

/-- The same, for the rebuttal aimed at the attacker's paper or at the attacking statement. -/
theorem T_reinstated_other (n y : Nat) :
    (w1.opinionAtN n y T).belief ≤ ((w1.add aRebutItem).opinionAtN n y T).belief
      ∧ (w1.opinionAtN n y T).belief ≤ ((w1.add aRebutWhole).opinionAtN n y T).belief :=
  ⟨World.reinstate w1 aRebutItem T n y (by decide) (by decide) (by decide),
    World.reinstate w1 aRebutWhole T n y (by decide) (by decide) (by decide)⟩

/-- Timing: before 2000, the first year of the attacker's evidence, `T` is untouched. -/
theorem T_before_2000 (y : Nat) (h : y < 2000) : w2.opinionAt y T = T.opinionAt y :=
  World.opinionAt_before w2 y T fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide : ∀ a ∈ w2.attacks, a.aimsAt T = true → ∀ e ∈ a.stmt.evidence, 2000 ≤ e.year) a ha hs e he)

/-- Undercuts never add disbelief, in any year (`World.forall_opinionAt`). -/
theorem T_never_disbelieved (year : Nat) : (w2.opinionAt year T).disbelief = 0 :=
  World.forall_opinionAt w2 (P := (·.disbelief = 0)) (by decide +kernel) year

/-- The world is acyclic, so two rounds are exact and more change nothing. -/
theorem w2_depth_free (n : Nat) (hn : 2 ≤ n) (y : Nat) : w2.opinionAtN n y T = w2.opinionAt y T :=
  World.opinionAtN_of_layered w2 (by decide +kernel) y n hn T

/-! ### A weak attack, and an attack with no data -/

/-- A text-mined doubt (strength 3/10) about the 1995 paper: 14/17 falls to 56/73 (0.767). -/
theorem weak_attack : wDoubt.strengths 2000 = [("a3", 3 / 10)] ∧ wDoubt.numsAt 2000 T = (56 / 73, 0) := by
  decide +kernel

/-- Graded: a hypothesis-kind attacker weighs 0, so nothing changes. -/
theorem hunch_changes_nothing :
    (w0.add aHunch).strengths 2000 = [("a6", 0)] ∧ (w0.add aHunch).numsAt 2000 T = (14 / 17, 0) := by
  decide +kernel

/-! ### Contradiction is not undercut -/

/-- A whole-statement attack of strength 7/10 enters as disbelief: `T` becomes contested, with
belief 7/12 and disbelief 7/24. Every item keeps its weight. -/
theorem contradiction :
    wContra.numsAt 2010 T = (7 / 12, 7 / 24) ∧ wContra.verdictAt 2010 T = .contested
      ∧ wContra.itemTable 2010 T = [(1, 7 / 10, 7 / 10, []), (2, 7 / 10, 7 / 10, [])]
      ∧ wContra.contradictions 2010 T = [("a4", 7 / 10)] := by
  decide +kernel

/-! ### Cycles -/

/-- The checker finds the two-cycle; the world is not layered and has not settled. Before either
camp has published (1999) there is nothing to iterate. -/
theorem cycle_found :
    wCycle.cycles = [["pq", "qp"]] ∧ wCycle.layered = false ∧ wCycle.settledAt 2000 = false
      ∧ wCycle.settledAt 1999 = true := by
  decide +kernel

/-- Belief in camp P after 0 to 5 rounds. Round 0 is un-attacked (7/10); round 1 has both attacks
at full strength (21/100); then the rounds swing in, alternately above and below 7/17 (0.412),
where each camp's loss explains the other's. They never land on it. -/
theorem cycle_rounds :
    (List.range 6).map (fun n => (wCycle.opinionAtN n 2000 P).belief) =
      [7 / 10, 21 / 100, 553 / 1000, 3129 / 10000, 48097 / 100000, 363321 / 1000000] := by
  decide +kernel

/-- At the default depth (3 rounds for 2 attacks) the two-cycle gives 3129/10000. -/
theorem cycle_default : wCycle.depth = 3 ∧ wCycle.numsAt 2000 P = (3129 / 10000, 0) := by decide +kernel

/-- A self-attack is a cycle of one. An attack aimed at itself ends at strength 21/100 = 7/10 ×
(1 − 7/10) at the default depth (2 rounds), and its statement is untouched. A statement that
undercuts its own paper ends at belief 553/1000. -/
theorem self_attack :
    wSelf.cycles = [["self"]] ∧ wSelf.strengths 2000 = [("self", 21 / 100)] ∧ wSelf.numsAt 2000 P = (7 / 10, 0)
      ∧ wSelfItem.cycles = [["self"]] ∧ wSelfItem.numsAt 2000 P = (553 / 1000, 0) := by
  decide +kernel

/-! ### Non-monotone -/

/-- THE WITNESS. Adding a statement (the artefact attack) lowers a belief. -/
theorem adding_lowers : (w1.opinionAt 2000 T).belief < (w0.opinionAt 2000 T).belief := by decide +kernel

/-- So the effective opinion is not monotone in the world. -/
theorem not_monotone :
    ¬ ∀ (w : World) (c : Attack) (s : Statement) (y : Nat),
      (w.opinionAt y s).belief ≤ ((w.add c).opinionAt y s).belief :=
  fun h => absurd (h w0 aArtefact T 2000) (by decide +kernel)

/-! ### Which core theorems stop holding -/

/-- FAILS: `Statement.forall_opinionAt` with the effective opinion. `T` has papers in 1990 and
1995 only, yet its effective opinion changes in 2000. The restated theorem,
`World.forall_opinionAt`, adds the attackers' years. -/
theorem forall_opinionAt_fails :
    ¬ ∀ (w : World) (s : Statement) (P : Opinion → Prop),
      (∀ y ∈ 0 :: s.evidence.map (·.year), P (w.opinionAt y s)) → ∀ year, P (w.opinionAt year s) := by
  intro h
  have h1 : ∀ y ∈ [0, 1990, 1995], (w1.opinionAt y T).belief ≠ 616 / 853 := by decide +kernel
  exact h w1 T (fun o => o.belief ≠ 616 / 853) h1 2000 (by decide +kernel)

/-- FAILS as a statement about the record: "a supporting paper never lowers a belief"
(`Opinion.belief_le_fuse_of_supports`). The operator law is untouched, and still holds for an
undercut item (`belief_le_fuse_weakened_support`). But a supporting paper added to an attacker
lowers the target: here the artefact claim with its paper, against the same claim with none. -/
theorem support_elsewhere_lowers :
    (w1.opinionAt 2000 T).belief
      < ((w0.add (.undercut "a1" { artefact with evidence := [] } "T" 1)).opinionAt 2000 T).belief := by
  decide +kernel

/-- An undercut of a refuting item lifts belief above the statement's own evidence: 7/29 (0.241)
becomes 12719/20093 (0.633). This is wanted (a refutation that was an artefact should stop
voting), and it is why "never above" carries the hypothesis `spares`. The second attack finds a
PMID-0 item by its note. -/
theorem refutation_undercut :
    wRefuted.spares R = false ∧ ((R.opinionAt 2005).belief, (R.opinionAt 2005).disbelief) = (7 / 29, 19 / 29)
      ∧ wRefuted.numsAt 2005 R = (12719 / 20093, 1923 / 20093)
      ∧ wRefuted.itemTable 2005 R =
        [(10, 7 / 10, 7 / 10, []), (11, 7 / 10, 21 / 100, ["a5"]), (0, 4 / 5, 2 / 25, ["a7"])] := by
  decide +kernel

/-- FAILS: `Rivalry.belief_le` read against the rival's own evidence, for the same reason. It
survives against the effective opinion (`World.rival_belief_le`), and against own evidence when the
undercuts spare refutations (`World.rival_belief_le_own`). -/
theorem rival_above_own :
    ¬ ∀ (w : World) (y : Nat) (r : Rivalry),
      ∀ p ∈ w.rivalOpinionsAt y r, p.2.belief ≤ (p.1.opinionAt y).belief :=
  fun h => (by decide +kernel :
    ¬ ∀ p ∈ wRefuted.rivalOpinionsAt 2005 ⟨[R, U], by decide⟩, p.2.belief ≤ (p.1.opinionAt 2005).belief)
    (h wRefuted 2005 ⟨[R, U], by decide⟩)

/-! ### With Rivalry -/

/-- A rivalry read on top of the attacks. Core alone, and a world with no attacks: T (7/12, 7/24),
U (7/24, 7/12). With the artefact attack on T's 1990 paper, T is weaker and so U is less disbelieved. -/
theorem rivals_with_attack :
    (rivalry.opinionsAt 2010).map (fun p => (p.2.belief, p.2.disbelief)) = [(7 / 12, 7 / 24), (7 / 24, 7 / 12)]
      ∧ (({ statements := [T, U] } : World).rivalOpinionsAt 2010 rivalry).map (fun p => (p.2.belief, p.2.disbelief))
        = [(7 / 12, 7 / 24), (7 / 24, 7 / 12)]
      ∧ (wRivals.rivalOpinionsAt 2010 rivalry).map (fun p => (p.2.belief, p.2.disbelief))
        = [(308 / 703, 553 / 1406), (553 / 1406, 308 / 703)]
      ∧ wRivals.rivalsAt 2010 = [[("T", .contested), ("U", .contested)]] := by
  decide +kernel

/-- The core `Rivalry` is one round of mutual contradiction. Run to the default depth instead,
the rivals wear each other down: a cycle, and different numbers. -/
theorem rivalry_is_round_one :
    [T, U].map (fun s => ((wRivalsAsAttacks.opinionAtN 1 2010 s).belief, (wRivalsAsAttacks.opinionAtN 1 2010 s).disbelief))
        = (rivalry.opinionsAt 2010).map (fun p => (p.2.belief, p.2.disbelief))
      ∧ wRivalsAsAttacks.numsAt 2010 T = (168 / 239, 35 / 239)
      ∧ wRivalsAsAttacks.cycles.length = 1 := by
  decide +kernel


/-! ### What the review found (2026-11-14)

SYNTHETIC, like everything in this section. -/

/-- One weak paper and one strong one. -/
def V : Statement where
  id := "V"
  text := "X is an A (one weak paper, one strong)"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 20, year := 1990, kind := .textMined, note := "SYNTHETIC" },
    { pmid := 21, year := 1990, kind := .metaAnalysis, note := "SYNTHETIC" }]

/-- Camp G doubts V's weak paper, and also doubts camp H's paper. -/
def G : Statement where
  id := "G"
  text := "camp G"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 22, year := 1995, kind := .mechanistic, note := "SYNTHETIC" }]

/-- Camp H doubts V's strong paper. -/
def H : Statement where
  id := "H"
  text := "camp H"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 23, year := 1995, kind := .metaAnalysis, note := "SYNTHETIC" }]

/-- An answer to camp G, or to camp J. -/
def K : Statement where
  id := "K"
  text := "the answer"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 24, year := 2000, kind := .metaAnalysis, note := "SYNTHETIC" }]

/-- An attacker that is itself disputed: one paper for it, one against. -/
def J : Statement where
  id := "J"
  text := "camp J (disputed)"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 25, year := 1995, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 26, year := 1995, kind := .mechanistic, polarity := .refutes, note := "SYNTHETIC" }]

/-- An attacker whose evidence builds up over twenty years. -/
def slow : Statement where
  id := "slow"
  text := "the 1995 assay is not specific"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 27, year := 1985, kind := .textMined, note := "SYNTHETIC" },
    { pmid := 28, year := 1998, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 29, year := 2005, kind := .metaAnalysis, note := "SYNTHETIC" }]

/-- G attacks V and also attacks H, which attacks V: G is on both sides of V. -/
def wBoth : World where
  statements := [V]
  attacks := [.undercut "g1" G "V" 20, .undercut "g2" G "H" 23, .undercut "h1" H "V" 21]
def aAnswerG : Attack := .undercut "k" K "G" 22

/-- J attacks V's strong paper. -/
def wJ : World where
  statements := [V]
  attacks := [.undercut "j" J "V" 21]
/-- "The paper against J was an artefact": an undercut of a refuting item of the attacker. -/
def aAnswerJ : Attack := .undercut "k" K "J" 26

def wSlow : World where
  statements := [T]
  attacks := [.undercut "s" slow "T" 2]

/-- A second attack on the 1990 paper. -/
def wTwo : World := w1.add (.undercut "a9" doubt "T" 1)

/-- A defender one level further down: an attack on the reply to the rebuttal. -/
def aDefend : Attack := .counter "a9" doubt "a8"

/-- FOUND BY THE REVIEW: answering an attacker can LOWER the target. Camp G attacks V's weak paper
and also camp H, and H attacks V's strong paper. Answering G (strength 9/10) cuts both of G's
attacks to 7/100. That frees H (27/100 to 837/1000), and V falls from 8982/13441 (0.668) to
491202/1370101 (0.359). The data is clean and has no cycle. G works both against V and for it, so
the answer feeds one attack on each side: `sidesOK` and `defends` say so, and it is exactly the
hypothesis of `World.reinstate_sided`. -/
theorem attacker_also_defender :
    wBoth.numsAt 2000 V = (8982 / 13441, 0) ∧ (wBoth.add aAnswerG).numsAt 2000 V = (491202 / 1370101, 0)
      ∧ wBoth.strengths 2000 = [("g1", 7 / 10), ("g2", 7 / 10), ("h1", 27 / 100)]
      ∧ (wBoth.add aAnswerG).strengths 2000
        = [("g1", 7 / 100), ("g2", 7 / 100), ("h1", 837 / 1000), ("k", 9 / 10)]
      ∧ wBoth.defends aAnswerG V = false ∧ (wBoth.add aAnswerG).sidesOK V = false
      ∧ (wBoth.add aAnswerG).problems = [] ∧ (wBoth.add aAnswerG).layered = true := by
  decide +kernel

/-- FOUND BY THE REVIEW: the same, by undercutting a refutation of the attacker. J is disputed: one
paper for it, one against, strength 7/17. "The paper against J was an artefact" makes J stronger
(217/317), and V falls from 87/143 (0.608) to 1311/2900 (0.452). This is why reinstatement needs
`spares` on the attacking statements; `defends` is false and `notes` names J. -/
theorem attacker_refutation_undercut :
    wJ.strengths 2000 = [("j", 7 / 17)]
      ∧ (wJ.add aAnswerJ).strengths 2000 = [("j", 217 / 317), ("k", 9 / 10)]
      ∧ wJ.numsAt 2000 V = (87 / 143, 0) ∧ (wJ.add aAnswerJ).numsAt 2000 V = (1311 / 2900, 0)
      ∧ wJ.defends aAnswerJ V = false
      ∧ (wJ.add aAnswerJ).notes
        = ["J: a refuting item is undercut, so belief can rise above its own evidence"] := by
  decide +kernel

/-- A DISPUTED ATTACKER. The strength of an attack is the belief in its statement. Disbelief in the
attacker counts only through fusion, where it takes a share of the mass: one paper for J and one
against give belief 7/17 and disbelief 7/17, so the attack has strength 7/17 (0.412) and V stands at
87/143 (0.608). With the paper against J removed the strength is 7/10 and V stands at 408/919
(0.444). An attacker disputed evenly by many papers tends to strength 1/2, not 0. -/
theorem contested_attacker :
    ((J.opinionAt 2000).belief, (J.opinionAt 2000).disbelief) = (7 / 17, 7 / 17)
      ∧ wJ.numsAt 2000 V = (87 / 143, 0)
      ∧ (wJ.add (.undercut "j2" { J with id := "J2", evidence := J.evidence.take 1 } "V" 21)).strengths 2000
        = [("j", 7 / 17), ("j2", 7 / 10)]
      ∧ ({ statements := [V], attacks := [.undercut "j2" { J with id := "J2", evidence := J.evidence.take 1 } "V" 21] } : World).numsAt 2000 V
        = (408 / 919, 0) := by
  decide +kernel

/-- TWO ATTACKERS ON ONE ITEM multiply: strengths 7/10 and 3/10 leave 3/10 × 7/10 of the 1990
paper, 147/1000 of its 7/10. -/
theorem two_on_one_item :
    wTwo.itemTable 2000 T = [(1, 7 / 10, 147 / 1000, ["a1", "a9"]), (2, 7 / 10, 7 / 10, [])]
      ∧ wTwo.numsAt 2000 T = (6412 / 8971, 0) ∧ wTwo.problems = [] ∧ wTwo.notes = [] := by
  decide +kernel

/-- The checker names the same attack entered twice (which would count twice), and two different
statements under one id (an aim at that id would hit both). -/
theorem entered_twice :
    (w1.add (.undercut "a1b" artefact "T" 1)).problems
        = ["attacks a1 and a1b: the same statement with the same aim, counted twice"]
      ∧ (w1.add (.undercut "x" { artefact with evidence := [] } "T" 2)).problems
        = ["different statements share the id artefact"] := by
  decide +kernel

/-- TIMING, evidence in several years. The attack on the 1995 paper has papers in 1985, 1998 and
2005. Its strength is 0, then 3/10, 58/79, 247/268 as they appear. The 1985 paper is older than its
target: the 1995 paper arrives already weakened (56/73, not 14/17). -/
theorem builds_up :
    [1984, 1985, 1990, 1995, 1998, 2005].map (fun y => (y, wSlow.strengths y, wSlow.numsAt y T)) =
      [(1984, [("s", 0)], 0, 0), (1985, [("s", 3 / 10)], 0, 0), (1990, [("s", 3 / 10)], 7 / 10, 0),
        (1995, [("s", 3 / 10)], 56 / 73, 0), (1998, [("s", 58 / 79)], 4942 / 6871, 0),
        (2005, [("s", 247 / 268)], 18172 / 25771, 0)] := by
  decide +kernel

/-- ORDER. Listing the attacks the other way round changes no opinion, in any year, at any depth,
for any statement (`World.opinionAtN_perm`). -/
theorem order_free (n y : Nat) (s : Statement) :
    ({ w3 with attacks := w3.attacks.reverse } : World).opinionAtN n y s = w3.opinionAtN n y s :=
  World.opinionAtN_perm (List.reverse_perm _) n y s

/-- The order of the items inside a statement does not matter either (fusion adds counts). Pinned
here, not proved in general: with a repeated PMID the first entry is the one kept. -/
theorem evidence_order_free :
    w2.numsAt 2005 { T with evidence := T.evidence.reverse } = w2.numsAt 2005 T
      ∧ wRefuted.numsAt 2005 { R with evidence := R.evidence.reverse } = wRefuted.numsAt 2005 R := by
  decide +kernel

/-- REINSTATEMENT down a longer chain. In `w3` the reply `a8` has put `T` down again. An attack on
`a8` is on `T`'s side (`a1` against, `a2` for, `a8` against, `a9` for), so adding it never lowers
`T`. The reply `a8` itself is on the other side, and `defends` says no. -/
theorem sides :
    (w3.add aDefend).sideTable T = [("a1", true), ("a2", false), ("a8", true), ("a9", false)]
      ∧ w3.defends aDefend T = true ∧ w2.defends (.counter "a8" reply "a2") T = false
      ∧ w1.defends aRebuttal T = true ∧ w1.defends aRebutItem T = true
      ∧ w1.defends aRebutWhole T = true := by
  decide +kernel

theorem T_reinstated_deep (n y : Nat) :
    (w3.opinionAtN n y T).belief ≤ ((w3.add aDefend).opinionAtN n y T).belief :=
  World.reinstate_of_defends w3 aDefend T (by decide +kernel) n y

/-- A CYCLE HAS A PROVED INTERVAL. For the two camps: between 3129/10000 and 553/1000 from rounds 3
and 2, between 363321/1000000 (0.363) and 48097/100000 (0.481) from rounds 5 and 4. In a world with
no cycle the two ends are equal. -/
theorem cycle_bracket :
    wCycle.bracketAt 2000 P = (3129 / 10000, 553 / 1000)
      ∧ wCycle.bracketAt 2000 P 2 = (363321 / 1000000, 48097 / 100000)
      ∧ w2.bracketAt 2005 T = (4396 / 5443, 4396 / 5443)
      ∧ wRivalsAsAttacks.bracketAt 2010 T = (168 / 239, 119 / 155) := by
  decide +kernel

/-- Every round from the fourth on stays inside that interval, however deep (`opinionAtN_between`). -/
theorem cycle_between (m : Nat) (hm : 4 ≤ m) :
    363321 / 1000000 ≤ (wCycle.opinionAtN m 2000 P).belief
      ∧ (wCycle.opinionAtN m 2000 P).belief ≤ 48097 / 100000 := by
  have e1 : (wCycle.opinionAtN 5 2000 P).belief = 363321 / 1000000 := by decide +kernel
  have e2 : (wCycle.opinionAtN 4 2000 P).belief = 48097 / 100000 := by decide +kernel
  have h := World.opinionAtN_between wCycle (by decide +kernel) 2000 (s := P) (by decide +kernel) 2 m hm
  exact ⟨e1.symm.le.trans h.1, h.2.trans e2.le⟩

/-- NEVER ABOVE with no hypothesis. `R` has refuting items and two of them are undercut, so it rises
above its own evidence (7/29 to 12719/20093), but in no year and at no depth above 7/10, what its
one supporting paper gives alone. -/
theorem R_never_above_support (n y : Nat) :
    (wRefuted.opinionAtN n y R).belief ≤ unopposed (R.opinionAt y) :=
  World.opinionAtN_belief_le_unopposed wRefuted n y R

theorem R_support_alone : unopposed (R.opinionAt 2005) = 7 / 10 := by decide +kernel

/-- A CONTRADICTION BY AN UNDISPUTED STATEMENT IS ITS PAPERS ENTERED AS REFUTATIONS
(`neg_against_of_supports`). `U` contradicting `T` gives the same opinion as `U`'s paper entered on
`T` as a refuting item. So a case that does both counts the paper twice. -/
theorem contradiction_is_refuting_items :
    wContra.numsAt 2010 T = (7 / 12, 7 / 24)
      ∧ (({ T with evidence := T.evidence ++
          [{ pmid := 6, year := 2010, kind := .mechanistic, polarity := .refutes }] } : Statement).opinionAt 2010).belief
        = 7 / 12 := by
  decide +kernel

/-- `notes` names a contradiction between two members of a stored rivalry: read through
`rivalOpinionsAt` it would count twice. -/
theorem notes_found :
    ({ wRefuted with attacks := wRefuted.attacks ++ [.contradict "a4" U "R"] } : World).notes =
      ["R: a refuting item is undercut, so belief can rise above its own evidence",
        "attack a4: U contradicts its rival R, and the rivalry does the same"] := by
  decide +kernel

end Example

end BioLean.Proto.Attack
