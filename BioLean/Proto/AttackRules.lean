import BioLean.Proto.Attack

/-!
# Prototype (program 11b): four rule changes for attacks, each a switch

PROTOTYPE, not core. Written by hand. It imports `BioLean.Proto.Attack` (program 11) and changes
nothing in it or in the core. Nothing here is imported by `BioLean.lean`. Check it alone with
`lake env lean BioLean/Proto/AttackRules.lean`; build it with `lake build BioLean.Proto.AttackRules`.

**Why.** Program 11 showed that attacks get each paper's weight by year right and do not fix the
verdicts (`docs/programs/11-attack-and-reinstatement.md`). Four causes were named. This file holds
one rule change for each, as a switch, with everything else frozen (`docs/reflect-2026-11-14.md`).
There is no decay, no end year and no "abandoned" verdict here either.

**Input.** A program 11 `World`, untouched, and a side table `Kinds` from attack id to `Kind`.
Four kinds are aimed at an item: `method` (the method could not see it, or was weak), `reidentify`
(the result was really something else), `nonreplication` (a direct failed replication),
`retraction` (a notice, or a formal finding of misconduct). `contradiction` is aimed at a
statement and `reply` at an attack. `Kinds.fill w items` adds the two kinds the aim decides, so a
case lists only its attacks on items. `kindProblems` reports an attack with no kind, a kind listed
twice, a kind that does not fit its aim, and a retraction that does not say which item is the
notice.

**The switches** (`Rules`). `Rules.baseline` has all four off. `Rules.s1` to `Rules.s4` have one
on each, `Rules.allBelief` has S1, S2 and S3, `Rules.all` has all four. `Rules.grid` names those
seven; `Rules.combos` lists all sixteen.

* S1 `replyAdds`. Off: a reply multiplies the attacked attack's strength by `1 - strength`. On: the
  reply is fused into that attack's opinion as disbelief (`Opinion.against`), like any evidence
  against it. It acts on the one attack it is aimed at, not on the attacking statement's other
  attacks.
* S2 `refuteOnReidentify`. Off: an attack on an item only undercuts it. On: a `reidentify` or
  `nonreplication` attack still undercuts its item and ALSO counts against the statement, as a
  contradiction of the same strength would, if it hits a supporting item published by the year
  asked. Each attacking statement counts ONCE per target, at the strength of its strongest such
  attack (its contradictions of that target included): one paper that undercuts two reports is one
  refuting item. `method` and `retraction` attacks only undercut. GUARD: if a paper of the
  attacking statement is already entered on the target as a refuting item, the record counts it
  against the target already and S2 adds nothing for that statement (`recordedAgainst`).
* S3 `noticeDefinitional`. A notice is recognised by its attack's kind, `retraction`. On: that
  attack's strength is computed from its statement with THE NOTICE weighed as `definitional`
  (999/1000), so the retracted paper keeps 1/1000 of its weight. Which item is the notice:
  `.retraction` alone means the statement's only supporting item; `.retraction pmid` names it when
  the statement holds more (a news report, an expression of concern). Every other item, every
  other attack by the same statement, and the statement's own opinion when it is asked about
  directly keep their kinds as entered (`Rules.stmtOf`, `asNotice`). If the notice cannot be told,
  the checker says so and S3 leaves that attack as entered.
* S4 `strength`. `belief`: an attack's strength is the belief in its opinion. `beliefMinusDisbelief`:
  belief minus disbelief, floored at 0 (`net`). It is read wherever a strength is used: undercut,
  contradiction, reply, and what S2 adds. A rival in a `Rivalry` is still read through its belief.

**The evaluator.** `Rules.opinionAt r w ks year s`, with the rounds, the depth and the cycle
behaviour of `World.opinionAt`. The helpers have the names they have in `Attack.lean`, with the
rules first and the kind table after the world (section 5).

**Proved.** Baseline: `opinionAt_baseline`, with every switch off the evaluator IS
`World.opinionAt`, for every world, kind table, year and statement, so all of `Attack.lean` holds
for `Rules.baseline`. For EVERY setting of the four switches, every world and every kind table:

* conservative: `Rules.opinionAt_of_no_attacks`, `Rules.opinionAtN_of_not_aimed`;
* never above, which is both "an undercut never raises belief" and "the restored belief never
  exceeds the un-attacked value": `Rules.opinionAt_belief_le` (under `World.spares`, as before) and
  `Rules.opinionAt_belief_le_unopposed` (no hypothesis). So no number of replies turns an attack
  into support;
* reinstatement: `Rules.reinstate_sided`, `Rules.reinstate_of_defends` (under `World.defends`, as
  before). They now say two things: an answer never lowers the target's belief, and never raises
  its disbelief. The second is what S2 needs: an answered re-identification refutes less;
* timing: `Rules.strength_of_unpublished`, `Rules.opinionAt_before`; graded:
  `Rules.opinionAtN_of_strength_zero`;
* order: `Rules.opinionAt_perm`;
* no decay: `Rules.forall_opinionAt`; depth: `Rules.opinionAtN_of_layered`,
  `Rules.opinionAtN_of_settled`, `Rules.flipsAt_of_layered`; cycles: `Rules.opinionAtN_between`,
  `Rules.opinionAtN_of_alternates`; rivalry: `Rules.rival_belief_le`.

Each switch changes only what it is meant to: `Rules.s2_inert` (no `reidentify` or
`nonreplication` attack: S2 changes nothing), `Rules.s3_inert` (no `retraction` attack: S3 changes
nothing), `net_belief_of_supports` (an attacker nothing counts against: S4 reads it as before).

So none of the six properties of program 11 is lost by any switch, and none loses its condition:
`spares` and `defends` are still needed (`Example.conditions_still_needed`).

**One thing IS lost, outside the six: with S4 or S2 a cycle need not close in.** In program 11 the
rounds of a cyclic world swing in towards one answer. The interval of `opinionAtN_between` still
holds under every setting, but with S4 the rounds can alternate between two answers for ever
(`Example.s4_alternates`: established on even rounds, contested on odd, for every round), and with
S2 a cycle of re-identifications between strong papers stays wide open
(`Example.s2_cycle_stays_open`: both camps refuted at depth 3, both established at depth 4). The
verdict `verdictAt` gives is then decided by whether the number of attacks is odd or even. This is
not a toy. Run with `#eval` on the eight cyclic worlds of program 11, every item attack read as
`method` (not pinned here): under S4, Hpylori `wRivalAttacks` reads "H. pylori" in 1988 contested
at one depth and established at the next, and Chemiosmosis09 `wCycle` has four such flips; under
`Rules.all`, Neurogenesis `wB` has two. The baseline has one flip in the eight worlds, 0.001 from
a threshold. `Rules.flipsAt` is the check: pin it empty, or report what it lists.

**What each switch does change** (section 7, and pinned in section 8):

* S1. With the same strengths going in, one reply takes off no more than multiplying did
  (`Rules.s1_strength_ge`), so a single reply restores less than in program 11. Along a chain this
  turns round: an answered reply keeps more of its own strength under S1, so the first attack can
  end weaker and its target HIGHER than in program 11 (`Example.s1_three_links`, 0.755 against
  0.741). Multiplying caps an attack at `(1 - ρ) / ρ` counts whatever its evidence
  (`reply_multiplies_caps`); adding divides its count by one plus the reply's
  (`reply_adds_divides`). In the amyloid AM-20 miniature one review takes 98.4 percent off the
  trials in the baseline and 60 percent with S1; the verdict goes from established to contested.
  A reply to an attack becomes the same as a contradiction of the attacking statement, for that
  one attack (`Example.s1_reply_adds`). A heavily answered attack tends to 0 and never reaches it
  (`Example.s1_heavily_answered`).
* S2. "An undercut adds no disbelief" is gone, by design, for two kinds. Disbelief can pass its
  un-attacked value; belief cannot. S2 can raise a belief above its BASELINE value, when the
  re-identified paper belongs to an attacker (`Example.s2_above_baseline`). An answered
  re-identification refutes less, not nothing (`Example.s2_reply_takes_it_back`). Cycles: above.
* S3. Nothing among the properties. It is inert where no attack is a retraction (`Rules.s3_inert`).
* S4. With S1, a reply that outweighs its attack cancels it outright: strength 0, the target back
  at exactly its un-attacked value (`Example.s1_s4_cancels`). The baseline never removes an attack
  entirely. Cycles: above.

**What each switch would cost in the core** (on top of the costs listed in `Attack.lean`).

1. S1: no new operator and no new type. One line of the evaluator changes from `discount` to
   `fuse` with `against`. `Aim.attack` then differs from `Aim.statement` only in scope.
2. S2: a kind on every attack. That is a new field on `Attack`, or this side table, and a new
   thing to curate: Lean checks that a kind fits its aim, never that it is true of the paper. About
   20 lines of evaluator, most of them the "once per attacking statement" rule and the guard. One
   paper then counts twice on purpose (it undercuts and it refutes), so the rule "each paper once"
   gets an exception. `Derivation.axioms` would have to list such an attack as evidence against.
3. S3: nothing in the core if the kind table is kept. Without it, a new `EvidenceKind` for a
   notice and one line in `EvidenceModel.standard`; `definitional` means "true by definition" and
   a notice is not that. The residue stays above 0 while `EvidenceModel.lt_one` stands.
4. S4: one definition (`net`). Attackers would then be read differently from rivals, unless
   `Rivalry` changes too, which is a core change with `Rivalry.belief_le` to re-prove. And a world
   with a cycle would need a rule for rounds that never settle.

**Reviewed 2026-11-14** (a second pass by a reader who did not write it). What it found and what
was changed, each pinned in section 8:

* baseline: the general theorem stands. It was also run on 51 real worlds of the nine program 11
  case studies (every statement, year 0 and every evidence year, five depths, the stored
  rivalries; eight of the worlds have a cycle), with `#eval`: the same numbers as `Attack.lean`
  everywhere;
* S2 counted a paper twice when it was also entered on the target as a refuting item, and said
  nothing (`wRefutingItem`: 553/1406 against became 1106/1959; in the real dual-entry world
  Chemiosmosis09 `wDouble`, 1964, 20/79 against became 40/99). Now guarded, and reported by
  `kindNotes` (`Example.s2_on_record`). A rival that re-identifies its rival's paper is reported
  too (`Example.s2_rival_note`);
* S3 weighed EVERY supporting item of the attacking statement as a notice. Two of the amyloid
  notice statements hold a 2022 news report or expression of concern beside the notice, so the
  retracted paper lost all but 1/1000 two or three years before it was retracted. The notice is
  now one named item, and the checker asks for the name (`Example.s3_names_the_notice`);
* "S1 restores less than program 11, never more" was claimed of the evaluator and is true of one
  round only (`Example.s1_three_links`);
* the round treatment no longer settles under S4 and S2 (above). `flipsAt`, `verdictPairAt`,
  `alternatesAt` and `opinionAtN_of_alternates` were added;
* S2 inert without a marked attack was pinned on examples; it is now `Rules.s2_inert`.

**Limits.**

* The kind is the curator's reading. An attack on an item with no kind is read as `method`.
* S2 counts by attacking statement id. Two attacking statements that cite one paper count twice.
  With S2 on, two contradictions of one target by one statement also count once, where the
  baseline counts both; `World.problems` reports that entry.
* The S2 guard matches by PMID. Non-paper evidence (PMID 0) never matches. If only some of the
  attacker's papers are on record against the target, S2 still adds nothing, so the others are not
  counted against it; `kindNotes` says when. A contradiction whose paper is also a refuting item
  counts twice under every setting, as in program 11; `kindNotes` says that too.
* S2 adds nothing for a re-identified REFUTING item (`Example.s2_refuting_item`).
* S3 needs the notice named when the attacking statement holds more than one supporting item.
* With S1 a reply still never removes everything unless S4 is on, and it still takes more than
  half of an attack whenever the reply's own count is above 1 (a review counts 3/2). S1 does not
  make "one review cannot cancel ten trials" true in full: it turns 98.4 percent into 60.
* A world with a cycle: see above. `flipsAt` compares two rounds; equal verdicts at two rounds are
  not a proof that every later round agrees, except in a world with no cycle.
* Not carried over from `Attack.lean`: `World.reinstate` (use `Rules.reinstate_of_defends`) and
  `World.fixed_between`. The order of the items inside a statement is pinned, not proved, as there.
* `Kind` is also the name of a core type (`BioLean.Kind`). With both namespaces open, write
  `.method`, `.reidentify` and so on against the type `Kinds`, or
  `BioLean.Proto.AttackRules.Kind` in full.
* Speed, kernel `decide`, one theorem at a time on a busy shared machine. A made-up world of 30
  statements, 60 items and 20 attacks: one `numsAt` with every switch on about 0.25 s
  (`Attack.lean` on the same query: 0.1 s), all seven settings 0.9 s, the verdict on all 30
  statements 1.3 s, `checks` 2.1 s, `flipsAt` 4.2 s, `kindNotes` 0.5 s.

Case authors: `def ks : Kinds := Kinds.fill w [("palmer>doenges", .nonreplication), ..]`, pin
`checks w ks = []`, read `kindNotes w ks`, then `Rules.s2.numsAt w ks 1954 s`,
`r.verdictAt`, `r.timeline`, `r.itemTable`, `r.strengths`, `r.countersAt`, `r.rivalVerdictsAt`, or
all seven named settings at once with `numsBy w ks y s`, `verdictsBy w ks y s` and
`timelinesBy w ks s ys`. If `w.cycles` is not empty, also pin `r.flipsAt w ks y` for each setting
and year reported.
-/

namespace BioLean.Proto.AttackRules
open BioLean BioLean.Proto.Attack

/-! ## 1. Rules and kinds -/

/-- S4. How an attacking statement's opinion is read as a strength. -/
inductive StrengthRule
  /-- Its belief. As program 11 built it, and as `Rivalry` reads a rival. -/
  | belief
  /-- Its belief minus its disbelief, floored at 0. -/
  | beliefMinusDisbelief
  deriving DecidableEq, Repr

/-- The four switches of program 11b. Every default is program 11 as built. -/
structure Rules where
  /-- S1. A reply (an attack on an attack) is fused into the attacked attack's opinion as
  disbelief, so it adds. Off: it multiplies the attack's strength by `1 - strength`. -/
  replyAdds : Bool := false
  /-- S2. A re-identification or a failed replication undercuts its item and also counts once
  against the statement that item supported. Off: it only undercuts. -/
  refuteOnReidentify : Bool := false
  /-- S3. The supporting items of a retraction-kind attack's statement are weighed as
  `definitional`. Off: as entered. -/
  noticeDefinitional : Bool := false
  /-- S4. -/
  strength : StrengthRule := .belief
  deriving DecidableEq, Repr

namespace Rules

/-- Program 11 as built. -/
def baseline : Rules := {}
/-- One switch each. -/
def s1 : Rules := { replyAdds := true }
def s2 : Rules := { refuteOnReidentify := true }
def s3 : Rules := { noticeDefinitional := true }
def s4 : Rules := { strength := .beliefMinusDisbelief }
/-- S1, S2 and S3 on, strength read as belief. -/
def allBelief : Rules := { replyAdds := true, refuteOnReidentify := true, noticeDefinitional := true }
/-- Every switch at its new setting: S1, S2 and S3 on, strength read as belief minus disbelief. -/
def all : Rules := { allBelief with strength := .beliefMinusDisbelief }

/-- The seven settings a case reports, by name. -/
def grid : List (String × Rules) :=
  [("baseline", baseline), ("S1", s1), ("S2", s2), ("S3", s3), ("S4", s4), ("S1+S2+S3", allBelief),
    ("all", all)]

/-- All sixteen settings. -/
def combos : List Rules :=
  [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].flatMap fun c =>
    [StrengthRule.belief, .beliefMinusDisbelief].map fun d => ⟨a, b, c, d⟩

end Rules

/-- What an attack says about its target. A side table from attack id to kind carries it, so
`Attack.lean` is untouched: a program 11 `World` plus a `Kinds` table is the whole input. -/
inductive Kind
  /-- The method could not see it, or was weak. Removes support; adds nothing against. -/
  | method
  /-- The result was really something else. -/
  | reidentify
  /-- A direct failed replication. -/
  | nonreplication
  /-- A retraction notice or a formal finding of misconduct. `notice` is the PMID of the notice
  among the supporting items of the attacking statement. Leave it out (0) when the notice is that
  statement's only supporting item; `kindProblems` says when it is not. -/
  | retraction (notice : Nat := 0)
  /-- "That claim is false": aimed at a whole statement. -/
  | contradiction
  /-- "That attack does not apply": aimed at an attack. -/
  | reply
  deriving DecidableEq, Repr

/-- Attack id to kind. The first entry for an id is the one read. -/
abbrev Kinds := List (String × Kind)

/-- The kind of an attack, if the table has one. -/
def kindOf (ks : Kinds) (a : Attack) : Option Kind := ks.lookup a.id

namespace Kind

def name : Kind → String
  | .method => "method"
  | .reidentify => "reidentify"
  | .nonreplication => "nonreplication"
  | .retraction p => if p = 0 then "retraction" else s!"retraction (notice pmid {p})"
  | .contradiction => "contradiction"
  | .reply => "reply"

/-- Does the kind fit the aim? A reply aims at an attack, a contradiction at a statement, the
other four at an item. -/
def fits : Kind → Aim → Bool
  | .reply, .attack _ => true
  | .contradiction, .statement _ => true
  | .method, .item _ _ _ => true
  | .reidentify, .item _ _ _ => true
  | .nonreplication, .item _ _ _ => true
  | .retraction _, .item _ _ _ => true
  | _, _ => false

/-- Under S2, does an attack of this kind also count against the statement? -/
def refutes : Kind → Bool
  | .reidentify | .nonreplication => true
  | _ => false

/-- Is this a retraction, whichever notice it names? -/
def isRetraction : Kind → Bool
  | .retraction _ => true
  | _ => false

end Kind

/-- The kinds the aim alone decides: `reply` for every attack on an attack, `contradiction` for
every attack on a whole statement. Attacks on an item are left out: the curator says which of the
four item kinds each one is. -/
def Kinds.fromAims (w : World) : Kinds :=
  w.attacks.filterMap fun a =>
    match a.target with
    | .attack _ => some (a.id, .reply)
    | .statement _ => some (a.id, .contradiction)
    | .item _ _ _ => none

/-- Does the table give this attack the kind `retraction`? S3 reads nothing else. -/
def isRetractionAttack (ks : Kinds) (a : Attack) : Bool :=
  match kindOf ks a with
  | some k => k.isRetraction
  | none => false

/-- The supporting items of a statement. -/
def supporting (s : Statement) : List Evidence := s.evidence.filter fun e => decide (e.polarity = .supports)

/-- S2 GUARD. The papers of `a`'s statement that the record already holds as refuting items of `s`,
by PMID (PMID 0 marks non-paper evidence and never matches). When there is one, the record already
counts the attacking statement against `s`, and S2 adds nothing for it: a paper counts against a
claim once. -/
def recordedAgainst (s : Statement) (a : Attack) : List Nat :=
  (s.evidence.filter fun e =>
    decide (e.polarity = .refutes) && e.pmid != 0 && a.stmt.pmids.contains e.pmid).map (·.pmid)

/-- A kind table for a program 11 world: the curator's kinds for the attacks on items, then the
kinds the aim decides. -/
def Kinds.fill (w : World) (items : Kinds) : Kinds := items ++ Kinds.fromAims w

def aimWord : Aim → String
  | .item _ _ _ => "an item"
  | .statement _ => "a statement"
  | .attack _ => "an attack"

/-- KIND CHECKER. Empty when every attack of the world has a kind, no attack is listed twice, each
kind fits its aim, and every retraction says which item is the notice. The evaluator reads an item
attack with no kind as `method`, and leaves a retraction whose notice it cannot tell as entered, so
pin `kindProblems w ks = []` (or `checks w ks = []`) in every case. A table entry for an attack
that is not in the world is not a mistake (a case runs one table over several sub-worlds);
`kindNotes` lists those.

A retraction is checked like this. `.retraction` with no PMID: the attacking statement must have
exactly one supporting item, which is the notice. `.retraction pmid`: that PMID must be a
supporting item of the attacking statement. -/
def kindProblems (w : World) (ks : Kinds) : List String :=
  (repeated (ks.map (·.1))).map (fun id => s!"the kind table lists attack {id} twice") ++
  (w.attacks.filterMap fun a =>
    match kindOf ks a with
    | none => some s!"attack {a.id}: no kind"
    | some k =>
      if k.fits a.target then none
      else some s!"attack {a.id}: kind {k.name} does not fit an aim at {aimWord a.target}") ++
  w.attacks.filterMap fun a =>
    match kindOf ks a with
    | some (.retraction p) =>
      if p = 0 then
        if (supporting a.stmt).length = 1 then none
        else
          some (s!"attack {a.id}: kind retraction, and its statement has {(supporting a.stmt).length} " ++
            "supporting items; name the notice with `.retraction <pmid>` (until then S3 leaves this " ++
            "attack as entered)")
      else if (supporting a.stmt).any (·.pmid == p) then none
      else
        some (s!"attack {a.id}: kind retraction names notice pmid {p}, which is not a supporting item " ++
          "of its statement (S3 leaves this attack as entered)")
    | _ => none

/-- Every mistake the two checkers find: `World.problems`, then `kindProblems`. -/
def checks (w : World) (ks : Kinds) : List String := w.problems ++ kindProblems w ks

/-! ## 2. The evaluator -/

/-- S4. An opinion read as belief minus disbelief, floored at 0. No disbelief is left, so wherever
the baseline reads a strength as `belief`, this reads `max 0 (belief - disbelief)`. -/
def net (o : Opinion) : Opinion where
  belief := if o.disbelief ≤ o.belief then o.belief - o.disbelief else 0
  disbelief := 0
  uncertainty := 1 - (if o.disbelief ≤ o.belief then o.belief - o.disbelief else 0)
  belief_nonneg := by split <;> linarith
  disbelief_nonneg := le_rfl
  uncertainty_pos := by split <;> linarith [o.belief_lt_one, o.disbelief_nonneg]
  sum_eq_one := by ring

/-- S3. Is `e` the notice among the items of the notice statement `s`? With `pmid = 0`: `e` is the
statement's ONLY supporting item. Otherwise: `e` is a supporting item with that PMID. So a news
report or an expression of concern that sits in the same statement is never taken for the notice. -/
def isNotice (s : Statement) (pmid : Nat) (e : Evidence) : Bool :=
  decide (e.polarity = .supports) &&
    (if pmid = 0 then (supporting s).length == 1 else e.pmid == pmid)

/-- S3. A notice statement with its notice weighed as `definitional`. Every other item, and the id,
text, claim, PMIDs, years and notes, are untouched, so every aim that found an item still finds
it. With `pmid = 0` and more than one supporting item nothing is changed. -/
def asNotice (s : Statement) (pmid : Nat := 0) : Statement :=
  { s with evidence := s.evidence.map fun e =>
      if isNotice s pmid e then { e with kind := .definitional } else e }

/-- The strongest of a list of opinions, by belief; vacuous for none. -/
def strongest : List Opinion → Opinion
  | [] => .vacuous
  | o :: os => if o.belief ≤ (strongest os).belief then strongest os else o

/-- The published items of `s` fused, each one undercut first. `Attack.effOn` before its
contradictions. -/
def itemsOn [EvidenceModel] (st : State) (y : Nat) (s : Statement) : Opinion :=
  (s.asOf y).distinctEvidence.foldl (fun acc e => acc.fuse (itemOpinion st s e)) .vacuous

/-- S2. Does the table give this attack a kind that also counts against the statement:
`reidentify` or `nonreplication`? An attack with no kind does not. -/
def refutingKind (ks : Kinds) (a : Attack) : Bool :=
  match kindOf ks a with
  | some k => k.refutes
  | none => false

/-- S2. Does attack `a` re-identify, or fail to replicate, a supporting item of `s` published by
`y`, with no paper of its statement already on `s` as a refuting item (`recordedAgainst`)? -/
def refutesItemOf (ks : Kinds) (y : Nat) (s : Statement) (a : Attack) : Bool :=
  refutingKind ks a &&
    ((s.asOf y).distinctEvidence.any fun e => decide (e.polarity = .supports) && a.target.hitsItem s e) &&
    (recordedAgainst s a).isEmpty

/-- Is the aim at a whole statement? -/
def isWhole : Aim → Bool
  | .statement _ => true
  | _ => false

/-- Does every statement contradict a given target through at most one attack? Decidable. When
false, `World.problems` names the pair. -/
def contradictsOnce (w : World) : Bool :=
  decide ((w.attacks.filter fun a => isWhole a.target).map fun a => (a.target, a.stmt.id)).Nodup

/-- S2. Does attack `a` count against `s` as a whole: a contradiction of it, or a re-identification
or failed replication of one of its supporting items? -/
def countersOf (ks : Kinds) (y : Nat) (s : Statement) (a : Attack) : Bool :=
  a.target.hitsStatement s || refutesItemOf ks y s a

/-- S2. The attacks of the state that count against `s` as a whole. -/
def counterPool (ks : Kinds) (st : State) (y : Nat) (s : Statement) : State :=
  st.filter fun p => countersOf ks y s p.1

namespace Rules

/-- S4. A strength opinion as the rules read it. -/
def read (r : Rules) (o : Opinion) : Opinion :=
  match r.strength with
  | .belief => o
  | .beliefMinusDisbelief => net o

/-- S3. The statement an attack's strength is computed from. A retraction-kind attack has its
notice weighed as `definitional` (`asNotice`); every other attack, and every statement asked about
directly, keeps its kinds as entered. -/
def stmtOf (r : Rules) (ks : Kinds) (a : Attack) : Statement :=
  match r.noticeDefinitional, kindOf ks a with
  | true, some (.retraction p) => asNotice a.stmt p
  | _, _ => a.stmt

/-- What counts against `s` as a whole, as strengths.

S2 off: each contradiction of `s`, as in `Attack.effOn`.

S2 on: each attacking statement counts ONCE, at the strength of its strongest attack among its
contradictions of `s` and its re-identifications or failed replications of supporting items of
`s`. So one paper that undercuts two reports is one refuting item, not two. -/
def counters (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement) : List Opinion :=
  if r.refuteOnReidentify then
    ((counterPool ks st y s).map (·.1.stmt.id)).dedup.map fun id =>
      strongest (((counterPool ks st y s).filter fun p => p.1.stmt.id == id).map (·.2))
  else (wholeAttackers st s).map (·.2)

variable [EvidenceModel]

/-- The effective opinion of `s` in `y`, given the strength of every attack: the published items,
each undercut first, then every counter fused in as disbelief (`Opinion.against`). -/
def effOn (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement) : Opinion :=
  (r.counters ks st y s).foldl (fun acc o => acc.fuse o.against) (itemsOn st y s)

/-- The strength of attack `a` in `y`, as an opinion, given the strength of every attack.

The effective opinion of its statement (S3: of its notice), then the replies aimed at `a`. S1 off:
discounted by the product of `1 - strength`. S1 on: each reply fused in as disbelief. Then read as
a strength (S4). The belief of the result is the strength. -/
def attackOpinion (r : Rules) (ks : Kinds) (st : State) (y : Nat) (a : Attack) : Opinion :=
  r.read
    (if r.replyAdds then
      (linkAttackers st a).foldl (fun acc p => acc.fuse p.2.against) (r.effOn ks st y (r.stmtOf ks a))
    else weaken (r.effOn ks st y (r.stmtOf ks a)) ((linkAttackers st a).map (·.2)))

/-- One round: every attack's strength recomputed from the strengths in `st`. -/
def step (r : Rules) (w : World) (ks : Kinds) (y : Nat) (st : State) : State :=
  w.attacks.map fun a => (a, r.attackOpinion ks st y a)

/-- Round `n` in year `y`. Round 0 has every strength at 0, as in `World.state`. -/
def state (r : Rules) (w : World) (ks : Kinds) (y : Nat) : Nat → State
  | 0 => w.attacks.map fun a => (a, .vacuous)
  | n + 1 => r.step w ks y (r.state w ks y n)

/-- The strength of attack `a` at round `n`, as an opinion. -/
def strengthAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) : Nat → Attack → Opinion
  | 0, _ => .vacuous
  | n + 1, a => r.attackOpinion ks (r.state w ks y n) y a

/-- The effective opinion of `s` in `y` after `n` rounds. -/
def opinionAtN (r : Rules) (w : World) (ks : Kinds) (n y : Nat) (s : Statement) : Opinion :=
  r.effOn ks (r.state w ks y n) y s

/-- THE EVALUATOR. The effective opinion of `s` in `y` under the rules: `World.opinionAt` with the
switches. The depth is `World.depth`, one more than the number of attacks. -/
def opinionAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) : Opinion :=
  r.opinionAtN w ks w.depth y s

end Rules

/-! ## 3. Baseline: all switches off is `Attack.lean` exactly -/

section
variable [EvidenceModel]

/-- With S2 off the effective opinion is `Attack.effOn`. -/
theorem effOn_of_s2_off {r : Rules} (h : r.refuteOnReidentify = false) (ks : Kinds) (st : State)
    (y : Nat) (s : Statement) : r.effOn ks st y s = Attack.effOn st y s := by
  simp [Rules.effOn, Rules.counters, h, itemsOn, Attack.effOn, List.foldl_map]

theorem attackOpinion_baseline (ks : Kinds) (st : State) (y : Nat) (a : Attack) :
    Rules.baseline.attackOpinion ks st y a = Attack.attackOpinion st y a := by
  simp [Rules.attackOpinion, Rules.read, Rules.stmtOf, Rules.baseline, Attack.attackOpinion,
    effOn_of_s2_off]

theorem state_baseline (w : World) (ks : Kinds) (y n : Nat) :
    Rules.baseline.state w ks y n = w.state y n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show w.attacks.map (fun a => (a, Rules.baseline.attackOpinion ks (Rules.baseline.state w ks y n) y a))
      = w.attacks.map (fun a => (a, Attack.attackOpinion (w.state y n) y a))
    rw [ih]; simp [attackOpinion_baseline]

/-- BASELINE, at every depth, for every world, kind table, year and statement. -/
theorem opinionAtN_baseline (w : World) (ks : Kinds) (n y : Nat) (s : Statement) :
    Rules.baseline.opinionAtN w ks n y s = w.opinionAtN n y s := by
  unfold Rules.opinionAtN World.opinionAtN
  rw [state_baseline, effOn_of_s2_off rfl]

/-- BASELINE. With every switch off the evaluator is `World.opinionAt` of `Attack.lean`: for every
world, every kind table (it is not read), every year and every statement. So every theorem of
program 11 holds for `Rules.baseline` as it stands. -/
theorem opinionAt_baseline (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.opinionAt w ks y s = w.opinionAt y s :=
  opinionAtN_baseline w ks w.depth y s

end

/-! ## 4. What holds for every setting of the switches

Each theorem here is for any `Rules`, any world, any kind table. Section 3 gives the baseline all
of `Attack.lean` besides. Sections 6 and 7 have more. -/

/-! ### Small facts -/

/-- `against` reads only the belief. -/
theorem against_congr {x y : Opinion} (h : x.belief = y.belief) : x.against = y.against := by
  ext <;> simp [Opinion.against, Opinion.ofReliability, h]

/-- Fusing in disbelief never raises belief. -/
theorem foldl_against_belief_le {α : Type} (f : α → Opinion) (l : List α) (o : Opinion) :
    (l.foldl (fun acc x => acc.fuse (f x).against) o).belief ≤ o.belief := by
  induction l generalizing o with
  | nil => exact le_rfl
  | cons x l ih => exact (ih _).trans (Opinion.fuse_belief_le_of_refutes _ _ rfl)

theorem mem_le_strongest {l : List Opinion} {o : Opinion} (h : o ∈ l) :
    o.belief ≤ (strongest l).belief := by
  induction l with
  | nil => cases h
  | cons x l ih =>
    by_cases hx : x.belief ≤ (strongest l).belief
    · simp only [strongest, hx, ↓reduceIte]
      rcases List.mem_cons.1 h with rfl | h'
      · exact hx
      · exact ih h'
    · simp only [strongest, hx, ↓reduceIte]
      rcases List.mem_cons.1 h with rfl | h'
      · exact le_rfl
      · exact (ih h').trans (not_le.1 hx).le

theorem strongest_zero_or_mem (l : List Opinion) : (strongest l).belief = 0 ∨ strongest l ∈ l := by
  induction l with
  | nil => exact Or.inl rfl
  | cons x l ih =>
    by_cases hx : x.belief ≤ (strongest l).belief
    · simp only [strongest, hx, ↓reduceIte]
      rcases ih with h | h
      · exact Or.inl h
      · exact Or.inr (List.mem_cons_of_mem _ h)
    · simp only [strongest, hx, ↓reduceIte]
      exact Or.inr (by simp)

theorem strongest_le_of_forall {l : List Opinion} {c : ℚ} (h0 : 0 ≤ c) (h : ∀ o ∈ l, o.belief ≤ c) :
    (strongest l).belief ≤ c := by
  rcases strongest_zero_or_mem l with h' | h'
  · rw [h']; exact h0
  · exact h _ h'

/-- The strongest of more is no weaker. So the order of a list does not matter to it. -/
theorem strongest_le_of_subset {l l' : List Opinion} (h : l ⊆ l') :
    (strongest l).belief ≤ (strongest l').belief :=
  strongest_le_of_forall (strongest l').belief_nonneg fun _ ho => mem_le_strongest (h ho)

theorem strongest_map_mono {α : Type} (l : List α) (f g : α → Opinion)
    (h : ∀ a ∈ l, (f a).belief ≤ (g a).belief) :
    (strongest (l.map f)).belief ≤ (strongest (l.map g)).belief :=
  strongest_le_of_forall (Opinion.belief_nonneg _) fun o ho => by
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 ho
    exact (h a ha).trans (mem_le_strongest (List.mem_map_of_mem ha))

/-- S4 never reads a strength above the belief. -/
theorem net_belief_le (o : Opinion) : (net o).belief ≤ o.belief := by
  by_cases h : o.disbelief ≤ o.belief
  · simp only [net, h, ↓reduceIte]; linarith [o.disbelief_nonneg]
  · simp only [net, h, ↓reduceIte]; exact o.belief_nonneg

/-- S4: an attacker disbelieved at least as much as believed has no strength. -/
theorem net_belief_eq_zero {o : Opinion} (h : o.belief ≤ o.disbelief) : (net o).belief = 0 := by
  by_cases h' : o.disbelief ≤ o.belief
  · simp only [net, h', ↓reduceIte]; linarith
  · simp only [net, h', ↓reduceIte]

/-- S4 is the baseline for an attacker nothing counts against. -/
theorem net_belief_of_supports {o : Opinion} (h : o.disbelief = 0) : (net o).belief = o.belief := by
  simp [net, h, o.belief_nonneg]

theorem net_belief_mono {x y : Opinion} (hb : x.belief ≤ y.belief) (hd : y.disbelief ≤ x.disbelief) :
    (net x).belief ≤ (net y).belief := by
  by_cases hx : x.disbelief ≤ x.belief <;> by_cases hy : y.disbelief ≤ y.belief
  · simp only [net, hx, hy, ↓reduceIte]; linarith
  · simp only [net, hx, hy, ↓reduceIte]; linarith [not_le.1 hy]
  · simp only [net, hx, hy, ↓reduceIte]; linarith
  · simp only [net, hx, hy, ↓reduceIte]; exact le_rfl

namespace Rules

theorem read_belief_le (r : Rules) (o : Opinion) : (r.read o).belief ≤ o.belief := by
  unfold read
  split
  · exact le_rfl
  · exact net_belief_le o

theorem read_belief_zero (r : Rules) {o : Opinion} (h : o.belief = 0) : (r.read o).belief = 0 :=
  le_antisymm (h ▸ r.read_belief_le o) (r.read o).belief_nonneg

/-- More evidence for and no more against: no weaker as a strength, under either reading. -/
theorem read_anti (r : Rules) {x y : Opinion} (hp : pos x ≤ pos y) (hn : neg y ≤ neg x) :
    (r.read x).belief ≤ (r.read y).belief := by
  have hb : x.belief ≤ y.belief := belief_le_of_pos_neg hp hn
  have hd : y.disbelief ≤ x.disbelief :=
    belief_le_of_pos_neg (x := y.negate) (y := x.negate) hn hp
  unfold read
  split
  · exact hb
  · exact net_belief_mono hb hd

/-- A discount by replies comes out of the strength as a factor, under either reading. -/
theorem read_weaken_belief (r : Rules) (o : Opinion) (os : List Opinion) :
    (r.read (weaken o os)).belief = keep os * (r.read o).belief := by
  unfold read
  split
  · rfl
  · by_cases h : o.disbelief ≤ o.belief
    · have h' : keep os * o.disbelief ≤ keep os * o.belief :=
        mul_le_mul_of_nonneg_left h (keep_pos os).le
      simp only [net, weaken_belief, weaken_disbelief, h, h', ↓reduceIte]; ring
    · have h' : ¬ keep os * o.disbelief ≤ keep os * o.belief :=
        not_le.2 (mul_lt_mul_of_pos_left (not_le.1 h) (keep_pos os))
      simp only [net, weaken_belief, weaken_disbelief, h, h', ↓reduceIte]; ring

end Rules

/-! ### Evidence counts of the effective opinion -/

section
variable [EvidenceModel]

theorem pos_itemsOn (st : State) (y : Nat) (s : Statement) :
    pos (itemsOn st y s) = ((s.asOf y).distinctEvidence.map fun e => pos (itemOpinion st s e)).sum := by
  simp [itemsOn, pos_foldl_fuse]

theorem neg_itemsOn (st : State) (y : Nat) (s : Statement) :
    neg (itemsOn st y s) = ((s.asOf y).distinctEvidence.map fun e => neg (itemOpinion st s e)).sum := by
  simp [itemsOn, neg_foldl_fuse]

theorem itemsOn_nil (y : Nat) (s : Statement) : itemsOn [] y s = s.opinionAt y := effOn_nil y s

/-- If every attack aimed at `s` has strength 0, its items are as published. -/
theorem itemsOn_of_zero {st : State} (y : Nat) {s : Statement}
    (h : ∀ p ∈ st, p.1.aimsAt s = true → p.2.belief = 0) : itemsOn st y s = s.opinionAt y := by
  have hi : ∀ e ∈ (s.asOf y).distinctEvidence, itemOpinion st s e = e.opinion := by
    intro e _
    apply weaken_of_keep_one
    apply keep_eq_one
    intro o ho
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 ho
    have hp' := List.mem_filter.1 hp
    exact h p hp'.1 (Attack.aimsAt_of_hitsItem hp'.2)
  unfold itemsOn
  rw [foldl_fuse_congr hi]
  rfl

/-- NEVER ABOVE, for the items: undercuts that spare refuting items never lift the items' fused
belief above the un-attacked value. -/
theorem itemsOn_belief_le (st : State) (y : Nat) {s : Statement} (h : Spares (st.map (·.1)) s) :
    (itemsOn st y s).belief ≤ (s.opinionAt y).belief := by
  rw [← itemsOn_nil y s]
  apply belief_le_of_pos_neg
  · rw [pos_itemsOn, pos_itemsOn]
    apply sum_map_le
    intro e _
    rw [itemOpinion_of_nil (st := []) rfl]
    exact pos_weaken_le _ _
  · rw [neg_itemsOn, neg_itemsOn]
    apply sum_map_le
    intro e he
    cases hp : e.polarity
    · rw [itemOpinion_of_nil (st := []) rfl, show neg e.opinion = 0 by
        simp [neg, opinion_disbelief_of_supports hp]]
      exact neg_nonneg _
    · rw [itemOpinion_of_nil (st := []) rfl,
        itemOpinion_of_nil (itemAttackers_eq_nil (h e (mem_asOf_distinct he) hp))]

theorem pos_itemsOn_le (st : State) (y : Nat) (s : Statement) :
    pos (itemsOn st y s) ≤ pos (s.opinionAt y) := by
  rw [← itemsOn_nil y s, pos_itemsOn, pos_itemsOn]
  apply sum_map_le
  intro e _
  rw [itemOpinion_of_nil (st := []) rfl]
  exact pos_weaken_le _ _

omit [EvidenceModel] in
theorem aimsAt_of_countersOf {ks : Kinds} {y : Nat} {s : Statement} {a : Attack}
    (h : countersOf ks y s a = true) : a.aimsAt s = true := by
  simp only [countersOf, refutesItemOf, Bool.or_eq_true, Bool.and_eq_true, List.any_eq_true] at h
  rcases h with h | ⟨⟨-, e, -, -, he⟩, -⟩
  · exact Attack.aimsAt_of_hitsStatement h
  · exact Attack.aimsAt_of_hitsItem he

namespace Rules

theorem pos_eff (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement) :
    pos (r.effOn ks st y s) = pos (itemsOn st y s) := by
  simp [effOn, pos_foldl_fuse]

theorem neg_eff (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement) :
    neg (r.effOn ks st y s)
      = neg (itemsOn st y s) + ((r.counters ks st y s).map fun o => neg o.against).sum := by
  simp [effOn, neg_foldl_fuse]

/-- Counters only add disbelief: the effective belief is at most what the undercut items give. -/
theorem effOn_belief_le_items (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement) :
    (r.effOn ks st y s).belief ≤ (itemsOn st y s).belief :=
  foldl_against_belief_le (fun o => o) _ _

omit [EvidenceModel] in
/-- Every counter of `s` is an attack aimed at `s`, or the strongest of some. -/
theorem counters_zero (r : Rules) (ks : Kinds) {st : State} (y : Nat) {s : Statement}
    (h : ∀ p ∈ st, p.1.aimsAt s = true → p.2.belief = 0) :
    ∀ o ∈ r.counters ks st y s, o.belief = 0 := by
  intro o ho
  unfold counters at ho
  split at ho
  · obtain ⟨id, -, rfl⟩ := List.mem_map.1 ho
    apply le_antisymm _ (Opinion.belief_nonneg _)
    apply strongest_le_of_forall le_rfl
    intro o' ho'
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 ho'
    have hp' := List.mem_filter.1 (List.mem_filter.1 hp).1
    exact (h p hp'.1 (aimsAt_of_countersOf hp'.2)).le
  · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 ho
    have hp' := List.mem_filter.1 hp
    exact h p hp'.1 (Attack.aimsAt_of_hitsStatement hp'.2)

/-- GRADED, one round. If every attack aimed at `s` has strength 0, `s` is exactly as its own
evidence leaves it. -/
theorem effOn_of_zero (r : Rules) (ks : Kinds) {st : State} (y : Nat) {s : Statement}
    (h : ∀ p ∈ st, p.1.aimsAt s = true → p.2.belief = 0) : r.effOn ks st y s = s.opinionAt y := by
  unfold effOn
  rw [foldl_fuse_vacuous (fun o ho => against_of_zero (r.counters_zero ks y h o ho)),
    itemsOn_of_zero y h]

/-- CONSERVATIVE, one round. -/
theorem effOn_nil (r : Rules) (ks : Kinds) (y : Nat) (s : Statement) :
    r.effOn ks [] y s = s.opinionAt y :=
  r.effOn_of_zero ks y (by simp)

/-- NEVER ABOVE, one round. -/
theorem effOn_belief_le_opinionAt (r : Rules) (ks : Kinds) (st : State) (y : Nat) {s : Statement}
    (h : Spares (st.map (·.1)) s) : (r.effOn ks st y s).belief ≤ (s.opinionAt y).belief :=
  (r.effOn_belief_le_items ks st y s).trans (itemsOn_belief_le st y h)

theorem effOn_belief_le_unopposed (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement) :
    (r.effOn ks st y s).belief ≤ unopposed (s.opinionAt y) :=
  belief_le_unopposed_of_pos (by rw [r.pos_eff]; exact pos_itemsOn_le st y s)

/-! ### Rounds -/

theorem state_tag (r : Rules) (w : World) (ks : Kinds) (y n : Nat) :
    r.state w ks y n = tag w.attacks (r.strengthAt w ks y n) := by
  cases n <;> rfl

theorem mem_state (r : Rules) {w : World} {ks : Kinds} {y n : Nat} {p : Attack × Opinion}
    (h : p ∈ r.state w ks y n) : p.1 ∈ w.attacks ∧ p.2 = r.strengthAt w ks y n p.1 := by
  rw [state_tag] at h
  obtain ⟨a, ha, rfl⟩ := List.mem_map.1 h
  exact ⟨ha, rfl⟩

theorem state_fst (r : Rules) (w : World) (ks : Kinds) (y n : Nat) :
    (r.state w ks y n).map (·.1) = w.attacks := by
  rw [state_tag, tag_map_fst]

/-! ### Conservative, graded, never above -/

/-- GRADED. If every attack aimed at `s` has strength 0, `s` is unchanged. -/
theorem opinionAtN_of_strength_zero (r : Rules) (w : World) (ks : Kinds) (n y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = true → (r.strengthAt w ks y n a).belief = 0) :
    r.opinionAtN w ks n y s = s.opinionAt y := by
  apply effOn_of_zero
  intro p hp hs
  obtain ⟨ha, he⟩ := r.mem_state hp
  rw [he]; exact h _ ha hs

/-- CONSERVATIVE. A statement nothing is aimed at is today's core, under every setting. -/
theorem opinionAtN_of_not_aimed (r : Rules) (w : World) (ks : Kinds) (n y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = false) : r.opinionAtN w ks n y s = s.opinionAt y :=
  r.opinionAtN_of_strength_zero w ks n y s fun a ha hs => by rw [h a ha] at hs; cases hs

/-- CONSERVATIVE. With no attacks the evaluator is `Statement.opinionAt`, under every setting. -/
theorem opinionAt_of_no_attacks (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement)
    (h : w.attacks = []) : r.opinionAt w ks y s = s.opinionAt y :=
  r.opinionAtN_of_not_aimed w ks _ y s (by simp [h])

/-- NEVER ABOVE, under every setting. If the undercuts hit only supporting items of `s`
(`World.spares`), the effective belief in `s` never exceeds the belief from its own evidence: any
year, any depth, any chain of replies. This is both "an undercut never raises belief" and "the
restored belief never exceeds the un-attacked value". S2 adds disbelief only, so it cannot break
it. -/
theorem opinionAtN_belief_le (r : Rules) (w : World) (ks : Kinds) (n y : Nat) (s : Statement)
    (h : w.spares s = true) : (r.opinionAtN w ks n y s).belief ≤ (s.opinionAt y).belief := by
  apply effOn_belief_le_opinionAt
  rw [state_fst]; exact (World.spares_iff w s).1 h

theorem opinionAt_belief_le (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement)
    (h : w.spares s = true) : (r.opinionAt w ks y s).belief ≤ (s.opinionAt y).belief :=
  r.opinionAtN_belief_le w ks _ y s h

/-- NEVER ABOVE, with no hypothesis, under every setting: at most what the statement's supporting
evidence gives with every refutation struck out. -/
theorem opinionAtN_belief_le_unopposed (r : Rules) (w : World) (ks : Kinds) (n y : Nat)
    (s : Statement) : (r.opinionAtN w ks n y s).belief ≤ unopposed (s.opinionAt y) :=
  r.effOn_belief_le_unopposed ks _ y s

theorem opinionAt_belief_le_unopposed (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    (r.opinionAt w ks y s).belief ≤ unopposed (s.opinionAt y) :=
  r.opinionAtN_belief_le_unopposed w ks _ y s

end Rules

end

/-! ### Timing, order, years -/

section
variable [EvidenceModel]

omit [EvidenceModel] in
theorem asNotice_years (s : Statement) (pmid : Nat) :
    (asNotice s pmid).evidence.map (·.year) = s.evidence.map (·.year) := by
  simp only [asNotice, List.map_map]
  apply List.map_congr_left
  intro e _
  simp only [Function.comp]
  split <;> rfl

theorem itemsOn_perm {st st' : State} (h : st.Perm st') (y : Nat) (s : Statement) :
    itemsOn st y s = itemsOn st' y s := by
  have hi : ∀ e, itemOpinion st s e = itemOpinion st' s e := fun e =>
    weaken_congr (keep_perm ((h.filter _).map _))
  unfold itemsOn
  exact foldl_fuse_congr (fun e _ => hi e) _

namespace Rules

omit [EvidenceModel] in
theorem stmtOf_id (r : Rules) (ks : Kinds) (a : Attack) : (r.stmtOf ks a).id = a.stmt.id := by
  unfold stmtOf; split <;> rfl

omit [EvidenceModel] in
/-- S3 does not disturb the S2 guard: it changes kinds only, and the guard reads PMIDs and which
items refute. -/
theorem recordedAgainst_stmtOf (r : Rules) (ks : Kinds) (a b : Attack) :
    recordedAgainst (r.stmtOf ks a) b = recordedAgainst a.stmt b := by
  unfold stmtOf
  split
  · rename_i p _ _
    have hf : ∀ e : Evidence,
        (if isNotice a.stmt p e = true then { e with kind := EvidenceKind.definitional } else e).polarity
            = e.polarity
          ∧ (if isNotice a.stmt p e = true then { e with kind := EvidenceKind.definitional } else e).pmid
            = e.pmid := by
      intro e; split <;> exact ⟨rfl, rfl⟩
    simp only [recordedAgainst, asNotice, List.filter_map, List.map_map, Function.comp_def, hf]
  · rfl

omit [EvidenceModel] in
theorem stmtOf_years (r : Rules) (ks : Kinds) (a : Attack) :
    (r.stmtOf ks a).evidence.map (·.year) = a.stmt.evidence.map (·.year) := by
  unfold stmtOf
  split
  · exact asNotice_years _ _
  · rfl

/-- An attack is never stronger than the belief in its statement, under every setting. -/
theorem attackOpinion_belief_le (r : Rules) (ks : Kinds) (st : State) (y : Nat) (a : Attack) :
    (r.attackOpinion ks st y a).belief ≤ (r.effOn ks st y (r.stmtOf ks a)).belief := by
  unfold attackOpinion
  refine (r.read_belief_le _).trans ?_
  split
  · exact foldl_against_belief_le (fun p : Attack × Opinion => p.2) _ _
  · rw [weaken_belief]
    exact mul_le_of_le_one_left (Opinion.belief_nonneg _) (keep_le_one _)

/-- TIMING, for one attack, under every setting. An attack whose evidence is all later than `y`
has strength 0 in `y`, at every depth and whatever is aimed at it. S3 changes a notice's weight,
never its year. -/
theorem strength_of_unpublished (r : Rules) (w : World) (ks : Kinds) (y n : Nat) (a : Attack)
    (h : ∀ e ∈ a.stmt.evidence, y < e.year) : (r.strengthAt w ks y n a).belief = 0 := by
  cases n with
  | zero => rfl
  | succ n =>
    have hy : ∀ e ∈ (r.stmtOf ks a).evidence, y < e.year := by
      intro e he
      have hm : e.year ∈ (r.stmtOf ks a).evidence.map (·.year) := List.mem_map_of_mem he
      rw [stmtOf_years] at hm
      obtain ⟨e', he', hy'⟩ := List.mem_map.1 hm
      rw [← hy']; exact h e' he'
    have hev : ((r.stmtOf ks a).asOf y).evidence = [] := by
      simp only [Statement.asOf, List.filter_eq_nil_iff, decide_eq_true_eq]
      intro e he; have := hy e he; omega
    have hnil : ((r.stmtOf ks a).asOf y).distinctEvidence = [] := by
      simp [Statement.distinctEvidence, hev]
    have hb : (r.effOn ks (r.state w ks y n) y (r.stmtOf ks a)).belief = 0 := by
      apply le_antisymm _ (Opinion.belief_nonneg _)
      refine (r.effOn_belief_le_items ks _ y _).trans ?_
      simp [itemsOn, hnil, Opinion.vacuous]
    exact le_antisymm ((r.attackOpinion_belief_le ks _ y a).trans hb.le) (Opinion.belief_nonneg _)

/-- TIMING, under every setting. Before the first evidence year of every attack aimed at `s`, `s`
is exactly today's core. No date is stored on an attack. -/
theorem opinionAtN_before (r : Rules) (w : World) (ks : Kinds) (n y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = true → ∀ e ∈ a.stmt.evidence, y < e.year) :
    r.opinionAtN w ks n y s = s.opinionAt y :=
  r.opinionAtN_of_strength_zero w ks n y s fun a ha hs =>
    r.strength_of_unpublished w ks y n a (h a ha hs)

theorem opinionAt_before (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement)
    (h : ∀ a ∈ w.attacks, a.aimsAt s = true → ∀ e ∈ a.stmt.evidence, y < e.year) :
    r.opinionAt w ks y s = s.opinionAt y :=
  r.opinionAtN_before w ks _ y s h

omit [EvidenceModel] in
/-- What counts against `s` does not depend on the order of the attacks. Under S2 this is where
"each attacking statement once, at its strongest" has to be order-free, and it is. -/
theorem counters_perm_sum (r : Rules) (ks : Kinds) {st st' : State} (h : st.Perm st') (y : Nat)
    (s : Statement) :
    ((r.counters ks st y s).map fun o => neg o.against).sum
      = ((r.counters ks st' y s).map fun o => neg o.against).sum := by
  unfold counters
  split
  · have hp : (counterPool ks st y s).Perm (counterPool ks st' y s) := h.filter _
    have hg : ∀ id,
        (strongest (((counterPool ks st y s).filter fun p => p.1.stmt.id == id).map (·.2))).against
          = (strongest (((counterPool ks st' y s).filter fun p => p.1.stmt.id == id).map (·.2))).against :=
      fun id => against_congr (le_antisymm
        (strongest_le_of_subset ((hp.filter _).map _).subset)
        (strongest_le_of_subset ((hp.filter _).map _).symm.subset))
    simp only [List.map_map, Function.comp_def, hg]
    exact (((hp.map _).dedup).map _).sum_eq
  · exact (((h.filter _).map _).map _).sum_eq

/-- ORDER, one round. -/
theorem effOn_perm (r : Rules) (ks : Kinds) {st st' : State} (h : st.Perm st') (y : Nat)
    (s : Statement) : r.effOn ks st y s = r.effOn ks st' y s := by
  apply ext_of_pos_neg
  · rw [pos_eff, pos_eff, itemsOn_perm h]
  · rw [neg_eff, neg_eff, itemsOn_perm h, r.counters_perm_sum ks h]

/-- ORDER, one round, for an attack's own strength. -/
theorem attackOpinion_perm (r : Rules) (ks : Kinds) {st st' : State} (h : st.Perm st') (y : Nat)
    (a : Attack) : r.attackOpinion ks st y a = r.attackOpinion ks st' y a := by
  unfold attackOpinion
  rw [r.effOn_perm ks h]
  congr 1
  split
  · apply ext_of_pos_neg
    · simp [pos_foldl_fuse]
    · simp only [neg_foldl_fuse]
      congr 1
      exact ((h.filter _).map _).sum_eq
  · exact weaken_congr (keep_perm ((h.filter _).map _))

theorem state_perm (r : Rules) {w w' : World} (ks : Kinds) (h : w.attacks.Perm w'.attacks)
    (y n : Nat) : (r.state w ks y n).Perm (r.state w' ks y n) := by
  induction n with
  | zero => exact h.map _
  | succ n ih =>
    have hf : (fun a => (a, r.attackOpinion ks (r.state w ks y n) y a))
        = fun a => (a, r.attackOpinion ks (r.state w' ks y n) y a) :=
      funext fun a => by rw [r.attackOpinion_perm ks ih]
    show (w.attacks.map fun a => (a, r.attackOpinion ks (r.state w ks y n) y a)).Perm
      (w'.attacks.map fun a => (a, r.attackOpinion ks (r.state w' ks y n) y a))
    rw [hf]; exact h.map _

/-- ORDER INDEPENDENCE, under every setting. Two worlds with the same attacks in any order give
every statement the same effective opinion, in every year and at every depth. -/
theorem opinionAtN_perm (r : Rules) {w w' : World} (ks : Kinds) (h : w.attacks.Perm w'.attacks)
    (n y : Nat) (s : Statement) : r.opinionAtN w ks n y s = r.opinionAtN w' ks n y s :=
  r.effOn_perm ks (r.state_perm ks h y n) y s

theorem opinionAt_perm (r : Rules) {w w' : World} (ks : Kinds) (h : w.attacks.Perm w'.attacks)
    (y : Nat) (s : Statement) : r.opinionAt w ks y s = r.opinionAt w' ks y s := by
  unfold opinionAt World.depth
  rw [h.length_eq]; exact r.opinionAtN_perm ks h _ y s

/-- The effective opinion reads the year only through the evidence published by then. -/
theorem effOn_year_congr (r : Rules) (ks : Kinds) (st : State) {y y' : Nat} {s : Statement}
    (h : s.asOf y = s.asOf y') : r.effOn ks st y s = r.effOn ks st y' s := by
  simp only [effOn, itemsOn, counters, counterPool, countersOf, refutesItemOf, h]

theorem state_year_congr (r : Rules) (w : World) (ks : Kinds) {y y' : Nat}
    (h : ∀ a ∈ w.attacks, (r.stmtOf ks a).asOf y = (r.stmtOf ks a).asOf y') (n : Nat) :
    r.state w ks y n = r.state w ks y' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show w.attacks.map (fun a => (a, r.attackOpinion ks (r.state w ks y n) y a))
      = w.attacks.map (fun a => (a, r.attackOpinion ks (r.state w ks y' n) y' a))
    apply List.map_congr_left
    intro a ha
    simp only [attackOpinion, ih, r.effOn_year_congr ks _ (h a ha)]

/-- NO DECAY, under every setting (`World.forall_opinionAt`). The effective opinion changes only
in a year in which some item appeared, on `s` or on any attacking statement. So a property holds
in every year once it holds in year 0 and in each of the years `World.yearsFor w s`. -/
theorem forall_opinionAtN (r : Rules) (w : World) (ks : Kinds) (n : Nat) {s : Statement}
    {P : Opinion → Prop} (h : ∀ y ∈ 0 :: w.yearsFor s, P (r.opinionAtN w ks n y s)) (year : Nat) :
    P (r.opinionAtN w ks n year s) := by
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
  have same : ∀ t : Statement, (∀ e ∈ t.evidence, e.year ∈ w.yearsFor s) → t.asOf year = t.asOf y := by
    intro t ht
    simp only [Statement.asOf, Statement.mk.injEq, true_and]
    refine List.filter_congr fun e he => ?_
    have := hcov e.year (ht e he)
    by_cases h' : e.year ≤ year <;> simp [h'] <;> omega
  have hs : ∀ e ∈ s.evidence, e.year ∈ w.yearsFor s := fun e he =>
    List.mem_flatMap.2 ⟨s, by simp, List.mem_map_of_mem he⟩
  have ha : ∀ a ∈ w.attacks, ∀ e ∈ (r.stmtOf ks a).evidence, e.year ∈ w.yearsFor s := by
    intro a ha e he
    have hm : e.year ∈ (r.stmtOf ks a).evidence.map (·.year) := List.mem_map_of_mem he
    rw [stmtOf_years] at hm
    exact List.mem_flatMap.2 ⟨a.stmt, List.mem_cons_of_mem _ (List.mem_map_of_mem ha), hm⟩
  have hst : r.state w ks year n = r.state w ks y n :=
    r.state_year_congr w ks (fun a h' => same _ (ha a h')) n
  have : r.opinionAtN w ks n year s = r.opinionAtN w ks n y s := by
    unfold opinionAtN
    rw [hst, r.effOn_year_congr ks _ (same s hs)]
  rw [this]; exact h y hy

theorem forall_opinionAt (r : Rules) (w : World) (ks : Kinds) {s : Statement} {P : Opinion → Prop}
    (h : ∀ y ∈ 0 :: w.yearsFor s, P (r.opinionAt w ks y s)) (year : Nat) :
    P (r.opinionAt w ks year s) :=
  r.forall_opinionAtN w ks w.depth h year

end Rules

end

/-! ### Reinstatement -/

/-- More evidence for and no more against: disbelief no higher. -/
theorem disbelief_le_of_pos_neg {x y : Opinion} (hp : pos x ≤ pos y) (hn : neg y ≤ neg x) :
    y.disbelief ≤ x.disbelief :=
  belief_le_of_pos_neg (x := y.negate) (y := x.negate) hn hp

theorem sum_map_le_of_subset {α : Type} {l₁ l₂ : List α} (hn : l₁.Nodup) (hs : l₁ ⊆ l₂) (f : α → ℚ)
    (h0 : ∀ x ∈ l₂, 0 ≤ f x) : (l₁.map f).sum ≤ (l₂.map f).sum := by
  obtain ⟨l, hl, hsub⟩ := List.subperm_of_subset hn hs
  rw [← (hl.map f).sum_eq]
  refine (hsub.map f).sum_le_sum ?_
  intro a ha
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 ha
  exact h0 x hx

/-- S3 leaves alone what `Spares` reads: ids, PMIDs, notes and which items refute. -/
theorem spares_asNotice {l : List Attack} {s : Statement} (pmid : Nat) (h : Spares l s) :
    Spares l (asNotice s pmid) := by
  intro e he hr a ha
  simp only [asNotice, List.mem_map] at he
  obtain ⟨e0, he0, rfl⟩ := he
  by_cases hn : isNotice s pmid e0 = true
  · have hp : e0.polarity = .supports := by
      simp only [isNotice, Bool.and_eq_true, decide_eq_true_eq] at hn; exact hn.1
    simp only [hn, ↓reduceIte] at hr
    rw [hp] at hr
    cases hr
  · simp only [hn, Bool.false_eq_true, ↓reduceIte] at hr ⊢
    exact h e0 he0 hr a ha

section
variable [EvidenceModel]

namespace Rules

omit [EvidenceModel] in
theorem spares_stmtOf (r : Rules) (ks : Kinds) {l : List Attack} {a : Attack} (h : Spares l a.stmt) :
    Spares l (r.stmtOf ks a) := by
  unfold stmtOf
  split
  · exact spares_asNotice _ h
  · exact h

omit [EvidenceModel] in
theorem aimsAt_stmtOf (r : Rules) (ks : Kinds) (a b : Attack) :
    b.aimsAt (r.stmtOf ks a) = b.aimsAt a.stmt := by
  simp [Attack.aimsAt, stmtOf_id]

omit [EvidenceModel] in
theorem counters_tag (r : Rules) (ks : Kinds) (l : List Attack) (τ : Attack → Opinion) (y : Nat)
    (s : Statement) :
    r.counters ks (tag l τ) y s =
      if r.refuteOnReidentify then
        ((l.filter (countersOf ks y s)).map (·.stmt.id)).dedup.map fun id =>
          strongest (((l.filter (countersOf ks y s)).filter fun a => a.stmt.id == id).map τ)
      else (l.filter fun a => a.target.hitsStatement s).map τ := by
  unfold counters
  split
  · simp [counterPool, tag, List.filter_map, Function.comp_def]
  · simp [wholeAttackers, tag, List.filter_map, Function.comp_def]

omit [EvidenceModel] in
/-- Stronger attacks aimed at `s`: no less counted against it. -/
theorem counters_tag_sum_le (r : Rules) (ks : Kinds) (l : List Attack) (τ τ' : Attack → Opinion)
    (y : Nat) (s : Statement) (h : ∀ a ∈ l, a.aimsAt s = true → (τ a).belief ≤ (τ' a).belief) :
    ((r.counters ks (tag l τ) y s).map fun o => neg o.against).sum
      ≤ ((r.counters ks (tag l τ') y s).map fun o => neg o.against).sum := by
  rw [counters_tag, counters_tag]
  split
  · simp only [List.map_map]
    apply sum_map_le
    intro id _
    apply neg_against_mono
    apply strongest_map_mono
    intro a ha
    have ha' := List.mem_filter.1 (List.mem_filter.1 ha).1
    exact h a ha'.1 (aimsAt_of_countersOf ha'.2)
  · simp only [List.map_map]
    apply sum_map_le
    intro a ha
    have ha' := List.mem_filter.1 ha
    exact neg_against_mono (h a ha'.1 (Attack.aimsAt_of_hitsStatement ha'.2))

/-- REINSTATEMENT, one round, as counts. Take two assignments of strengths to the same attacks. If
every attack aimed at `s` is at least as strong under `τ'` as under `τ`, then under `τ'` the
statement has no more evidence for and no less against. Needs the undercuts to hit only supporting
items. -/
theorem eff_counts_anti (r : Rules) (ks : Kinds) (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat)
    {s : Statement} (hs : Spares l s)
    (h : ∀ a ∈ l, a.aimsAt s = true → (τ a).belief ≤ (τ' a).belief) :
    pos (r.effOn ks (tag l τ') y s) ≤ pos (r.effOn ks (tag l τ) y s) ∧
      neg (r.effOn ks (tag l τ) y s) ≤ neg (r.effOn ks (tag l τ') y s) := by
  have hk : ∀ e, keep ((itemAttackers (tag l τ') s e).map (·.2))
      ≤ keep ((itemAttackers (tag l τ) s e).map (·.2)) := by
    intro e
    rw [itemAttackers_tag, itemAttackers_tag]
    apply keep_map_anti
    intro a ha
    have ha' := List.mem_filter.1 ha
    exact h a ha'.1 (Attack.aimsAt_of_hitsItem ha'.2)
  constructor
  · rw [pos_eff, pos_eff, pos_itemsOn, pos_itemsOn]
    apply sum_map_le
    intro e _
    exact pos_weaken_mono _ (hk e)
  · rw [neg_eff, neg_eff, neg_itemsOn, neg_itemsOn]
    apply add_le_add _ (r.counters_tag_sum_le ks l τ τ' y s h)
    apply sum_map_le
    intro e he
    cases hp : e.polarity
    · simp [itemOpinion, neg_weaken_of_supports _ _ (opinion_disbelief_of_supports hp)]
    · have hnil : ∀ τ, itemAttackers (tag l τ) s e = [] := fun τ =>
        itemAttackers_eq_nil (by simpa using hs e (mem_asOf_distinct he) hp)
      rw [itemOpinion_of_nil (hnil τ), itemOpinion_of_nil (hnil τ')]

theorem effOn_tag_anti (r : Rules) (ks : Kinds) (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat)
    {s : Statement} (hs : Spares l s)
    (h : ∀ a ∈ l, a.aimsAt s = true → (τ a).belief ≤ (τ' a).belief) :
    (r.effOn ks (tag l τ') y s).belief ≤ (r.effOn ks (tag l τ) y s).belief :=
  have hc := r.eff_counts_anti ks l τ τ' y hs h
  belief_le_of_pos_neg hc.1 hc.2

omit [EvidenceModel] in
theorem link_sum_tag (l : List Attack) (τ : Attack → Opinion) (a : Attack) :
    ((linkAttackers (tag l τ) a).map fun p => neg p.2.against)
      = (l.filter fun b => b.target.hitsId a.id).map fun b => neg (τ b).against := by
  simp [linkAttackers, tag, List.filter_map, Function.comp_def]

/-- REINSTATEMENT, one round, for an attack's own strength, under every setting. If every attack
that feeds `a` is at least as strong under `τ'` as under `τ`, then `a` is no stronger under `τ'`. -/
theorem attackOpinion_tag_anti (r : Rules) (ks : Kinds) (l : List Attack) (τ τ' : Attack → Opinion)
    (y : Nat) {a : Attack} (hs : Spares l a.stmt)
    (h : ∀ b ∈ l, b.feeds a = true → (τ b).belief ≤ (τ' b).belief) :
    (r.attackOpinion ks (tag l τ') y a).belief ≤ (r.attackOpinion ks (tag l τ) y a).belief := by
  have hc := r.eff_counts_anti ks l τ τ' y (r.spares_stmtOf ks hs) fun b hb hbs =>
    h b hb (by rw [aimsAt_stmtOf] at hbs; simp [Attack.feeds, hbs])
  unfold attackOpinion
  split
  · apply r.read_anti
    · rw [pos_foldl_fuse, pos_foldl_fuse]
      simpa using hc.1
    · rw [neg_foldl_fuse, neg_foldl_fuse, link_sum_tag, link_sum_tag]
      apply add_le_add hc.2
      apply sum_map_le
      intro b hb
      have hb' := List.mem_filter.1 hb
      exact neg_against_mono (h b hb'.1 (by simp [Attack.feeds, hb'.2]))
  · rw [read_weaken_belief, read_weaken_belief, linkAttackers_tag, linkAttackers_tag]
    apply mul_le_mul _ (r.read_anti hc.1 hc.2) (Opinion.belief_nonneg _) (keep_pos _).le
    apply keep_map_anti
    intro b hb
    have hb' := List.mem_filter.1 hb
    exact h b hb'.1 (by simp [Attack.feeds, hb'.2])

omit [EvidenceModel] in
theorem counters_append_of_not_aimed (r : Rules) (ks : Kinds) (st₁ st₂ : State) (y : Nat)
    (s : Statement) (h : ∀ p ∈ st₂, p.1.aimsAt s = false) :
    r.counters ks (st₁ ++ st₂) y s = r.counters ks st₁ y s := by
  have hp : counterPool ks (st₁ ++ st₂) y s = counterPool ks st₁ y s := by
    have : st₂.filter (fun p => countersOf ks y s p.1) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := aimsAt_of_countersOf hh; rw [h p hp] at this; cases this
    simp [counterPool, List.filter_append, this]
  have hw : wholeAttackers (st₁ ++ st₂) s = wholeAttackers st₁ s := by
    have : st₂.filter (fun p => p.1.target.hitsStatement s) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := Attack.aimsAt_of_hitsStatement hh; rw [h p hp] at this; cases this
    simp [wholeAttackers, List.filter_append, this]
  simp only [counters, hp, hw]

/-- Attacks not aimed at `s` can be dropped from the state without changing `s`. -/
theorem effOn_append_of_not_aimed (r : Rules) (ks : Kinds) (st₁ st₂ : State) (y : Nat) (s : Statement)
    (h : ∀ p ∈ st₂, p.1.aimsAt s = false) : r.effOn ks (st₁ ++ st₂) y s = r.effOn ks st₁ y s := by
  have hi : ∀ e, itemAttackers (st₁ ++ st₂) s e = itemAttackers st₁ s e := by
    intro e
    have : st₂.filter (fun p => p.1.target.hitsItem s e) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := Attack.aimsAt_of_hitsItem hh; rw [h p hp] at this; cases this
    simp [itemAttackers, List.filter_append, this]
  simp only [effOn, itemsOn, itemOpinion, hi, r.counters_append_of_not_aimed ks st₁ st₂ y s h]

/-- Attacks that do not feed `a` can be dropped from the state without changing `a`'s strength. -/
theorem attackOpinion_append_of_not_feeds (r : Rules) (ks : Kinds) (st₁ st₂ : State) (y : Nat)
    (a : Attack) (h : ∀ p ∈ st₂, p.1.feeds a = false) :
    r.attackOpinion ks (st₁ ++ st₂) y a = r.attackOpinion ks st₁ y a := by
  have hl : linkAttackers (st₁ ++ st₂) a = linkAttackers st₁ a := by
    have : st₂.filter (fun p => p.1.target.hitsId a.id) = [] :=
      List.filter_eq_nil_iff.2 fun p hp hh => by
        have := h p hp; simp [Attack.feeds, hh] at this
    simp [linkAttackers, List.filter_append, this]
  have he : r.effOn ks (st₁ ++ st₂) y (r.stmtOf ks a) = r.effOn ks st₁ y (r.stmtOf ks a) :=
    r.effOn_append_of_not_aimed ks _ _ _ _ fun p hp => by
      have := h p hp
      simp only [Attack.feeds, Bool.or_eq_false_iff] at this
      rw [aimsAt_stmtOf]; exact this.2
  simp only [attackOpinion, hl, he]

omit [EvidenceModel] in
/-- More attacks in play: no less counted against `s`. Under S2 a statement already counted may
only get stronger, and a new one adds. -/
theorem counters_append_sum_le (r : Rules) (ks : Kinds) (st₁ st₂ : State) (y : Nat) (s : Statement) :
    ((r.counters ks st₁ y s).map fun o => neg o.against).sum
      ≤ ((r.counters ks (st₁ ++ st₂) y s).map fun o => neg o.against).sum := by
  unfold counters
  split
  · have hp : counterPool ks (st₁ ++ st₂) y s = counterPool ks st₁ y s ++ counterPool ks st₂ y s := by
      simp [counterPool, List.filter_append]
    rw [hp]
    simp only [List.map_map]
    refine le_trans (sum_map_le _ _ (fun id => neg (strongest
      (((counterPool ks st₁ y s ++ counterPool ks st₂ y s).filter fun p => p.1.stmt.id == id).map
        (·.2))).against) ?_) ?_
    · intro id _
      apply neg_against_mono
      apply strongest_le_of_subset
      intro o ho
      obtain ⟨p, hp', rfl⟩ := List.mem_map.1 ho
      have hp'' := List.mem_filter.1 hp'
      exact List.mem_map_of_mem (List.mem_filter.2 ⟨List.mem_append_left _ hp''.1, hp''.2⟩)
    · apply sum_map_le_of_subset (List.nodup_dedup _)
      · intro id hid
        rw [List.mem_dedup] at hid ⊢
        rw [List.map_append]
        exact List.mem_append_left _ hid
      · intro id _
        exact neg_nonneg _
  · simp only [wholeAttackers, List.filter_append, List.map_append, List.sum_append]
    exact le_add_of_nonneg_right (sum_map_nonneg _ _ fun o _ => neg_nonneg o.against)

/-- More attacks in play, as counts: no more evidence for, no less against. -/
theorem eff_counts_append (r : Rules) (ks : Kinds) (st₁ st₂ : State) (y : Nat) {s : Statement}
    (hs : Spares ((st₁ ++ st₂).map (·.1)) s) :
    pos (r.effOn ks (st₁ ++ st₂) y s) ≤ pos (r.effOn ks st₁ y s) ∧
      neg (r.effOn ks st₁ y s) ≤ neg (r.effOn ks (st₁ ++ st₂) y s) := by
  constructor
  · rw [pos_eff, pos_eff, pos_itemsOn, pos_itemsOn]
    apply sum_map_le
    intro e _
    unfold itemOpinion
    apply pos_weaken_mono
    simp only [itemAttackers, List.filter_append, List.map_append]
    exact keep_append_le _ _
  · rw [neg_eff, neg_eff, neg_itemsOn, neg_itemsOn]
    apply add_le_add _ (r.counters_append_sum_le ks st₁ st₂ y s)
    apply sum_map_le
    intro e he
    cases hp : e.polarity
    · simp [itemOpinion, neg_weaken_of_supports _ _ (opinion_disbelief_of_supports hp)]
    · have hnil : itemAttackers (st₁ ++ st₂) s e = [] :=
        itemAttackers_eq_nil (hs e (mem_asOf_distinct he) hp)
      have hnil₁ : itemAttackers st₁ s e = [] :=
        itemAttackers_eq_nil fun a ha => hs e (mem_asOf_distinct he) hp a
          (by rw [List.map_append]; exact List.mem_append_left _ ha)
      rw [itemOpinion_of_nil hnil, itemOpinion_of_nil hnil₁]

/-- More attacks in play: no attack is stronger, under every setting. -/
theorem attackOpinion_append_belief_le (r : Rules) (ks : Kinds) (st₁ st₂ : State) (y : Nat)
    {a : Attack} (hs : Spares ((st₁ ++ st₂).map (·.1)) a.stmt) :
    (r.attackOpinion ks (st₁ ++ st₂) y a).belief ≤ (r.attackOpinion ks st₁ y a).belief := by
  have hc := r.eff_counts_append ks st₁ st₂ y (r.spares_stmtOf ks hs)
  unfold attackOpinion
  split
  · apply r.read_anti
    · rw [pos_foldl_fuse, pos_foldl_fuse]
      simpa using hc.1
    · rw [neg_foldl_fuse, neg_foldl_fuse]
      apply add_le_add hc.2
      simp only [linkAttackers, List.filter_append, List.map_append, List.sum_append]
      exact le_add_of_nonneg_right (sum_map_nonneg _ _ fun p _ => neg_nonneg p.2.against)
  · rw [read_weaken_belief, read_weaken_belief]
    apply mul_le_mul _ (r.read_anti hc.1 hc.2) (Opinion.belief_nonneg _) (keep_pos _).le
    simp only [linkAttackers, List.filter_append, List.map_append]
    exact keep_append_le _ _

/-- REINSTATEMENT, in general, under every setting (`World.reinstate_sided`). Give each attack that
bears on `T` a side: `some true` against `T`, `some false` for it. If the sides are consistent in
the world with `c` added, and `c` is not on the side against `T`, then adding `c` never lowers the
belief in `T` and never raises the disbelief in `T`: every year, every depth, any chain, cycles
included.

The second half is what S2 needs. A re-identification that has been answered refutes less, not
more: the disbelief S2 added goes down as the reply's strength goes up. -/
theorem reinstate_sided (r : Rules) (w : World) (ks : Kinds) (c : Attack) (T : Statement)
    (side : Attack → Option Bool)
    (hc : c.aimsAt T = false) (hcs : side c ≠ some true) (hT : w.spares T = true)
    (hatt : ∀ a ∈ w.attacks, a.aimsAt T = true → side a = some true)
    (hside : ∀ a ∈ w.attacks, ∀ σ, side a = some σ → (w.add c).spares a.stmt = true ∧
      ∀ b ∈ (w.add c).attacks, b.feeds a = true → side b = some (!σ))
    (n y : Nat) :
    (r.opinionAtN w ks n y T).belief ≤ (r.opinionAtN (w.add c) ks n y T).belief ∧
      (r.opinionAtN (w.add c) ks n y T).disbelief ≤ (r.opinionAtN w ks n y T).disbelief := by
  have happ : ∀ m, r.state (w.add c) ks y m
      = tag w.attacks (r.strengthAt (w.add c) ks y m) ++ tag [c] (r.strengthAt (w.add c) ks y m) := by
    intro m; rw [state_tag]; simp [tag, World.add]
  have hsp : ∀ a ∈ w.attacks, ∀ σ, side a = some σ → Spares (w.attacks ++ [c]) a.stmt :=
    fun a ha σ hσ => (World.spares_iff (w.add c) a.stmt).1 (hside a ha σ hσ).1
  have hmem : ∀ b ∈ w.attacks, b ∈ (w.add c).attacks := fun b hb => by simp [World.add, hb]
  have key : ∀ m, ∀ a ∈ w.attacks,
      (side a = some true →
        (r.strengthAt (w.add c) ks y m a).belief ≤ (r.strengthAt w ks y m a).belief) ∧
      (side a = some false →
        (r.strengthAt w ks y m a).belief ≤ (r.strengthAt (w.add c) ks y m a).belief) := by
    intro m
    induction m with
    | zero => intro a _; exact ⟨fun _ => le_rfl, fun _ => le_rfl⟩
    | succ m ih =>
      intro a ha
      constructor
      · intro hσ
        have hs := hsp a ha true hσ
        show (r.attackOpinion ks (r.state (w.add c) ks y m) y a).belief
          ≤ (r.attackOpinion ks (r.state w ks y m) y a).belief
        rw [happ, state_tag]
        refine (r.attackOpinion_append_belief_le ks _ _ y
          (by rw [List.map_append, tag_map_fst, tag_map_fst]; exact hs)).trans ?_
        apply r.attackOpinion_tag_anti ks _ _ _ _ hs.of_append_left
        intro b hb hf
        exact (ih b hb).2 (by simpa using (hside a ha true hσ).2 b (hmem b hb) hf)
      · intro hσ
        have hcf : c.feeds a = false := by
          cases hcf : c.feeds a
          · rfl
          · exact absurd (by simpa using (hside a ha false hσ).2 c (by simp [World.add]) hcf) hcs
        show (r.attackOpinion ks (r.state w ks y m) y a).belief
          ≤ (r.attackOpinion ks (r.state (w.add c) ks y m) y a).belief
        rw [happ, state_tag,
          r.attackOpinion_append_of_not_feeds ks _ _ _ _ (by simpa [tag] using hcf)]
        apply r.attackOpinion_tag_anti ks _ _ _ _ (hsp a ha false hσ).of_append_left
        intro b hb hf
        exact (ih b hb).1 (by simpa using (hside a ha false hσ).2 b (hmem b hb) hf)
  unfold opinionAtN
  rw [happ, state_tag, r.effOn_append_of_not_aimed ks _ _ _ _ (by simpa [tag] using hc)]
  have hcount := r.eff_counts_anti ks w.attacks (r.strengthAt (w.add c) ks y n) (r.strengthAt w ks y n)
    y ((World.spares_iff w T).1 hT) fun a ha haT => (key n a ha).1 (hatt a ha haT)
  exact ⟨belief_le_of_pos_neg hcount.1 hcount.2, disbelief_le_of_pos_neg hcount.1 hcount.2⟩

/-- REINSTATEMENT, the form for a case, under every setting:
`r.reinstate_of_defends w ks c T (by decide +kernel) n y`. If `c` defends `T` (`World.defends`,
which reads only the graph), adding `c` never lowers the belief in `T` and never raises the
disbelief in `T`. With `opinionAtN_belief_le` the belief also never passes the un-attacked value. -/
theorem reinstate_of_defends (r : Rules) (w : World) (ks : Kinds) (c : Attack) (T : Statement)
    (h : w.defends c T = true) (n y : Nat) :
    (r.opinionAtN w ks n y T).belief ≤ (r.opinionAtN (w.add c) ks n y T).belief ∧
      (r.opinionAtN (w.add c) ks n y T).disbelief ≤ (r.opinionAtN w ks n y T).disbelief := by
  simp only [World.defends, Bool.and_eq_true, Bool.not_eq_true', bne_iff_ne, ne_eq, List.all_eq_true,
    Bool.or_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨hc, hcs⟩, hT⟩, hall⟩ := h
  refine r.reinstate_sided w ks c T ((w.add c).sideOf T) hc hcs hT ?_ ?_ n y
  · intro a ha haT
    rcases (hall a ha).1 with h' | h'
    · rw [haT] at h'; cases h'
    · exact h'
  · intro a ha σ hσ
    have hok := (hall a ha).2
    unfold World.sideOKAt at hok
    unfold World.sideOf at hσ
    rw [hσ] at hok
    simp only [Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true',
      beq_iff_eq] at hok
    refine ⟨hok.1, fun b hb hf => ?_⟩
    rcases hok.2 b hb with h' | h'
    · rw [hf] at h'; cases h'
    · exact h'

end Rules

end

/-! ## 5. Helpers for case authors

The same names as in `Attack.lean`, with the rules first and the kind table after the world. The
graph checks of `Attack.lean` read no strength, so they are used as they are: `World.problems`,
`World.notes`, `World.cycles`, `World.layered`, `World.spares`, `World.defends`, `World.years`. -/

namespace Rules
variable [EvidenceModel]

/-- The effective opinion of the statement with this id; vacuous if there is none. -/
def opinionOf (r : Rules) (w : World) (ks : Kinds) (y : Nat) (id : String) : Opinion :=
  match w.find? id with
  | some s => r.opinionAt w ks y s
  | none => .vacuous

/-- Effective belief and disbelief, for exact pins. -/
def numsAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) : ℚ × ℚ :=
  ((r.opinionAt w ks y s).belief, (r.opinionAt w ks y s).disbelief)

/-- The verdict on `s` in `y` under the rules. -/
def verdictAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) (θ : ℚ := 4 / 5)
    (τ : ℚ := 1 / 4) : Derivation.Verdict :=
  (r.opinionAt w ks y s).verdict θ τ

/-- The verdict on every statement of the world in `y`. -/
def verdicts (r : Rules) (w : World) (ks : Kinds) (y : Nat) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    List (String × Derivation.Verdict) :=
  w.all.map fun s => (s.id, r.verdictAt w ks y s θ τ)

/-- The verdict on `s` in each of the given years. -/
def timeline (r : Rules) (w : World) (ks : Kinds) (s : Statement) (ys : List Nat) (θ : ℚ := 4 / 5)
    (τ : ℚ := 1 / 4) : List (Nat × Derivation.Verdict) :=
  ys.map fun y => (y, r.verdictAt w ks y s θ τ)

/-- The strength of every attack in `y`, as the rules read it (S4): the number its target is
weakened or contradicted by. -/
def strengths (r : Rules) (w : World) (ks : Kinds) (y : Nat) : List (String × ℚ) :=
  (r.state w ks y w.depth).map fun p => (p.1.id, p.2.belief)

/-- One row per published item of `s` in `y`: PMID, original weight, effective weight, and the ids
of the attacks that undercut it. As `World.itemTable`. -/
def itemTable (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    List (Nat × ℚ × ℚ × List String) :=
  let st := r.state w ks y w.depth
  (s.asOf y).distinctEvidence.map fun e =>
    let o := itemOpinion st s e
    (e.pmid, e.opinion.belief + e.opinion.disbelief, o.belief + o.disbelief,
      (itemAttackers st s e).map (·.1.id))

/-- What counts against `s` as a whole in `y`: the attacking statement, the ids of its attacks
that count, and the strength used. S2 off: one row per contradiction. S2 on: one row per attacking
statement, with its contradictions and its re-identifications and failed replications together and
the strongest of them as the strength. -/
def countersAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    List (String × List String × ℚ) :=
  let st := r.state w ks y w.depth
  if r.refuteOnReidentify then
    let pool := counterPool ks st y s
    (pool.map (·.1.stmt.id)).dedup.map fun id =>
      let mine := pool.filter fun p => p.1.stmt.id == id
      (id, mine.map (·.1.id), (strongest (mine.map (·.2))).belief)
  else (wholeAttackers st s).map fun p => (p.1.stmt.id, [p.1.id], p.2.belief)

/-- A lower and an upper bound on the effective belief in `s`: rounds `2k + 1` and `2k`, as
`World.bracketAt`. Equal when the world has no cycle. Every later round lies between them, under
every setting (`opinionAtN_between`). The two ends need not close up as `k` grows: see `flipsAt`. -/
def bracketAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement)
    (k : Nat := w.depth / 2) : ℚ × ℚ :=
  ((r.opinionAtN w ks (2 * k + 1) y s).belief, (r.opinionAtN w ks (2 * k) y s).belief)

/-- Has the evaluation in `y` stopped changing by round `n`? When true, every deeper round gives
the same opinions (`opinionAtN_of_settled`), so a case may pin `opinionAtN` at depth `n`. -/
def settledAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (n : Nat := w.depth) : Bool :=
  masses (r.state w ks y n) == masses (r.state w ks y (n + 1))

/-- The verdict on `s` in `y` at round `n` (by default the depth `verdictAt` uses), and one round
deeper. In a world with no cycle the two are the same. In a world with a cycle they are an odd and
an even round: when they differ at the default depth, the verdict `verdictAt` gives is decided by
whether the number of attacks is odd or even, and is not a result. -/
def verdictPairAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) (θ : ℚ := 4 / 5)
    (τ : ℚ := 1 / 4) (n : Nat := w.depth) : Derivation.Verdict × Derivation.Verdict :=
  ((r.opinionAtN w ks n y s).verdict θ τ, (r.opinionAtN w ks (n + 1) y s).verdict θ τ)

/-- DEPTH CHECKER. The statements of the world whose verdict in `y` changes between round `n` (by
default the depth `verdictAt` uses) and the next: id, verdict at round `n`, verdict one round
deeper. Empty in a world with no cycle (`flipsAt_of_layered`). For a world with a cycle pin
`r.flipsAt w ks y = []` in each year reported, or report the flips. In the baseline a flip means
the rounds have not closed in yet, and a larger `n` removes it. With S4 on, and with S2 on a cycle
of re-identifications, the rounds can alternate for ever and no `n` removes it
(`opinionAtN_of_alternates`, `Example.s4_alternates`, `Example.s2_cycle_stays_open`). -/
def flipsAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4)
    (n : Nat := w.depth) : List (String × Derivation.Verdict × Derivation.Verdict) :=
  w.all.filterMap fun s =>
    let p := r.verdictPairAt w ks y s θ τ n
    if p.1 = p.2 then none else some (s.id, p.1, p.2)

/-- Do the rounds alternate from round `n`: is round `n + 2` the same as round `n`? When true, and
`settledAt` is false, the evaluation never settles: even and odd rounds give two different answers
for ever (`opinionAtN_of_alternates`). -/
def alternatesAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (n : Nat := w.depth) : Bool :=
  masses (r.state w ks y n) == masses (r.state w ks y (n + 2))

/-- Each rival with its opinion under the rivalry in `y`, read ONCE over effective opinions:
`World.rivalOpinionsAt` with the rules. A rival is read through its belief, as `Rivalry` does; S4
is about attackers and does not change this. Not fed back into attack strengths. -/
def rivalOpinionsAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    List (Statement × Opinion) :=
  (Rivalry.others [] rv.rivals).map fun (s, rest) =>
    (s, rest.foldl (fun o t => o.fuse (r.opinionAt w ks y t).against) (r.opinionAt w ks y s))

/-- Each rival's id with its belief and disbelief under the rivalry in `y`. -/
def rivalNumsAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    List (String × ℚ × ℚ) :=
  (r.rivalOpinionsAt w ks y rv).map fun (s, o) => (s.id, o.belief, o.disbelief)

/-- Each rival's id with its verdict under the rivalry in `y`. -/
def rivalVerdictsAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) (θ : ℚ := 4 / 5)
    (τ : ℚ := 1 / 4) : List (String × Derivation.Verdict) :=
  (r.rivalOpinionsAt w ks y rv).map fun (s, o) => (s.id, o.verdict θ τ)

/-- The verdicts of every rivalry stored in the world, in `y`. -/
def rivalsAt (r : Rules) (w : World) (ks : Kinds) (y : Nat) (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) :
    List (List (String × Derivation.Verdict)) :=
  w.rivalries.map fun rv => r.rivalVerdictsAt w ks y rv θ τ

/-- A readable report on `s` in `y`, for `#eval`. -/
def report (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) : String :=
  let st := r.state w ks y w.depth
  let rows := (r.itemTable w ks y s).map fun (pmid, was, now, by_) =>
    s!"  pmid {pmid}  weight {was.toDecimal} -> {now.toDecimal}" ++
      (if by_.isEmpty then "" else s!"  undercut by {", ".intercalate by_}")
  let against := (r.countersAt w ks y s).map fun (id, ids, b) =>
    s!"  counted against by {id} ({b.toDecimal}) through {", ".intercalate ids}"
  let strs := st.map fun p =>
    s!"  {p.1.id} [{((kindOf ks p.1).map Kind.name).getD "no kind"}] {p.2.belief.toDecimal}"
  s!"{s.id} in {y}: own {s.opinionAt y}, effective {r.opinionAt w ks y s}, " ++
    s!"{reprStr (r.verdictAt w ks y s)}\n" ++ "\n".intercalate (rows ++ against) ++
    "\nstrengths:\n" ++ "\n".intercalate strs

end Rules

/-- Belief and disbelief of `s` in `y` under each of the seven named settings (`Rules.grid`). -/
def numsBy [EvidenceModel] (w : World) (ks : Kinds) (y : Nat) (s : Statement) : List (String × ℚ × ℚ) :=
  Rules.grid.map fun (n, r) => (n, r.numsAt w ks y s)

/-- The verdict on `s` in `y` under each of the seven named settings (`Rules.grid`). -/
def verdictsBy [EvidenceModel] (w : World) (ks : Kinds) (y : Nat) (s : Statement) (θ : ℚ := 4 / 5)
    (τ : ℚ := 1 / 4) : List (String × Derivation.Verdict) :=
  Rules.grid.map fun (n, r) => (n, r.verdictAt w ks y s θ τ)

/-- The verdict on `s` in each of the given years, under each of the seven named settings. -/
def timelinesBy [EvidenceModel] (w : World) (ks : Kinds) (s : Statement) (ys : List Nat)
    (θ : ℚ := 4 / 5) (τ : ℚ := 1 / 4) : List (String × List (Nat × Derivation.Verdict)) :=
  Rules.grid.map fun (n, r) => (n, r.timeline w ks s ys θ τ)

/-- Things to know about the kinds, not mistakes. In this order:

1. a table entry for an attack that is not in this world;
2. a re-identification or failed replication that hits no supporting item (S2 adds nothing);
3. THE S2 GUARD: a re-identification or failed replication whose statement has a paper already
   entered on the target as a refuting item (`recordedAgainst`). The record counts it against the
   target already, so S2 adds nothing for it. If only some of the attacker's papers are on record
   the note says so: the others are then not counted against the target;
4. a contradiction whose statement has a paper already entered on the target as a refuting item:
   that paper counts twice, under every setting, as it did in program 11;
5. an attacking statement that counts against one target through more than one attack (S2 counts
   it once, at its strongest);
6. a re-identification or failed replication by one member of a stored rivalry of an item of
   another member: under S2 it counts against its rival, and the rivalry read on top does the same;
7. a retraction with a named notice whose statement holds other supporting items (S3 re-weighs the
   notice only). -/
def kindNotes (w : World) (ks : Kinds) : List String :=
  (ks.filterMap fun p =>
    if w.attacks.any (·.id == p.1) then none
    else some s!"the kind table names attack {p.1}, which is not in this world") ++
  (w.attacks.filterMap fun a =>
    match kindOf ks a, a.target with
    | some k, .item sid _ _ =>
      if !k.refutes then none else
        match w.find? sid with
        | none => none
        | some s =>
          if s.evidence.any fun e => decide (e.polarity = .supports) && a.target.hitsItem s e then none
          else
            some (s!"attack {a.id}: kind {k.name}, but it hits no supporting item of {sid}, " ++
              "so S2 adds nothing")
    | _, _ => none) ++
  (w.attacks.filterMap fun a =>
    match kindOf ks a, a.target with
    | some k, .item sid _ _ =>
      if !k.refutes then none else
        match w.find? sid with
        | none => none
        | some s =>
          match recordedAgainst s a with
          | [] => none
          | n :: _ =>
            some (s!"attack {a.id}: pmid {n} of {a.stmt.id} is already a refuting item of {sid}, " ++
              "so S2 adds nothing for it" ++
              (if a.stmt.pmids.all fun m => m == 0 || (recordedAgainst s a).contains m then ""
                else s!"; its other papers are then not counted against {sid}"))
    | _, _ => none) ++
  (w.attacks.filterMap fun a =>
    match a.target with
    | .statement sid =>
      match w.find? sid with
      | none => none
      | some s =>
        match recordedAgainst s a with
        | [] => none
        | n :: _ =>
          some (s!"attack {a.id}: {a.stmt.id} contradicts {sid}, and its pmid {n} is also a refuting " ++
            s!"item of {sid}: counted twice, as in program 11")
    | _ => none) ++
  (w.all.flatMap fun s =>
    let pool := w.attacks.filter fun a =>
      a.target.hitsStatement s ||
        ((match kindOf ks a with
          | some k => k.refutes
          | none => false) &&
          (s.evidence.any fun e => decide (e.polarity = .supports) && a.target.hitsItem s e) &&
          (recordedAgainst s a).isEmpty)
    (pool.map (·.stmt.id)).dedup.filterMap fun id =>
      let mine := (pool.filter (·.stmt.id == id)).map (·.id)
      if 1 < mine.length then
        some s!"{id} counts against {s.id} through {", ".intercalate mine}: once under S2, at its strongest"
      else none) ++
  (w.rivalries.flatMap fun rv =>
    let ids := rv.rivals.map (·.id)
    w.attacks.filterMap fun a =>
      match kindOf ks a, a.target with
      | some k, .item sid _ _ =>
        if k.refutes && ids.contains sid && ids.contains a.stmt.id && sid != a.stmt.id then
          some (s!"attack {a.id}: {a.stmt.id} counts against its rival {sid} under S2, " ++
            "and the rivalry does the same")
        else none
      | _, _ => none) ++
  w.attacks.filterMap fun a =>
    match kindOf ks a with
    | some (.retraction p) =>
      if p != 0 && 1 < (supporting a.stmt).length && (supporting a.stmt).any (·.pmid == p) then
        some (s!"attack {a.id}: S3 weighs pmid {p} as the notice; the other supporting items of " ++
          s!"{a.stmt.id} keep their kinds")
      else none
    | _ => none

/-! ## 6. Depth, cycles and rivalry, for every setting -/

section
variable [EvidenceModel]

namespace Rules

omit [EvidenceModel] in
theorem tag_congr {l : List Attack} {τ τ' : Attack → Opinion} (h : ∀ a ∈ l, τ a = τ' a) :
    tag l τ = tag l τ' :=
  List.map_congr_left fun a ha => by rw [h a ha]

omit [EvidenceModel] in
theorem link_tag (l : List Attack) (τ : Attack → Opinion) (a : Attack) :
    linkAttackers (tag l τ) a = tag (l.filter fun b => b.target.hitsId a.id) τ := by
  simp [linkAttackers, tag, List.filter_map, Function.comp_def]

/-- The strengths enter the effective opinion only through the attacks aimed at `s`. -/
theorem effOn_congr (r : Rules) (ks : Kinds) (l : List Attack) (τ τ' : Attack → Opinion) (y : Nat)
    (s : Statement) (h : ∀ a ∈ l, a.aimsAt s = true → τ a = τ' a) :
    r.effOn ks (tag l τ) y s = r.effOn ks (tag l τ') y s := by
  have hi : ∀ e, itemOpinion (tag l τ) s e = itemOpinion (tag l τ') s e := by
    intro e
    unfold itemOpinion
    rw [itemAttackers_tag, itemAttackers_tag]
    congr 1
    apply List.map_congr_left
    intro a ha
    have ha' := List.mem_filter.1 ha
    exact h a ha'.1 (Attack.aimsAt_of_hitsItem ha'.2)
  have hc : r.counters ks (tag l τ) y s = r.counters ks (tag l τ') y s := by
    rw [counters_tag, counters_tag]
    split
    · apply List.map_congr_left
      intro id _
      congr 1
      apply List.map_congr_left
      intro a ha
      have ha' := List.mem_filter.1 (List.mem_filter.1 ha).1
      exact h a ha'.1 (aimsAt_of_countersOf ha'.2)
    · apply List.map_congr_left
      intro a ha
      have ha' := List.mem_filter.1 ha
      exact h a ha'.1 (Attack.aimsAt_of_hitsStatement ha'.2)
  unfold effOn itemsOn
  rw [hc, foldl_fuse_congr (fun e _ => hi e)]

/-- The strengths enter an attack's own strength only through the attacks that feed it. The
feeding graph is the baseline's under every setting: S2 reads attacks already aimed at the
statement, S1 the replies already aimed at the attack. -/
theorem attackOpinion_congr (r : Rules) (ks : Kinds) (l : List Attack) (τ τ' : Attack → Opinion)
    (y : Nat) (a : Attack) (h : ∀ b ∈ l, b.feeds a = true → τ b = τ' b) :
    r.attackOpinion ks (tag l τ) y a = r.attackOpinion ks (tag l τ') y a := by
  unfold attackOpinion
  rw [r.effOn_congr ks l τ τ' y _ (fun b hb hs => h b hb (by
      rw [aimsAt_stmtOf] at hs; simp [Attack.feeds, hs])),
    link_tag, link_tag,
    tag_congr (τ := τ) (τ' := τ') fun b hb => by
      have hb' := List.mem_filter.1 hb
      exact h b hb'.1 (by simp [Attack.feeds, hb'.2])]

/-- If whatever feeds an attack ranks below it, its strength stops changing one round after its
rank. -/
theorem strength_of_rank (r : Rules) (w : World) (ks : Kinds) (y : Nat) (rk : Attack → Nat)
    (h : ∀ a ∈ w.attacks, ∀ b ∈ w.attacks, b.feeds a = true → rk b < rk a) :
    ∀ a ∈ w.attacks, ∀ n, rk a < n → r.strengthAt w ks y n a = r.strengthAt w ks y (rk a + 1) a := by
  suffices key : ∀ k, ∀ a ∈ w.attacks, rk a = k → ∀ n, k < n →
      r.strengthAt w ks y n a = r.strengthAt w ks y (k + 1) a from
    fun a ha n hn => key (rk a) a ha rfl n hn
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro a ha hk n hn
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    show r.attackOpinion ks (r.state w ks y m) y a = r.attackOpinion ks (r.state w ks y k) y a
    rw [state_tag, state_tag]
    apply attackOpinion_congr
    intro b hb hf
    have hlt := h a ha b hb hf
    rw [ih (rk b) (by omega) b hb rfl m (by omega), ih (rk b) (by omega) b hb rfl k (by omega)]

/-- ACYCLIC WORLDS ARE EXACT, under every setting. In a layered world (`World.layered`) every
round from `attacks.length` on is the same. -/
theorem state_of_layered (r : Rules) (w : World) (ks : Kinds) (h : w.layered = true) (y n : Nat)
    (hn : w.attacks.length ≤ n) : r.state w ks y n = r.state w ks y w.attacks.length := by
  simp only [World.layered, World.layeredBy, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    Bool.or_eq_true, Bool.not_eq_true'] at h
  have hrk := r.strength_of_rank w ks y w.rank fun a ha b hb hf => by
    rcases (h a ha).2 b hb with h' | h'
    · rw [hf] at h'; cases h'
    · exact h'
  rw [state_tag, state_tag]
  apply List.map_congr_left
  intro a ha
  have hlt : w.rank a < w.attacks.length := (h a ha).1
  rw [hrk a ha n (by omega), hrk a ha w.attacks.length hlt]

theorem opinionAtN_of_layered (r : Rules) (w : World) (ks : Kinds) (h : w.layered = true) (y n : Nat)
    (hn : w.attacks.length ≤ n) (s : Statement) : r.opinionAtN w ks n y s = r.opinionAt w ks y s := by
  unfold opinionAt opinionAtN
  rw [r.state_of_layered w ks h y n hn, r.state_of_layered w ks h y w.depth (by simp [World.depth])]

/-- Once a round repeats, every later round is the same. -/
theorem state_of_fixed (r : Rules) (w : World) (ks : Kinds) (y n : Nat)
    (h : r.state w ks y (n + 1) = r.state w ks y n) : ∀ m, n ≤ m → r.state w ks y m = r.state w ks y n := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m _ ih =>
    show w.attacks.map (fun a => (a, r.attackOpinion ks (r.state w ks y m) y a)) = _
    rw [ih]; exact h

/-- If the rounds have settled by `n` (`settledAt`), every deeper evaluation gives the same
opinion. -/
theorem opinionAtN_of_settled (r : Rules) (w : World) (ks : Kinds) (y n : Nat)
    (h : r.settledAt w ks y n = true) (m : Nat) (hm : n ≤ m) (s : Statement) :
    r.opinionAtN w ks m y s = r.opinionAtN w ks n y s := by
  have hfix : r.state w ks y (n + 1) = r.state w ks y n := by
    simp only [settledAt, masses, beq_iff_eq] at h
    rw [state_tag, state_tag] at h ⊢
    simp only [tag, List.map_map, Function.comp_def] at h
    apply List.map_congr_left
    intro a ha
    have := List.map_inj_left.1 h a ha
    simp only [Prod.mk.injEq] at this
    congr 1
    ext
    · exact this.1.symm
    · exact this.2.symm
    · have s1 := (r.strengthAt w ks y n a).sum_eq_one
      have s2 := (r.strengthAt w ks y (n + 1) a).sum_eq_one
      linarith [this.1, this.2]
  unfold opinionAtN
  rw [r.state_of_fixed w ks y n hfix m hm]

/-- Two rounds with the same masses are the same round. -/
theorem state_eq_of_masses (r : Rules) (w : World) (ks : Kinds) (y m n : Nat)
    (h : masses (r.state w ks y m) = masses (r.state w ks y n)) :
    r.state w ks y m = r.state w ks y n := by
  simp only [masses] at h
  rw [state_tag, state_tag] at h ⊢
  simp only [tag, List.map_map, Function.comp_def] at h
  apply List.map_congr_left
  intro a ha
  have := List.map_inj_left.1 h a ha
  simp only [Prod.mk.injEq] at this
  congr 1
  ext
  · exact this.1
  · exact this.2
  · have s1 := (r.strengthAt w ks y m a).sum_eq_one
    have s2 := (r.strengthAt w ks y n a).sum_eq_one
    linarith [this.1, this.2]

/-- Once round `n + 2` repeats round `n`, every second round does. -/
theorem state_add_two_mul (r : Rules) (w : World) (ks : Kinds) (y n : Nat)
    (h : r.state w ks y (n + 2) = r.state w ks y n) (k : Nat) :
    r.state w ks y (n + 2 * k) = r.state w ks y n := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have e : n + 2 * (k + 1) = (n + 2 * k) + 2 := by omega
    rw [e]
    show r.step w ks y (r.step w ks y (r.state w ks y (n + 2 * k))) = _
    rw [ih]
    exact h

/-- ALTERNATING ROUNDS, under every setting. If round `n + 2` repeats round `n` (`alternatesAt`),
the rounds alternate for ever: round `n + 2k` gives every statement the opinion of round `n`, and
round `n + 2k + 1` that of round `n + 1`. When those two differ the evaluation never settles, the
bracket never tightens, and the answer at any depth is decided by whether the depth is odd or
even. -/
theorem opinionAtN_of_alternates (r : Rules) (w : World) (ks : Kinds) (y n : Nat)
    (h : r.alternatesAt w ks y n = true) (k : Nat) (s : Statement) :
    r.opinionAtN w ks (n + 2 * k) y s = r.opinionAtN w ks n y s ∧
      r.opinionAtN w ks (n + 2 * k + 1) y s = r.opinionAtN w ks (n + 1) y s := by
  have h2 : r.state w ks y (n + 2) = r.state w ks y n :=
    r.state_eq_of_masses w ks y _ _ (by
      simp only [alternatesAt, beq_iff_eq] at h
      exact h.symm)
  have hk := r.state_add_two_mul w ks y n h2 k
  unfold opinionAtN
  constructor
  · rw [hk]
  · show r.effOn ks (r.step w ks y (r.state w ks y (n + 2 * k))) y s
      = r.effOn ks (r.step w ks y (r.state w ks y n)) y s
    rw [hk]

/-- A world with no cycle has no verdict that depends on the depth, under every setting. -/
theorem flipsAt_of_layered (r : Rules) (w : World) (ks : Kinds) (h : w.layered = true) (y : Nat)
    (θ τ : ℚ) (n : Nat) (hn : w.attacks.length ≤ n) : r.flipsAt w ks y θ τ n = [] := by
  unfold flipsAt
  rw [List.filterMap_eq_nil_iff]
  intro s _
  have e : r.opinionAtN w ks (n + 1) y s = r.opinionAtN w ks n y s := by
    rw [r.opinionAtN_of_layered w ks h y (n + 1) (by omega) s,
      r.opinionAtN_of_layered w ks h y n hn s]
  simp [verdictPairAt, e]

/-- A ROUND TURNS THE ORDER ROUND, under every setting: stronger attackers make every attack
weaker. Needs the undercuts to spare refuting items of the attacking statements. -/
theorem strength_anti (r : Rules) (w : World) (ks : Kinds) (h : w.sparesAttackers = true) (y m n : Nat)
    (hmn : ∀ a ∈ w.attacks, (r.strengthAt w ks y m a).belief ≤ (r.strengthAt w ks y n a).belief) :
    ∀ a ∈ w.attacks,
      (r.strengthAt w ks y (n + 1) a).belief ≤ (r.strengthAt w ks y (m + 1) a).belief := by
  intro a ha
  have hs : w.spares a.stmt = true := by
    unfold World.sparesAttackers at h; exact List.all_eq_true.1 h a ha
  show (r.attackOpinion ks (r.state w ks y n) y a).belief ≤ (r.attackOpinion ks (r.state w ks y m) y a).belief
  rw [state_tag, state_tag]
  exact r.attackOpinion_tag_anti ks _ _ _ y ((World.spares_iff w a.stmt).1 hs) fun b hb _ => hmn b hb

theorem strength_steps (r : Rules) (w : World) (ks : Kinds) (h : w.sparesAttackers = true) (y k : Nat) :
    (∀ a ∈ w.attacks,
        (r.strengthAt w ks y (2 * k) a).belief ≤ (r.strengthAt w ks y (2 * k + 1) a).belief) ∧
      (∀ a ∈ w.attacks,
        (r.strengthAt w ks y (2 * k) a).belief ≤ (r.strengthAt w ks y (2 * k + 2) a).belief) := by
  induction k with
  | zero =>
    exact ⟨fun a _ => by show (0 : ℚ) ≤ _; exact Opinion.belief_nonneg _,
      fun a _ => by show (0 : ℚ) ≤ _; exact Opinion.belief_nonneg _⟩
  | succ k ih =>
    obtain ⟨hA, hB⟩ := ih
    have h1 := r.strength_anti w ks h y _ _ hA
    have h2 := r.strength_anti w ks h y _ _ h1
    have h3 := r.strength_anti w ks h y _ _ hB
    have h4 := r.strength_anti w ks h y _ _ h3
    exact ⟨h2, h4⟩

theorem strength_even_mono (r : Rules) (w : World) (ks : Kinds) (h : w.sparesAttackers = true) (y : Nat)
    {i i' : Nat} (hi : i ≤ i') :
    ∀ a ∈ w.attacks, (r.strengthAt w ks y (2 * i) a).belief ≤ (r.strengthAt w ks y (2 * i') a).belief := by
  induction i', hi using Nat.le_induction with
  | base => exact fun a _ => le_rfl
  | succ k _ ih => exact fun a ha => (ih a ha).trans ((r.strength_steps w ks h y k).2 a ha)

theorem strength_odd_anti (r : Rules) (w : World) (ks : Kinds) (h : w.sparesAttackers = true) (y : Nat)
    {j j' : Nat} (hj : j ≤ j') :
    ∀ a ∈ w.attacks,
      (r.strengthAt w ks y (2 * j' + 1) a).belief ≤ (r.strengthAt w ks y (2 * j + 1) a).belief := by
  induction j', hj using Nat.le_induction with
  | base => exact fun a _ => le_rfl
  | succ k _ ih =>
    exact fun a ha => (r.strength_anti w ks h y _ _ (r.strength_steps w ks h y k).2 a ha).trans (ih a ha)

theorem strength_even_le_odd (r : Rules) (w : World) (ks : Kinds) (h : w.sparesAttackers = true)
    (y i j : Nat) :
    ∀ a ∈ w.attacks, (r.strengthAt w ks y (2 * i) a).belief ≤ (r.strengthAt w ks y (2 * j + 1) a).belief := by
  intro a ha
  exact (r.strength_even_mono w ks h y (le_max_left i j) a ha).trans
    (((r.strength_steps w ks h y (max i j)).1 a ha).trans
      (r.strength_odd_anti w ks h y (le_max_right i j) a ha))

theorem opinionAtN_belief_anti (r : Rules) (w : World) (ks : Kinds) (y : Nat) {s : Statement}
    (hs : w.spares s = true) {m n : Nat}
    (h : ∀ a ∈ w.attacks, (r.strengthAt w ks y m a).belief ≤ (r.strengthAt w ks y n a).belief) :
    (r.opinionAtN w ks n y s).belief ≤ (r.opinionAtN w ks m y s).belief := by
  unfold opinionAtN
  rw [state_tag, state_tag]
  exact r.effOn_tag_anti ks _ _ _ y ((World.spares_iff w s).1 hs) fun a ha _ => h a ha

/-- CYCLES ARE BRACKETED, under every setting (`World.opinionAtN_between`). Round `2k` bounds the
belief in `s` from above and round `2k + 1` from below, and every later round lies between them.
`bracketAt` computes the two ends. Same hypotheses as the baseline. -/
theorem opinionAtN_between (r : Rules) (w : World) (ks : Kinds) (h : w.sparesAttackers = true) (y : Nat)
    {s : Statement} (hs : w.spares s = true) (k m : Nat) (hm : 2 * k ≤ m) :
    (r.opinionAtN w ks (2 * k + 1) y s).belief ≤ (r.opinionAtN w ks m y s).belief ∧
      (r.opinionAtN w ks m y s).belief ≤ (r.opinionAtN w ks (2 * k) y s).belief := by
  rcases Nat.even_or_odd' m with ⟨i, rfl | rfl⟩
  · have hi : k ≤ i := by omega
    exact ⟨r.opinionAtN_belief_anti w ks y hs (r.strength_even_le_odd w ks h y i k),
      r.opinionAtN_belief_anti w ks y hs (r.strength_even_mono w ks h y hi)⟩
  · have hi : k ≤ i := by omega
    exact ⟨r.opinionAtN_belief_anti w ks y hs (r.strength_odd_anti w ks h y hi),
      r.opinionAtN_belief_anti w ks y hs (r.strength_even_le_odd w ks h y k i)⟩

/-- A rivalry read on top never raises a rival above its effective opinion, under every setting
(`World.rival_belief_le`). -/
theorem rival_belief_le (r : Rules) (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    ∀ p ∈ r.rivalOpinionsAt w ks y rv, p.2.belief ≤ (r.opinionAt w ks y p.1).belief := by
  have fold : ∀ (rest : List Statement) (o : Opinion),
      (rest.foldl (fun o t => o.fuse (r.opinionAt w ks y t).against) o).belief ≤ o.belief := by
    intro rest
    induction rest with
    | nil => intro o; exact le_rfl
    | cons t rest ih =>
      intro o
      exact (ih _).trans (Opinion.fuse_belief_le_of_refutes _ _ rfl)
  simp only [rivalOpinionsAt, List.mem_map]
  rintro _ ⟨⟨s, rest⟩, -, rfl⟩
  exact fold rest (r.opinionAt w ks y s)

end Rules

end

/-! ## 7. What each switch changes, in general -/

/-- What a strength counts for as evidence against its target: `s / (1 - s)`. Cumulative fusion
adds these counts, so this is the scale on which "one review against ten trials" is measured. -/
def countAgainst (strength : ℚ) : ℚ := strength / (1 - strength)

theorem neg_against_eq (o : Opinion) : neg o.against = countAgainst o.belief := by
  simp [neg, countAgainst]

/-- Read through its belief, a statement counts for its evidence for, divided by one plus its
evidence against. -/
theorem countAgainst_belief (o : Opinion) : countAgainst o.belief = pos o / (1 + neg o) := by
  have hu := o.uncertainty_pos.ne'
  have h1 : 1 - o.belief = o.uncertainty + o.disbelief := by linarith [o.sum_eq_one]
  have h2 : o.uncertainty + o.disbelief ≠ 0 := by
    linarith [o.uncertainty_pos, o.disbelief_nonneg]
  unfold countAgainst pos neg
  rw [h1]
  field_simp

/-- S1, ONE REPLY. Fused in as disbelief, a reply leaves the attack at least what multiplying
leaves it. -/
theorem reply_adds_ge (x ρ : Opinion) : (1 - ρ.belief) * x.belief ≤ (x.fuse ρ.against).belief := by
  have hk := Opinion.kappa_pos x ρ.against
  have hk1 : Opinion.kappa x ρ.against ≤ 1 := by
    unfold Opinion.kappa
    nlinarith [x.uncertainty_le_one, ρ.against.uncertainty_le_one, x.uncertainty_pos,
      ρ.against.uncertainty_pos]
  have h0 : 0 ≤ (1 - ρ.belief) * x.belief :=
    mul_nonneg (by linarith [ρ.belief_lt_one]) x.belief_nonneg
  simp only [Opinion.fuse, against_belief, against_uncertainty, zero_mul, add_zero]
  rw [le_div_iff₀ hk]
  nlinarith [mul_le_mul_of_nonneg_left hk1 h0]

/-- S1, ANY NUMBER OF REPLIES, read as belief: adding takes off no more than multiplying. So with
S1 a reply restores no more of the target than it did in program 11, and usually less. -/
theorem weaken_belief_le_foldl_against {α : Type} (f : α → Opinion) (l : List α) (x : Opinion) :
    (weaken x (l.map f)).belief ≤ (l.foldl (fun acc a => acc.fuse (f a).against) x).belief := by
  induction l generalizing x with
  | nil => simp
  | cons a l ih =>
    have h1 := ih (x.fuse (f a).against)
    have h2 := mul_le_mul_of_nonneg_left (reply_adds_ge x (f a)) (keep_pos (l.map f)).le
    simp only [List.map_cons, weaken_belief, keep_cons, List.foldl_cons] at h1 ⊢
    nlinarith

/-- S1 OFF, WHY ONE REVIEW CANCELS TEN TRIALS. Multiplying by `1 - ρ` caps what the attack can
count for at `(1 - ρ) / ρ`, however much evidence the attack has. A review (`ρ = 3/5`) caps it at
2/3 of one count: less than one observational paper, which counts 1. -/
theorem reply_multiplies_caps (x ρ : Opinion) (hρ : 0 < ρ.belief) :
    countAgainst ((1 - ρ.belief) * x.belief) ≤ (1 - ρ.belief) / ρ.belief := by
  have hb := x.belief_lt_one
  have hb0 := x.belief_nonneg
  have hr := ρ.belief_lt_one
  have hd : 0 < 1 - (1 - ρ.belief) * x.belief := by nlinarith
  unfold countAgainst
  rw [div_le_div_iff₀ hd hρ]
  nlinarith [mul_nonneg (sub_nonneg.2 hr.le) (sub_nonneg.2 hb.le)]

/-- S1 ON, read as belief: a reply DIVIDES. The attack counts for its own evidence for, over one
plus its evidence against plus the reply's count. Twice the trials still count twice as much. -/
theorem reply_adds_divides (x ρ : Opinion) :
    countAgainst (x.fuse ρ.against).belief = pos x / (1 + neg x + countAgainst ρ.belief) := by
  rw [countAgainst_belief, pos_fuse, neg_fuse, pos_against, neg_against_eq]
  ring_nf

section
variable [EvidenceModel]

namespace Rules

/-- S1 at the level of one attack, strength read as belief: for the same strengths going in, the
attack comes out at least as strong with S1 on as with S1 off. With S4 this fails: belief minus
disbelief can drop to 0 (`Example.s1_s4_cancels`). -/
theorem s1_strength_ge (r : Rules) (hr : r.strength = .belief) (ks : Kinds) (st : State) (y : Nat)
    (a : Attack) :
    (({ r with replyAdds := false } : Rules).attackOpinion ks st y a).belief
      ≤ (({ r with replyAdds := true } : Rules).attackOpinion ks st y a).belief := by
  simp only [attackOpinion, read, hr, Bool.false_eq_true, ↓reduceIte]
  exact weaken_belief_le_foldl_against (fun p : Attack × Opinion => p.2) _ _

omit [EvidenceModel] in
/-- S3 touches a retraction-kind attack only. -/
theorem stmtOf_of_not_retraction (r : Rules) (ks : Kinds) (a : Attack)
    (h : isRetractionAttack ks a = false) : r.stmtOf ks a = a.stmt := by
  unfold stmtOf
  split
  · rename_i hk
    simp [isRetractionAttack, hk, Kind.isRetraction] at h
  · rfl

/-- S3 IS INERT where no attack is a retraction: same opinions, every statement, year and depth. -/
theorem s3_inert (r : Rules) (w : World) (ks : Kinds)
    (h : ∀ a ∈ w.attacks, isRetractionAttack ks a = false) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN w ks n y s
      = ({ r with noticeDefinitional := false } : Rules).opinionAtN w ks n y s := by
  have hst : ∀ n, ({ r with noticeDefinitional := true } : Rules).state w ks y n
      = ({ r with noticeDefinitional := false } : Rules).state w ks y n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      show w.attacks.map (fun a => (a, ({ r with noticeDefinitional := true } : Rules).attackOpinion ks
          (({ r with noticeDefinitional := true } : Rules).state w ks y n) y a))
        = w.attacks.map (fun a => (a, ({ r with noticeDefinitional := false } : Rules).attackOpinion ks
          (({ r with noticeDefinitional := false } : Rules).state w ks y n) y a))
      rw [ih]
      apply List.map_congr_left
      intro a ha
      have e1 := ({ r with noticeDefinitional := true } : Rules).stmtOf_of_not_retraction ks a (h a ha)
      have e0 := ({ r with noticeDefinitional := false } : Rules).stmtOf_of_not_retraction ks a (h a ha)
      unfold attackOpinion
      rw [e1, e0]
      rfl
  unfold opinionAtN
  rw [hst]
  rfl

end Rules

end

/-! ### S2 is inert without a re-identification or a failed replication -/

/-- In a list whose keys are all different, the elements with the key of `p` are `p` alone. -/
theorem filter_key_eq_singleton {α β : Type} [DecidableEq β] (f : α → β) :
    ∀ (l : List α), (l.map f).Nodup → ∀ p ∈ l, l.filter (fun q => f q == f p) = [p]
  | [], _, p, hp => by cases hp
  | x :: l, hn, p, hp => by
    rw [List.map_cons, List.nodup_cons] at hn
    rcases List.mem_cons.1 hp with rfl | hp'
    · have hnil : l.filter (fun q => f q == f p) = [] :=
        List.filter_eq_nil_iff.2 fun q hq hh =>
          hn.1 (by rw [← beq_iff_eq.1 hh]; exact List.mem_map_of_mem hq)
      simp [hnil]
    · have hne : (f x == f p) = false :=
        beq_false_of_ne fun h => hn.1 (h ▸ List.mem_map_of_mem hp')
      simp only [List.filter_cons, hne, Bool.false_eq_true, ↓reduceIte]
      exact filter_key_eq_singleton f l hn.2 p hp'

theorem strongest_singleton_belief (o : Opinion) : (strongest [o]).belief = o.belief := by
  by_cases h : o.belief ≤ Opinion.vacuous.belief
  · simp only [strongest, h, ↓reduceIte]
    exact le_antisymm (by simpa [Opinion.vacuous] using o.belief_nonneg) h
  · simp only [strongest, h, ↓reduceIte]

/-- If each statement contradicts a target at most once in the list, the statements that contradict
`t` are all different. -/
theorem nodup_contradictors {l : List Attack}
    (hc : ((l.filter fun a => isWhole a.target).map fun a => (a.target, a.stmt.id)).Nodup)
    (t : Statement) : ((l.filter fun a => a.target.hitsStatement t).map (·.stmt.id)).Nodup := by
  have hw : ∀ a : Attack, a.target.hitsStatement t = true → a.target = .statement t.id := by
    intro a h
    cases ht : a.target <;> simp_all [Aim.hitsStatement]
  have e : l.filter (fun a => a.target.hitsStatement t)
      = (l.filter fun a => isWhole a.target).filter fun a => a.target.hitsStatement t := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro a _
    cases h : a.target.hitsStatement t
    · rfl
    · simp [hw a h, isWhole]
  rw [e]
  refine List.Nodup.map_on ?_ (hc.of_map.filter _)
  intro a ha b hb hab
  have ha' := List.mem_filter.1 ha
  have hb' := List.mem_filter.1 hb
  apply List.inj_on_of_nodup_map hc ha'.1 hb'.1
  simp only [Prod.mk.injEq]
  exact ⟨by rw [hw a ha'.2, hw b hb'.2], hab⟩

section
variable [EvidenceModel]

/-- S2, one round. If no attack in play counts against `s` through an item, and the statements
that contradict `s` are all different, S2 leaves the effective opinion of `s` as program 11 has
it. -/
theorem effOn_s2_inert (r : Rules) (ks : Kinds) (st : State) (y : Nat) (s : Statement)
    (hk : ∀ p ∈ st, refutesItemOf ks y s p.1 = false)
    (hn : ((wholeAttackers st s).map fun p => p.1.stmt.id).Nodup) :
    ({ r with refuteOnReidentify := true } : Rules).effOn ks st y s = Attack.effOn st y s := by
  have hpool : counterPool ks st y s = wholeAttackers st s := by
    unfold counterPool wholeAttackers
    apply List.filter_congr
    intro p hp
    simp [countersOf, hk p hp]
  unfold Rules.effOn Rules.counters Attack.effOn itemsOn
  simp only [↓reduceIte, hpool, hn.dedup, List.foldl_map]
  apply foldl_fuse_congr
  intro p hp
  rw [filter_key_eq_singleton (fun q : Attack × Opinion => q.1.stmt.id) _ hn p hp]
  exact against_congr (strongest_singleton_belief p.2)

namespace Rules

/-- S2 IS INERT where no attack has kind `reidentify` or `nonreplication` and no statement
contradicts one target twice (`contradictsOnce`; a world with `problems = []` passes): same
opinions, every statement, year and depth, whatever the other switches. So S2 changes a world only
through the attacks the kind table marks. -/
theorem s2_inert (r : Rules) (w : World) (ks : Kinds)
    (hk : ∀ a ∈ w.attacks, refutingKind ks a = false) (hc : contradictsOnce w = true)
    (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN w ks n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN w ks n y s := by
  have hc' := of_decide_eq_true hc
  have hno : ∀ (τ : Attack → Opinion) (t : Statement),
      ({ r with refuteOnReidentify := true } : Rules).effOn ks (tag w.attacks τ) y t
        = Attack.effOn (tag w.attacks τ) y t := by
    intro τ t
    apply effOn_s2_inert
    · intro p hp
      obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hp
      simp [refutesItemOf, hk a ha]
    · rw [wholeAttackers_tag]
      have e : (tag (w.attacks.filter fun a => a.target.hitsStatement t) τ).map (fun p => p.1.stmt.id)
          = (w.attacks.filter fun a => a.target.hitsStatement t).map (·.stmt.id) := by
        simp [tag, Function.comp_def]
      rw [e]
      exact nodup_contradictors hc' t
  have hst : ∀ n, ({ r with refuteOnReidentify := true } : Rules).state w ks y n
      = ({ r with refuteOnReidentify := false } : Rules).state w ks y n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      show w.attacks.map (fun a => (a, ({ r with refuteOnReidentify := true } : Rules).attackOpinion ks
          (({ r with refuteOnReidentify := true } : Rules).state w ks y n) y a))
        = w.attacks.map (fun a => (a, ({ r with refuteOnReidentify := false } : Rules).attackOpinion ks
          (({ r with refuteOnReidentify := false } : Rules).state w ks y n) y a))
      rw [ih, state_tag]
      apply List.map_congr_left
      intro a _
      congr 1
      unfold attackOpinion
      rw [hno, effOn_of_s2_off (r := { r with refuteOnReidentify := false }) rfl]
      rfl
  unfold opinionAtN
  rw [hst, state_tag, hno, effOn_of_s2_off (r := { r with refuteOnReidentify := false }) rfl]

end Rules

end

/-! ## 8. Worked examples

SYNTHETIC. Every statement and PMID here is invented, or reused from the worked example of
`Attack.lean` (which is also invented). None is a real paper. The last one copies the shape of a
real case (amyloid AM-20) and says so. Weights are the standard ones. -/

namespace Example
open BioLean.Proto.Attack.Example

/-! ### Kinds and checks -/

/-- Kinds for the worked example of `Attack.lean`: "the 1990 signal comes from a contaminant" is a
re-identification; the rebuttal and the reply to it are replies. -/
def ks2 : Kinds := [("a1", .reidentify), ("a2", .reply)]
def ks3 : Kinds := ks2 ++ [("a8", .reply)]
/-- The same attack read as a criticism of the method. -/
def ks2m : Kinds := [("a1", .method), ("a2", .reply)]

theorem kinds_clean :
    checks w2 ks2 = [] ∧ kindNotes w2 ks2 = [] ∧ checks w3 ks3 = [] ∧ checks w2 ks2m = [] := by
  decide +kernel

/-- The checker names a kind listed twice, a kind that does not fit its aim, and an attack with no
kind. A table entry for an attack that is not in the world is a note, not a mistake. -/
theorem kinds_checked :
    kindProblems w2 [("a1", .reply), ("a1", .method), ("zz", .method)]
        = ["the kind table lists attack a1 twice",
          "attack a1: kind reply does not fit an aim at an item", "attack a2: no kind"]
      ∧ kindNotes w2 [("a1", .reply), ("a1", .method), ("zz", .method)]
        = ["the kind table names attack zz, which is not in this world"] := by
  decide +kernel

theorem sixteen : Rules.combos.length = 16 ∧ Rules.grid.length = 7 := by decide

/-! ### Baseline: all switches off -/

/-- The three numbers of the worked example in `Attack.lean`, from the new evaluator. -/
theorem baseline_pinned :
    Rules.baseline.numsAt w0 [] 2005 T = (14 / 17, 0)
      ∧ Rules.baseline.numsAt w1 ks2 2000 T = (616 / 853, 0)
      ∧ Rules.baseline.numsAt w2 ks2 2005 T = (4396 / 5443, 0)
      ∧ Rules.baseline.strengths w2 ks2 2005 = [("a1", 7 / 100), ("a2", 9 / 10)]
      ∧ Rules.baseline.itemTable w2 ks2 2005 T
        = [(1, 7 / 10, 651 / 1000, ["a1"]), (2, 7 / 10, 7 / 10, [])] := by
  decide +kernel

/-- The general theorem is `opinionAt_baseline`. This is the same fact computed by the kernel on
eighteen worlds of `Attack.lean`'s worked example (cycles, a self-attack, undercut refutations and
the review's counterexamples among them), five statements, six years, with an empty kind table. -/
theorem baseline_on_examples :
    ∀ w ∈ [w0, w1, w2, w3, wDoubt, wContra, wCycle, wSelf, wSelfItem, wRefuted, wRivals,
        wRivalsAsAttacks, wBoth, wBoth.add aAnswerG, wJ, wJ.add aAnswerJ, wSlow, wTwo],
      ∀ s ∈ [T, P, R, V, U], ∀ y ∈ [1984, 1990, 1995, 2000, 2005, 2010],
        Rules.baseline.numsAt w [] y s = w.numsAt y s := by
  decide +kernel

/-- By year, under each of the seven settings: before the attack, attacked, attacked, answered. -/
theorem T_by_setting :
    Rules.grid.map (fun p => (p.1, [1999, 2000, 2004, 2005].map fun y => p.2.numsAt w2 ks2 y T)) =
      [("baseline", [(14 / 17, 0), (616 / 853, 0), (616 / 853, 0), (4396 / 5443, 0)]),
        ("S1", [(14 / 17, 0), (616 / 853, 0), (616 / 853, 0), (175 / 223, 0)]),
        ("S2", [(14 / 17, 0), (308 / 703, 553 / 1406), (308 / 703, 553 / 1406),
          (34069 / 42794, 2443 / 171176)]),
        ("S3", [(14 / 17, 0), (616 / 853, 0), (616 / 853, 0), (4396 / 5443, 0)]),
        ("S4", [(14 / 17, 0), (616 / 853, 0), (616 / 853, 0), (4396 / 5443, 0)]),
        ("S1+S2+S3", [(14 / 17, 0), (308 / 703, 553 / 1406), (308 / 703, 553 / 1406),
          (875 / 1171, 56 / 1171)]),
        ("all", [(14 / 17, 0), (308 / 703, 553 / 1406), (308 / 703, 553 / 1406), (14 / 17, 0)])] := by
  decide +kernel

/-- The verdicts for the same four years. S1 and S2 each lose the "established" that the reply
gives back in the baseline; with S4 on top of both it returns. -/
theorem T_verdicts_by_setting :
    timelinesBy w2 ks2 T [1999, 2000, 2004, 2005] =
      [("baseline", [(1999, .established), (2000, .unsupported), (2004, .unsupported), (2005, .established)]),
        ("S1", [(1999, .established), (2000, .unsupported), (2004, .unsupported), (2005, .unsupported)]),
        ("S2", [(1999, .established), (2000, .contested), (2004, .contested), (2005, .unsupported)]),
        ("S3", [(1999, .established), (2000, .unsupported), (2004, .unsupported), (2005, .established)]),
        ("S4", [(1999, .established), (2000, .unsupported), (2004, .unsupported), (2005, .established)]),
        ("S1+S2+S3", [(1999, .established), (2000, .contested), (2004, .contested), (2005, .unsupported)]),
        ("all", [(1999, .established), (2000, .contested), (2004, .contested), (2005, .established)])] := by
  decide +kernel

/-! ### S1: a reply adds -/

/-- 2005, the rebuttal (9/10) answers the artefact attack (7/10). Baseline: the attack keeps
7/100 and `T` returns to 4396/5443 (0.808), established. S1: the attack keeps 7/37 (0.189), `T`
returns to 175/223 (0.785), unsupported. A reply restores less. Under S1 a reply to an attack is
exactly a contradiction of the attacking statement, scoped to that one attack: the number is the
baseline's for the rebuttal entered as a contradiction. -/
theorem s1_reply_adds :
    Rules.s1.strengths w2 ks2 2005 = [("a1", 7 / 37), ("a2", 9 / 10)]
      ∧ Rules.s1.numsAt w2 ks2 2005 T = (175 / 223, 0)
      ∧ (w1.add aRebutWhole).numsAt 2005 T = (175 / 223, 0)
      ∧ Rules.baseline.verdictAt w2 ks2 2005 T = .established
      ∧ Rules.s1.verdictAt w2 ks2 2005 T = .unsupported := by
  decide +kernel

/-- ALONG A CHAIN S1 CAN RESTORE MORE THAN PROGRAM 11, NOT LESS. Three links (`Attack.lean`,
`three_links`): the artefact attack, the rebuttal, and a reply to the rebuttal. Baseline strengths
511/1000, 27/100, 7/10 and `T` at 56308/76039 (0.741). S1: 70/181, 27/37, 7/10 and `T` at
9562/12661 (0.755). The answered rebuttal keeps more of its strength under S1 (27/37 against
27/100), so it takes more off the first attack (0.387 against 0.511). `Rules.s1_strength_ge` is
about one round with the same strengths going in; it does not say S1 restores less overall. -/
theorem s1_three_links :
    Rules.baseline.strengths w3 ks3 2008 = [("a1", 511 / 1000), ("a2", 27 / 100), ("a8", 7 / 10)]
      ∧ Rules.s1.strengths w3 ks3 2008 = [("a1", 70 / 181), ("a2", 27 / 37), ("a8", 7 / 10)]
      ∧ Rules.s1.numsAt w3 ks3 2008 T = (9562 / 12661, 0)
      ∧ Rules.baseline.numsAt w3 ks3 2008 T = (56308 / 76039, 0)
      ∧ (Rules.baseline.opinionAt w3 ks3 2008 T).belief < (Rules.s1.opinionAt w3 ks3 2008 T).belief := by
  decide +kernel

/-- The artefact attack answered by `n` replies, each a meta-analysis (9/10). -/
def wAnswered (n : Nat) : World where
  statements := [T]
  attacks := aArtefact :: (List.range n).map fun i =>
    .counter s!"r{i}" { rebuttal with id := s!"rebuttal{i}", evidence :=
      [{ pmid := 80 + i, year := 2005, kind := .metaAnalysis, note := "SYNTHETIC" }] } "a1"
def ksAnswered (n : Nat) : Kinds := Kinds.fill (wAnswered n) [("a1", .reidentify)]

/-- A HEAVILY ANSWERED ATTACK STOPS AT "NO EFFECT". Five strong replies to one attack. Baseline:
the attack keeps 7/1000000. S1: it keeps 7/145 (0.048), still above 0, and `T` is still below its
un-attacked 14/17. S1 with S4: exactly 0, and `T` is exactly 14/17 with no disbelief. Under no
setting does the attack turn into support: `Rules.opinionAt_belief_le` holds for every `Rules`. -/
theorem s1_heavily_answered :
    checks (wAnswered 5) (ksAnswered 5) = []
      ∧ (Rules.baseline.strengths (wAnswered 5) (ksAnswered 5) 2005).head? = some ("a1", 7 / 1000000)
      ∧ (Rules.s1.strengths (wAnswered 5) (ksAnswered 5) 2005).head? = some ("a1", 7 / 145)
      ∧ Rules.s1.numsAt (wAnswered 5) (ksAnswered 5) 2005 T = (3143 / 3869, 0)
      ∧ Rules.allBelief.numsAt (wAnswered 5) (ksAnswered 5) 2005 T = (72289 / 89834, 847 / 89834)
      ∧ (Rules.all.strengths (wAnswered 5) (ksAnswered 5) 2005).head? = some ("a1", 0)
      ∧ Rules.all.numsAt (wAnswered 5) (ksAnswered 5) 2005 T = (14 / 17, 0) := by
  decide +kernel

/-! ### S2: a re-identification also counts against the claim -/

/-- 2000, the artefact claim (7/10) re-identifies the 1990 result. Baseline: `T` is (616/853, 0),
unsupported. S2: the same undercut, and the artefact claim counts once against `T`: (308/703,
553/1406), that is 0.438 for and 0.393 against, contested. The item weights are the baseline's. -/
theorem s2_reidentify :
    Rules.s2.numsAt w1 ks2 2000 T = (308 / 703, 553 / 1406)
      ∧ Rules.s2.verdictAt w1 ks2 2000 T = .contested
      ∧ Rules.baseline.verdictAt w1 ks2 2000 T = .unsupported
      ∧ Rules.s2.itemTable w1 ks2 2000 T = Rules.baseline.itemTable w1 ks2 2000 T
      ∧ Rules.s2.countersAt w1 ks2 2000 T = [("artefact", ["a1"], 7 / 10)] := by
  decide +kernel

/-- `T` with the artefact claim's paper entered as a refuting item. -/
def Trefuted : Statement :=
  { T with evidence := T.evidence ++
      [{ pmid := 3, year := 2000, kind := .mechanistic, polarity := .refutes, note := "SYNTHETIC" }] }
def wRefutingItem : World where
  statements := [Trefuted]
  attacks := [aArtefact]

/-- What S2 adds is one refuting item. The S2 number is the baseline's with the artefact claim
also entered as a contradiction of `T`, and the baseline's with its paper also entered on `T` as a
refuting item. -/
theorem s2_is_one_refuting_item :
    (w1.add (.contradict "a1c" artefact "T")).numsAt 2000 T = (308 / 703, 553 / 1406)
      ∧ wRefutingItem.numsAt 2000 Trefuted = (308 / 703, 553 / 1406) := by
  decide +kernel

/-- THE S2 GUARD: A PAPER ALREADY ON RECORD AGAINST THE CLAIM IS NOT COUNTED AGAIN. Here the
artefact claim's paper (PMID 3) is entered on `T` as a refuting item, and the artefact claim also
re-identifies `T`'s 1990 paper. The record already counts it against `T`, so S2 adds nothing:
every setting reads (308/703, 553/1406). Without the guard S2 read (616/1959, 1106/1959): the
paper twice. `kindNotes` says which attack was not counted. A contradiction by a statement whose
paper is also a refuting item is a different matter: it counts twice under every setting, as in
program 11, and `kindNotes` says that too. -/
theorem s2_on_record :
    (∀ p ∈ Rules.grid,
        p.2.numsAt wRefutingItem [("a1", .reidentify)] 2000 Trefuted = (308 / 703, 553 / 1406))
      ∧ Rules.s2.countersAt wRefutingItem [("a1", .reidentify)] 2000 Trefuted = []
      ∧ checks wRefutingItem [("a1", .reidentify)] = []
      ∧ kindNotes wRefutingItem [("a1", .reidentify)]
        = ["attack a1: pmid 3 of artefact is already a refuting item of T, so S2 adds nothing for it"]
      ∧ kindNotes ({ wRefutingItem with attacks := [.contradict "c" artefact "T"] } : World)
          [("c", .contradiction)]
        = ["attack c: artefact contradicts T, and its pmid 3 is also a refuting item of T: " ++
            "counted twice, as in program 11"] := by
  decide +kernel

/-- A method attack removes support and adds nothing against: with the same attack labelled
`method`, S2 is the baseline. -/
theorem s2_method_adds_nothing :
    Rules.s2.numsAt w1 ks2m 2000 T = (616 / 853, 0)
      ∧ Rules.s2.numsAt w2 ks2m 2005 T = (4396 / 5443, 0) := by
  decide +kernel

/-- A REPLY TAKES THE ADDED DISBELIEF AWAY AGAIN. 2005: the rebuttal cuts the artefact attack to
7/100, and with it both the undercut and the refutation. Disbelief in `T` falls from 553/1406
(0.393) to 2443/171176 (0.014). Not to 0: no weight is 1, so a residue of the refutation stays as
a residue of the undercut does. Belief is 34069/42794 (0.796), under the baseline's 0.808 by that
residue, and the verdict is unsupported where the baseline says established. -/
theorem s2_reply_takes_it_back :
    Rules.s2.numsAt w2 ks2 2004 T = (308 / 703, 553 / 1406)
      ∧ Rules.s2.numsAt w2 ks2 2005 T = (34069 / 42794, 2443 / 171176)
      ∧ Rules.s2.countersAt w2 ks2 2005 T = [("artefact", ["a1"], 7 / 100)]
      ∧ Rules.s2.verdictAt w2 ks2 2005 T = .unsupported := by
  decide +kernel

/-- One statement that re-identifies two papers of `T`. -/
def wTwoEdges : World := w1.add (.undercut "a1b" artefact "T" 2)
/-- Two statements, one paper each. -/
def wTwoStatements : World := w1.add (.undercut "a1b" { artefact with id := "artefact2" } "T" 2)
def ksTwo : Kinds := [("a1", .reidentify), ("a1b", .nonreplication)]

/-- COUNTS ONCE. One attacking statement that hits two papers of `T` is one refuting item: 553/916
against (0.604). Two attacking statements are two: 1106/1469 (0.753). `kindNotes` says which
statement was counted once. -/
theorem s2_counts_once :
    Rules.s2.countersAt wTwoEdges ksTwo 2000 T = [("artefact", ["a1", "a1b"], 7 / 10)]
      ∧ Rules.s2.numsAt wTwoEdges ksTwo 2000 T = (63 / 458, 553 / 916)
      ∧ Rules.s2.numsAt wTwoStatements ksTwo 2000 T = (126 / 1469, 1106 / 1469)
      ∧ kindNotes wTwoEdges ksTwo
        = ["artefact counts against T through a1, a1b: once under S2, at its strongest"] := by
  decide +kernel

/-- A statement entered both as a re-identification and as a contradiction of the same target (as
some program 11 cases did by hand) also counts once: S2 changes nothing. -/
theorem s2_both_ways_once :
    ∀ r ∈ [Rules.baseline, Rules.s2, Rules.all],
      r.numsAt (w1.add (.contradict "a1c" artefact "T")) [("a1", .reidentify), ("a1c", .contradiction)]
        2000 T = (308 / 703, 553 / 1406) := by
  decide +kernel

/-- A re-identified REFUTING item adds nothing under S2: it only stops voting, as in the baseline.
`kindNotes` says so. -/
theorem s2_refuting_item :
    Rules.s2.numsAt wRefuted [("a5", .reidentify), ("a7", .method)] 2005 R = wRefuted.numsAt 2005 R
      ∧ kindNotes wRefuted [("a5", .reidentify), ("a7", .method)]
        = ["attack a5: kind reidentify, but it hits no supporting item of R, so S2 adds nothing"] := by
  decide +kernel

/-- S2 CAN RAISE A BELIEF ABOVE ITS BASELINE VALUE (never above the un-attacked value). Here the
rebuttal re-identifies the artefact claim's own paper. Under S2 that also counts against the
artefact claim, so its attack on `T` is weaker (7/937, not 7/100) and `T` stands higher: 3955/4813
(0.822) against 4396/5443 (0.808). Un-attacked it is 14/17 (0.824). -/
theorem s2_above_baseline :
    Rules.baseline.strengths (w1.add aRebutItem) [("a1", .method), ("a2", .reidentify)] 2005
        = [("a1", 7 / 100), ("a2", 9 / 10)]
      ∧ Rules.s2.strengths (w1.add aRebutItem) [("a1", .method), ("a2", .reidentify)] 2005
        = [("a1", 7 / 937), ("a2", 9 / 10)]
      ∧ Rules.baseline.numsAt (w1.add aRebutItem) [("a1", .method), ("a2", .reidentify)] 2005 T
        = (4396 / 5443, 0)
      ∧ Rules.s2.numsAt (w1.add aRebutItem) [("a1", .method), ("a2", .reidentify)] 2005 T
        = (3955 / 4813, 0) := by
  decide +kernel

/-- S2 through a rivalry read once (`Attack.lean`, `rivals_with_attack`). The re-identification
counts against `T`, so `T`'s rival `U` is less disbelieved and reads unsupported, not contested. -/
theorem s2_rivalry :
    Rules.baseline.rivalNumsAt wRivals [("a1", .reidentify)] 2010 rivalry
        = [("T", 308 / 703, 553 / 1406), ("U", 553 / 1406, 308 / 703)]
      ∧ Rules.s2.rivalNumsAt wRivals [("a1", .reidentify)] 2010 rivalry
        = [("T", 616 / 1959, 1106 / 1959), ("U", 2765 / 4874, 462 / 2437)]
      ∧ Rules.s2.rivalsAt wRivals [("a1", .reidentify)] 2010
        = [[("T", .contested), ("U", .unsupported)]] := by
  decide +kernel

/-- A RIVAL THAT RE-IDENTIFIES ITS RIVAL'S PAPER COUNTS TWICE WHEN THE RIVALRY IS READ ON TOP: once
through S2 and once through the rivalry. `kindNotes` reports it, as `World.notes` reports a
contradiction between rivals. -/
theorem s2_rival_note :
    kindNotes ({ wRivals with attacks := [.undercut "u1" U "T" 1] } : World) [("u1", .reidentify)]
      = ["attack u1: U counts against its rival T under S2, and the rivalry does the same"] := by
  decide +kernel

/-! ### S3: a retraction notice weighs as `definitional` -/

/-- A retraction notice, entered as program 11 entered one: kind `curatedDb`. -/
def note1 : Statement where
  id := "notice"
  text := "paper 1 is retracted"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 30, year := 2010, kind := .curatedDb, note := "SYNTHETIC retraction notice" }]

def wNotice : World := w0.add (.undercut "n1" note1 "T" 1)
/-- The same statement used for a second attack that is not a retraction. -/
def wNotice2 : World := wNotice.add (.undercut "n2" note1 "T" 2)

/-- The retracted paper keeps 1/5 of its weight in the baseline (7/50) and 1/1000 under S3
(7/10000). The notice is recognised by its attack's kind in the table, `retraction`, and by nothing
else: labelled `method`, the same attack keeps its 4/5. The notice statement itself, asked about
directly, reads 4/5 under every setting. And when the one statement makes two attacks, only the
retraction is re-weighed. -/
theorem s3_notice :
    Rules.baseline.itemTable wNotice [("n1", .retraction)] 2010 T
        = [(1, 7 / 10, 7 / 50, ["n1"]), (2, 7 / 10, 7 / 10, [])]
      ∧ Rules.s3.itemTable wNotice [("n1", .retraction)] 2010 T
        = [(1, 7 / 10, 7 / 10000, ["n1"]), (2, 7 / 10, 7 / 10, [])]
      ∧ Rules.baseline.numsAt wNotice [("n1", .retraction)] 2010 T = (322 / 451, 0)
      ∧ Rules.s3.numsAt wNotice [("n1", .retraction)] 2010 T = (23324 / 33317, 0)
      ∧ Rules.s3.strengths wNotice [("n1", .method)] 2010 = [("n1", 4 / 5)]
      ∧ (∀ p ∈ Rules.grid, p.2.numsAt wNotice [("n1", .retraction)] 2010 note1 = (4 / 5, 0))
      ∧ Rules.s3.strengths wNotice2 [("n1", .retraction), ("n2", .method)] 2010
        = [("n1", 999 / 1000), ("n2", 4 / 5)] := by
  decide +kernel

/-- A notice statement that holds more than the notice, as two of the amyloid ones of program 11
do: a news report of 2008 (kind `review`) and the notice of 2010. -/
def note2 : Statement :=
  { note1 with id := "notice2", evidence :=
      { pmid := 32, year := 2008, kind := .review, note := "SYNTHETIC news report" } :: note1.evidence }
def wNotice3 : World := w0.add (.undercut "n3" note2 "T" 1)

/-- S3 RE-WEIGHS THE NOTICE AND NOTHING ELSE. With plain `.retraction` on a statement with two
supporting items the checker asks which is the notice, and S3 leaves the attack as entered (11/13
in 2010, as the baseline). With `.retraction 30` the checks are clean, the news report keeps its
3/5 in 2008 and 2009, and from 2010 the attack is 2001/2003 and the retracted paper keeps 7/10015.
The first version of this file weighed the 2008 news report as a notice too, so the paper lost
all but 1/1000 two years before it was retracted. A PMID that is not there is reported. -/
theorem s3_names_the_notice :
    kindProblems wNotice3 [("n3", .retraction)]
        = ["attack n3: kind retraction, and its statement has 2 supporting items; name the notice " ++
            "with `.retraction <pmid>` (until then S3 leaves this attack as entered)"]
      ∧ [2008, 2009, 2010].map (fun y => Rules.s3.strengths wNotice3 [("n3", .retraction)] y)
        = [[("n3", 3 / 5)], [("n3", 3 / 5)], [("n3", 11 / 13)]]
      ∧ checks wNotice3 [("n3", .retraction 30)] = []
      ∧ kindNotes wNotice3 [("n3", .retraction 30)]
        = ["attack n3: S3 weighs pmid 30 as the notice; the other supporting items of notice2 keep their kinds"]
      ∧ [2008, 2009, 2010].map (fun y => Rules.s3.strengths wNotice3 [("n3", .retraction 30)] y)
        = [[("n3", 3 / 5)], [("n3", 3 / 5)], [("n3", 2001 / 2003)]]
      ∧ [2008, 2009, 2010].map (fun y => Rules.baseline.strengths wNotice3 [("n3", .retraction 30)] y)
        = [[("n3", 3 / 5)], [("n3", 3 / 5)], [("n3", 11 / 13)]]
      ∧ Rules.s3.itemTable wNotice3 [("n3", .retraction 30)] 2010 T
        = [(1, 7 / 10, 7 / 10015, ["n3"]), (2, 7 / 10, 7 / 10, [])]
      ∧ kindProblems wNotice3 [("n3", .retraction 99)]
        = ["attack n3: kind retraction names notice pmid 99, which is not a supporting item of its " ++
            "statement (S3 leaves this attack as entered)"]
      ∧ Rules.s3.strengths wNotice3 [("n3", .retraction 99)] 2010 = [("n3", 11 / 13)] := by
  decide +kernel

/-- A made-up claim in the spirit of the STAP case of program 11 (weights10a, R01): two papers,
both retracted, and two failed replications entered as refuting items. -/
def stapLike : Statement where
  id := "S"
  text := "X is an A (two papers, both retracted; two failed replications)"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 40, year := 2014, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 41, year := 2014, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 42, year := 2015, kind := .mechanistic, polarity := .refutes, note := "SYNTHETIC" },
    { pmid := 43, year := 2015, kind := .mechanistic, polarity := .refutes, note := "SYNTHETIC" }]

def wStap : World where
  statements := [stapLike]
  attacks := [
    .undercut "nA" { note1 with id := "noticeA", evidence :=
      [{ pmid := 44, year := 2014, kind := .curatedDb, note := "SYNTHETIC retraction notice" }] } "S" 40,
    .undercut "nB" { note1 with id := "noticeB", evidence :=
      [{ pmid := 45, year := 2014, kind := .curatedDb, note := "SYNTHETIC retraction notice" }] } "S" 41]
def ksStap : Kinds := [("nA", .retraction), ("nB", .retraction)]

/-- THE RESIDUE COSTS A VERDICT, AND S3 GIVES IT BACK. Today's core: contested (14/31 each way).
Baseline attacks: the two retracted papers keep a fifth each, disbelief is 602/773 (0.779),
unsupported. S3: 46634/56641 (0.8233), refuted. With the two papers removed outright it would be
14/17 (0.8235). No other switch moves it. -/
theorem s3_residue :
    ((stapLike.opinionAt 2015).belief, (stapLike.opinionAt 2015).disbelief) = (14 / 31, 14 / 31)
      ∧ numsBy wStap ksStap 2015 stapLike =
        [("baseline", 42 / 773, 602 / 773), ("S1", 42 / 773, 602 / 773), ("S2", 42 / 773, 602 / 773),
          ("S3", 14 / 56641, 46634 / 56641), ("S4", 42 / 773, 602 / 773),
          ("S1+S2+S3", 14 / 56641, 46634 / 56641), ("all", 14 / 56641, 46634 / 56641)]
      ∧ Rules.baseline.verdictAt wStap ksStap 2015 stapLike = .unsupported
      ∧ Rules.s3.verdictAt wStap ksStap 2015 stapLike = .refuted
      ∧ (({ stapLike with evidence := stapLike.evidence.drop 2 } : Statement).opinionAt 2015).disbelief
        = 14 / 17 := by
  decide +kernel

/-! ### S4: strength as belief minus disbelief -/

/-- A disputed attacker with two papers for and one against. -/
def J3 : Statement :=
  { J with id := "J3", evidence := J.evidence ++
      [{ pmid := 31, year := 1995, kind := .mechanistic, note := "SYNTHETIC" }] }
def wJ3 : World where
  statements := [V]
  attacks := [.undercut "j" J3 "V" 21]
def ksJ : Kinds := [("j", .method)]

/-- An attacker disputed one paper to one (`Attack.lean`, `contested_attacker`): strength 7/17 in
the baseline, 0 under S4, and `V` is as un-attacked, 66/73. Two papers to one: 7/12 in the
baseline, 7/24 under S4. An attacker nothing counts against is read the same either way
(`net_belief_of_supports`): `T_by_setting`, rows baseline and S4. -/
theorem s4_disputed_attacker :
    Rules.baseline.strengths wJ ksJ 2000 = [("j", 7 / 17)] ∧ Rules.s4.strengths wJ ksJ 2000 = [("j", 0)]
      ∧ Rules.baseline.numsAt wJ ksJ 2000 V = (87 / 143, 0) ∧ Rules.s4.numsAt wJ ksJ 2000 V = (66 / 73, 0)
      ∧ (V.opinionAt 2000).belief = 66 / 73
      ∧ Rules.baseline.strengths wJ3 ksJ 2000 = [("j", 7 / 12)]
      ∧ Rules.s4.strengths wJ3 ksJ 2000 = [("j", 7 / 24)]
      ∧ Rules.baseline.numsAt wJ3 ksJ 2000 V = (36 / 71, 0)
      ∧ Rules.s4.numsAt wJ3 ksJ 2000 V = (444 / 647, 0) := by
  decide +kernel

/-- S1 WITH S4: A REPLY CAN CANCEL AN ATTACK OUTRIGHT. The rebuttal (9/10) outweighs the artefact
claim (7/10), so belief minus disbelief in the attack is below 0 and its strength is 0. `T` is back
at exactly its un-attacked 14/17, and the disbelief S2 added is gone entirely. The baseline can
never do this (`keep_pos`). It is also why `Rules.s1_strength_ge` needs strength read as belief. -/
theorem s1_s4_cancels :
    Rules.all.strengths w2 ks2 2005 = [("a1", 0), ("a2", 9 / 10)]
      ∧ Rules.all.numsAt w2 ks2 2005 T = (14 / 17, 0)
      ∧ Rules.all.numsAt w2 ks2 2004 T = (308 / 703, 553 / 1406)
      ∧ Rules.all.strengths w3 ks3 2008 = [("a1", 59 / 230), ("a2", 20 / 37), ("a8", 7 / 10)]
      ∧ Rules.all.numsAt w3 ks3 2008 T = (322392 / 449237, 65077 / 898474) := by
  decide +kernel

/-! ### The program 11 properties, on the example, under every setting -/

/-- Never above: in no year, at no depth and under no setting does `T` exceed what its own papers
give. So no undercut raises it and no reply restores it past its un-attacked value. -/
theorem T_never_above (r : Rules) (n y : Nat) :
    (r.opinionAtN w2 ks2 n y T).belief ≤ (T.opinionAt y).belief :=
  r.opinionAtN_belief_le w2 ks2 n y T (by decide)

/-- S2 and "never above the original". The bound is on BELIEF. Disbelief goes above its
un-attacked value under S2: that is the rule. `T` has none of its own and reads 553/1406. -/
theorem T_disbelief_above :
    (T.opinionAt 2000).disbelief = 0 ∧ (Rules.s2.opinionAt w1 ks2 2000 T).disbelief = 553 / 1406 := by
  decide +kernel

/-- Reinstatement: adding the rebuttal never lowers the belief in `T` and never raises the
disbelief in `T`, in any year, at any depth, under any setting. -/
theorem T_reinstated (r : Rules) (n y : Nat) :
    (r.opinionAtN w1 ks2 n y T).belief ≤ (r.opinionAtN w2 ks2 n y T).belief ∧
      (r.opinionAtN w2 ks2 n y T).disbelief ≤ (r.opinionAtN w1 ks2 n y T).disbelief :=
  r.reinstate_of_defends w1 ks2 aRebuttal T (by decide +kernel) n y

/-- Timing: before 2000, the attacker's first year, `T` is today's core under every setting. -/
theorem T_before_2000 (r : Rules) (y : Nat) (h : y < 2000) : r.opinionAt w2 ks2 y T = T.opinionAt y :=
  r.opinionAt_before w2 ks2 y T fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide : ∀ a ∈ w2.attacks, a.aimsAt T = true → ∀ e ∈ a.stmt.evidence, 2000 ≤ e.year)
        a ha hs e he)

/-- Order: listing the attacks the other way round changes nothing, under every setting. -/
theorem order_free (r : Rules) (n y : Nat) (s : Statement) :
    r.opinionAtN ({ w3 with attacks := w3.attacks.reverse } : World) ks3 n y s
      = r.opinionAtN w3 ks3 n y s :=
  r.opinionAtN_perm ks3 (List.reverse_perm _) n y s

/-- No decay, and a verdict for every year from six evaluations: with every switch on, `T` is
never refuted, in any year. -/
theorem T_never_refuted (year : Nat) : (Rules.all.opinionAt w3 ks3 year T).disbelief < 4 / 5 :=
  Rules.all.forall_opinionAt w3 ks3 (P := (·.disbelief < 4 / 5)) (by decide +kernel) year

/-- Each switch changes a world only through the attacks the kind table marks. With the artefact
attack read as `method`, S2 changes nothing; with no retraction, S3 changes nothing: every
statement, year and depth, whatever the other switches. -/
theorem unmarked_is_untouched (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN w3 (ks2m ++ [("a8", .reply)]) n y s
        = ({ r with refuteOnReidentify := false } : Rules).opinionAtN w3 (ks2m ++ [("a8", .reply)]) n y s ∧
      ({ r with noticeDefinitional := true } : Rules).opinionAtN w3 ks3 n y s
        = ({ r with noticeDefinitional := false } : Rules).opinionAtN w3 ks3 n y s :=
  ⟨r.s2_inert w3 _ (by decide) (by decide) n y s, r.s3_inert w3 ks3 (by decide) n y s⟩

/-- No cycle, so two rounds are exact under every setting. -/
theorem w2_depth_free (r : Rules) (n : Nat) (hn : 2 ≤ n) (y : Nat) :
    r.opinionAtN w2 ks2 n y T = r.opinionAt w2 ks2 y T :=
  r.opinionAtN_of_layered w2 ks2 (by decide +kernel) y n hn T

/-- THE TWO CONDITIONS OF PROGRAM 11 ARE STILL NEEDED. (1) Answering an attacker can lower the
target when one statement is on both sides (`Attack.lean`, `attacker_also_defender`). With every
switch on and the attacks labelled `reidentify`, the answer takes `V` from 1242/1697 (0.732) to
24/479 (0.050) and its disbelief from 0.188 to 0.855. `World.defends` is false. (2) An undercut of
a refuting item still lifts belief above the statement's own evidence (7/29 to 12719/20093), so
"never above" still carries `World.spares`. -/
theorem conditions_still_needed :
    Rules.all.numsAt wBoth [("g1", .reidentify), ("g2", .reidentify), ("h1", .reidentify)] 2000 V
        = (1242 / 1697, 637 / 3394)
      ∧ Rules.all.numsAt (wBoth.add aAnswerG)
          [("g1", .reidentify), ("g2", .reidentify), ("h1", .reidentify), ("k", .reidentify)] 2000 V
        = (24 / 479, 819 / 958)
      ∧ wBoth.defends aAnswerG V = false
      ∧ Rules.all.numsAt wRefuted [("a5", .method), ("a7", .method)] 2005 R = (12719 / 20093, 1923 / 20093)
      ∧ (R.opinionAt 2005).belief = 7 / 29 ∧ wRefuted.spares R = false := by
  decide +kernel

/-- A cycle still has an interval under every setting (`Rules.opinionAtN_between`). Two camps that
re-identify each other's only paper: the baseline bracket is 3129/10000 to 553/1000; with S2 each
camp also counts against the other and the bracket is lower and wider. -/
theorem cycle_bracket :
    Rules.baseline.bracketAt wCycle [("pq", .reidentify), ("qp", .reidentify)] 2000 P
        = (3129 / 10000, 553 / 1000)
      ∧ Rules.s2.bracketAt wCycle [("pq", .reidentify), ("qp", .reidentify)] 2000 P
        = (229196835 / 2008368749, 43687 / 69277) := by
  decide +kernel

/-- The interval is a theorem for every setting, not only a computed pair: from round 2 on, the
belief in `P` lies between rounds 3 and 2, whatever the switches. -/
theorem cycle_between (r : Rules) (m : Nat) (hm : 2 ≤ m) :
    (r.opinionAtN wCycle [("pq", .reidentify), ("qp", .reidentify)] 3 2000 P).belief
        ≤ (r.opinionAtN wCycle [("pq", .reidentify), ("qp", .reidentify)] m 2000 P).belief ∧
      (r.opinionAtN wCycle [("pq", .reidentify), ("qp", .reidentify)] m 2000 P).belief
        ≤ (r.opinionAtN wCycle [("pq", .reidentify), ("qp", .reidentify)] 2 2000 P).belief :=
  r.opinionAtN_between wCycle _ (by decide +kernel) 2000 (by decide +kernel) 1 m hm

/-- Two claims that contradict each other, one meta-analysis each (9/10). -/
def F1 : Statement :=
  { P with id := "F1", evidence := [{ pmid := 70, year := 2000, kind := .metaAnalysis, note := "SYNTHETIC" }] }
def F2 : Statement :=
  { Q with id := "F2", evidence := [{ pmid := 71, year := 2000, kind := .metaAnalysis, note := "SYNTHETIC" }] }
def wFeud : World where
  statements := [F1, F2]
  attacks := [.contradict "f12" F1 "F2", .contradict "f21" F2 "F1"]
def ksFeud : Kinds := Kinds.fill wFeud []
/-- The same two claims, and one attack elsewhere that has nothing to do with them. -/
def wFeud4 : World where
  statements := [F1, F2, T]
  attacks := wFeud.attacks ++ [aArtefact]
def ksFeud4 : Kinds := Kinds.fill wFeud4 [("a1", .method)]

/-- WITH S4 A CYCLE CAN ALTERNATE FOR EVER. Round 0: no attack has strength, each claim reads
9/10. Round 1: each contradicts the other at 9/10, each reads 9/19 for and 9/19 against, so belief
minus disbelief is 0. Round 2: no attack has strength again. Every even round reads (9/10, 0),
established, and every odd round (9/19, 9/19), contested: for every `k`, not only the rounds
computed. The rounds never settle and the interval never tightens. -/
theorem s4_alternates (k : Nat) :
    ((Rules.s4.opinionAtN wFeud ksFeud (2 * k) 2000 F1).belief,
        (Rules.s4.opinionAtN wFeud ksFeud (2 * k) 2000 F1).disbelief) = (9 / 10, 0) ∧
      ((Rules.s4.opinionAtN wFeud ksFeud (2 * k + 1) 2000 F1).belief,
        (Rules.s4.opinionAtN wFeud ksFeud (2 * k + 1) 2000 F1).disbelief) = (9 / 19, 9 / 19) := by
  have h := Rules.s4.opinionAtN_of_alternates wFeud ksFeud 2000 0 (by decide +kernel) k F1
  simp only [Nat.zero_add] at h
  rw [h.1, h.2]
  exact ⟨by decide +kernel, by decide +kernel⟩

/-- So with S4 the verdict is decided by whether the number of attacks is odd or even. Two attacks,
depth 3: contested. Add one attack elsewhere in the world, depth 4: established. The baseline on
the same world is also not settled at depth 3 (`flipsAt` says so), but it closes in: its interval
is 0.611 to 0.826 after two rounds and 0.692 to 0.750 after six, where S4's is 9/19 to 9/10 at
every depth. `flipsAt` is the check to pin. -/
theorem s4_parity :
    checks wFeud ksFeud = [] ∧ checks wFeud4 ksFeud4 = []
      ∧ Rules.s4.verdictAt wFeud ksFeud 2000 F1 = .contested
      ∧ Rules.s4.verdictAt wFeud4 ksFeud4 2000 F1 = .established
      ∧ Rules.s4.flipsAt wFeud ksFeud 2000 = [("F1", .contested, .established), ("F2", .contested, .established)]
      ∧ Rules.s4.alternatesAt wFeud ksFeud 2000 0 = true ∧ Rules.s4.settledAt wFeud ksFeud 2000 0 = false
      ∧ Rules.baseline.alternatesAt wFeud ksFeud 2000 0 = false
      ∧ Rules.baseline.flipsAt wFeud ksFeud 2000 = [("F1", .contested, .unsupported), ("F2", .contested, .unsupported)]
      ∧ Rules.baseline.flipsAt wFeud ksFeud 2000 (n := 6) = []
      ∧ Rules.s4.flipsAt wFeud ksFeud 2000 (n := 6) = [("F1", .established, .contested), ("F2", .established, .contested)]
      ∧ Rules.baseline.bracketAt wFeud ksFeud 2000 F1 1 = (171 / 280, 90 / 109)
      ∧ Rules.baseline.bracketAt wFeud ksFeud 2000 F1 3 = (34029 / 49159, 11349 / 15130)
      ∧ Rules.s4.bracketAt wFeud ksFeud 2000 F1 1 = (9 / 19, 9 / 10)
      ∧ Rules.s4.bracketAt wFeud ksFeud 2000 F1 3 = (9 / 19, 9 / 10) := by
  decide +kernel

/-- Two claims, one randomised trial each (17/20), each re-identifying the other's trial. -/
def C1 : Statement :=
  { P with id := "C1", evidence := [{ pmid := 72, year := 2000, kind := .rct, note := "SYNTHETIC" }] }
def C2 : Statement :=
  { Q with id := "C2", evidence := [{ pmid := 73, year := 2000, kind := .rct, note := "SYNTHETIC" }] }
def wCycleRct : World where
  statements := [C1, C2]
  attacks := [.undercut "c12" C1 "C2" 73, .undercut "c21" C2 "C1" 72]
def ksCycleRct : Kinds := [("c12", .reidentify), ("c21", .reidentify)]

/-- WITH S2 A CYCLE OF RE-IDENTIFICATIONS STAYS OPEN. Each camp undercuts the other's paper and,
under S2, also counts against the other's claim. Baseline: the interval is 0.220 to 0.742 after
two rounds, it closes in, and no verdict flips. S2: at the default depth, 3 rounds, both claims
read REFUTED, and one round deeper both read ESTABLISHED. At rounds 6 and 7 the belief is still
above 4/5 and then below 1/20, with disbelief above 3/4. Numerically the two ends tend to 0.818
and 0.032 and never meet (not proved; the interval itself is `Rules.opinionAtN_between`). With
papers of weight 1/2 the same cycle does close. -/
theorem s2_cycle_stays_open :
    checks wCycleRct ksCycleRct = []
      ∧ Rules.baseline.bracketAt wCycleRct ksCycleRct 2000 C1 1 = (35139 / 160000, 5933 / 8000)
      ∧ Rules.baseline.flipsAt wCycleRct ksCycleRct 2000 = []
      ∧ Rules.s2.bracketAt wCycleRct ksCycleRct 2000 C1 1 = (77845924170 / 2744865852149, 2070617 / 2498597)
      ∧ Rules.s2.flipsAt wCycleRct ksCycleRct 2000 = [("C1", .refuted, .established), ("C2", .refuted, .established)]
      ∧ 4 / 5 < (Rules.s2.opinionAtN wCycleRct ksCycleRct 6 2000 C1).belief
      ∧ (Rules.s2.opinionAtN wCycleRct ksCycleRct 7 2000 C1).belief < 1 / 20
      ∧ 3 / 4 < (Rules.s2.opinionAtN wCycleRct ksCycleRct 7 2000 C1).disbelief := by
  decide +kernel

/-! ### Amyloid AM-20 in miniature: one review answering the failed trials

The shape and the kinds of the real case (`BioLean/Stress/Attack/Amyloid.lean`,
`one_review_against_ten_trials`), with invented PMIDs: a hypothesis with five observational papers
and one mechanistic; an attacking statement with one follow-up and seven trial papers by 2020; one
narrative review of 2011 that says the trials came too late. The numbers are the real case's. -/

def hyp : Statement where
  id := "hyp"
  text := "the hypothesis"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 50, year := 1991, kind := .observational, note := "SYNTHETIC" },
    { pmid := 51, year := 1995, kind := .observational, note := "SYNTHETIC" },
    { pmid := 52, year := 1995, kind := .observational, note := "SYNTHETIC" },
    { pmid := 53, year := 1996, kind := .mechanistic, note := "SYNTHETIC" },
    { pmid := 54, year := 2006, kind := .observational, note := "SYNTHETIC" },
    { pmid := 55, year := 2012, kind := .observational, note := "SYNTHETIC" }]

def trials : Statement where
  id := "trials"
  text := "in these trials the treatment the hypothesis predicts did not work"
  claim := .rel Rel.isA x kB
  evidence := [{ pmid := 60, year := 2008, kind := .observational, note := "SYNTHETIC follow-up" },
    { pmid := 61, year := 2013, kind := .rct, note := "SYNTHETIC" },
    { pmid := 62, year := 2014, kind := .rct, note := "SYNTHETIC" },
    { pmid := 63, year := 2014, kind := .rct, note := "SYNTHETIC" },
    { pmid := 64, year := 2018, kind := .rct, note := "SYNTHETIC" },
    { pmid := 65, year := 2018, kind := .rct, note := "SYNTHETIC" },
    { pmid := 66, year := 2019, kind := .rct, note := "SYNTHETIC" },
    { pmid := 67, year := 2020, kind := .rct, note := "SYNTHETIC" }]

def tooLate : Statement where
  id := "tooLate"
  text := "the trials tested the treatment too late"
  claim := .rel Rel.isA x kA
  evidence := [{ pmid := 68, year := 2011, kind := .review, note := "SYNTHETIC" }]

/-- The trials alone. -/
def wTrials : World where
  statements := [hyp]
  attacks := [.contradict "trials>hyp" trials "hyp"]
/-- The trials, and the one review that answers them. -/
def wAM : World := wTrials.add (.counter "late>trials" tooLate "trials>hyp")
/-- No attack here is aimed at an item, so the aims decide every kind. -/
def ksAM : Kinds := Kinds.fill wAM []

theorem am20_kinds :
    ksAM = [("trials>hyp", .contradiction), ("late>trials", .reply)] ∧ checks wAM ksAM = [] := by
  decide +kernel

/-- With no reply the trials refute the hypothesis under every setting: 22/147 for, 122/147
against (0.830). -/
theorem am20_unanswered :
    ∀ p ∈ Rules.grid, p.2.numsAt wTrials ksAM 2020 hyp = (22 / 147, 122 / 147)
      ∧ p.2.verdictAt wTrials ksAM 2020 hyp = .refuted := by
  decide +kernel

/-- AM-20, BASELINE. One review (3/5) cuts the attack from 122/125 to 244/625, and the hypothesis
goes from refuted to ESTABLISHED: 2794/3419 for (0.817). S2, S3 and S4 alone leave that as it is. -/
theorem am20_baseline :
    Rules.baseline.strengths wAM ksAM 2020 = [("trials>hyp", 244 / 625), ("late>trials", 3 / 5)]
      ∧ (∀ r ∈ [Rules.baseline, Rules.s2, Rules.s3, Rules.s4],
        r.numsAt wAM ksAM 2020 hyp = (2794 / 3419, 244 / 3419)
          ∧ r.verdictAt wAM ksAM 2020 hyp = .established) := by
  decide +kernel

/-- AM-20, S1. The review is fused into the attack as disbelief: the attack keeps 244/259 (0.942)
and the hypothesis reads 110/369 for, 244/369 against (0.298, 0.661): CONTESTED, which is the
answer the case expects. With S4 as well the attack is 235/259 (0.907) and the hypothesis 176/435
for, 47/87 against (0.405, 0.540): contested too. -/
theorem am20_s1 :
    Rules.s1.strengths wAM ksAM 2020 = [("trials>hyp", 244 / 259), ("late>trials", 3 / 5)]
      ∧ Rules.s1.numsAt wAM ksAM 2020 hyp = (110 / 369, 244 / 369)
      ∧ Rules.s1.verdictAt wAM ksAM 2020 hyp = .contested
      ∧ Rules.allBelief.numsAt wAM ksAM 2020 hyp = (110 / 369, 244 / 369)
      ∧ Rules.all.strengths wAM ksAM 2020 = [("trials>hyp", 235 / 259), ("late>trials", 3 / 5)]
      ∧ Rules.all.numsAt wAM ksAM 2020 hyp = (176 / 435, 47 / 87)
      ∧ Rules.all.verdictAt wAM ksAM 2020 hyp = .contested := by
  decide +kernel

/-- AM-20, THE 98.4 PERCENT. As evidence against the hypothesis the unanswered trials count 122/3
(40.7). After the one review: baseline 244/381 (0.64), which is 125/127 of it removed (98.4
percent); S1 244/15 (16.3), which is 3/5 removed (60 percent); S1 with S4 235/24 (9.8), which is
741/976 removed (75.9 percent). So S1 stops one review cancelling the trials, and it still lets
one review take off more than half: the reply's own count is 3/2, and a reply divides the attack by
one plus its count (`reply_adds_divides`). -/
theorem am20_counts :
    countAgainst (122 / 125) = 122 / 3 ∧ countAgainst (244 / 625) = 244 / 381
      ∧ countAgainst (244 / 259) = 244 / 15 ∧ countAgainst (235 / 259) = 235 / 24
      ∧ 1 - countAgainst (244 / 625) / countAgainst (122 / 125) = 125 / 127
      ∧ 1 - countAgainst (244 / 259) / countAgainst (122 / 125) = 3 / 5
      ∧ 1 - countAgainst (235 / 259) / countAgainst (122 / 125) = 741 / 976 := by
  norm_num [countAgainst]

end Example

end BioLean.Proto.AttackRules
