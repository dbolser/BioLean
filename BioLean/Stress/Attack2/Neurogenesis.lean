import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Neurogenesis

/-!
# Program 11b case study `neurogenesis`: program 11's worlds under four rule switches

PROTOTYPE STRESS CASE. Data: `data/stress/11b/neurogenesis/` (`attack_kinds.tsv` and `predicted.tsv`,
saved before the first evaluation on file; whether they were written blind cannot be shown, see
the last paragraph of this note; `grid.tsv`, `end_year_rows.tsv`, `dropped.tsv`, `harm.tsv`,
`kinds_review.tsv`, written by `scripts/stress/attack2_neurogenesis.py`). The rules are
`BioLean/Proto/AttackRules.lean`. Nothing in it, in `BioLean/Proto/Attack.lean`, in
`BioLean/Stress/Attack/Neurogenesis.lean` or in the core is changed. The statements, attacks, worlds
and years are program 11's, imported as they stand. The only new input is a kind for each attack on
an item (section 1). Check with `lake env lean BioLean/Stress/Attack2/Neurogenesis.lean` (slow: the
cyclic world `wB` and the leave-one-out theorems).

**The kinds.** 30 attack ids over all worlds: 11 `method`, 7 `reidentify`, 7 `reply`, 5
`contradiction`; no failed replication and no retraction. Three re-identifications are on the
record: the Paredes 2018 letter on Boldrini 2018 (`u3`), Sorrells 2021 on Moreno-Jimenez 2019
(`u5`), the Alvarez-Buylla 2022 comment on Terreros-Roncal 2021 (`u6a`); four more are program 11's
hand-made broad probe (`u5b` to `u5e`). Five kinds were hard to call (`u4a`, `u4b`, `u6a`, `u6b`,
`u2b`). Read the other way, none changes the verdict on the HUMAN CLAIM in any year from 2018 to
2026 (`hard_calls`, `hard_calls_human`). Three of them do change the verdict on its RIVAL, 'none
in human', in encoding C under S2: with `u4a` or `u4b` read as a re-identification the rival has no
verdict in 2022, 2023 and 2025, and with `u2b` none in 2023 and 2025 (`hard_calls_rival`). 2022 is
the year case N09 asks, and its `correct` column wants the rival contested. So the S2 mark of N09
(PASS) holds only while both birth-dating attacks are read as `method`; with either read the other
way N09 would be SILENT. Under that same reading no single attack, paper or kind moves the verdict
on the human claim in 2022, 2025 or 2026, so N16 would go from SILENT to PASS (by `#eval`, not
pinned). The S2 row would still count 11, 0, 4, 3, made of different cases: which cases S2 gets
right depends on two hard calls, how many does not.

**What each switch does here** (18 cases; marks are PASS, FAIL, SILENT, INEXPRESSIBLE against
program 11's `correct` column, unchanged).

* Baseline: program 11 exactly (section 3). 10, 1, 4, 3.
* S1, a reply adds. 10, 2, 3, 3. An answered attack keeps more of its strength, so the fixation attack
  on Sorrells 2018 is stronger and disbelief in the human claim falls under the 1/4 that `contested`
  needs a year earlier: no verdict in 2025 as well as 2026 (`human_verdicts`). And in 2026 the claim
  reads ESTABLISHED once either of two negative studies is left out (`one_out_S1`): N16 goes from
  SILENT to FAIL.
* S2, a re-identification also counts against the claim. 11, 0, 4, 3. The human claim is contested in
  every year from 2018 to 2026 (`human_verdicts`), never established and never refuted in any year
  (`no_winner_S2`): N11 goes from SILENT to PASS. In the cyclic encoding B no winner is declared any
  more (`cycle_S2`): N13 goes from FAIL to SILENT, not to PASS, because B still has no verdict on
  'none in human' where the rivalry says contested, and with the contradictions alone B still
  declares a winner (`cycle_contradictions_only`). The 2026 verdict rests on one attack, `u5`
  (`one_out_S2`, `hard_calls`), and so does the N13 gain: with `u5` read as `method`, B says 'human'
  is established in 2026 again (`cycle_rests_on_u5`). With the kinds as registered the rival 'none
  in human' has no verdict in 2024 in C, where program 11 says contested (`rival_every_year`); no
  mark turns on 2024 (N15 and N17, which name it, cannot be stated).
* S3, a notice is `definitional`: nothing to act on, proved for every world, year, depth and
  statement (`S3_is_program11`). 10, 1, 4, 3.
* S4, strength is belief minus disbelief: nothing moves in A or C, where no attacker has anything
  counted against it (`S4_moves_nothing_in_A`, `rivalry_verdicts`). In B the larger camp wins
  sooner: established from 2021, not 2025 (`cycle_S1_S4`). 10, 1, 4, 3.
* All on. 9, 3, 3, 3. N11 passes, as under S2. But with S1 and S4 together a reply of the weight of
  its attack cancels it outright: Boldrini 2018 reads 1/2, 1/5, 1/2, 1/5, 1/2 as the four letters of
  the thread are added, and each Science response erases its comment (`N06_thread`, `N10_exchange`).
  The `correct` column says a reply restores part; N06 and N10 go from PASS to FAIL on that
  sentence, with the verdicts unchanged. In B the 2018 verdict at the default depth is set by
  whether the number of attacks is odd or even (`cycle_all_2018_parity`).
* S1+S2+S3 (a seventh setting, not asked for): as S2. 11, 0, 4, 3.

**Never moved by any switch.** The rat claim (`rat_untouched_all`, every setting). The macaque
claim: the two undercuts are `method` attacks with no reply (`macaque_unmoved`), so 1999 stays at
0.766 with no verdict (N03a) and 2001 on is established (N03b). The human claim before 2018
(`human_before_2018`, every setting). Rakic's conjecture (`conjecture_weighs_nothing`).

**Harm looked for.**

* S2 and double counting: no paper is counted twice. In the 'low level' variant, where Simard 2024
  is both a refuting item and a paper of the DCX statement, the guard fires (`kind_notes`,
  `low_level_guard`). What S2 does count more than once is a camp: Sorrells 2018 (a refuting item),
  the Paredes 2018 letter, Sorrells 2021 and the Alvarez-Buylla 2022 comment are four papers of one
  group, and under S2 each of the last three is a further count against the claim.
* S2 and a letter: a re-identifying letter counts 3/2 against the claim, more than a primary
  negative study (1) (`N06_one_at_a_time`).
* S2 and the rivalry: the re-identifications lift 'none in human' from 0.200 to 0.453 in 2026 with
  no new paper for it, because a rival is read through its belief (`rivalry_nums_2026`).
* S2 and two statements that share a paper: not with the kinds as registered. With the hard call
  `u4a` read the other way, the Paredes 2018 letter and Sorrells 2021 each count against the claim
  through two attacking statements, and neither checker says so (`hard_call_double_count`).
* S1 and one reply: the positive-controls answer (two papers) takes 96 percent of the evidence
  count off the fixation attack (five papers) in program 11, 75 percent under S1, 92 percent with
  S4 as well (`human_strengths`: 7/32, 7/11, 4/11 from 7/8). One letter alone (2018, 2020) takes 86
  and 91 percent in program 11, 60 percent under S1 whatever the size of the attack, 88 and 82
  percent with S4 as well (`reply_share`). Under S1 a reply of count 3/2 removes 3.3 counts of 5.5:
  more than its own weight.
* S4 and the cycle: with S4 alone the rounds of B stop moving, so its winner holds at every depth
  (`cycle_S4_every_depth`). With all on, the default depth is too shallow for 2018: the verdict
  still depends on odd or even at round 100, and both rounds agree only later ('human' contested,
  'none in human' no verdict, where round 21 reads 'none in human' as contested:
  `cycle_all_2018_parity`, `cycle_all_2018_slow`). No other setting or year asked changes its verdict
  with one more round (`cycle_flips_S1_S4`, `cycle_flips_S2_all`); that is two rounds compared, not a
  proof for every depth.

**History of this file.** The kinds and the predictions were saved on 2026-11-14 at 11:09 and
11:10, seventeen seconds before the first evaluation left on file. That fits a blind
prediction and does not prove one. The reasoning in `predicted.tsv` quotes decimals that agree
with the evaluator to two places. For encoding A those can be had by hand from program 11's
numbers; for the cyclic world (N13) that is hard to do by hand. So a matched prediction should
be read with care in this study. The kinds stand on the papers:
each was judged again from the abstract on 2026-11-19 (`kinds_review.tsv`), and the verdict on the
human claim does not turn on a hard call (`hard_calls`, `hard_calls_human`); the verdict on its
rival does (`hard_calls_rival`). Sections 1 to 10 were assembled and checked on 2026-11-14. On 2026-11-19 every
attacking paper was looked up again on Europe PMC (all 18 records as on the 14th), the file was
checked again from source, and seven theorems were added: `cycle_flips_S1_S4`, `cycle_flips_S2_all`,
`cycle_S4_repeats`, `cycle_S4_every_depth`, `cycle_all_2018_slow`, `reply_share`,
`hard_call_double_count`. `hard_calls` now replaces the kind in the table (`reread`) where it used to
put a second entry in front. One sentence of the 14th was wrong and is gone: that the 2018 cycle
under all "is set by whether the number of attacks is odd or even" with no end. It ends.

**Second review, 2026-11-19.** A reader who had not done the run derived every kind again from the
papers (`kinds_recheck.tsv`): 17 of the 18 item kinds came out the same, as did the 12 kinds the
aim decides; the eighteenth, `u6b`, cannot be judged (the comment has no abstract and no open
text). No kind was changed. The file checked from
source as it stood (exit 0, 28 min 57 s). Two statements were too wide and are corrected above:
"read the other way, none of the five changes a verdict" was pinned for the human claim in
encoding A in 2025 and 2026 only, and it is false for the rival in encoding C. Five theorems were
added: `hard_calls_human`, `rival_every_year`, `hard_calls_rival`, `cycle_rests_on_u5`,
`macaque_other_reading` (the two macaque attacks read as failed replications would be counted twice
through the rivalry, and no checker says so). No mark was changed. The predictions are not blind: every decimal quoted in `predicted.tsv` that can be checked
agrees with the evaluator to two places, the cyclic world included.
-/

namespace BioLean.Stress.Attack2.Neurogenesis
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Stress.Attack.Neurogenesis

/-! ## 1. The kind of every attack on an item

Judged from the attacking paper (`data/stress/11b/neurogenesis/attack_kinds.tsv`, with the sentence
behind each kind; `kinds_review.tsv` for the second reading). Replies and
contradictions get their kind from the aim (`Kinds.fill`). -/

/-- Eleven `method`, seven `reidentify`; no failed replication and no retraction in this record. Five
were hard to call: `u4a`, `u4b`, `u6a`, `u6b`, `u2b`. -/
def itemKinds : Kinds :=
  [("x1", .method), ("x2", .method), ("u1", .method), ("u3", .reidentify), ("u4a", .method),
    ("u4b", .method), ("u5", .reidentify), ("u6a", .reidentify), ("u6b", .method), ("u2a", .method),
    ("u2b", .method), ("u7", .method), ("u5b", .reidentify), ("u5c", .reidentify), ("u5d", .reidentify),
    ("u5e", .reidentify), ("u1b", .method), ("u1c", .method)]

/-- The kind table of a world: the item kinds of the attacks it has, then the kinds the aim decides. -/
def ksOf (w : World) : Kinds :=
  Kinds.fill w (itemKinds.filter fun p => w.attacks.any fun a => a.id == p.1)

/-! ## 2. Helpers -/

/-- `decide_each [defs]` proves an equation between lists of computed values, or a conjunction of
such equations, one entry at a time: `simp only` unfolds `defs` and splits the goal into one
equation per entry, and each is then its own `decide +kernel`, so its own kernel check with its own
heartbeat budget. One `decide +kernel` on the whole list holds the whole computation in memory at
once: 18 GiB for `one_out_S2` alone, which no other process on a 30 GB machine can stand beside
(C16). Split, the same theorems take a few GiB each. -/
syntax (name := decideEach) "decide_each" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

open Lean Elab Tactic in
@[tactic decideEach] def evalDecideEach : Tactic := fun stx => do
  let defs : Array (TSyntax ``Lean.Parser.Tactic.simpLemma) :=
    if stx[1].isNone then #[] else stx[1][1].getSepArgs.map (⟨·⟩)
  evalTactic (← `(tactic| try simp only [List.map_cons, List.map_nil, List.cons.injEq, Prod.mk.injEq,
    List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true, and_true, $defs,*]))
  evalTactic (← `(tactic| try constructorm* _ ∧ _))
  for g in ← getGoals do
    setGoals [g]
    withCurrHeartbeats <| evalTactic (← `(tactic| decide +kernel))
  setGoals []

/-- The settings that are computed here. The baseline is program 11 (section 3) and S3 is the
baseline in this record (`S3_inert`). -/
def news : List (String × Rules) :=
  [("S1", .s1), ("S2", .s2), ("S4", .s4), ("S1+S2+S3", .allBelief), ("all", .all)]

/-- One value per computed setting, by name. -/
def byNew {α : Type} (f : Rules → α) : List (String × α) := news.map fun p => (p.1, f p.2)

/-- The four settings under which encoding A's human claim moves (S4 alone moves nothing there). -/
def moved : List (String × Rules) := [("S1", .s1), ("S2", .s2), ("S1+S2+S3", .allBelief), ("all", .all)]
def byMoved {α : Type} (f : Rules → α) : List (String × α) := moved.map fun p => (p.1, f p.2)

def nums (r : Rules) (w : World) (y : Nat) (s : Statement) : ℚ × ℚ := r.numsAt w (ksOf w) y s

def verdictOf (r : Rules) (w : World) (y : Nat) (s : Statement) : Derivation.Verdict :=
  r.verdictAt w (ksOf w) y s

def verdictsOf (r : Rules) (w : World) (s : Statement) (l : List Nat) : List Derivation.Verdict :=
  l.map fun y => verdictOf r w y s

/-- The effective weight of the items `pmids` of `s` in `y`, in the order of the record. -/
def weights (r : Rules) (w : World) (y : Nat) (s : Statement) (pmids : List Nat) : List ℚ :=
  ((r.itemTable w (ksOf w) y s).filter fun row => pmids.contains row.1).map fun row => row.2.2.1

/-- The strength of the attacks `ids` in `y`, in the order of the world. -/
def strengthsOf (r : Rules) (w : World) (y : Nat) (ids : List String) : List ℚ :=
  ((r.strengths w (ksOf w) y).filter fun p => ids.contains p.1).map fun p => p.2

/-- The verdict on each rival in `y`, in the order of the rivalry. -/
def rivalsOf (r : Rules) (w : World) (y : Nat) (rv : Rivalry) : List Derivation.Verdict :=
  (r.rivalVerdictsAt w (ksOf w) y rv).map fun p => p.2

def rivalNumsOf (r : Rules) (w : World) (y : Nat) (rv : Rivalry) : List (ℚ × ℚ) :=
  (r.rivalNumsAt w (ksOf w) y rv).map fun p => p.2

/-- The verdict at the default depth and one round deeper. -/
def pairOf (r : Rules) (w : World) (y : Nat) (s : Statement) : Derivation.Verdict × Derivation.Verdict :=
  r.verdictPairAt w (ksOf w) y s

/-- What counts against `s` as a whole in `y`: attacking statement, attack ids, strength. -/
def countersOf (r : Rules) (w : World) (y : Nat) (s : Statement) : List (String × List String × ℚ) :=
  r.countersAt w (ksOf w) y s

/-- The verdict on a statement of a variant of encoding A after `rounds` (4) rounds, which is exact
there (the longest thread has four attacks); `#guard`s below check it against the default depth. -/
def v4 (r : Rules) (w : World) (y : Nat) (s : Statement) : Derivation.Verdict :=
  (r.opinionAtN w (ksOf wA) rounds y s).verdict

/-- The attacks of encoding A that, left out one at a time, move the verdict on the human claim in
`y` away from `base`, with the verdict they leave. -/
def movedByAttack (r : Rules) (y : Nat) (base : Derivation.Verdict) : List (String × Derivation.Verdict) :=
  (wA.attacks.map fun a => a.id).filterMap fun id =>
    if v4 r (without wA [id]) y hum1 != base then some (id, v4 r (without wA [id]) y hum1) else none

/-- The papers of the human debate that move the verdict away from `base` when each is rewritten by `f`
wherever it is used (`mute`: left out; `rekind stepUp`, `rekind stepDown`: its kind one step). -/
def movedByPaper (r : Rules) (f : Nat → Evidence → Evidence) (y : Nat) (base : Derivation.Verdict) :
    List (Nat × Derivation.Verdict) :=
  humanPapers.filterMap fun p =>
    if v4 r (mapW (f p) wA) y (mapS (f p) hum1) != base then some (p, v4 r (mapW (f p) wA) y (mapS (f p) hum1))
    else none

/-- The human claim and its rival in encoding B after `n` rounds. -/
def roundB (r : Rules) (y n : Nat) : Derivation.Verdict × Derivation.Verdict :=
  ((r.opinionAtN wB (ksOf wB) n y hum).verdict, (r.opinionAtN wB (ksOf wB) n y noHum).verdict)

/-- The kind table `ks` with the kinds in `alt` in place of its own, attack by attack. -/
def reread (alt ks : Kinds) : Kinds := ks.map fun q => (alt.find? fun p => p.1 == q.1).getD q

/-- Encoding A with the birth-dating attack on Eriksson 1998 (`u4a`, a hard call) read as a
re-identification. -/
def ksU4a : Kinds := reread [("u4a", .reidentify)] (ksOf wA)

/-- The years of the human debate. -/
def debate : List Nat := [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026]

/-- The five hard calls, each read the other way; then all five at once. -/
def otherReadings : List (String × Kinds) :=
  [("u4a", [("u4a", .reidentify)]), ("u4b", [("u4b", .reidentify)]), ("u6a", [("u6a", .method)]),
    ("u6b", [("u6b", .reidentify)]), ("u2b", [("u2b", .reidentify)]),
    ("all five", [("u4a", .reidentify), ("u4b", .reidentify), ("u6a", .method), ("u6b", .reidentify),
      ("u2b", .reidentify)])]

/-- The verdict on 'none in human' in the rivalry of encoding C, with the kinds in `alt` read the
other way. -/
def noneOf (r : Rules) (alt : Kinds) (y : Nat) : List Derivation.Verdict :=
  ((r.rivalVerdictsAt wC (reread alt (ksOf wC)) y riv).filter fun p => p.1 == "none in human").map fun p => p.2

/-- Belief and disbelief of 'none in human' in the rivalry of encoding C, likewise. -/
def noneNums (r : Rules) (alt : Kinds) (y : Nat) : List (ℚ × ℚ) :=
  ((r.rivalNumsAt wC (reread alt (ksOf wC)) y riv).filter fun p => p.1 == "none in human").map fun p => p.2

/-- The evidence count `s / (1 - s)` of the attack `id` in `y`. -/
def countOf (r : Rules) (w : World) (y : Nat) (id : String) : List ℚ :=
  (strengthsOf r w y [id]).map countAgainst

/-- The Boldrini thread, one letter at a time: the Paredes letter, Tartt's reply, Paredes on the
neurofilament, Tartt on the neurofilament. -/
def thread : List (List String) := [[], ["u3"], ["u3", "k3"], ["u3", "k3", "k4"], ["u3", "k3", "k4", "k6"]]

/-- Every world of the study passes both checkers: every aim finds its target, every attack has one
kind, and each kind fits its aim. -/
theorem kinds_clean :
    checks wA (ksOf wA) = [] ∧ checks wB (ksOf wB) = [] ∧ checks wBm (ksOf wBm) = [] ∧ checks wC (ksOf wC) = []
      ∧ checks wALow (ksOf wALow) = [] ∧ checks wABroad (ksOf wABroad) = []
      ∧ checks wABroadFix (ksOf wABroadFix) = [] := by
  decide +kernel

/-- What the kind checker has to say, world by world. Nothing in the main worlds. In the 'low level'
variant Simard 2024 is both a refuting item of the human claim and a paper of the DCX statement, so
the S2 guard stops that statement from counting twice; Sorrells 2021, its other paper, is then not
counted against the claim at all. In the broad DCX probe the one statement makes five attacks and
counts once. -/
theorem kind_notes :
    (kindNotes wA (ksOf wA)) =
        []
      ∧ (kindNotes wB (ksOf wB)) =
          []
      ∧ (kindNotes wBm (ksOf wBm)) =
          []
      ∧ (kindNotes wC (ksOf wC)) =
          []
      ∧ (kindNotes wALow (ksOf wALow)) =
          ["attack u5: pmid 39414359 of DCX not specific is already a refuting item of human, one claim, so S2 adds nothing for it; its other papers are then not counted against human, one claim"]
      ∧ (kindNotes wABroad (ksOf wABroad)) =
          ["DCX not specific counts against human, one claim through u5, u5b, u5c, u5d, u5e: once under S2, at its strongest"]
      ∧ (kindNotes wABroadFix (ksOf wABroadFix)) =
          [] := by
  decide +kernel

/-! ## 3. The baseline is program 11

With every switch off the evaluator is program 11's, for every world, kind table, depth, year and
statement (`opinionAtN_baseline`). So every theorem of `Stress/Attack/Neurogenesis.lean` holds for
`Rules.baseline` as it stands; the corollaries below restate the headline of each case. -/

theorem baseline_opinion (w : World) (ks : Kinds) (n y : Nat) (s : Statement) :
    Rules.baseline.opinionAtN w ks n y s = w.opinionAtN n y s :=
  opinionAtN_baseline w ks n y s

theorem baseline_nums (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.numsAt w ks y s = w.numsAt y s := by
  simp only [Rules.numsAt, World.numsAt, opinionAt_baseline]

theorem baseline_timeline (w : World) (ks : Kinds) (s : Statement) (l : List Nat) :
    Rules.baseline.timeline w ks s l = w.timeline s l := by
  simp only [Rules.timeline, World.timeline, Rules.verdictAt, World.verdictAt, opinionAt_baseline]

theorem baseline_itemTable (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.itemTable w ks y s = w.itemTable y s := by
  simp only [Rules.itemTable, World.itemTable, state_baseline]

theorem baseline_strengths (w : World) (ks : Kinds) (y : Nat) :
    Rules.baseline.strengths w ks y = w.strengths y := by
  simp only [Rules.strengths, World.strengths, state_baseline]

theorem baseline_rivals (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    Rules.baseline.rivalVerdictsAt w ks y rv = w.rivalVerdictsAt y rv := by
  simp only [Rules.rivalVerdictsAt, World.rivalVerdictsAt, Rules.rivalOpinionsAt, World.rivalOpinionsAt,
    opinionAt_baseline]

/-- N02, N03a, N03b: the macaque claim in A, as program 11's `A_macaque`. -/
theorem baseline_macaque :
    Rules.baseline.timeline wA (ksOf wA) mac1 [1988, 1999, 2001, 2011, 2022, 2026] =
        [(1988, .refuted), (1999, .unsupported), (2001, .established), (2011, .established),
        (2022, .established), (2026, .established)]
      ∧ [1999, 2001, 2026].map (Rules.baseline.numsAt wA (ksOf wA) · mac1) =
          [(154 / 201, 14 / 201), (231 / 278, 7 / 139), (484 / 531, 14 / 531)] := by
  simp only [baseline_timeline, baseline_nums]
  exact ⟨Attack.Neurogenesis.A_macaque.1, Attack.Neurogenesis.A_macaque.2.1⟩

/-- N05 to N09, N11, N12: the human claim in A in every year of the record, as program 11's `A_human`
and `A_human_nums`. -/
theorem baseline_human :
    Rules.baseline.timeline wA (ksOf wA) hum1 ys = wA.timeline hum1 ys
      ∧ Rules.baseline.timeline wA (ksOf wA) hum1 [2013, 2018, 2025, 2026] =
          [(2013, .unsupported), (2018, .contested), (2025, .contested), (2026, .unsupported)]
      ∧ [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (Rules.baseline.numsAt wA (ksOf wA) · hum1) =
          [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (wA.numsAt · hum1) := by
  simp only [baseline_timeline, baseline_nums]
  refine ⟨trivial, ?_, trivial⟩
  have h := Attack.Neurogenesis.A_human
  simp only [World.timeline, ys, List.map_cons, List.map_nil, List.cons.injEq, and_true] at h ⊢
  exact ⟨h.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-- N06, N08, N10, N12: item weights and attack strengths in A, as program 11's `A_items` and
`A_strengths`. -/
theorem baseline_items (y : Nat) :
    Rules.baseline.itemTable wA (ksOf wA) y hum1 = wA.itemTable y hum1
      ∧ Rules.baseline.strengths wA (ksOf wA) y = wA.strengths y :=
  ⟨baseline_itemTable .., baseline_strengths ..⟩

/-- N09, N11, N13: the rivalries of encoding C, as program 11's `C_rivals`. -/
theorem baseline_rivalry :
    [2013, 2018, 2022, 2025, 2026].map (fun y => Rules.baseline.rivalVerdictsAt wC (ksOf wC) y riv) =
        [[("human", .unsupported), ("none in human", .unsupported)], [("human", .contested),
        ("none in human", .contested)], [("human", .contested), ("none in human", .contested)],
        [("human", .contested), ("none in human", .contested)], [("human", .unsupported),
        ("none in human", .unsupported)]]
      ∧ [1988, 1999, 2001, 2026].map (fun y => Rules.baseline.rivalVerdictsAt wC (ksOf wC) y rivMac) =
          [[("macaque", .refuted), ("none in macaque", .established)], [("macaque", .unsupported),
          ("none in macaque", .unsupported)], [("macaque", .established), ("none in macaque", .refuted)],
          [("macaque", .established), ("none in macaque", .refuted)]] := by
  simp only [baseline_rivals]
  exact Attack.Neurogenesis.C_rivals

/-- N13: encoding B, as program 11's `B_human`, `B_macaque` and `B_rounds`: 'human' established in
2025 and 2026, and a 2025 verdict that changes with the number of rounds. -/
theorem baseline_cycle :
    Rules.baseline.timeline wB (ksOf wB) hum [2018, 2022, 2025, 2026] =
        [(2018, .contested), (2022, .unsupported), (2025, .established), (2026, .established)]
      ∧ Rules.baseline.timeline wB (ksOf wB) noHum [2018, 2022, 2025, 2026] =
          [(2018, .unsupported), (2022, .contested), (2025, .contested), (2026, .unsupported)]
      ∧ Rules.baseline.timeline wBm (ksOf wBm) mac [1988, 1999, 2001, 2026] =
          [(1988, .refuted), (1999, .established), (2001, .established), (2026, .established)]
      ∧ [1, 2, 3, 4, 5, 6, 7, 21].map
          (fun n => ((Rules.baseline.opinionAtN wB (ksOf wB) n 2025 hum).verdict,
            (Rules.baseline.opinionAtN wB (ksOf wB) n 2025 noHum).verdict)) =
          [(.contested, .unsupported), (.established, .unsupported), (.unsupported, .contested),
          (.established, .contested), (.unsupported, .contested), (.established, .contested),
          (.established, .contested), (.established, .contested)] := by
  simp only [baseline_timeline, opinionAtN_baseline]
  exact ⟨Attack.Neurogenesis.B_human.1, Attack.Neurogenesis.B_human.2, Attack.Neurogenesis.B_macaque.1,
    Attack.Neurogenesis.B_rounds.1⟩

/-! ## 4. S3 has nothing to act on, and what no switch moves -/

/-- No attack in any world of this study is a retraction, so S3 on is program 11: every world, depth,
year and statement. -/
theorem S3_is_program11 (n y : Nat) (s : Statement) :
    Rules.s3.opinionAtN wA (ksOf wA) n y s = wA.opinionAtN n y s
      ∧ Rules.s3.opinionAtN wB (ksOf wB) n y s = wB.opinionAtN n y s
      ∧ Rules.s3.opinionAtN wBm (ksOf wBm) n y s = wBm.opinionAtN n y s
      ∧ Rules.s3.opinionAtN wC (ksOf wC) n y s = wC.opinionAtN n y s :=
  ⟨(Rules.baseline.s3_inert wA (ksOf wA) (by decide +kernel) n y s).trans (opinionAtN_baseline ..),
    (Rules.baseline.s3_inert wB (ksOf wB) (by decide +kernel) n y s).trans (opinionAtN_baseline ..),
    (Rules.baseline.s3_inert wBm (ksOf wBm) (by decide +kernel) n y s).trans (opinionAtN_baseline ..),
    (Rules.baseline.s3_inert wC (ksOf wC) (by decide +kernel) n y s).trans (opinionAtN_baseline ..)⟩

/-- S3 on top of any other setting changes nothing either, in A, B and C. -/
theorem S3_inert (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN wA (ksOf wA) n y s
        = ({ r with noticeDefinitional := false } : Rules).opinionAtN wA (ksOf wA) n y s
      ∧ ({ r with noticeDefinitional := true } : Rules).opinionAtN wB (ksOf wB) n y s
        = ({ r with noticeDefinitional := false } : Rules).opinionAtN wB (ksOf wB) n y s
      ∧ ({ r with noticeDefinitional := true } : Rules).opinionAtN wC (ksOf wC) n y s
        = ({ r with noticeDefinitional := false } : Rules).opinionAtN wC (ksOf wC) n y s :=
  ⟨r.s3_inert wA (ksOf wA) (by decide +kernel) n y s, r.s3_inert wB (ksOf wB) (by decide +kernel) n y s,
    r.s3_inert wC (ksOf wC) (by decide +kernel) n y s⟩

/-- N01. NO DECAY, under every setting of the switches: no attack is aimed at the rat claim, so in
every encoding, year and depth it is what its own papers give. -/
theorem rat_untouched_all (r : Rules) (n y : Nat) :
    r.opinionAtN wA (ksOf wA) n y rat = rat.opinionAt y ∧ r.opinionAtN wB (ksOf wB) n y rat = rat.opinionAt y
      ∧ r.opinionAtN wC (ksOf wC) n y rat = rat.opinionAt y :=
  ⟨r.opinionAtN_of_not_aimed wA _ n y rat (by decide +kernel),
    r.opinionAtN_of_not_aimed wB _ n y rat (by decide +kernel),
    r.opinionAtN_of_not_aimed wC _ n y rat (by decide +kernel)⟩

/-- N05. TIMING, under every setting: before 2018 the human claim is as today's core has it. -/
theorem human_before_2018 (r : Rules) (y : Nat) (h : y < 2018) :
    r.opinionAt (without wA ["h0"]) (ksOf wA) y hum1 = hum1.opinionAt y :=
  r.opinionAt_before _ _ y hum1 fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ (without wA ["h0"]).attacks, a.aimsAt hum1 = true →
          ∀ e ∈ a.stmt.evidence, 2018 ≤ e.year) a ha hs e he)

/-- N02. TIMING, under every setting: before 1999 the macaque claim is as today's core has it. -/
theorem macaque_before_1999 (r : Rules) (y : Nat) (h : y < 1999) :
    r.opinionAt wA (ksOf wA) y mac1 = mac1.opinionAt y :=
  r.opinionAt_before _ _ y mac1 fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ wA.attacks, a.aimsAt mac1 = true → ∀ e ∈ a.stmt.evidence, 1999 ≤ e.year)
        a ha hs e he)

/-- N05. 2013 under every computed setting: (3/4, 0), no verdict, as in program 11. No attack is
published before 2018. -/
theorem human_2013 :
    (byNew fun r => (nums r wA 2013 hum1, verdictOf r wA 2013 hum1)) =
        [("S1", ((3 / 4, 0), .unsupported)), ("S2", ((3 / 4, 0), .unsupported)), ("S4", ((3 / 4, 0),
        .unsupported)), ("S1+S2+S3", ((3 / 4, 0), .unsupported)), ("all", ((3 / 4, 0), .unsupported))] := by
  decide +kernel

/-- N02, N03a, N03b. The macaque claim under every computed setting: refuted in 1988, no verdict in
1999, established in 2001 and 2026, with program 11's numbers. The two undercuts are `method`
attacks with no reply by a statement nothing counts against, so no switch has anything to act on. -/
theorem macaque_unmoved :
    (byNew fun r => verdictsOf r wA mac1 [1988, 1999, 2001, 2026]) =
        [("S1", [.refuted, .unsupported, .established, .established]), ("S2", [.refuted, .unsupported,
        .established, .established]), ("S4", [.refuted, .unsupported, .established, .established]),
        ("S1+S2+S3", [.refuted, .unsupported, .established, .established]), ("all", [.refuted, .unsupported,
        .established, .established])]
      ∧ ([1999, 2001, 2026].map fun y => nums .all wA y mac1) =
          [(154 / 201, 14 / 201), (231 / 278, 7 / 139), (484 / 531, 14 / 531)] := by
  decide +kernel

/-- The macaque claim alone (`wMac`), under all sixteen settings of the switches: program 11's numbers
in 1988, 1999, 2001 and 2026. -/
theorem macaque_all_sixteen :
    Rules.combos.all (fun r => [1988, 1999, 2001, 2026].all fun y =>
      r.numsAt (wMac thymidineMissed) (ksOf (wMac thymidineMissed)) y mac1 ==
        (wMac thymidineMissed).numsAt y mac1) = true := by
  decide +kernel

/-- N04. Rakic's conjecture has strength 0 in 2018 and 2026 under every computed setting, and the human
claim is (0, 0) in 1997. -/
theorem conjecture_weighs_nothing :
    (byNew fun r => [2018, 2026].map fun y => strengthsOf r wA y ["h0"]) =
        [("S1", [[0], [0]]), ("S2", [[0], [0]]), ("S4", [[0], [0]]), ("S1+S2+S3", [[0], [0]]), ("all", [[0],
        [0]])]
      ∧ (byNew fun r => nums r wA 1997 hum1) =
          [("S1", (0, 0)), ("S2", (0, 0)), ("S4", (0, 0)), ("S1+S2+S3", (0, 0)), ("all", (0, 0))] := by
  decide +kernel

/-! ## 5. Encoding A: the human claim under each setting -/

/-- THE HUMAN CLAIM, encoding A, in 2018, 2020, 2021, 2022, 2023, 2025 and 2026 (cases N06, N07, N08,
N09, N12, N11). Program 11: contested to 2025, no verdict in 2026. S1: no verdict in 2025 either.
S2, S1+S2+S3 and all: contested in every one of these years, 2026 included. -/
theorem human_verdicts :
    (byMoved fun r => verdictsOf r wA hum1 [2018, 2020, 2021, 2022, 2023, 2025, 2026]) =
        [("S1", [.contested, .contested, .contested, .contested, .contested, .unsupported, .unsupported]),
        ("S2", [.contested, .contested, .contested, .contested, .contested, .contested, .contested]),
        ("S1+S2+S3", [.contested, .contested, .contested, .contested, .contested, .contested, .contested]),
        ("all", [.contested, .contested, .contested, .contested, .contested, .contested, .contested])] := by
  decide_each [byMoved, moved, verdictsOf]

/-- Belief and disbelief in 2025 and 2026. Program 11: (0.638, 0.265), (0.727, 0.200). S1: (0.655,
0.241), (0.740, 0.182). S2: (0.484, 0.443), (0.587, 0.355). S1+S2+S3: (0.468, 0.458), (0.568, 0.372).
All: (0.559, 0.368), (0.647, 0.295). -/
theorem human_nums :
    (byMoved fun r => [2025, 2026].map fun y => nums r wA y hum1) =
        [("S1", [(866347 / 1322019, 1594852 / 6610095), (22051199 / 29797623, 27112484 / 148988115)]),
        ("S2", [(18253778048493 / 37710968195503, 16698278190118 / 37710968195503),
        (27621951616401 / 47079141763411, 16698278190118 / 47079141763411)]), ("S1+S2+S3",
        [(671418925 / 1435011279, 657648614 / 1435011279), (17089679225 / 30070749243,
        11180026438 / 30070749243)]), ("all", [(9705 / 17363, 6398 / 17363), (14025 / 21683,
        6398 / 21683)])] := by
  decide +kernel

/-- S4 ALONE MOVES NOTHING IN A: no attacking statement has anything counted against it, so belief
minus disbelief is belief. The numbers of 2018 to 2026 are program 11's. -/
theorem S4_moves_nothing_in_A :
    [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (Rules.s4.numsAt wA (ksOf wA) · hum1) =
      [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (wA.numsAt · hum1) := by
  rw [Attack.Neurogenesis.A_human_nums]
  decide +kernel

/-- N11 under S2. NO WINNER, in any year: the human claim is never established and never refuted. -/
theorem no_winner_S2 (year : Nat) :
    (Rules.s2.opinionAt wA (ksOf wA) year hum1).verdict ≠ .established
      ∧ (Rules.s2.opinionAt wA (ksOf wA) year hum1).verdict ≠ .refuted :=
  Rules.s2.forall_opinionAt wA (ksOf wA) (P := fun o => o.verdict ≠ .established ∧ o.verdict ≠ .refuted)
    (by decide +kernel) year

/-- N11 with all on. NO WINNER, in any year. -/
theorem no_winner_all (year : Nat) :
    (Rules.all.opinionAt wA (ksOf wA) year hum1).verdict ≠ .established
      ∧ (Rules.all.opinionAt wA (ksOf wA) year hum1).verdict ≠ .refuted :=
  Rules.all.forall_opinionAt wA (ksOf wA) (P := fun o => o.verdict ≠ .established ∧ o.verdict ≠ .refuted)
    (by decide +kernel) year

/-- Strengths in 2026 of `u1`, `u3`, `k3`, `k4`, `u4b`, `u5`, `u6a`, `u6b`, and what counts against the
claim as a whole. Under S1 an answered attack keeps more (the fixation attack `u1`: 7/11 against
program 11's 7/32). Under all, `u3`, `k4`, `u6a` and `u6b` are at exactly 0: each has a reply of its
own weight. Under S2 three attacking statements count against the claim; under all only the one
with no reply does (`u5`, 5/7). -/
theorem human_strengths :
    (byMoved fun r => strengthsOf r wA 2026 ["u1", "u3", "k3", "k4", "u4b", "u5", "u6a", "u6b"]) =
        [("S1", [7 / 11, 24 / 55, 15 / 31, 3 / 8, 6 / 11, 5 / 7, 3 / 8, 3 / 8]), ("S2", [7 / 32, 204 / 625,
        57 / 125, 6 / 25, 3 / 10, 5 / 7, 6 / 25, 6 / 25]), ("S1+S2+S3", [7 / 11, 24 / 55, 15 / 31, 3 / 8,
        6 / 11, 5 / 7, 3 / 8, 3 / 8]), ("all", [4 / 11, 0, 3 / 5, 0, 3 / 11, 5 / 7, 0, 0])]
      ∧ (byMoved fun r => countersOf r wA 2026 hum1) =
          [("S1", [("conjecture", (["h0"], 0))]), ("S2", [("conjecture", (["h0"], 0)), ("misidentified",
          (["u3"], 204 / 625)), ("DCX not specific", (["u5"], 5 / 7)), ("comment AB", (["u6a"], 6 / 25))]),
          ("S1+S2+S3", [("conjecture", (["h0"], 0)), ("misidentified", (["u3"], 24 / 55)),
          ("DCX not specific", (["u5"], 5 / 7)), ("comment AB", (["u6a"], 3 / 8))]), ("all", [("conjecture",
          (["h0"], 0)), ("misidentified", (["u3"], 0)), ("DCX not specific", (["u5"], 5 / 7)),
          ("comment AB", (["u6a"], 0))])] := by
  decide +kernel

/-- THE KINDS THAT WERE HARD TO CALL, each read the other way, one at a time: the verdict on the human
claim in 2025 and 2026 under S2 and under all. None of the five changes that verdict (every year:
`hard_calls_human`; the rival in encoding C is another matter: `hard_calls_rival`). The last row is
not a hard call: with `u5` read as `method` the claim has no verdict in 2026 under S2 and none in
2025 or 2026 under all. So the 2026 answer rests on one kind, the DCX re-identification. -/
theorem hard_calls :
    (([("u4a", .reidentify), ("u4b", .reidentify), ("u6a", .method), ("u6b", .reidentify), ("u2b",
      .reidentify), ("u5", .method)] : Kinds).map fun p => (p.1, [2025, 2026].map fun y =>
      (Rules.s2.verdictAt wA (reread [p] (ksOf wA)) y hum1, Rules.all.verdictAt wA (reread [p] (ksOf wA)) y
        hum1))) =
        [("u4a", [(.contested, .contested), (.contested, .contested)]), ("u4b", [(.contested, .contested),
        (.contested, .contested)]), ("u6a", [(.contested, .contested), (.contested, .contested)]), ("u6b",
        [(.contested, .contested), (.contested, .contested)]), ("u2b", [(.contested, .contested),
        (.contested, .contested)]), ("u5", [(.contested, .unsupported), (.unsupported, .unsupported)])] := by
  decide_each

/-- THE HARD CALLS, EVERY YEAR, THE HUMAN CLAIM. Encoding A, 2018 to 2026, under S2 and under all: with
the kinds as registered, with each of the five hard calls read the other way, and with all five read
the other way at once, the human claim is contested in every year. Added at the second review; `hard_calls` covers 2025 and
2026 only. -/
theorem hard_calls_human :
    ((("as registered", []) :: otherReadings).all fun p => [Rules.s2, .all].all fun r => debate.all fun y =>
      r.verdictAt wA (reread p.2 (ksOf wA)) y hum1 == .contested) = true := by
  decide_each [otherReadings, debate]

/-! ## 6. The probes of cases N06 to N12 -/

/-- N06, 2018, one attack at a time on the un-attacked claim (1/2, 3/8): the fixation attack `u1`; `u1`
with its answer `k2`; the misidentification attack `u3`; the birth-dating remark. Under S2 the
Paredes letter alone takes the claim to (13/35, 18/35) where program 11 has (13/29, 12/29): it
undercuts Boldrini 2018 and counts 3/2 against the claim, more than a primary study (1). -/
theorem N06_one_at_a_time :
    (byNew fun r => [[], ["u1"], ["u1", "k2"], ["u3"], ["u4a", "u4b"]].map fun ids => nums r (only wA ids)
      2018 hum1) =
        [("S1", [(1 / 2, 3 / 8), (14 / 25, 3 / 10), (17 / 31, 39 / 124), (13 / 29, 12 / 29), (5 / 13,
        6 / 13)]), ("S2", [(1 / 2, 3 / 8), (14 / 25, 3 / 10), (26 / 49, 33 / 98), (13 / 35, 18 / 35),
        (5 / 13, 6 / 13)]), ("S4", [(1 / 2, 3 / 8), (14 / 25, 3 / 10), (26 / 49, 33 / 98), (13 / 29,
        12 / 29), (5 / 13, 6 / 13)]), ("S1+S2+S3", [(1 / 2, 3 / 8), (14 / 25, 3 / 10), (17 / 31, 39 / 124),
        (13 / 35, 18 / 35), (5 / 13, 6 / 13)]), ("all", [(1 / 2, 3 / 8), (14 / 25, 3 / 10), (28 / 53,
        18 / 53), (13 / 35, 18 / 35), (5 / 13, 6 / 13)])] := by
  decide +kernel

/-- N06, the Boldrini thread, one letter at a time: weight of Boldrini 2018, then belief and disbelief in
the claim. Program 11 (and S2, S4): 1/2, 1/5, 19/50, 34/125, 421/1250. S1: 1/2, 1/5, 5/16, 8/31, 31/110.
ALL: 1/2, 1/5, 1/2, 1/5, 1/2. With S1 and S4 together the last letter wins outright: a reply of the
weight of its attack leaves it strength 0. -/
theorem N06_thread :
    (byNew fun r => thread.map fun ids => weights r (only wA ids) 2018 hum1 [29625071]) =
        [("S1", [[1 / 2], [1 / 5], [5 / 16], [8 / 31], [31 / 110]]), ("S2", [[1 / 2], [1 / 5], [19 / 50],
        [34 / 125], [421 / 1250]]), ("S4", [[1 / 2], [1 / 5], [19 / 50], [34 / 125], [421 / 1250]]),
        ("S1+S2+S3", [[1 / 2], [1 / 5], [5 / 16], [8 / 31], [31 / 110]]), ("all", [[1 / 2], [1 / 5],
        [1 / 2], [1 / 5], [1 / 2]])]
      ∧ (byNew fun r => thread.map fun ids => nums r (only wA ids) 2018 hum1) =
          [("S1", [(1 / 2, 3 / 8), (13 / 29, 12 / 29), (19 / 41, 33 / 82), (77 / 169, 69 / 169), (67 / 146,
          237 / 584)]), ("S2", [(1 / 2, 3 / 8), (13 / 35, 18 / 35), (1064 / 2335, 1953 / 4670),
          (20876 / 50815, 23751 / 50815), (306067 / 697355, 1216143 / 2789420)]), ("S4", [(1 / 2, 3 / 8),
          (13 / 29, 12 / 29), (28 / 59, 93 / 236), (307 / 671, 273 / 671), (727 / 1556, 2487 / 6224)]),
          ("S1+S2+S3", [(1 / 2, 3 / 8), (13 / 35, 18 / 35), (190 / 443, 198 / 443), (1232 / 3049,
          1449 / 3049), (2077 / 5000, 9243 / 20000)]), ("all", [(1 / 2, 3 / 8), (13 / 35, 18 / 35), (1 / 2,
          3 / 8), (13 / 35, 18 / 35), (1 / 2, 3 / 8)])] := by
  decide +kernel

/-- N07, N08. Weight of Sorrells 2018 in 2018, 2020 and 2021 under the fixation attack alone, and with
the positive-controls answer. Alone: 1/8, 1/13, 1/16 under every setting. With the answer: program 11
7/20, 43/130, 25/64; S1 5/22, 5/32, 2/11; all 4/11, 1/4, 7/22. Always under 1/2. -/
theorem N07_fixation :
    (byNew fun r => ([2018, 2020, 2021].map fun y => weights r (only wA ["u1"]) y hum1 [29513649], [2018,
      2020, 2021].map fun y => weights r (only wA ["u1", "k2"]) y hum1 [29513649])) =
        [("S1", ([[1 / 8], [1 / 13], [1 / 16]], [[5 / 22], [5 / 32], [2 / 11]])), ("S2", ([[1 / 8],
        [1 / 13], [1 / 16]], [[7 / 20], [43 / 130], [25 / 64]])), ("S4", ([[1 / 8], [1 / 13], [1 / 16]],
        [[7 / 20], [43 / 130], [25 / 64]])), ("S1+S2+S3", ([[1 / 8], [1 / 13], [1 / 16]], [[5 / 22],
        [5 / 32], [2 / 11]])), ("all", ([[1 / 8], [1 / 13], [1 / 16]], [[4 / 11], [1 / 4], [7 / 22]]))] := by
  decide +kernel

/-- N08. Weights in 2020, 2021 and 2026 of Eriksson 1998, Spalding 2013, Moreno-Jimenez 2019 and
Sorrells 2018, in the whole record. -/
theorem N08_weights :
    (byNew fun r => [2020, 2021, 2026].map fun y => weights r wA y hum1 [9809557, 23746839, 30911133,
      29513649]) =
        [("S1", [[1 / 5, 1 / 5, 1 / 2, 5 / 32], [1 / 8, 1 / 8, 1 / 5, 2 / 11], [1 / 8, 5 / 22, 1 / 7,
        2 / 11]]), ("S2", [[1 / 5, 1 / 5, 1 / 2, 43 / 130], [1 / 8, 1 / 8, 1 / 5, 25 / 64], [1 / 8, 7 / 20,
        1 / 7, 25 / 64]]), ("S4", [[1 / 5, 1 / 5, 1 / 2, 43 / 130], [1 / 8, 1 / 8, 1 / 5, 25 / 64], [1 / 8,
        7 / 20, 1 / 7, 25 / 64]]), ("S1+S2+S3", [[1 / 5, 1 / 5, 1 / 2, 5 / 32], [1 / 8, 1 / 8, 1 / 5,
        2 / 11], [1 / 8, 5 / 22, 1 / 7, 2 / 11]]), ("all", [[1 / 5, 1 / 5, 1 / 2, 1 / 4], [1 / 8, 1 / 8,
        1 / 5, 7 / 22], [1 / 8, 4 / 11, 1 / 7, 7 / 22]])] := by
  decide +kernel

/-- N10. Weight of Terreros-Roncal 2021 un-attacked, with the two comments, with the two responses;
then belief and disbelief in the claim. Program 11: 1/2, 2/25, 361/1250. S1: 1/2, 2/25, 25/128. ALL:
1/2, 2/25, 1/2: each response has the weight of its comment and cancels it. -/
theorem N10_exchange :
    (byNew fun r => [[], ["u6a", "u6b"], ["u6a", "u6b", "k1a", "k1b"]].map fun ids => weights r (only wA
      ids) 2022 hum1 [34672693]) =
        [("S1", [[1 / 2], [2 / 25], [25 / 128]]), ("S2", [[1 / 2], [2 / 25], [361 / 1250]]), ("S4",
        [[1 / 2], [2 / 25], [361 / 1250]]), ("S1+S2+S3", [[1 / 2], [2 / 25], [25 / 128]]), ("all", [[1 / 2],
        [2 / 25], [1 / 2]])]
      ∧ (byNew fun r => [[], ["u6a", "u6b"], ["u6a", "u6b", "k1a", "k1b"]].map fun ids => nums r (only wA
          ids) 2022 hum1) =
          [("S1", [(9 / 14, 2 / 7), (186 / 301, 92 / 301), (849 / 1364, 103 / 341)]), ("S2", [(9 / 14,
          2 / 7), (372 / 671, 23 / 61), (141987 / 231776, 36449 / 115888)]), ("S4", [(9 / 14, 2 / 7),
          (186 / 301, 92 / 301), (7473 / 11918, 1778 / 5959)]), ("S1+S2+S3", [(9 / 14, 2 / 7), (372 / 671,
          23 / 61), (4245 / 7129, 2369 / 7129)]), ("all", [(9 / 14, 2 / 7), (372 / 671, 23 / 61), (9 / 14,
          2 / 7)])] := by
  decide +kernel

/-- N12. Weights in 2023 of Zhou 2022, Wang 2022 and Franjic 2022, and the claim with the Tosoni and
Wang attacks one at a time: program 11's numbers under every setting (all three are `method`
attacks with no reply). -/
theorem N12_two_aims :
    (byNew fun r => weights r wA 2023 hum1 [35794479, 35750757, 34798047]) =
        [("S1", [1 / 2, 1 / 5, 1 / 10]), ("S2", [1 / 2, 1 / 5, 1 / 10]), ("S4", [1 / 2, 1 / 5, 1 / 10]),
        ("S1+S2+S3", [1 / 2, 1 / 5, 1 / 10]), ("all", [1 / 2, 1 / 5, 1 / 10])]
      ∧ (byNew fun r => [[], ["u2a"], ["u2b"], ["u2a", "u2b"], ["u7"], ["u2a", "u7"]].map fun ids => nums r
          (only wA ids) 2023 hum1) =
          [("S1", [(9 / 14, 2 / 7), (36 / 53, 13 / 53), (33 / 53, 16 / 53), (33 / 50, 13 / 50), (27 / 40,
          1 / 4), (81 / 118, 14 / 59)]), ("S2", [(9 / 14, 2 / 7), (36 / 53, 13 / 53), (33 / 53, 16 / 53),
          (33 / 50, 13 / 50), (27 / 40, 1 / 4), (81 / 118, 14 / 59)]), ("S4", [(9 / 14, 2 / 7), (36 / 53,
          13 / 53), (33 / 53, 16 / 53), (33 / 50, 13 / 50), (27 / 40, 1 / 4), (81 / 118, 14 / 59)]),
          ("S1+S2+S3", [(9 / 14, 2 / 7), (36 / 53, 13 / 53), (33 / 53, 16 / 53), (33 / 50, 13 / 50),
          (27 / 40, 1 / 4), (81 / 118, 14 / 59)]), ("all", [(9 / 14, 2 / 7), (36 / 53, 13 / 53), (33 / 53,
          16 / 53), (33 / 50, 13 / 50), (27 / 40, 1 / 4), (81 / 118, 14 / 59)])] := by
  decide +kernel

/-! ## 7. Encoding C: the rivalry -/

/-- ENCODING C, the rivalry of 'human' and 'none in human' in 2022, 2025 and 2026 (N09, N11). Program
11 and S4: both contested, both contested, no verdict. S1: no verdict from 2025. S2, S1+S2+S3, all:
both contested in all three years. -/
theorem rivalry_verdicts :
    (byNew fun r => [2022, 2025, 2026].map fun y => rivalsOf r wC y riv) =
        [("S1", [[.contested, .contested], [.unsupported, .unsupported], [.unsupported, .unsupported]]),
        ("S2", [[.contested, .contested], [.contested, .contested], [.contested, .contested]]), ("S4",
        [[.contested, .contested], [.contested, .contested], [.unsupported, .unsupported]]), ("S1+S2+S3",
        [[.contested, .contested], [.contested, .contested], [.contested, .contested]]), ("all",
        [[.contested, .contested], [.contested, .contested], [.contested, .contested]])] := by
  decide_each [byNew, news]

/-- THE RIVAL, EVERY YEAR, with the kinds as registered: the verdict on 'none in human' in C from 2018
to 2026. Program 11 says contested in every year to 2025. S2: no verdict in 2024 (0.570, 0.222).
S1+S2+S3: no verdict in 2018 and in 2024. All: contested throughout. The re-identifications take
belief from 'human', and a rival's disbelief is read from that belief, so the more that counts
against 'human' the less is held against 'none in human', and it drops under the 1/4 that
`contested` needs. Added at the second review. -/
theorem rival_every_year :
    ([("S2", Rules.s2), ("S1+S2+S3", .allBelief), ("all", .all)].map fun p =>
      (p.1, debate.map fun y => noneOf p.2 [] y)) =
        [("S2", [[.contested], [.contested], [.contested], [.contested], [.contested], [.contested], [.unsupported],
          [.contested], [.contested]]),
        ("S1+S2+S3", [[.unsupported], [.contested], [.contested], [.contested], [.contested], [.contested],
          [.unsupported], [.contested], [.contested]]),
        ("all", [[.contested], [.contested], [.contested], [.contested], [.contested], [.contested], [.contested],
          [.contested], [.contested]])] := by
  decide_each [debate]

/-- THE HARD CALLS AND THE RIVAL. Encoding C, the verdict on 'none in human' in 2022, 2023, 2025 and
2026, under S2 and then under all, with each hard call read the other way. With the kinds as
registered it is contested in all four years under both settings (`rival_every_year`).

With `u4a` or `u4b` read as a re-identification it has NO VERDICT in 2022, 2023 and 2025, under S2
and under all: (0.615, 0.179) in 2022 and (0.591, 0.195) in 2025 under S2. With `u2b` read as a
re-identification it has no verdict in 2023 and 2025 under S2: (0.562, 0.233) in 2025. `u6a` and
`u6b` change nothing. 2022 is the year N09 asks, and N09's `correct` column wants 'none in adults'
contested; 2025 is a year N11 asks. So N09's PASS under S2 holds only while both birth-dating
attacks are `method`. Added at the second review. -/
theorem hard_calls_rival :
    (otherReadings.map fun p =>
      (p.1, [Rules.s2, .all].map fun r => [2022, 2023, 2025, 2026].map fun y => noneOf r p.2 y)) =
        [("u4a", [[[.unsupported], [.unsupported], [.unsupported], [.contested]],
          [[.unsupported], [.unsupported], [.unsupported], [.contested]]]),
        ("u4b", [[[.unsupported], [.unsupported], [.unsupported], [.contested]],
          [[.unsupported], [.unsupported], [.unsupported], [.contested]]]),
        ("u6a", [[[.contested], [.contested], [.contested], [.contested]],
          [[.contested], [.contested], [.contested], [.contested]]]),
        ("u6b", [[[.contested], [.contested], [.contested], [.contested]],
          [[.contested], [.contested], [.contested], [.contested]]]),
        ("u2b", [[[.contested], [.unsupported], [.unsupported], [.contested]],
          [[.contested], [.contested], [.contested], [.contested]]]),
        ("all five", [[[.unsupported], [.unsupported], [.unsupported], [.unsupported]],
          [[.unsupported], [.unsupported], [.unsupported], [.contested]]])]
      ∧ ([2022, 2025].map fun y => noneNums .s2 [("u4a", .reidentify)] y) =
          [[(1566686001496 / 2549024137873, 455607497943 / 2549024137873)],
          [(55430849693324 / 93825650767031, 18253778048493 / 93825650767031)]]
      ∧ noneNums .s2 [("u2b", .reidentify)] 2025 =
          [(3387807323432 / 6022917564845, 1404136772961 / 6022917564845)] := by
  decide_each [otherReadings]

/-- C in 2026, belief and disbelief of 'human' and of 'none in human', under program 11, S2 and all.
Program 11: mirror images, (0.727, 0.200) and (0.200, 0.727). S2: (0.587, 0.355) and (0.453, 0.383).
The three re-identifications take 'human' down, and because a rival is read through its belief
they lift 'none in human' from 0.200 to 0.453 with no new paper for it. -/
theorem rivalry_nums_2026 :
    ([Rules.baseline, .s2, .all].map fun r => rivalNumsOf r wC 2026 riv) =
        [[(3453175599 / 4747314235, 949231528 / 4747314235), (949231528 / 4747314235,
        3453175599 / 4747314235)], [(27621951616401 / 47079141763411, 16698278190118 / 47079141763411),
        (32652140715908 / 72138379486847, 27621951616401 / 72138379486847)], [(14025 / 21683, 6398 / 21683),
        (11368 / 29803, 14025 / 29803)]] := by
  decide +kernel

/-- The two macaque attacks read as failed replications (the other reading of `x1` and `x2`). -/
def ksNonrep (w : World) : Kinds := reread [("x1", .nonreplication), ("x2", .nonreplication)] (ksOf w)

/-- THE MACAQUE ATTACKS READ THE OTHER WAY: A DOUBLE COUNT THROUGH THE RIVALRY THAT NO CHECKER SEES.
Gould 1999 and Kornack and Rakic 1999 say why the thymidine studies missed the cells (`method`, as
registered). They also repeated the labelling and found new neurons, so a curator could say
`nonreplication`. Under S2 in encoding C that reading gives, in 1999, 'macaque' ESTABLISHED (0.808,
0.018) and 'none in macaque' REFUTED (0.047, 0.843), where the registered kinds give no verdict
(0.766, 0.070). Case N03a would look fixed. It is a double count: both papers of the attacking
statement are already supporting items of the rival 'macaque', which already counts against 'none
in macaque' through the rivalry; S2 then counts the statement against it again (3/4). The guard
looks for the attacker's papers among the REFUTING items of the target only, so both checkers are
silent. In encoding A the same reading moves nothing (the attacked items are refuting items there),
so A and C no longer agree. Added at the second review. -/
theorem macaque_other_reading :
    Rules.s2.rivalNumsAt wC (ksNonrep wC) 1999 rivMac =
        [("macaque", 308 / 381, 7 / 381), ("none in macaque", 7 / 150, 253 / 300)]
      ∧ Rules.s2.rivalVerdictsAt wC (ksNonrep wC) 1999 rivMac =
          [("macaque", .established), ("none in macaque", .refuted)]
      ∧ Rules.s2.numsAt wA (ksNonrep wA) 1999 mac1 = (154 / 201, 14 / 201)
      ∧ Rules.s2.countersAt wC (ksNonrep wC) 1999 noMac = [("thymidine missed", ["x1", "x2"], 3 / 4)]
      ∧ (thymidineMissed.evidence.map (·.pmid)).all (fun p => (supporting mac).any (·.pmid == p)) = true
      ∧ checks wC (ksNonrep wC) = []
      ∧ kindNotes wC (ksNonrep wC) =
          ["thymidine missed counts against none in macaque through x1, x2: once under S2, at its strongest"] := by
  decide +kernel

/-- C, macaque, all on, 1999 and 2001: as program 11. -/
theorem rivalry_macaque_all :
    ([1999, 2001].map fun y => rivalsOf .all wC y rivMac) =
        [[.unsupported, .unsupported], [.established, .refuted]] := by
  decide +kernel

/-- NEVER ABOVE, every setting and year: in C every undercut hits a supporting item, so neither camp's
statement exceeds what its own papers give. S2 adds disbelief only. -/
theorem rivalry_never_above (r : Rules) (y : Nat) :
    (r.opinionAt wC (ksOf wC) y hum).belief ≤ (hum.opinionAt y).belief
      ∧ (r.opinionAt wC (ksOf wC) y noHum).belief ≤ (noHum.opinionAt y).belief :=
  ⟨r.opinionAt_belief_le wC _ y hum (by decide +kernel), r.opinionAt_belief_le wC _ y noHum (by decide +kernel)⟩

/-- REINSTATEMENT, every setting, year and depth: Tartt's reply, the two Science responses and the
carbon-14 defence never lower belief in the human statement and never raise disbelief in it; the
positive-controls answer does the same for 'none'. The second half is what S2 needs: an answered
re-identification refutes less. -/
theorem replies_never_hurt (r : Rules) (n y : Nat) :
    ((r.opinionAtN (without wC ["k3", "k4", "k6"]) (ksOf wC) n y hum).belief
        ≤ (r.opinionAtN ((without wC ["k3", "k4", "k6"]).add (.counter "k3" tarttReply "u3")) (ksOf wC) n y hum).belief
      ∧ (r.opinionAtN ((without wC ["k3", "k4", "k6"]).add (.counter "k3" tarttReply "u3")) (ksOf wC) n y hum).disbelief
        ≤ (r.opinionAtN (without wC ["k3", "k4", "k6"]) (ksOf wC) n y hum).disbelief)
      ∧ ((r.opinionAtN (without wC ["k1a"]) (ksOf wC) n y hum).belief
        ≤ (r.opinionAtN ((without wC ["k1a"]).add (.counter "k1a" responseAB "u6a")) (ksOf wC) n y hum).belief
      ∧ (r.opinionAtN ((without wC ["k1a"]).add (.counter "k1a" responseAB "u6a")) (ksOf wC) n y hum).disbelief
        ≤ (r.opinionAtN (without wC ["k1a"]) (ksOf wC) n y hum).disbelief)
      ∧ ((r.opinionAtN (without wC ["k5"]) (ksOf wC) n y hum).belief
        ≤ (r.opinionAtN ((without wC ["k5"]).add (.counter "k5" c14Defence "u4b")) (ksOf wC) n y hum).belief
      ∧ (r.opinionAtN ((without wC ["k5"]).add (.counter "k5" c14Defence "u4b")) (ksOf wC) n y hum).disbelief
        ≤ (r.opinionAtN (without wC ["k5"]) (ksOf wC) n y hum).disbelief)
      ∧ ((r.opinionAtN (without wC ["k2"]) (ksOf wC) n y noHum).belief
        ≤ (r.opinionAtN ((without wC ["k2"]).add (.counter "k2" positiveControls "u1")) (ksOf wC) n y noHum).belief
      ∧ (r.opinionAtN ((without wC ["k2"]).add (.counter "k2" positiveControls "u1")) (ksOf wC) n y noHum).disbelief
        ≤ (r.opinionAtN (without wC ["k2"]) (ksOf wC) n y noHum).disbelief) :=
  ⟨r.reinstate_of_defends _ _ _ hum (by decide +kernel) n y, r.reinstate_of_defends _ _ _ hum (by decide +kernel) n y,
    r.reinstate_of_defends _ _ _ hum (by decide +kernel) n y, r.reinstate_of_defends _ _ _ noHum (by decide +kernel) n y⟩

/-! ## 8. Encoding B: the cycle -/

/-- N13, ENCODING B. S1: 'human' established in 2025 and 2026, as in program 11. S4: established in
2021 as well, four years earlier than program 11. -/
theorem cycle_S1_S4 :
    (verdictsOf .s1 wB hum [2025, 2026]) =
        [.established, .established]
      ∧ (verdictsOf .s4 wB hum [2021, 2025, 2026]) =
          [.established, .established, .established] := by
  decide_each [verdictsOf]

/-- N13, B under S2 in 2021, 2025 and 2026: the verdict at the default depth and one round deeper, for
'human' and for 'none in human'. 'Human' is contested in all three years, as in A and C, and no
winner is declared. 'None in human' has no verdict in 2021 and 2025, where C says contested. -/
theorem cycle_S2 :
    ([2021, 2025, 2026].map fun y => (pairOf .s2 wB y hum, pairOf .s2 wB y noHum)) =
        [((.contested, .contested), (.unsupported, .unsupported)), ((.contested, .contested), (.unsupported,
        .unsupported)), ((.contested, .contested), (.contested, .contested))] := by
  decide_each

/-- N13 under S2 RESTS ON ONE KIND. With `u5` (Sorrells 2021 on Moreno-Jimenez 2019) read as `method`,
B says 'human' is ESTABLISHED in 2026 under S2, at the default depth and one round deeper, and no
verdict there changes with one more round. So the winner that S2 takes away in B comes back with
that one kind read the other way. Added at the second review. -/
theorem cycle_rests_on_u5 :
    Rules.s2.verdictPairAt wB (reread [("u5", .method)] (ksOf wB)) 2026 hum = (.established, .established)
      ∧ Rules.s2.flipsAt wB (reread [("u5", .method)] (ksOf wB)) 2026 = [] := by
  decide +kernel

/-- N13, B under S1+S2+S3 in 2021, 2025 and 2026: 'human', then 'none in human'. As under S2. -/
theorem cycle_S1S2S3 :
    ((verdictsOf .allBelief wB hum [2021, 2025, 2026], verdictsOf .allBelief wB noHum [2021, 2025, 2026])) =
        ([.contested, .contested, .contested], [.unsupported, .unsupported, .contested]) := by
  decide_each [verdictsOf]

/-- N13, B with all on, as `cycle_S2`. 'Human' is contested in 2021 and 2025 and has no verdict in 2026
(0.741, 0.193), where A and C say contested. -/
theorem cycle_all :
    ([2021, 2025, 2026].map fun y => (pairOf .all wB y hum, pairOf .all wB y noHum)) =
        [((.contested, .contested), (.unsupported, .unsupported)), ((.contested, .contested), (.unsupported,
        .unsupported)), ((.unsupported, .unsupported), (.contested, .contested))] := by
  decide_each

/-- B with all on, 2018: rounds 21 (the default), 22, 23 and 24, then the depth checker. Both camps
are contested on odd rounds and have no verdict on even rounds. At the default depth the verdict
is set by whether the number of attacks is odd or even. -/
theorem cycle_all_2018_parity :
    ([21, 22, 23, 24].map (roundB .all 2018)) =
        [(.contested, .contested), (.unsupported, .unsupported), (.contested, .contested), (.unsupported,
        .unsupported)]
      ∧ (Rules.all.flipsAt wB (ksOf wB) 2018) =
          [("human", (.contested, .unsupported)), ("none in human", (.contested, .unsupported))] := by
  decide +kernel

/-- B with all on, 2018, further out. The parity lasts: 'human' is contested on rounds 61, 99 and 101
and has no verdict on rounds 62 and 100. On rounds 150 and 151 the two agree: 'human' contested,
'none in human' no verdict. So the default depth reads 'none in human' as contested where the
later rounds say no verdict. -/
theorem cycle_all_2018_slow :
    [61, 62, 99, 100, 101, 150, 151].map (roundB .all 2018) =
      [(.contested, .unsupported), (.unsupported, .unsupported), (.contested, .unsupported), (.unsupported,
      .unsupported), (.contested, .unsupported), (.contested, .unsupported), (.contested, .unsupported)] := by
  decide_each [roundB]

/-! From round 157 on the rounds repeat with period two, and rounds 160 and 161 carry the verdicts of
rounds 150 and 151. Evaluated on every run, NOT kernel-checked: the kernel cannot compute round 156
or later of this world (it fails on any statement about it, true or false). -/
#guard Rules.all.alternatesAt wB (ksOf wB) 2018 160
#guard [160, 161].map (roundB .all 2018) == [(.contested, .unsupported), (.contested, .unsupported)]

/-- B, rounds 1 to 7 in 2025 and in 2026, under S2 and then under all. S2: 'human' is contested from
round 3 on in both years. -/
theorem cycle_rounds :
    ([Rules.s2, .all].map fun r => [2025, 2026].map fun y => [1, 2, 3, 4, 5, 6, 7].map (roundB r y)) =
        [[[(.contested, .unsupported), (.contested, .unsupported), (.contested, .contested), (.contested,
        .unsupported), (.contested, .unsupported), (.contested, .unsupported), (.contested, .unsupported)],
        [(.contested, .refuted), (.unsupported, .unsupported), (.contested, .contested), (.contested,
        .contested), (.contested, .contested), (.contested, .contested), (.contested, .contested)]],
        [[(.contested, .unsupported), (.unsupported, .unsupported), (.contested, .unsupported), (.contested,
        .unsupported), (.contested, .unsupported), (.contested, .unsupported), (.contested, .unsupported)],
        [(.contested, .refuted), (.unsupported, .unsupported), (.contested, .contested), (.unsupported,
        .unsupported), (.unsupported, .contested), (.unsupported, .unsupported), (.unsupported,
        .contested)]]] := by
  decide_each [roundB]

/-- B with the two contradictions alone, 11 rounds, 2020, 2021 and 2026. No item attack is left, so S1
and S2 have nothing to act on: 'human' is established from 2021, as in program 11. With S4 it is
established from 2020. -/
theorem cycle_contradictions_only :
    (byNew fun r => [2020, 2021, 2026].map fun y => ((r.opinionAtN (only wB ["c1", "c2"]) (ksOf wB) 11 y
      hum).verdict, (r.opinionAtN (only wB ["c1", "c2"]) (ksOf wB) 11 y noHum).verdict)) =
        [("S1", [(.unsupported, .contested), (.established, .contested), (.established, .contested)]),
        ("S2", [(.unsupported, .contested), (.established, .contested), (.established, .contested)]), ("S4",
        [(.established, .contested), (.established, .contested), (.established, .unsupported)]),
        ("S1+S2+S3", [(.unsupported, .contested), (.established, .contested), (.established, .contested)]),
        ("all", [(.established, .contested), (.established, .contested), (.established, .unsupported)])] := by
  decide_each [byNew, news]

/-- B, macaque (`wBm`), 1988, 1999, 2001, 2026 under every computed setting: program 11's verdicts,
and no verdict changes with one more round. -/
theorem cycle_macaque :
    (byNew fun r => (verdictsOf r wBm mac [1988, 1999, 2001, 2026], verdictsOf r wBm noMac [1988, 1999,
      2001, 2026])) =
        [("S1", ([.refuted, .established, .established, .established], [.established, .unsupported,
        .refuted, .refuted])), ("S2", ([.refuted, .established, .established, .established], [.established,
        .unsupported, .refuted, .refuted])), ("S4", ([.refuted, .established, .established, .established],
        [.established, .unsupported, .refuted, .refuted])), ("S1+S2+S3", ([.refuted, .established,
        .established, .established], [.established, .unsupported, .refuted, .refuted])), ("all", ([.refuted,
        .established, .established, .established], [.established, .unsupported, .refuted, .refuted]))]
      ∧ (byNew fun r => [1999, 2001, 2026].map fun y => r.flipsAt wBm (ksOf wBm) y) =
          [("S1", [[], [], []]), ("S2", [[], [], []]), ("S4", [[], [], []]), ("S1+S2+S3", [[], [], []]),
          ("all", [[], [], []])] := by
  decide +kernel

/-- THE DEPTH CHECK, B, 2018, 2021, 2022, 2025 and 2026 under S1, S4 and S1+S2+S3: the statements whose
verdict changes with one more round. None. Two rounds compared; a proof for every depth only where
`cycle_S4_every_depth` gives one. -/
theorem cycle_flips_S1_S4 :
    ([("S1", Rules.s1), ("S4", .s4), ("S1+S2+S3", .allBelief)].map fun p =>
        (p.1, [2018, 2021, 2022, 2025, 2026].map fun y => p.2.flipsAt wB (ksOf wB) y)) =
        [("S1", [[], [], [], [], []]), ("S4", [[], [], [], [], []]), ("S1+S2+S3", [[], [], [], [], []])] := by
  decide_each

/-- THE DEPTH CHECK, B, the same years under S2 and under all. S2: none. All: both camps in 2018
(`cycle_all_2018_parity`), none in the four later years. -/
theorem cycle_flips_S2_all :
    ([("S2", Rules.s2), ("all", .all)].map fun p =>
        (p.1, [2018, 2021, 2022, 2025, 2026].map fun y => p.2.flipsAt wB (ksOf wB) y)) =
        [("S2", [[], [], [], [], []]),
        ("all", [[("human", (.contested, .unsupported)), ("none in human", (.contested, .unsupported))], [], [], [],
        []])] := by
  decide_each

/-- B under S4 alone: in each of the five years round 23 repeats round 21. -/
theorem cycle_S4_repeats :
    [2018, 2021, 2022, 2025, 2026].map (fun y => Rules.s4.alternatesAt wB (ksOf wB) y) =
      [true, true, true, true, true] := by
  decide_each

/-- B UNDER S4 ALONE HAS ONE ANSWER AT EVERY DEPTH from the default on: every even number of further
rounds gives the default opinion and every odd number gives the next round's, and those two carry
the same verdicts (`cycle_flips_S1_S4`). So the winner S4 declares in 2021, 2025 and 2026
(`cycle_S1_S4`) is not an accident of the number of rounds. -/
theorem cycle_S4_every_depth (k : Nat) (s : Statement) :
    ∀ y ∈ [2018, 2021, 2022, 2025, 2026],
      Rules.s4.opinionAtN wB (ksOf wB) (wB.depth + 2 * k) y s = Rules.s4.opinionAtN wB (ksOf wB) wB.depth y s
        ∧ Rules.s4.opinionAtN wB (ksOf wB) (wB.depth + 2 * k + 1) y s
          = Rules.s4.opinionAtN wB (ksOf wB) (wB.depth + 1) y s := by
  intro y hy
  have h : Rules.s4.alternatesAt wB (ksOf wB) y wB.depth = true := by
    have := cycle_S4_repeats
    simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true] at this
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with rfl | rfl | rfl | rfl | rfl
    · exact this.1
    · exact this.2.1
    · exact this.2.2.1
    · exact this.2.2.2.1
    · exact this.2.2.2.2
  exact Rules.opinionAtN_of_alternates .s4 wB (ksOf wB) y wB.depth h k s

/-! ## 9. N16: leave one entry out

Four rounds are exact in encoding A (the longest thread has four attacks). Checked on every run for
every variant used below, not kernel-checked; `four_rounds` pins it for the main world. -/

#guard moved.all fun p => (wA.attacks.map fun a => a.id).all fun id => [2022, 2025, 2026].all fun y =>
  v4 p.2 (without wA [id]) y hum1 == p.2.verdictAt (without wA [id]) (ksOf wA) y hum1
#guard moved.all fun p => humanPapers.all fun q => [2025, 2026].all fun y =>
  v4 p.2 (mapW (mute [q]) wA) y (mapS (mute [q]) hum1) ==
    p.2.verdictAt (mapW (mute [q]) wA) (ksOf wA) y (mapS (mute [q]) hum1)
#guard [Rules.s2, Rules.all].all fun r => humanPapers.all fun q => [2025, 2026].all fun y =>
  [stepUp, stepDown].all fun g =>
    v4 r (mapW (rekind g q) wA) y (mapS (rekind g q) hum1) ==
      r.verdictAt (mapW (rekind g q) wA) (ksOf wA) y (mapS (rekind g q) hum1)

/-- Four rounds give the default verdict on the human claim in 2022, 2025 and 2026 (compare `human_verdicts`). -/
theorem four_rounds :
    (byMoved fun r => [2022, 2025, 2026].map fun y => v4 r wA y hum1) =
        [("S1", [.contested, .unsupported, .unsupported]), ("S2", [.contested, .contested, .contested]),
        ("S1+S2+S3", [.contested, .contested, .contested]), ("all", [.contested, .contested, .contested])] := by
  decide +kernel

/-- N16 under S1. Attacks left out one at a time in 2022, 2025, 2026; then papers in 2025 and 2026.
2025 has no verdict, and three attacks or seven papers, left out, bring 'contested' back. 2026: with
Dennis 2016 or Cipriani 2018 left out the claim is ESTABLISHED. -/
theorem one_out_S1 :
    ([movedByAttack .s1 2022 .contested, movedByAttack .s1 2025 .unsupported, movedByAttack .s1 2026
      .unsupported]) =
        [[], [("u1", .contested), ("u2a", .contested), ("u7", .contested)], []]
      ∧ ([movedByPaper .s1 (fun p => mute [p]) 2025 .unsupported, movedByPaper .s1 (fun p => mute [p]) 2026
          .unsupported]) =
          [[(20126454, .contested), (29625071, .contested), (31130513, .contested), (35794479, .contested),
          (35750757, .contested), (40608919, .contested), (40957417, .contested)], [(27424496,
          .established), (29722804, .established)]] := by
  decide_each

/-- N16 under S2: attacks (2022, 2025, 2026), papers (2025, 2026), each paper's kind one step up and
down (2025, 2026). One entry of all of these changes a verdict: without `u5` the claim has no
verdict in 2026. Program 11: five attacks, five papers and three kinds in 2025. -/
theorem one_out_S2 :
    ([2022, 2025, 2026].map fun y => movedByAttack .s2 y .contested) =
        [[], [], [("u5", .unsupported)]]
      ∧ ([2025, 2026].map fun y => movedByPaper .s2 (fun p => mute [p]) y .contested) =
          [[], []]
      ∧ ([2025, 2026].map fun y => (movedByPaper .s2 (rekind stepUp) y .contested, movedByPaper .s2 (rekind
          stepDown) y .contested)) =
          [([], []), ([], [])] := by
  decide_each

/-- N16 under S1+S2+S3: attacks, then papers. As under S2. -/
theorem one_out_S1S2S3 :
    ([2022, 2025, 2026].map fun y => movedByAttack .allBelief y .contested) =
        [[], [], [("u5", .unsupported)]]
      ∧ ([2025, 2026].map fun y => movedByPaper .allBelief (fun p => mute [p]) y .contested) =
          [[], []] := by
  decide_each

/-- N16 with all on: attacks, papers, kinds. Without `u5` the claim has no verdict in 2025 or 2026;
without Sorrells 2021 (which carries `u5`) none in 2026. -/
theorem one_out_all :
    ([2022, 2025, 2026].map fun y => movedByAttack .all y .contested) =
        [[], [("u5", .unsupported)], [("u5", .unsupported)]]
      ∧ ([2025, 2026].map fun y => movedByPaper .all (fun p => mute [p]) y .contested) =
          [[], [(33762407, .unsupported)]]
      ∧ ([2025, 2026].map fun y => (movedByPaper .all (rekind stepUp) y .contested, movedByPaper .all
          (rekind stepDown) y .contested)) =
          [([], []), ([], [])] := by
  decide_each

/-! ## 10. N17 and the double-count check -/

/-- N17, the two hand-made probes (inferred targets) in 2024 and 2026, under S2 and under all: the DCX
critique on five studies, the fixation critique on three. Under S2 the DCX statement makes five
attacks and counts against the claim once, at 5/7. -/
theorem broad_aims :
    ([Rules.s2, .all].map fun r => (verdictsOf r wABroad hum1 [2024, 2026], verdictsOf r wABroadFix hum1
      [2024, 2026])) =
        [([.unsupported, .contested], [.contested, .contested]), ([.contested, .contested], [.contested,
        .unsupported])]
      ∧ (countersOf .s2 wABroad 2026 hum1) =
          [("conjecture", (["h0"], 0)), ("misidentified", (["u3"], 204 / 625)), ("comment AB", (["u6a"],
          6 / 25)), ("DCX not specific", (["u5", "u5b", "u5c", "u5d", "u5e"], 5 / 7))] := by
  decide +kernel

/-- NO DOUBLE COUNT. In the 'low level' variant Simard 2024 is a refuting item of the claim and a
paper of the DCX statement. Under S2 that statement is not among what counts against the claim.
Contested in 2025 and 2026 under S2 and under all. -/
theorem low_level_guard :
    (countersOf .s2 wALow 2026 hum1Low) =
        [("conjecture", (["h0"], 0)), ("misidentified", (["u3"], 204 / 625)), ("comment AB", (["u6a"],
        6 / 25))]
      ∧ ([Rules.s2, .all].map fun r => verdictsOf r wALow hum1Low [2025, 2026]) =
          [[.contested, .contested], [.contested, .contested]] := by
  decide +kernel

/-- TWO STATEMENTS, ONE PAPER, under the other reading of a hard call. With `u4a` read as a
re-identification, four attacking statements count against the human claim under S2 in 2026. The
Paredes 2018 letter (30526879) is a paper of two of them and Sorrells 2021 (33762407) of two, so
each counts twice. Both checkers are silent. The claim reads (0.499, 0.451) where the registered
kinds give (0.587, 0.355); still contested (`hard_calls`). -/
theorem hard_call_double_count :
    Rules.s2.countersAt wA ksU4a 2026 hum1 =
        [("conjecture", (["h0"], 0)), ("misidentified", (["u3"], 204 / 625)),
        ("birth-dating false positives", (["u4a"], 3 / 4)), ("DCX not specific", (["u5"], 5 / 7)),
        ("comment AB", (["u6a"], 6 / 25))]
      ∧ (misId.evidence.map (·.pmid), falsePositives.evidence.map (·.pmid), dcxNotSpecific.evidence.map (·.pmid)) =
          ([30526879], [30526879, 33762407], [33762407, 39414359])
      ∧ kindNotes wA ksU4a = [] ∧ checks wA ksU4a = []
      ∧ Rules.s2.numsAt wA ksU4a 2026 hum1 = (27621951616401 / 55355877634087, 24975014060794 / 55355877634087) := by
  decide +kernel

/-- HOW MUCH ONE REPLY TAKES OFF. The evidence count of the fixation attack `u1` alone, its count
once the positive-controls answer `k2` is in, and the count of `k2`, in 2018, 2020 and 2021, under
program 11, S1 and all. Program 11: 3 to 3/7, 11/2 to 22/43, 7 to 7/25 (86, 91 and 96 percent off).
S1: 3 to 6/5, 11/2 to 11/5, 7 to 7/4 (60, 60 and 75 percent off): the attack's count divided by one
plus the reply's. All: 3 to 3/8, 11/2 to 1, 7 to 4/7 (88, 82 and 92 percent off). In 2018 and 2020
the answer is one letter of count 3/2. -/
theorem reply_share :
    ([Rules.baseline, .s1, .all].map fun r => [2018, 2020, 2021].map fun y =>
      (countOf r (only wA ["u1"]) y "u1", countOf r (only wA ["u1", "k2"]) y "u1",
        countOf r (only wA ["u1", "k2"]) y "k2")) =
        [[([3], [3 / 7], [3 / 2]), ([11 / 2], [22 / 43], [3 / 2]), ([7], [7 / 25], [3])],
        [([3], [6 / 5], [3 / 2]), ([11 / 2], [11 / 5], [3 / 2]), ([7], [7 / 4], [3])],
        [([3], [3 / 8], [3 / 2]), ([11 / 2], [1], [3 / 2]), ([7], [4 / 7], [3])]] := by
  decide +kernel

/-! ## 11. Tables, for reading -/

#eval IO.println (Rules.s2.report wA (ksOf wA) 2026 hum1)
#eval IO.println (Rules.all.report wA (ksOf wA) 2026 hum1)
#eval IO.println (Rules.s2.report wB (ksOf wB) 2026 hum)

/-! ## 12. Axioms: the kernel's own three, nothing else -/

#print axioms baseline_cycle
#print axioms S3_is_program11
#print axioms no_winner_S2
#print axioms replies_never_hurt
#print axioms cycle_all_2018_parity
#print axioms one_out_S2
#print axioms cycle_S4_every_depth
#print axioms cycle_flips_S2_all
#print axioms cycle_all_2018_slow
#print axioms hard_call_double_count
#print axioms reply_share
#print axioms hard_calls_human
#print axioms rival_every_year
#print axioms hard_calls_rival
#print axioms cycle_rests_on_u5
#print axioms macaque_other_reading

end BioLean.Stress.Attack2.Neurogenesis
