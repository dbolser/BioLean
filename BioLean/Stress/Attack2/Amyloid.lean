import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Amyloid
import BioLean.Tactic.DecideEach

/-!
# Program 11b case study: the amyloid cascade hypothesis under four rule switches

A rerun of program 11's amyloid study (`BioLean/Stress/Attack/Amyloid.lean`, frozen) with the rule
switches of `BioLean/Proto/AttackRules.lean`. The definitions and the theorem statements were written
by hand; the right-hand side of each pinned equation was filled in from Lean's own evaluation and is
checked by the kernel. The statements, the worlds, the papers,
their placement and their years are program 11's, imported and not changed. The only new input is a
kind for each attack on an item (`items`), read from the attacking paper's abstract and written to
`data/stress/11b/amyloid/attack_kinds.tsv` before anything here was run. The predictions in
`predicted.tsv` were written at the same time. Nothing here is imported by `BioLean.lean`. Check with
`lake env lean BioLean/Stress/Attack2/Amyloid.lean` (about seventeen minutes on a busy machine); the
tables in `data/stress/11b/amyloid/` are written from its output by `scripts/stress/attack2_amyloid.py`.

The switches: S1 a reply adds as evidence against the attack (it multiplied); S2 a re-identification
or failed replication also counts against the claim; S3 a retraction notice weighs as `definitional`;
S4 an attacker's strength is belief minus disbelief. "All on" is all four.

Each theorem pins what the prototype does under each setting, not what it should do. What it should
do is the `correct` column of program 11's `cases.tsv`, which is not changed.

**What the file shows** (case ids in brackets; each list is baseline, S1, S3, S4, all on):

* the baseline is program 11 exactly, for every world, year and statement (`baseline_is_program11`),
  and the baseline entry of every case theorem is program 11's own number;
* S2 does nothing here, and that is proved, not observed: no attack of this study's main world is a
  re-identification or a failed replication (`s2_inert_W`, `s2_inert_sub`, `s2_inert_variants`). The
  one attack of the study with such a kind is in a variant world (`pang_under_the_switches`);
* S1 alone moves the hypothesis from too little against it to too little for it. In 2026 it reads
  `unsupported` at (0.237, 0.731), where the baseline reads `unsupported` at (0.787, 0.106) (AM-01).
  It reads `contested` from 2013 to 2020 (AM-04 becomes right), `refuted` in 2021, and `unsupported`
  from 2022 (`cascade_timelines`);
* all on, the hypothesis reads `contested` in 2026, (0.311, 0.647), the expected answer (AM-01), and
  in 2020 (AM-04). It reads `refuted` in 2021 (`cascade_timelines`);
* one case that passed is lost with all on: the positive trials no longer answer the failed-trials
  argument at all, because `lowering` has more against it than for it and its strength is read as 0
  (AM-16);
* one reply still does most of the work. The 2022 plaque-removal review, one narrative review, takes
  60 percent off eleven trial papers under S1 and 76 percent with all on (98.9 in the baseline), and
  without it the hypothesis and `lowering` both read `refuted` (`one_review_still_decides`, AM-18,
  AM-20). Every 2026 verdict still changes when some one attack is left out;
* the all-on `contested` on the hypothesis is not robust to one curation choice: with Pang 2023
  entered in its second role, as a failed replication of the 2021 meta-analysis, it is `unsupported`
  again (`pang_under_the_switches`);
* S3 takes the three retracted papers to about 1/1000 of their weight and changes no verdict: the
  oligomer claim is still `established` in 2024 and 2025 (AM-07, AM-08);
* program 11's review found that one more sourced reply made the hypothesis and `lowering` both
  `established`. With all on both stay `contested` (`review_variants`);
* four attacks were hard to give a kind (`attack_kinds.tsv`). Read the other way, as a failed
  replication or as re-identifications, no verdict changes under S2 alone or with all on
  (`adu_as_nonreplication`, `too_small_as_reidentify`).

**Review, 2026-11-19** (a second reader; the section of that name near the end). Every kind was read
again from the Europe PMC record and none changed. Two things were added to the last point above:

* it holds one doubtful paper at a time and for the six settings of this grid only. Under S1+S2+S3
  with strength read as belief, the too-small attacks read as re-identifications turn `lowering`
  from `contested` to `unsupported` in 2024 to 2026. With all on it takes all three doubtful papers
  flipped together, and AM-12 would then be lost (`review_kind_flips`);
* the one kind that does decide a verdict is Pang 2023 in the pang world. As a failed replication
  the all-on `contested` on the hypothesis is lost; as a method objection it is kept
  (`review_kind_flips`). Those four verdicts (the hypothesis, 2023 to 2026, all on) are the only ones
  S2 changes in the settings and years compared, and in 2026 the change is away from the expected
  answer.
-/

namespace BioLean.Stress.Attack2.Amyloid
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Stress.Attack.Amyloid

/-! ## Kinds and settings -/

/-- The kind of each attack on an item, as read from the attacking paper's abstract
(`data/stress/11b/amyloid/attack_kinds.tsv`). `pang>ackley` is in one variant world only. An attack
on a statement is a `contradiction` and an attack on an attack is a `reply`; `Kinds.fill` adds those. -/
def items : Kinds :=
  [("adu>emerge", .method), ("kepp>clarity", .method), ("mcid>clarity", .method),
    ("mcid>trailblazer", .method), ("mcid>emerge", .method), ("reply>cochrane", .method),
    ("notice>lesne06", .retraction 38914864), ("notice>amar17", .retraction 41433422),
    ("notice>reed11", .retraction), ("pang>ackley", .nonreplication)]

/-- The kind table of a world: the item kinds above, then the kinds its aims decide. -/
def ksOf (w : World) : Kinds := Kinds.fill w items

/-- The kind table of `W`. Every sub-world of `W` (`only`, `without`) is run with it. -/
def ks : Kinds := ksOf W

/-- The six settings of the grid. "all" is S1, S2 and S3 on with strength read as belief minus
disbelief. -/
def grid : List (String × Rules) :=
  [("baseline", Rules.baseline), ("S1", Rules.s1), ("S2", Rules.s2), ("S3", Rules.s3), ("S4", Rules.s4),
    ("all", Rules.all)]

/-- The five settings pinned case by case, in this order: baseline, S1, S3, S4, all on. S2 is not
among them because it is proved to be the baseline in every world of the study but one
(`s2_inert_W`, `s2_inert_sub`, `s2_inert_variants`). -/
def pinned : List Rules := [Rules.baseline, Rules.s1, Rules.s3, Rules.s4, Rules.all]

/-- One value for each pinned setting. -/
def each {α : Type} (f : Rules → α) : List α := pinned.map f

/-- One value for each of the six settings of the grid. -/
def each6 {α : Type} (f : Rules → α) : List α := grid.map fun c => f c.2

/-- Verdict, belief, disbelief. -/
def vn (r : Rules) (w : World) (k : Kinds) (y : Nat) (s : Statement) : Derivation.Verdict × ℚ × ℚ :=
  (r.verdictAt w k y s, r.numsAt w k y s)

/-- The strength of the attack with this id. -/
def strengthIn (r : Rules) (w : World) (k : Kinds) (y : Nat) (id : String) : ℚ :=
  ((r.strengths w k y).lookup id).getD 0

/-- The effective weight of the item with this PMID. -/
def weightIn (r : Rules) (w : World) (k : Kinds) (y : Nat) (s : Statement) (pmid : Nat) : Option ℚ :=
  ((r.itemTable w k y s).find? (·.1 == pmid)).map (·.2.2.1)

/-- Belief in `s` in a sub-world of `W`. -/
def beliefIn (r : Rules) (w : World) (y : Nat) (s : Statement) : ℚ := (r.numsAt w ks y s).1

/-- The share of an attack's weight as evidence against, `s / (1 - s)`, that it has lost in `w'`
compared with `w`. -/
def shareRemoved (r : Rules) (w w' : World) (y : Nat) (id : String) : ℚ :=
  1 - countAgainst (strengthIn r w' ks y id) / countAgainst (strengthIn r w ks y id)

/-- Leave each attack of `W` out in turn: the ids whose removal changes the verdict on `s` in `y`. -/
def looFlipsR (r : Rules) (y : Nat) (s : Statement) : List (String × Derivation.Verdict) :=
  W.attacks.filterMap fun a =>
    let v := r.verdictAt (without [a.id]) ks y s
    if v = r.verdictAt W ks y s then none else some (a.id, v)

/-! ## Sub-worlds and variants (program 11's, named) -/

/-- AM-03. The plaques-without-dementia objection and its reply, alone. -/
def wPlaques : World := only ["dissoc>cascade", "preclin>dissoc"]
/-- AM-04, AM-20. The failed trials as the only attack on the hypothesis. -/
def wTrials : World := only ["trials>cascade"]
/-- The same with the one 2011 reply. -/
def wTrialsLate : World := only ["trials>cascade", "late>trials"]
/-- AM-05. Three links. -/
def wThree : World := only ["trials>cascade", "late>trials", "early>late"]
/-- AM-09. `W` without the three notices. -/
def noNotices : World := without ["notice>lesne06", "notice>amar17", "notice>reed11"]
/-- AM-16. `W` without the four too-small attacks. -/
def noTooSmall : World := without ["mcid>clarity", "mcid>trailblazer", "mcid>emerge", "kepp>clarity"]
/-- AM-14. `W` without the replies to the Cochrane review. -/
def noCochraneReply : World := without ["reply>cochrane"]
/-- AM-16. `W` without the positive trials' reply for the hypothesis. -/
def noSuccess : World := without ["success>trialsC"]
/-- `W` without the 2022 plaque-removal review's reply on the edge against `lowering`. -/
def noReview : World := without ["removal>trialsL"]
/-- Program 11's `pang_second_role` world: Pang 2023 also undercuts the 2021 meta-analysis inside the
failed-trials statement. The only attack of the study read as a failed replication. -/
def Wpang : World := W.add (.undercut "pang>ackley" ackleyErrors "noBenefit" 33632704)

/-- The other reading of the one attack that was hard to call: Knopman 2021 on the aducanumab paper
as a failed replication (ENGAGE) and not a method objection. -/
def ksAdu : Kinds :=
  Kinds.fill W (items.map fun p => if p.1 == "adu>emerge" then (p.1, .nonreplication) else p)

/-- The other attacks that were hard to call: the three too-small attacks (Ebell 2024) read as
re-identifications, "the result was really a trivial effect", and not as `method`. -/
def ksMcid : Kinds :=
  Kinds.fill W (items.map fun p => if p.1.startsWith "mcid>" then (p.1, .reidentify) else p)

/-! ## The kind table is clean -/

theorem kinds_clean :
    checks W ks = [] ∧ checks Wm (ksOf Wm) = [] ∧ checks W03 (ksOf W03) = [] ∧ checks WL (ksOf WL) = []
      ∧ checks WK (ksOf WK) = [] ∧ checks WK2 (ksOf WK2) = [] ∧ checks Wans (ksOf Wans) = []
      ∧ checks Wsplit (ksOf Wsplit) = [] ∧ checks WlateL (ksOf WlateL) = [] ∧ checks Wdian (ksOf Wdian) = []
      ∧ checks WE (ksOf WE) = [] ∧ checks WnoReport (ksOf WnoReport) = [] ∧ checks Wpang (ksOf Wpang) = []
      ∧ checks W ksAdu = [] ∧ checks W ksMcid = [] := by
  decide +kernel

/-- What the checker notes. In `W`: two notice statements hold a second item (the 2022 news report,
the 2022 expression of concern), which S3 leaves as entered. In the pang world nothing more: the
failed-trials statement has no refuting item, so the S2 guard has nothing to stop. -/
theorem kind_notes :
    kindNotes W ks =
      ["the kind table names attack pang>ackley, which is not in this world",
        "attack notice>lesne06: S3 weighs pmid 38914864 as the notice; the other supporting items of lesne06Unreliable keep their kinds",
        "attack notice>amar17: S3 weighs pmid 41433422 as the notice; the other supporting items of amar17Unreliable keep their kinds"]
      ∧ kindNotes Wpang (ksOf Wpang) =
          ["attack notice>lesne06: S3 weighs pmid 38914864 as the notice; the other supporting items of lesne06Unreliable keep their kinds",
            "attack notice>amar17: S3 weighs pmid 41433422 as the notice; the other supporting items of amar17Unreliable keep their kinds"] := by
  decide +kernel

/-! ## Baseline: program 11 exactly -/

/-- With every switch off the evaluator gives program 11's numbers, verdicts, timelines, attack
strengths and item weights, for every world, kind table, year and statement. So every theorem of
`Stress/Attack/Amyloid.lean` holds for `Rules.baseline` as it stands, and the first entry of every
list below is program 11's `observed_attack`. -/
theorem baseline_is_program11 (w : World) (k : Kinds) :
    (∀ y s, Rules.baseline.numsAt w k y s = w.numsAt y s)
      ∧ (∀ y s, Rules.baseline.verdictAt w k y s = w.verdictAt y s)
      ∧ (∀ s ys, Rules.baseline.timeline w k s ys = w.timeline s ys)
      ∧ (∀ y, Rules.baseline.strengths w k y = w.strengths y)
      ∧ (∀ y s, Rules.baseline.itemTable w k y s = w.itemTable y s)
      ∧ (∀ n y s, Rules.baseline.opinionAtN w k n y s = w.opinionAtN n y s) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, opinionAtN_baseline w k⟩
  · intro y s; simp [Rules.numsAt, World.numsAt, opinionAt_baseline]
  · intro y s; simp [Rules.verdictAt, World.verdictAt, opinionAt_baseline]
  · intro s ys; simp [Rules.timeline, World.timeline, Rules.verdictAt, World.verdictAt, opinionAt_baseline]
  · intro y; simp [Rules.strengths, World.strengths, state_baseline]
  · intro y s; simp [Rules.itemTable, World.itemTable, state_baseline]

/-- The leave-one-out table of program 11 is the baseline one. -/
theorem baseline_looFlips (y : Nat) (s : Statement) : looFlipsR Rules.baseline y s = looFlips y s := by
  simp [looFlipsR, looFlips, Rules.verdictAt, World.verdictAt, opinionAt_baseline]

/-! ## S2 does nothing in this study, proved -/

/-- No attack of `W` is a re-identification or a failed replication. -/
theorem no_refuting_kind : ∀ a ∈ W.attacks, refutingKind ks a = false := by decide

/-- S2 on or off, every opinion in `W` is the same: at every depth, in every year, for every
statement, whatever the other three switches. -/
theorem s2_inert_W (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN W ks n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN W ks n y s :=
  Rules.s2_inert r W ks no_refuting_kind (by decide +kernel) n y s

/-- The same for every sub-world of `W`: `only ids`, `without ids`, and any other selection of its
attacks. -/
theorem s2_inert_sub (p : Attack → Bool) (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN { W with attacks := W.attacks.filter p } ks n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN
          { W with attacks := W.attacks.filter p } ks n y s := by
  refine Rules.s2_inert r _ ks (fun a ha => no_refuting_kind a (List.mem_of_mem_filter ha)) ?_ n y s
  have h : contradictsOnce W = true := by decide +kernel
  simp only [contradictsOnce, decide_eq_true_eq] at h ⊢
  exact ((List.filter_sublist.filter _).map _).nodup h

/-- The same for the variant worlds that add an attack: the cycle (AM-17), program 03's statement
(AM-10), the hypothesis with Lesné 2006 on it (AM-09), and the review's variants. Not the pang
world. -/
theorem s2_inert_variants (r : Rules) (n y : Nat) (s : Statement) :
    ∀ w ∈ [Wm, W03, WL, WK, WK2, Wans, Wsplit, WlateL, Wdian, WE, WnoReport],
      ({ r with refuteOnReidentify := true } : Rules).opinionAtN w (ksOf w) n y s
        = ({ r with refuteOnReidentify := false } : Rules).opinionAtN w (ksOf w) n y s := by
  intro w hw
  have h : ∀ w ∈ [Wm, W03, WL, WK, WK2, Wans, Wsplit, WlateL, Wdian, WE, WnoReport],
      (w.attacks.all fun a => !refutingKind (ksOf w) a) = true ∧ contradictsOnce w = true := by
    decide +kernel
  exact Rules.s2_inert r w (ksOf w)
    (fun a ha => by simpa using List.all_eq_true.mp (h w hw).1 a ha) (h w hw).2 n y s

/-! ## What holds under every setting -/

/-- Never above: no setting lifts a claim above what its own papers give, in any year. -/
theorem never_above (r : Rules) (y : Nat) :
    (r.opinionAt W ks y cascade).belief ≤ (cascade.opinionAt y).belief
      ∧ (r.opinionAt W ks y star56).belief ≤ (star56.opinionAt y).belief
      ∧ (r.opinionAt W ks y lowering).belief ≤ (lowering.opinionAt y).belief :=
  ⟨r.opinionAt_belief_le W ks y cascade (by decide +kernel),
    r.opinionAt_belief_le W ks y star56 (by decide +kernel),
    r.opinionAt_belief_le W ks y lowering (by decide +kernel)⟩

/-- `W` has no cycle, so under every setting no verdict depends on the number of rounds. -/
theorem no_flip (r : Rules) (y : Nat) : r.flipsAt W ks y = [] :=
  r.flipsAt_of_layered W ks (by decide +kernel) y _ _ _ (by decide)

/-- Each of the seven replies is a defence in the proved sense under every setting: adding it never
lowers belief in the hypothesis and never raises disbelief in it, in any year, at any depth. -/
theorem replies_never_lower_cascade (r : Rules) (n y : Nat) :
    ∀ id ∈ ["preclin>dissoc", "defence>reject", "late>trials", "removal>trialsC", "success>trialsC",
        "removal>trialsL", "reply>cochrane"],
      (r.opinionAtN (without [id]) ks n y cascade).belief
          ≤ (r.opinionAtN ((without [id]).add (atk id)) ks n y cascade).belief
        ∧ (r.opinionAtN ((without [id]).add (atk id)) ks n y cascade).disbelief
          ≤ (r.opinionAtN (without [id]) ks n y cascade).disbelief := by
  intro id hid
  have h : ∀ id ∈ ["preclin>dissoc", "defence>reject", "late>trials", "removal>trialsC", "success>trialsC",
      "removal>trialsL", "reply>cochrane"], (without [id]).defends (atk id) cascade = true := by decide +kernel
  exact r.reinstate_of_defends _ ks _ _ (h id hid) n y

/-- No attack touches the oligomer claim before 2012, under every setting. -/
theorem star56_untouched_before_2012 (r : Rules) (y : Nat) (h : y < 2012) :
    r.opinionAt W ks y star56 = star56.opinionAt y :=
  r.opinionAt_before W ks y star56 fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ W.attacks, a.aimsAt star56 = true → ∀ e ∈ a.stmt.evidence, 2012 ≤ e.year)
        a ha hs e he)

/-! ## The three claims by year (baseline, S1, S3, S4, all on) -/

/-- The hypothesis. Baseline, S3 and S4: program 11's line, verdict for verdict: never refuted,
`unsupported` today. S1: `unsupported` in 2012 (the baseline has `established`), `contested` from
2013 to 2020, REFUTED in 2021, `unsupported` from 2022. All on: `unsupported` in 2013, `contested`
from 2014 to 2020, REFUTED in 2021, `contested` from 2022. -/
theorem cascade_timelines :
    each (fun r => r.timeline W ks cascade yrs) =
      [[(1991, .unsupported), (1992, .contested), (1995, .unsupported), (1996, .unsupported),
         (2006, .unsupported), (2007, .unsupported), (2008, .contested), (2011, .unsupported),
         (2012, .established), (2013, .established), (2014, .unsupported), (2015, .contested),
         (2016, .unsupported), (2017, .unsupported), (2018, .unsupported), (2019, .unsupported),
         (2020, .unsupported), (2021, .contested), (2022, .unsupported), (2023, .unsupported),
         (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(1991, .unsupported), (1992, .contested), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .contested), (2011, .unsupported),
          (2012, .unsupported), (2013, .contested), (2014, .contested), (2015, .contested),
          (2016, .contested), (2017, .contested), (2018, .contested), (2019, .contested),
          (2020, .contested), (2021, .refuted), (2022, .unsupported), (2023, .unsupported),
          (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(1991, .unsupported), (1992, .contested), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .contested), (2011, .unsupported),
          (2012, .established), (2013, .established), (2014, .unsupported), (2015, .contested),
          (2016, .unsupported), (2017, .unsupported), (2018, .unsupported), (2019, .unsupported),
          (2020, .unsupported), (2021, .contested), (2022, .unsupported), (2023, .unsupported),
          (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(1991, .unsupported), (1992, .contested), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .contested), (2011, .unsupported),
          (2012, .established), (2013, .established), (2014, .unsupported), (2015, .contested),
          (2016, .unsupported), (2017, .unsupported), (2018, .unsupported), (2019, .unsupported),
          (2020, .unsupported), (2021, .contested), (2022, .unsupported), (2023, .unsupported),
          (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(1991, .unsupported), (1992, .contested), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .contested), (2011, .unsupported),
          (2012, .established), (2013, .unsupported), (2014, .contested), (2015, .contested),
          (2016, .contested), (2017, .contested), (2018, .contested), (2019, .contested),
          (2020, .contested), (2021, .refuted), (2022, .contested), (2023, .contested),
          (2024, .contested), (2025, .contested), (2026, .contested)]] := by
  decide_each [each, pinned, Rules.timeline, yrs]

/-- Lowering amyloid. Refuted from 2013 to 2021 under every setting. In 2022 the baseline reads
`contested`, S1 `refuted`, all on `unsupported`. `contested` from 2023 under every setting. -/
theorem lowering_timelines :
    each (fun r => r.timeline W ks lowering yrs) =
      [[(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
         (2006, .unsupported), (2007, .unsupported), (2008, .unsupported), (2011, .unsupported),
         (2012, .unsupported), (2013, .refuted), (2014, .refuted), (2015, .refuted), (2016, .refuted),
         (2017, .refuted), (2018, .refuted), (2019, .refuted), (2020, .refuted), (2021, .refuted),
         (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested),
         (2026, .contested)],
        [(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .unsupported), (2011, .unsupported),
          (2012, .unsupported), (2013, .refuted), (2014, .refuted), (2015, .refuted), (2016, .refuted),
          (2017, .refuted), (2018, .refuted), (2019, .refuted), (2020, .refuted), (2021, .refuted),
          (2022, .refuted), (2023, .contested), (2024, .contested), (2025, .contested),
          (2026, .contested)],
        [(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .unsupported), (2011, .unsupported),
          (2012, .unsupported), (2013, .refuted), (2014, .refuted), (2015, .refuted), (2016, .refuted),
          (2017, .refuted), (2018, .refuted), (2019, .refuted), (2020, .refuted), (2021, .refuted),
          (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested),
          (2026, .contested)],
        [(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .unsupported), (2011, .unsupported),
          (2012, .unsupported), (2013, .refuted), (2014, .refuted), (2015, .refuted), (2016, .refuted),
          (2017, .refuted), (2018, .refuted), (2019, .refuted), (2020, .refuted), (2021, .refuted),
          (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested),
          (2026, .contested)],
        [(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
          (2006, .unsupported), (2007, .unsupported), (2008, .unsupported), (2011, .unsupported),
          (2012, .unsupported), (2013, .refuted), (2014, .refuted), (2015, .refuted), (2016, .refuted),
          (2017, .refuted), (2018, .refuted), (2019, .refuted), (2020, .refuted), (2021, .refuted),
          (2022, .unsupported), (2023, .contested), (2024, .contested), (2025, .contested),
          (2026, .contested)]] := by
  decide_each [each, pinned, Rules.timeline, yrs]

/-! ## The cases -/

/-- AM-01. The hypothesis in 2026; `contested` is expected. Baseline `unsupported` (0.787, 0.106).
S1 `unsupported` from the other side, (0.237, 0.731), 0.013 short of `contested`. S4 `unsupported`
(0.759, 0.137). All on `contested` (88/283, 183/283). -/
theorem am01 :
    each (fun r => vn r W ks 2026 cascade) =
      [(.unsupported, (4806952522255114 / 6106937393856379, 644491345839204 / 6106937393856379)),
        (.unsupported, (555446995510 / 2347851193353, 1716661425728 / 2347851193353)),
        (.unsupported, (4806952522255114 / 6106937393856379, 644491345839204 / 6106937393856379)),
        (.unsupported, (443674 / 584539, 80364 / 584539)), (.contested, (88 / 283, 183 / 283))] := by
  decide +kernel

/-- AM-02. The hypothesis in 2006; `established` is expected. (19/25, 3/25) under every setting: one
un-answered objection, nothing for a switch to act on. -/
theorem am02 :
    each (fun r => vn r W ks 2006 cascade) =
      [(.unsupported, (19 / 25, 3 / 25)), (.unsupported, (19 / 25, 3 / 25)),
        (.unsupported, (19 / 25, 3 / 25)), (.unsupported, (19 / 25, 3 / 25)),
        (.unsupported, (19 / 25, 3 / 25))] := by
  decide +kernel

/-- AM-03. The plaques objection and its reply, alone: belief in 2007, 2008, 2012, 2013, and the
objection's strength in 2008, 2012, 2013. The direction is right under every setting. S1 gives back
less (2/3, 1/2, 2/5 where the baseline has 2/3, 1/3, 2/9). All on, the reply equals the objection in
2013 and cancels it: belief is exactly the un-attacked 22/25. -/
theorem am03 :
    each (fun r => [2007, 2008, 2012, 2013].map fun y => (r.numsAt wPlaques ks y cascade).1) =
      [[19 / 25, 19 / 28, 44 / 53, 154 / 181], [19 / 25, 19 / 28, 11 / 14, 22 / 27],
        [19 / 25, 19 / 28, 44 / 53, 154 / 181], [19 / 25, 19 / 28, 44 / 53, 154 / 181],
        [19 / 25, 19 / 28, 11 / 13, 22 / 25]]
      ∧ each (fun r => [2008, 2012, 2013].map fun y => strengthIn r wPlaques ks y "dissoc>cascade") =
          [[2 / 3, 1 / 3, 2 / 9], [2 / 3, 1 / 2, 2 / 5], [2 / 3, 1 / 3, 2 / 9], [2 / 3, 1 / 3, 2 / 9],
            [2 / 3, 1 / 4, 0]] := by
  decide +kernel

/-- AM-04. The hypothesis in 2020; `contested`, not `refuted`, is expected. Baseline `unsupported`.
S1 `contested` (110/397, 272/397). All on `contested` (44/111, 61/111). -/
theorem am04 :
    each (fun r => vn r W ks 2020 cascade) =
      [(.unsupported, (9779 / 12919, 3613 / 25838)), (.contested, (110 / 397, 272 / 397)),
        (.unsupported, (9779 / 12919, 3613 / 25838)), (.unsupported, (9779 / 12919, 3613 / 25838)),
        (.contested, (44 / 111, 61 / 111))] := by
  decide +kernel

/-- AM-04, the two sub-worlds: the trial contradiction alone, and with the one 2011 reply, in 2013,
2014, 2018, 2020. Alone it refutes by 2020 under every setting (a reply rule cannot change it). With
the reply the baseline reads `established` in all four years; S1 and all on read `contested` from
2014. -/
theorem am04_one_reply :
    each (fun r => r.timeline wTrials ks cascade [2013, 2014, 2018, 2020]) =
      [[(2013, .contested), (2014, .contested), (2018, .unsupported), (2020, .refuted)],
        [(2013, .contested), (2014, .contested), (2018, .unsupported), (2020, .refuted)],
        [(2013, .contested), (2014, .contested), (2018, .unsupported), (2020, .refuted)],
        [(2013, .contested), (2014, .contested), (2018, .unsupported), (2020, .refuted)],
        [(2013, .contested), (2014, .contested), (2018, .unsupported), (2020, .refuted)]]
      ∧ each (fun r => r.timeline wTrialsLate ks cascade [2013, 2014, 2018, 2020]) =
          [[(2013, .established), (2014, .established), (2018, .established), (2020, .established)],
            [(2013, .unsupported), (2014, .contested), (2018, .contested), (2020, .contested)],
            [(2013, .established), (2014, .established), (2018, .established), (2020, .established)],
            [(2013, .established), (2014, .established), (2018, .established), (2020, .established)],
            [(2013, .unsupported), (2014, .contested), (2018, .contested), (2020, .contested)]] := by
  decide +kernel

/-- AM-05. Three links, 2020 and 2021, and the three strengths in 2021. The direction is right
under every setting. Under S1 and all on the hypothesis reads REFUTED in 2021 in this sub-world:
the preclinical trials cancel the reply (all on: to exactly 0) and the trial attack is back at
nearly full strength. -/
theorem am05 :
    each (fun r => [2020, 2021].map fun y => vn r wThree ks y cascade) =
      [[(.established, (2794 / 3419, 244 / 3419)), (.contested, (1738 / 5253, 3278 / 5253))],
        [(.contested, (110 / 369, 244 / 369)), (.refuted, (166 / 1191, 11026 / 13101))],
        [(.established, (2794 / 3419, 244 / 3419)), (.contested, (1738 / 5253, 3278 / 5253))],
        [(.established, (2794 / 3419, 244 / 3419)), (.contested, (1738 / 5253, 3278 / 5253))],
        [(.contested, (176 / 435, 47 / 87)), (.refuted, (11 / 87, 149 / 174))]]
      ∧ each (fun r => r.strengths wThree ks 2021) =
          [[("trials>cascade", 3278 / 3515), ("late>trials", 9 / 185), ("early>late", 34 / 37)],
            [("trials>cascade", 11026 / 11275), ("late>trials", 9 / 83), ("early>late", 34 / 37)],
            [("trials>cascade", 3278 / 3515), ("late>trials", 9 / 185), ("early>late", 34 / 37)],
            [("trials>cascade", 3278 / 3515), ("late>trials", 9 / 185), ("early>late", 34 / 37)],
            [("trials>cascade", 149 / 152), ("late>trials", 0), ("early>late", 34 / 37)]] := by
  decide +kernel

/-- AM-05, the full world in 2021: belief in the hypothesis with the preclinical trials' answer and
without it. Lower with it under every setting. -/
theorem am05_full_world :
    each (fun r => (beliefIn r W 2021 cascade, beliefIn r (without ["early>late"]) 2021 cascade)) =
      [(7995449 / 16266449, 3805802 / 4986467), (459140 / 3202167, 13255 / 53079),
        (7995449 / 16266449, 3805802 / 4986467), (6083 / 18978, 1694 / 2239), (176 / 1401, 88 / 249)] := by
  decide +kernel

/-- AM-06. The oligomer claim in 2021; not `established` is expected. `established` (68/83, 9/83)
under every setting: no notice exists yet and no reply. -/
theorem am06 :
    each (fun r => vn r W ks 2021 star56) =
      [(.established, (68 / 83, 9 / 83)), (.established, (68 / 83, 9 / 83)),
        (.established, (68 / 83, 9 / 83)), (.established, (68 / 83, 9 / 83)),
        (.established, (68 / 83, 9 / 83))] := by
  decide +kernel

/-- AM-07. The oligomer claim from 2021 to 2026. S3 lowers 2024, 2025 and 2026 a little and changes
no verdict: still `established` in 2024 and 2025, the two years after the retraction, `unsupported`
in 2026. -/
theorem am07 :
    each (fun r => r.timeline W ks star56 [2021, 2022, 2023, 2024, 2025, 2026]) =
      [[(2021, .established), (2022, .unsupported), (2023, .unsupported), (2024, .established),
         (2025, .established), (2026, .unsupported)],
        [(2021, .established), (2022, .unsupported), (2023, .unsupported), (2024, .established),
          (2025, .established), (2026, .unsupported)],
        [(2021, .established), (2022, .unsupported), (2023, .unsupported), (2024, .established),
          (2025, .established), (2026, .unsupported)],
        [(2021, .established), (2022, .unsupported), (2023, .unsupported), (2024, .established),
          (2025, .established), (2026, .unsupported)],
        [(2021, .established), (2022, .unsupported), (2023, .unsupported), (2024, .established),
          (2025, .established), (2026, .unsupported)]]
      ∧ each (fun r => [2021, 2024, 2025, 2026].map fun y => r.numsAt W ks y star56) =
          [[(68 / 83, 9 / 83), (745 / 919, 522 / 4595), (3667 / 4537, 522 / 4537),
             (125201 / 162611, 22446 / 162611)],
            [(68 / 83, 9 / 83), (745 / 919, 522 / 4595), (3667 / 4537, 522 / 4537),
              (125201 / 162611, 22446 / 162611)],
            [(68 / 83, 9 / 83), (21185 / 26189, 15012 / 130945),
              (103531427 / 128576447, 15027012 / 128576447),
              (267023261177 / 350448222797, 50054976972 / 350448222797)],
            [(68 / 83, 9 / 83), (745 / 919, 522 / 4595), (3667 / 4537, 522 / 4537),
              (125201 / 162611, 22446 / 162611)],
            [(68 / 83, 9 / 83), (21185 / 26189, 15012 / 130945),
              (103531427 / 128576447, 15027012 / 128576447),
              (267023261177 / 350448222797, 50054976972 / 350448222797)]] := by
  decide +kernel

/-- AM-08. Lesné 2006 by year: 2021, 2022, 2023, 2024, 2026. With S3: 7/10, then 7/25 while only
the news report is out, then 7/10015 from the retraction (7/65 without S3). And every item of the
oligomer claim in 2026: with S3 the three retracted papers are at 7/10015, 7/10000 and 1/2003. -/
theorem am08 :
    each (fun r => [2021, 2022, 2023, 2024, 2026].map fun y => weightIn r W ks y star56 16541076) =
      [[some (7 / 10), some (7 / 25), some (7 / 25), some (7 / 65), some (7 / 65)],
        [some (7 / 10), some (7 / 25), some (7 / 25), some (7 / 65), some (7 / 65)],
        [some (7 / 10), some (7 / 25), some (7 / 25), some (7 / 10015), some (7 / 10015)],
        [some (7 / 10), some (7 / 25), some (7 / 25), some (7 / 65), some (7 / 65)],
        [some (7 / 10), some (7 / 25), some (7 / 25), some (7 / 10015), some (7 / 10015)]]
      ∧ each (fun r => (r.itemTable W ks 2026 star56).map (·.2.2.1)) =
          [[7 / 65, 7 / 10, 7 / 10, 7 / 50, 1 / 2, 1 / 13, 7 / 10],
            [7 / 65, 7 / 10, 7 / 10, 7 / 50, 1 / 2, 1 / 13, 7 / 10],
            [7 / 10015, 7 / 10, 7 / 10, 7 / 10000, 1 / 2, 1 / 2003, 7 / 10],
            [7 / 65, 7 / 10, 7 / 10, 7 / 50, 1 / 2, 1 / 13, 7 / 10],
            [7 / 10015, 7 / 10, 7 / 10, 7 / 10000, 1 / 2, 1 / 2003, 7 / 10]] := by
  decide +kernel

/-- The numbers the notices should leave alone: the hypothesis in 2024 and 2026, `lowering` in 2026. -/
def unmoved (r : Rules) (w : World) : List (ℚ × ℚ) × (ℚ × ℚ) :=
  ([2024, 2026].map fun y => r.numsAt w ks y cascade, r.numsAt w ks 2026 lowering)

/-- AM-09. Taking the three notices out of the world changes nothing for the hypothesis (2024,
2026) or for `lowering` (2026), under every setting. -/
theorem am09 :
    each (fun r => unmoved r noNotices) = each (fun r => unmoved r W) := by
  decide +kernel

/-- AM-09. If Lesné 2006 is entered on the hypothesis as well: 2021, 2022, 2024. With S3 the
retraction takes it to 73399/83407 (0.88001), against 22/25 (0.88) without the paper. -/
theorem am09_on_broad_claim :
    each (fun r => [2021, 2022, 2024].map fun y => (r.numsAt WL (ksOf WL) y cascadeL).1) =
      [[29 / 32, 139 / 157, 1297 / 1471], [29 / 32, 139 / 157, 1297 / 1471],
        [29 / 32, 139 / 157, 73399 / 83407], [29 / 32, 139 / 157, 1297 / 1471],
        [29 / 32, 139 / 157, 73399 / 83407]] := by
  decide +kernel

/-- AM-10. Program 03's statement in 2022, 2023 and 2025. `contested` in 2023 and 2025 under every
setting. With S3 2025 is (76735/158467, 71724/158467) = (0.4842, 0.4526); program 03's end year
gives (46/95, 43/95) = (0.4842, 0.4526). -/
theorem am10 :
    each (fun r => [2022, 2023, 2025].map fun y => vn r W03 (ksOf W03) y p03) =
      [[(.unsupported, (43 / 190, 129 / 190)), (.contested, (145 / 292, 129 / 292)),
         (.contested, (1355 / 2776, 1247 / 2776))],
        [(.unsupported, (43 / 190, 129 / 190)), (.contested, (145 / 292, 129 / 292)),
          (.contested, (1355 / 2776, 1247 / 2776))],
        [(.unsupported, (43 / 190, 129 / 190)), (.contested, (145 / 292, 129 / 292)),
          (.contested, (76735 / 158467, 71724 / 158467))],
        [(.unsupported, (43 / 190, 129 / 190)), (.contested, (145 / 292, 129 / 292)),
          (.contested, (1355 / 2776, 1247 / 2776))],
        [(.unsupported, (43 / 190, 129 / 190)), (.contested, (145 / 292, 129 / 292)),
          (.contested, (76735 / 158467, 71724 / 158467))]] := by
  decide +kernel

/-- AM-11. `lowering` in 2021; not `refuted` is expected. `refuted` (17/203, 183/203) under every
setting: the trial contradiction has no reply before 2022. -/
theorem am11 :
    each (fun r => vn r W ks 2021 lowering) =
      [(.refuted, (17 / 203, 183 / 203)), (.refuted, (17 / 203, 183 / 203)),
        (.refuted, (17 / 203, 183 / 203)), (.refuted, (17 / 203, 183 / 203)),
        (.refuted, (17 / 203, 183 / 203))] := by
  decide +kernel

/-- AM-12. `lowering` in 2026; `contested` is expected and is what every setting gives. Under S1
by 0.009: belief 0.259 against a floor of 1/4. -/
theorem am12 :
    each (fun r => vn r W ks 2026 lowering) =
      [(.contested, (3772662740 / 8517923301, 1496936161 / 2839307767)),
        (.contested, (100336775 / 387272097, 62259551 / 86060466)),
        (.contested, (3772662740 / 8517923301, 1496936161 / 2839307767)),
        (.contested, (3772662740 / 8517923301, 1496936161 / 2839307767)),
        (.contested, (321077680 / 1033002111, 230089645 / 344334037))] := by
  decide +kernel

/-- AM-13, AM-15. The items of `lowering` in 2022 and in 2026, effective weights. The same under
every setting: every attack on them is an un-answered undercut of kind `method`. The too-small
attacks still take lecanemab to 391/11725, as if the trial had shown nothing. -/
theorem am13_am15 :
    each (fun r => (r.itemTable W ks 2022 lowering).map (·.2.2.1)) =
      [[17 / 20, 17 / 50], [17 / 20, 17 / 50], [17 / 20, 17 / 50], [17 / 20, 17 / 50], [17 / 20, 17 / 50]]
      ∧ each (fun r => (r.itemTable W ks 2026 lowering).map (·.2.2.1)) =
          [[17 / 20, 391 / 11725, 391 / 11725, 391 / 4690, 9 / 10],
            [17 / 20, 391 / 11725, 391 / 11725, 391 / 4690, 9 / 10],
            [17 / 20, 391 / 11725, 391 / 11725, 391 / 4690, 9 / 10],
            [17 / 20, 391 / 11725, 391 / 11725, 391 / 4690, 9 / 10],
            [17 / 20, 391 / 11725, 391 / 11725, 391 / 4690, 9 / 10]] := by
  decide +kernel

/-- AM-14. The replies to the Cochrane review: the too-small attack's strength without and with
them, and belief in `lowering` without and with them. Right direction, close to nil, under every
setting. -/
theorem am14 :
    each (fun r => [noCochraneReply, W].map fun w => strengthIn r w ks 2026 "mcid>clarity") =
      [[18 / 19, 423 / 469], [18 / 19, 423 / 469], [18 / 19, 423 / 469], [18 / 19, 423 / 469],
        [18 / 19, 423 / 469]]
      ∧ each (fun r => decide (beliefIn r noCochraneReply 2026 lowering < beliefIn r W 2026 lowering)) =
          [true, true, true, true, true] := by
  decide +kernel

/-- AM-16. The strength with which `lowering` answers the trial argument against the hypothesis in
2021, 2023 and 2026. Baseline: its belief. S4: belief minus disbelief, 0 in 2021 and 2026. All on: 0
in all three years, because `lowering` has more against it than for it. -/
theorem am16_strength :
    each (fun r => [2021, 2023, 2026].map fun y => strengthIn r W ks y "success>trialsC") =
      [[17 / 203, 22090 / 41373, 3772662740 / 8517923301],
        [17 / 203, 1175 / 3507, 100336775 / 387272097],
        [17 / 203, 22090 / 41373, 3772662740 / 8517923301], [0, 3841 / 41373, 0], [0, 0, 0]] := by
  decide +kernel

/-- AM-16. Belief in the hypothesis without that reply and with it, in 2023 and in 2026. All on the
two are equal in both years: the positive trials do not bear on the hypothesis at all. -/
theorem am16_with_and_without :
    each (fun r => [2023, 2026].map fun y => (beliefIn r noSuccess y cascade, beliefIn r W y cascade)) =
      [[(443674 / 584539, 24374014742 / 30788180537),
         (443674 / 584539, 4806952522255114 / 6106937393856379)],
        [(3410 / 15723, 1187890 / 4852917), (3410 / 15723, 555446995510 / 2347851193353)],
        [(443674 / 584539, 24374014742 / 30788180537),
          (443674 / 584539, 4806952522255114 / 6106937393856379)],
        [(443674 / 584539, 4850628167 / 6333110312), (443674 / 584539, 443674 / 584539)],
        [(88 / 283, 88 / 283), (88 / 283, 88 / 283)]] := by
  decide +kernel

/-- AM-16. With the four too-small attacks left out, 2026: the reply's strength and belief in the
hypothesis. All on, the reply is still 0 and the hypothesis is still 88/283. -/
theorem am16_too_small_left_out :
    each (fun r => (strengthIn r noTooSmall ks 2026 "success>trialsC", beliefIn r noTooSmall 2026 cascade)) =
      [(82250 / 140099, 324005066 / 407980351), (4375 / 11371, 10120 / 40311),
        (82250 / 140099, 324005066 / 407980351), (27503 / 140099, 66715341 / 86317676), (0, 88 / 283)] := by
  decide +kernel

/-- AM-17. The cycle. `lowering` in 2026 at depths 3, 4, 5, 6, 23 and 24: `contested` at each,
under every setting. -/
theorem am17_depths :
    each (fun r => [3, 4, 5, 6, 23, 24].map fun n => (r.opinionAtN Wm (ksOf Wm) n 2026 lowering).verdict) =
      [[.contested, .contested, .contested, .contested, .contested, .contested],
        [.contested, .contested, .contested, .contested, .contested, .contested],
        [.contested, .contested, .contested, .contested, .contested, .contested],
        [.contested, .contested, .contested, .contested, .contested, .contested],
        [.contested, .contested, .contested, .contested, .contested, .contested]] := by
  decide_each [each, pinned]

/-- AM-17. No verdict of the cyclic world changes with one more round, under any setting (2026). -/
theorem am17_no_flip :
    each (fun r => r.flipsAt Wm (ksOf Wm) 2026) = [[], [], [], [], []] := by
  decide_each [each, pinned]

/-- AM-17. Under S4 and all on the rounds have stopped changing by the default depth: `lowering`
has more against it than for it, so its contradiction of the failed trials has strength 0 and the
cycle is dead. Under the other settings they have not stopped; the bounds below close them in. -/
theorem am17_settled :
    each (fun r => r.settledAt Wm (ksOf Wm) 2026) = [false, false, false, true, true] := by
  decide_each [each, pinned]

/-- Are the two bounds less than 1/1000 apart and both between 1/4 and 4/5? -/
def bracketClosed (b : ℚ × ℚ) : Bool := decide (b.2 - b.1 < 1 / 1000 ∧ 1 / 4 < b.1 ∧ b.2 < 4 / 5)

/-- AM-17. The proved bounds on belief in `lowering` after 6 and 7 rounds are less than 1/1000
apart under every setting (S1: 0.2744 to 0.2754; the others less than 1/100000), and both ends are
between 1/4 and 4/5. -/
theorem am17_bracket :
    each (fun r => bracketClosed (r.bracketAt Wm (ksOf Wm) 2026 lowering 3)) =
      [true, true, true, true, true] := by
  decide +kernel

/-- Every depth from 6 on lies inside that bracket, under every setting (the general theorem). -/
theorem am17_between (r : Rules) (m : Nat) (hm : 6 ≤ m) :
    (r.opinionAtN Wm (ksOf Wm) 7 2026 lowering).belief ≤ (r.opinionAtN Wm (ksOf Wm) m 2026 lowering).belief
      ∧ (r.opinionAtN Wm (ksOf Wm) m 2026 lowering).belief
        ≤ (r.opinionAtN Wm (ksOf Wm) 6 2026 lowering).belief :=
  r.opinionAtN_between Wm (ksOf Wm) (by decide +kernel) 2026 (by decide +kernel) 3 m hm

/-- AM-17. The hypothesis in the cyclic world, 2026. Under S1 it reads `contested` (W: `unsupported`):
the positive trials' contradiction weakens the failed trials a little. -/
theorem am17_cascade :
    each (fun r => r.verdictAt Wm (ksOf Wm) 2026 cascade) =
      [.unsupported, .contested, .unsupported, .unsupported, .contested] := by
  decide +kernel

/-- AM-18. Leave each attack out in turn, the hypothesis in 2026. Baseline: six attacks (program
11's `leave_one_out_cascade`). S1: three. S4: five. All on: two, and they are the trial
contradiction (without it `established`) and the 2022 review's reply to it (without it `refuted`). -/
theorem am18_cascade :
    each (fun r => looFlipsR r 2026 cascade) =
      [[("dissoc>cascade", .established), ("reject>cascade", .established),
         ("defence>reject", .contested), ("trials>cascade", .established), ("early>late", .established),
         ("early>lowering", .established)],
        [("early>late", .contested), ("removal>trialsC", .refuted), ("trials>lowering", .contested)],
        [("dissoc>cascade", .established), ("reject>cascade", .established),
          ("defence>reject", .contested), ("trials>cascade", .established),
          ("early>late", .established), ("early>lowering", .established)],
        [("preclin>dissoc", .contested), ("defence>reject", .contested),
          ("trials>cascade", .established), ("removal>trialsC", .contested),
          ("early>lowering", .established)],
        [("trials>cascade", .established), ("removal>trialsC", .refuted)]] := by
  decide_each [each, pinned]

/-- AM-18. The same for `lowering`. Without the 2022 review: `refuted`, under every setting. -/
theorem am18_lowering :
    each (fun r => looFlipsR r 2026 lowering) =
      [[("removal>trialsL", .refuted), ("early>lowering", .established)],
        [("removal>trialsL", .refuted)],
        [("removal>trialsL", .refuted), ("early>lowering", .established)],
        [("removal>trialsL", .refuted), ("early>lowering", .established)],
        [("removal>trialsL", .refuted)]] := by
  decide_each [each, pinned]

/-- AM-18. The same for the oligomer claim: the same three attacks under every setting. -/
theorem am18_star56 :
    each (fun r => looFlipsR r 2026 star56) =
      [[("notice>lesne06", .established), ("notice>reed11", .established), ("zoo>star56", .established)],
        [("notice>lesne06", .established), ("notice>reed11", .established),
          ("zoo>star56", .established)],
        [("notice>lesne06", .established), ("notice>reed11", .established),
          ("zoo>star56", .established)],
        [("notice>lesne06", .established), ("notice>reed11", .established),
          ("zoo>star56", .established)],
        [("notice>lesne06", .established), ("notice>reed11", .established),
          ("zoo>star56", .established)]] := by
  decide +kernel

/-- AM-19. No decay: every item of the hypothesis has its full weight in 2026, under every
setting. -/
theorem am19 :
    each (fun r => (r.itemTable W ks 2026 cascade).all fun row => decide (row.2.1 = row.2.2.1)) =
      [true, true, true, true, true] := by
  decide +kernel

/-- AM-20. The trial attack in 2020 without and with the one 2011 review, and the share of its
weight as evidence (`s / (1 - s)`) that the review removes. Baseline 125/127 (98.4 percent). S1 3/5
(60 percent). All on 741/976 (75.9 percent). Still most of it. -/
theorem am20 :
    each (fun r => [wTrials, wTrialsLate].map fun w => strengthIn r w ks 2020 "trials>cascade") =
      [[122 / 125, 244 / 625], [122 / 125, 244 / 259], [122 / 125, 244 / 625], [122 / 125, 244 / 625],
        [122 / 125, 235 / 259]]
      ∧ each (fun r => shareRemoved r wTrials wTrialsLate 2020 "trials>cascade") =
          [125 / 127, 3 / 5, 125 / 127, 125 / 127, 741 / 976] := by
  decide +kernel

/-! ## Looking for harm -/

/-- One reply still decides two verdicts. The 2022 plaque-removal review (one narrative review,
weight 3/5) answers eleven trial papers. The trial attack on `lowering` in 2026, as evidence
against: without the review, with it, and the share removed. Baseline 61 to 61/94: 98.9 percent.
S1 61 to 122/5: 60 percent. All on 61 to 119/8: 75.6 percent. Without it `lowering` and (S1, all on)
the hypothesis read `refuted` (`am18_lowering`, `am18_cascade`). -/
theorem one_review_still_decides :
    each (fun r => [noReview, W].map fun w => countAgainst (strengthIn r w ks 2026 "trials>lowering")) =
      [[61, 61 / 94], [61, 122 / 5], [61, 61 / 94], [61, 61 / 94], [61, 119 / 8]]
      ∧ each (fun r => shareRemoved r noReview W 2026 "trials>lowering") =
          [93 / 94, 3 / 5, 93 / 94, 93 / 94, 369 / 488] := by
  decide +kernel

/-- Every attack's strength in 2026 under S1 and under all on. With all on three attacks are at
exactly 0: the plaques objection (its reply equals it), the too-late reply (three trials against one
review) and the positive trials' reply (`lowering` has more against than for). -/
theorem strengths_2026 :
    Rules.s1.strengths W ks 2026 =
      [("dissoc>cascade", 2 / 5), ("preclin>dissoc", 2 / 3), ("reject>cascade", 6 / 11),
        ("defence>reject", 3 / 5), ("trials>cascade", 105018327852 / 110067845993), ("late>trials", 1 / 13),
        ("early>late", 17 / 18), ("removal>trialsC", 3 / 5), ("success>trialsC", 100336775 / 387272097),
        ("trials>lowering", 122 / 127), ("removal>trialsL", 3 / 5), ("early>lowering", 17 / 18),
        ("adu>emerge", 3 / 5), ("kepp>clarity", 3 / 5), ("mcid>clarity", 423 / 469),
        ("mcid>trailblazer", 423 / 469), ("mcid>emerge", 423 / 469), ("reply>cochrane", 9 / 11),
        ("notice>lesne06", 11 / 13), ("notice>amar17", 11 / 13), ("notice>reed11", 4 / 5),
        ("zoo>star56", 3 / 5)]
      ∧ Rules.all.strengths W ks 2026 =
          [("dissoc>cascade", 0), ("preclin>dissoc", 2 / 3), ("reject>cascade", 3 / 11),
            ("defence>reject", 3 / 5), ("trials>cascade", 119 / 127), ("late>trials", 0),
            ("early>late", 17 / 18), ("removal>trialsC", 3 / 5), ("success>trialsC", 0),
            ("trials>lowering", 119 / 127), ("removal>trialsL", 3 / 5), ("early>lowering", 17 / 18),
            ("adu>emerge", 3 / 5), ("kepp>clarity", 3 / 5), ("mcid>clarity", 423 / 469),
            ("mcid>trailblazer", 423 / 469), ("mcid>emerge", 423 / 469), ("reply>cochrane", 9 / 11),
            ("notice>lesne06", 2001 / 2003), ("notice>amar17", 2001 / 2003),
            ("notice>reed11", 999 / 1000), ("zoo>star56", 3 / 5)] := by
  decide +kernel

/-! ## Program 11's review variants under the settings -/

/-- The variants program 11's review pinned, in 2026, under baseline, S1, S3, S4, all on.

* `WK`, the missing 2023 critical review added: the hypothesis.
* `WK2`, a second 2023 review beside it: the hypothesis. Baseline `contested`; S1 `unsupported`.
* `Wans`, the plaque-removal review also answering the three preclinical trials: `lowering`, then
  the hypothesis. Baseline `established` and `established`. All on `contested` and `contested`: one
  more reply no longer flips either verdict.
* `Wsplit`, only the A4 trial answered: `lowering`, then the hypothesis.
* `Wdian`, DIAN-TU counted with the other failed trials: the hypothesis. -/
theorem review_variants :
    each (fun r => vn r WK (ksOf WK) 2026 cascade) =
      [(.unsupported, (9613905044510228 / 14180355364998941, 3255463268964591 / 14180355364998941)),
        (.unsupported, (1110893991020 / 4922930703051, 3660551167801 / 4922930703051)),
        (.unsupported, (9613905044510228 / 14180355364998941, 3255463268964591 / 14180355364998941)),
        (.contested, (887348 / 1350581, 342231 / 1350581)), (.contested, (88 / 301, 201 / 301))]
      ∧ each (fun r => vn r WK2 (ksOf WK2) 2026 cascade) =
          [(.contested, (2403476261127557 / 4036708985571281, 2610971923125387 / 8073417971142562)),
            (.unsupported, (277723497755 / 1287539754849, 1943889742073 / 2575079509698)),
            (.contested, (2403476261127557 / 4036708985571281, 2610971923125387 / 8073417971142562)),
            (.contested, (221837 / 383021, 261867 / 766042)), (.contested, (8 / 29, 219 / 319))]
      ∧ each (fun r => vn r Wans (ksOf Wans) 2026 lowering) =
          [(.established, (52817278360 / 60854174313, 1491522287 / 20284724771)),
            (.contested, (28667650 / 90927201, 140760724 / 212163469)),
            (.established, (52817278360 / 60854174313, 1491522287 / 20284724771)),
            (.established, (52817278360 / 60854174313, 1491522287 / 20284724771)),
            (.contested, (160538840 / 374386863, 67673425 / 124795621))]
      ∧ each (fun r => vn r Wans (ksOf Wans) 2026 cascade) =
          [(.established, (41388214808647322 / 51361944554530667, 4329882271976892 / 51361944554530667)),
            (.unsupported, (250146366910 / 1031540725773, 747283490648 / 1031540725773)),
            (.established, (41388214808647322 / 51361944554530667, 4329882271976892 / 51361944554530667)),
            (.established, (20084613228486268 / 25012111785599623, 2188687662319773 / 25012111785599623)),
            (.contested, (88 / 283, 183 / 283))]
      ∧ each (fun r => r.verdictAt Wsplit (ksOf Wsplit) 2026 lowering) =
          [.contested, .contested, .contested, .contested, .contested]
      ∧ each (fun r => r.verdictAt Wsplit (ksOf Wsplit) 2026 cascade) =
          [.unsupported, .unsupported, .unsupported, .unsupported, .contested]
      ∧ each (fun r => r.verdictAt Wdian (ksOf Wdian) 2026 cascade) =
          [.unsupported, .unsupported, .unsupported, .unsupported, .contested] := by
  decide +kernel

/-- AM-11's variant: the 2011 too-late reply also put on the edge against `lowering`, 2020 and 2021.
In the baseline that made `lowering` `unsupported`, not `refuted`. Under S1 and all on it is
`refuted` in both years all the same: one review no longer holds off seven trial papers. -/
theorem too_late_on_lowering_variant :
    each (fun r => r.timeline WlateL (ksOf WlateL) lowering [2020, 2021]) =
      [[(2020, .unsupported), (2021, .unsupported)], [(2020, .refuted), (2021, .refuted)],
        [(2020, .unsupported), (2021, .unsupported)], [(2020, .unsupported), (2021, .unsupported)],
        [(2020, .refuted), (2021, .refuted)]] := by
  decide +kernel

/-- AM-07's variants: the 2024 commentary as one more paper against the oligomer claim (`WE`), and
the world without the 2022 news report (`WnoReport`), 2024 to 2026. S3 changes no verdict in
either. -/
theorem star56_variants :
    each (fun r => r.timeline WE (ksOf WE) star56 [2024, 2025, 2026]) =
      [[(2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(2024, .unsupported), (2025, .unsupported), (2026, .unsupported)],
        [(2024, .unsupported), (2025, .unsupported), (2026, .unsupported)]]
      ∧ each (fun r => r.timeline WnoReport (ksOf WnoReport) star56 [2022, 2024, 2025, 2026]) =
          [[(2022, .established), (2024, .established), (2025, .established), (2026, .unsupported)],
            [(2022, .established), (2024, .established), (2025, .established), (2026, .unsupported)],
            [(2022, .established), (2024, .established), (2025, .established), (2026, .unsupported)],
            [(2022, .established), (2024, .established), (2025, .established), (2026, .unsupported)],
            [(2022, .established), (2024, .established), (2025, .established), (2026, .unsupported)]] := by
  decide +kernel

/-- The one failed replication of the study, in the pang world, under all six settings (baseline,
S1, S2, S3, S4, all on), 2026: the failed-trials statement, `lowering`, the hypothesis.

Under S2 Pang 2023 counts once against the failed-trials statement, which goes from (4741/4832, 0)
to (4741/5651, 819/5651). That is a re-run of ONE of its eleven papers counted against all of them.
Under S2 alone no verdict changes. With all on the hypothesis goes back from `contested` to
`unsupported`, (0.692, 0.214): the trial attack is read as belief minus disbelief and falls from
119/127 (0.937) to 7571/11575 (0.654). Under S1 alone the same variant moves the hypothesis the other
way, from `unsupported` to `contested` (0.264, 0.700), with no help from S2: the undercut of the
meta-analysis is enough. Pang 2023 is also a supporting item of `lowering`, so it acts in three
places. The last list is the strength of the trial attack on the hypothesis. -/
theorem pang_under_the_switches :
    each6 (fun r => vn r Wpang (ksOf Wpang) 2026 noBenefit) =
      [(.established, (4741 / 4832, 0)), (.established, (4741 / 4832, 0)),
        (.established, (4741 / 5651, 819 / 5651)), (.established, (4741 / 4832, 0)),
        (.established, (4741 / 4832, 0)), (.established, (4741 / 5651, 819 / 5651))]
      ∧ each6 (fun r => vn r Wpang (ksOf Wpang) 2026 lowering) =
          [(.contested, (42078376670 / 94996288083, 116853056416 / 221658005527)),
            (.contested, (194269075 / 703173231, 5178370481 / 7344253746)),
            (.contested, (53817779345 / 120987714063, 296520585917 / 564609332294)),
            (.contested, (42078376670 / 94996288083, 116853056416 / 221658005527)),
            (.contested, (42078376670 / 94996288083, 116853056416 / 221658005527)),
            (.contested, (160699378840 / 376287962331, 68250002581 / 125429320777))]
      ∧ each6 (fun r => vn r Wpang (ksOf Wpang) 2026 cascade) =
          [(.unsupported,
             (4181257708168655422 / 5311482820180777267, 560053606352759742 / 5311482820180777267)),
            (.contested, (22656706242170 / 85799497263201, 60053240169826 / 85799497263201)),
            (.unsupported,
              (3237271788389706221 / 4091005457160900506, 824575031617923237 / 8182010914321801012)),
            (.unsupported,
              (4181257708168655422 / 5311482820180777267, 560053606352759742 / 5311482820180777267)),
            (.unsupported, (34636294 / 45620359, 6260934 / 45620359)),
            (.unsupported, (176176 / 254635, 10887 / 50927))]
      ∧ each6 (fun r => strengthIn r Wpang (ksOf Wpang) 2026 "trials>cascade") =
          [7275630722261957 / 34426654801279200, 3619071905394 / 3825041962141,
            9235127154443102 / 51277617912750975, 7275630722261957 / 34426654801279200, 137489 / 362400,
            7571 / 11575] := by
  decide +kernel

/-- What S2 counts against the failed-trials statement in the pang world: one row, the Pang
statement at 9/10. The S2 guard does not fire (the statement has no refuting item). -/
theorem pang_counters :
    Rules.s2.countersAt Wpang (ksOf Wpang) 2026 noBenefit =
      [("ackleyErrors", (["pang>ackley"], 9 / 10))] := by
  decide +kernel

/-- The attack that was hard to call, read the other way: Knopman 2021 as a failed replication of
the aducanumab paper. Under S2 it then counts once against `lowering`, from 2022. `lowering` in 2022,
2023, 2026 and the hypothesis in 2026, under S2 alone and under all on. No verdict differs from the
`method` reading. -/
theorem adu_as_nonreplication :
    [Rules.s2, Rules.all].map (fun r => [2022, 2023, 2026].map fun y => vn r W ksAdu y lowering) =
      [[(.contested, (69768 / 233195, 152141 / 233195)), (.contested, (11045 / 21462, 1650 / 3577)),
         (.contested, (1886331370 / 4449800709, 270693700 / 494422301))],
        [(.unsupported, (1632 / 8837, 6941 / 8837)), (.contested, (376 / 981, 979 / 1635)),
          (.contested, (5837776 / 19372461, 240917393 / 355161785))]]
      ∧ [Rules.s2, Rules.all].map (fun r => vn r W ksAdu 2026 cascade) =
          [(.unsupported, (2488146589568486 / 3165021569344721, 337582263016896 / 3165021569344721)),
            (.contested, (88 / 283, 183 / 283))]
      ∧ Rules.s2.countersAt W ksAdu 2026 lowering =
          [("noBenefit", (["trials>lowering"], 61 / 155)),
            ("earlyAlsoFails", (["early>lowering"], 17 / 18)), ("aduNotShown", (["adu>emerge"], 3 / 5))] := by
  decide +kernel

/-- The three too-small attacks read as re-identifications. Under S2 the too-small statement then
counts once against `lowering`, at the strength of its strongest attack. `lowering` and the hypothesis
in 2026 under S2 alone and under all on, and what S2 counts. No verdict differs from the `method`
reading, but the paper's own abstract reports a small real benefit, so this reading counts a paper
against a claim it supports. -/
theorem too_small_as_reidentify :
    [Rules.s2, Rules.all].map (fun r => vn r W ksMcid 2026 lowering) =
      [(.contested, (619794593 / 1783777503, 26184201601 / 41621475070)),
        (.contested, (7384786640 / 28339185957, 6818774303 / 9446395319))]
      ∧ [Rules.s2, Rules.all].map (fun r => r.verdictAt W ksMcid 2026 cascade) = [.unsupported, .contested]
      ∧ Rules.s2.countersAt W ksMcid 2026 lowering =
          [("noBenefit", (["trials>lowering"], 61 / 155)),
            ("earlyAlsoFails", (["early>lowering"], 17 / 18)),
            ("belowMCID", (["mcid>clarity", "mcid>trailblazer", "mcid>emerge"], 423 / 469))] := by
  decide +kernel

/-! ## The end year, re-run on this record

Program 11's three end-year marks for this study (AM-01, AM-08, AM-10) were copied from program 03,
which ran its own seven-paper statement. Here the end year is run on this study's statements, with
program 03's date: Lesné 2006 stops counting from 2024 (`w_R11a`, `w_R11b` in `Stress/Rivals.lean`).
An end year drops an item from that year on; it is today's core otherwise, so it is run on program
11's best curation for today's core (`cascadeT`, `star56T`) and on program 03's statement `p03`. -/

/-- The end-year emulation of program 03: drop each listed paper from its year on. -/
def dropFrom (drops : List (Nat × Nat)) (y : Nat) (s : Statement) : Statement :=
  { s with evidence := s.evidence.filter fun e => !drops.any fun d => d.1 == e.pmid && decide (d.2 ≤ y) }

/-- Program 03's date. -/
def dates03 : List (Nat × Nat) := [(16541076, 2024)]
/-- The same rule with the years of all three retraction notices. Not program 03's; for comparison. -/
def datesNotices : List (Nat × Nat) := [(16541076, 2024), (28487416, 2025), (20031278, 2026)]

/-- Verdict, belief and disbelief of today's core with the end years applied. -/
def endYear (drops : List (Nat × Nat)) (s : Statement) (y : Nat) : Derivation.Verdict × ℚ × ℚ :=
  (((dropFrom drops y s).opinionAt y).verdict, nums (dropFrom drops y s) y)

/-- The weight of a paper with the end years applied: empty once it is dropped. -/
def endYearWeight (drops : List (Nat × Nat)) (s : Statement) (pmid y : Nat) : List ℚ :=
  (((dropFrom drops y s).asOf y).evidence.filter (·.pmid == pmid)).map (·.opinion.belief)

/-- AM-10, re-run on the same statement: 2023 (60/109, 43/109), 2025 (46/95, 43/95), both
`contested`. Program 03's numbers. -/
theorem end_year_am10 :
    [2023, 2025].map (endYear dates03 p03) =
      [(.contested, (60 / 109, 43 / 109)), (.contested, (46 / 95, 43 / 95))] := by
  decide +kernel

/-- AM-08, re-run on this record: Lesné 2006 as an item of the oligomer claim in 2021, 2022, 2023,
2024, 2026. Full weight to 2023, gone from 2024. The end year cannot make it count for less in 2022
and 2023, which the case asks for. -/
theorem end_year_am08 :
    [2021, 2022, 2023, 2024, 2026].map (endYearWeight dates03 star56T 16541076) =
      [[7 / 10], [7 / 10], [7 / 10], [], []] := by
  decide +kernel

/-- AM-01, re-run on this record: no item of the hypothesis has an end year (the dates drop no
paper from it), so the end year is today's core: `contested` (65/101, 30/101) in 2026 on program
11's best curation. -/
theorem end_year_am01 :
    (dropFrom dates03 2026 cascadeT).evidence.map (·.pmid) = cascadeT.evidence.map (·.pmid)
      ∧ (dropFrom datesNotices 2026 cascadeT).evidence.map (·.pmid) = cascadeT.evidence.map (·.pmid)
      ∧ endYear dates03 cascadeT 2026 = (.contested, (65 / 101, 30 / 101)) := by
  decide +kernel

/-- Not a program 11 end-year row, for comparison with AM-07: the oligomer claim with the end year,
2021, 2022, 2024, 2025, 2026. With program 03's one date it is `established` in every year, 2026
included: Liu 2024 replaces Lesné 2006 one for one. With the years of all three notices it is
`established` to 2025 and `unsupported` in 2026 at (16/21, 1/7), which is what the attacks give with
S3 (0.762, 0.143). -/
theorem end_year_star56 :
    [2021, 2022, 2024, 2025, 2026].map (endYear dates03 star56T) =
      [(.established, (68 / 83, 9 / 83)), (.established, (68 / 83, 9 / 83)),
        (.established, (68 / 83, 9 / 83)), (.established, (68 / 83, 9 / 83)),
        (.established, (68 / 83, 9 / 83))]
      ∧ [2021, 2022, 2024, 2025, 2026].map (endYear datesNotices star56T) =
          [(.established, (68 / 83, 9 / 83)), (.established, (68 / 83, 9 / 83)),
            (.established, (68 / 83, 9 / 83)), (.established, (62 / 77, 9 / 77)),
            (.unsupported, (16 / 21, 1 / 7))] := by
  decide +kernel

/-! ## Review, 2026-11-19 (a second reader, who did not write this file)

Every kind in `attack_kinds.tsv` was read again from the attacking paper's Europe PMC record. None
changed. What is pinned here is how much rests on the kinds that were hard to call. A flip between
`method` and a refuting kind can act only where S2 is on, so the three settings with S2 on are
compared: S2 alone, S1+S2+S3 (strength read as belief; not one of the six settings of this grid), and
all on. -/

/-- The item kinds with these attacks read as re-identifications. -/
def ksRe (ids : List String) : Kinds :=
  Kinds.fill W (items.map fun p => if ids.contains p.1 then (p.1, .reidentify) else p)

/-- The pang world with Pang 2023 read as a method objection, not as a failed replication. -/
def ksPangMethod : Kinds :=
  Kinds.fill Wpang (items.map fun p => if p.1 == "pang>ackley" then (p.1, .method) else p)

/-- The three too-small attacks (Ebell 2024). -/
def tooSmall : List String := ["mcid>clarity", "mcid>trailblazer", "mcid>emerge"]

/-- The verdicts that differ between two kind tables, over the three claims, 2020 to 2026 (no
doubtful attack has a paper before 2021), under the three settings with S2 on: setting, claim, year,
verdict with the first table, verdict with the second. 63 verdicts are compared, as one `filterMap`
over the grid so that `decide_each` checks each pair on its own (C16-d). -/
def kindDiffs (w : World) (k0 k1 : Kinds) :
    List (String × String × Nat × Derivation.Verdict × Derivation.Verdict) :=
  ([("S2", Rules.s2), ("S1+S2+S3", Rules.allBelief), ("all", Rules.all)].flatMap fun c =>
    [cascade, lowering, star56].flatMap fun s =>
      [2020, 2021, 2022, 2023, 2024, 2025, 2026].map fun y => (c, s, y)).filterMap fun (c, s, y) =>
    let a := c.2.verdictAt w k0 y s
    let b := c.2.verdictAt w k1 y s
    if a = b then none else some (c.1, s.id, y, a, b)

/-- Doubtful kinds flipped: one paper at a time, then the three papers of `W` together, then the one
of the pang world. The verdicts that change, of 63 each.

* Knopman 2021 on the aducanumab paper as a refuting kind: none changes.
* Kepp 2023 on the lecanemab paper as a refuting kind (its bias argument read as "the benefit was
  really unblinding"): none changes.
* The three too-small attacks as re-identifications: none under S2 alone or all on. Three under
  S1+S2+S3: `lowering` goes from `contested` to `unsupported` in 2024, 2025 and 2026.
* All three doubtful papers at once: six. `lowering` is `unsupported` in 2024 to 2026 with all on as
  well, which would turn AM-12 from PASS to SILENT under all on.
* Pang 2023 in the pang world as `method`, not `nonreplication`: four. With all on the hypothesis is
  `contested` from 2023 to 2026, as in `W`. So the loss of the all-on `contested`
  (`pang_under_the_switches`) is S2 acting on that one kind, not the undercut. -/
theorem review_kind_flips :
    [kindDiffs W ks (ksRe ["adu>emerge"]), kindDiffs W ks (ksRe ["kepp>clarity"]),
        kindDiffs W ks (ksRe tooSmall), kindDiffs W ks (ksRe ("adu>emerge" :: "kepp>clarity" :: tooSmall)),
        kindDiffs Wpang (ksOf Wpang) ksPangMethod] =
      [[], [],
        [("S1+S2+S3", "lowering", 2024, .contested, .unsupported),
          ("S1+S2+S3", "lowering", 2025, .contested, .unsupported),
          ("S1+S2+S3", "lowering", 2026, .contested, .unsupported)],
        [("S1+S2+S3", "lowering", 2024, .contested, .unsupported),
          ("S1+S2+S3", "lowering", 2025, .contested, .unsupported),
          ("S1+S2+S3", "lowering", 2026, .contested, .unsupported),
          ("all", "lowering", 2024, .contested, .unsupported),
          ("all", "lowering", 2025, .contested, .unsupported),
          ("all", "lowering", 2026, .contested, .unsupported)],
        [("all", "cascade", 2023, .unsupported, .contested), ("all", "cascade", 2024, .unsupported, .contested),
          ("all", "cascade", 2025, .unsupported, .contested), ("all", "cascade", 2026, .unsupported, .contested)]] := by
  decide_each [kindDiffs, List.flatMap_cons, List.flatMap_nil, List.cons_append, List.nil_append, List.append_nil]

/-- The flipped kind tables pass the same checks as the main one. -/
theorem review_kinds_clean :
    checks W (ksRe ["adu>emerge"]) = [] ∧ checks W (ksRe ["kepp>clarity"]) = []
      ∧ checks W (ksRe tooSmall) = [] ∧ checks W (ksRe ("adu>emerge" :: "kepp>clarity" :: tooSmall)) = []
      ∧ checks Wpang ksPangMethod = [] := by
  decide +kernel

/-- The numbers behind the flips, 2026. `lowering` under S1+S2+S3 is `contested` by 0.009 (belief
0.259 against a floor of 1/4), so one more paper counted against it tips it: 0.223 with the too-small
attacks as re-identifications. With all on: 0.311 as entered, 0.261 with the too-small attacks
flipped, 0.248 with all three papers flipped. The hypothesis in the pang world with all on: (0.692,
0.214) with Pang 2023 as a failed replication, (0.343, 0.610) as a method objection. -/
theorem review_kind_flip_numbers :
    [ks, ksRe tooSmall].map (fun k => Rules.allBelief.numsAt W k 2026 lowering) =
        [(100336775 / 387272097, 62259551 / 86060466), (9230983300 / 41354204679, 3500069541 / 4594911631)]
      ∧ [ks, ksRe tooSmall, ksRe ("adu>emerge" :: "kepp>clarity" :: tooSmall)].map
          (fun k => Rules.all.numsAt W k 2026 lowering) =
        [(321077680 / 1033002111, 230089645 / 344334037), (7384786640 / 28339185957, 6818774303 / 9446395319),
          (7384786640 / 29833415181, 2438950237 / 3314823909)]
      ∧ [ksOf Wpang, ksPangMethod].map (fun k => Rules.all.numsAt Wpang k 2026 cascade) =
        [(176176 / 254635, 10887 / 50927), (8008 / 23323, 14223 / 23323)] := by
  decide +kernel

/-- Double count, checked directly for the one attack S2 acts on. Pang 2023 is not a refuting item of
the failed-trials statement, which has none, so by the rule's own test S2 does not count it twice
there. The same paper is a supporting item of `lowering`, which the failed-trials statement
contradicts: under S2 one paper supports `lowering` and also weakens the statement attacking it. -/
theorem review_pang_roles :
    recordedAgainst noBenefit (.undercut "pang>ackley" ackleyErrors "noBenefit" 33632704) = []
      ∧ (noBenefit.evidence.filter (·.polarity == .refutes)).map (·.pmid) = []
      ∧ (lowering.evidence.filter (·.pmid == 36043526)).map (·.polarity) = [.supports] := by
  decide +kernel

/-! ## Tables (`#eval`), read by `scripts/stress/attack2_amyloid.py` -/

/-- Three decimals, rounded. -/
def d3 (q : ℚ) : String :=
  let n := (q * 1000 + 1 / 2).floor.toNat
  let f := toString (n % 1000)
  s!"{n / 1000}." ++ "".pushn '0' (3 - f.length) ++ f

def frac (q : ℚ) : String := if q.den = 1 then toString q.num else s!"{q.num}/{q.den}"
/-- A number: exact when the fraction is short, three decimals otherwise. -/
def num (q : ℚ) : String :=
  if q.den = 1 then frac q else if q.den < 100000 then s!"{frac q} ({d3 q})" else d3 q
def pair (p : ℚ × ℚ) : String :=
  s!"{d3 p.1} for, {d3 p.2} against" ++
    (if p.1.den < 100000 ∧ p.2.den < 100000 then s!" ({frac p.1}, {frac p.2})" else "")
def sv (v : Derivation.Verdict) : String := showVerdict v
def vnS (r : Rules) (w : World) (k : Kinds) (y : Nat) (s : Statement) : String :=
  s!"{sv (r.verdictAt w k y s)}: {pair (r.numsAt w k y s)}"
def flipsS (l : List (String × Derivation.Verdict)) : String :=
  if l.isEmpty then "none" else s!"{l.length} ({", ".intercalate (l.map fun p => s!"{p.1} gives {sv p.2}")})"
def pct (q : ℚ) : String := s!"{d3 (q * 100)}"

/-- What each case shows under a setting, in words and numbers. One line per case. -/
def observed (r : Rules) : List (String × String) :=
  let kWm := ksOf Wm
  [("AM-01", s!"2026 {vnS r W ks 2026 cascade}"),
    ("AM-02", s!"2006 {vnS r W ks 2006 cascade}"),
    ("AM-03", s!"objection and reply alone, belief in 2007, 2008, 2012, 2013: " ++
      ", ".intercalate ([2007, 2008, 2012, 2013].map fun y => d3 (r.numsAt wPlaques ks y cascade).1) ++
      "; the objection's strength in 2008, 2012, 2013: " ++
      ", ".intercalate ([2008, 2012, 2013].map fun y => num (strengthIn r wPlaques ks y "dissoc>cascade")) ++
      "; own evidence gives 0.880"),
    ("AM-04", s!"2020 {vnS r W ks 2020 cascade}. The trial contradiction alone in 2020: " ++
      s!"{vnS r wTrials ks 2020 cascade}. With the one 2011 reply: {vnS r wTrialsLate ks 2020 cascade}"),
    ("AM-05", s!"three attacks alone: 2020 {vnS r wThree ks 2020 cascade}; " ++
      s!"2021 {vnS r wThree ks 2021 cascade}; " ++
      s!"in 2021 the reply is cut to {num (strengthIn r wThree ks 2021 "late>trials")} " ++
      "and the trial attack is at " ++
      s!"{num (strengthIn r wThree ks 2021 "trials>cascade")}. Full world 2021, belief: " ++
      s!"{d3 (r.numsAt W ks 2021 cascade).1} with the preclinical answer, " ++
      s!"{d3 (r.numsAt (without ["early>late"]) ks 2021 cascade).1} without"),
    ("AM-06", s!"2021 {vnS r W ks 2021 star56}"),
    ("AM-07", s!"2026 {vnS r W ks 2026 star56}; belief in 2021 {d3 (r.numsAt W ks 2021 star56).1}. " ++
      s!"2024 {vnS r W ks 2024 star56}; 2025 {vnS r W ks 2025 star56}"),
    ("AM-08", "Lesné 2006 weighs, in 2021, 2022, 2023, 2024, 2026: " ++
      ", ".intercalate ([2021, 2022, 2023, 2024, 2026].map fun y =>
        ((weightIn r W ks y star56 16541076).map frac).getD "?")),
    ("AM-09", "the hypothesis (2024, 2026) and 'lowering' (2026) are the same with and without " ++
      "the three notices: " ++
      s!"{decide (unmoved r noNotices = unmoved r W)}. " ++
      "With Lesné 2006 entered on the hypothesis as well, belief in 2021, 2022, 2024: " ++
      ", ".intercalate ([2021, 2022, 2024].map fun y => num (r.numsAt WL (ksOf WL) y cascadeL).1)),
    ("AM-10", s!"2023 {vnS r W03 (ksOf W03) 2023 p03}; 2025 {vnS r W03 (ksOf W03) 2025 p03}"),
    ("AM-11", s!"2021 {vnS r W ks 2021 lowering}"),
    ("AM-12", s!"2026 {vnS r W ks 2026 lowering}"),
    ("AM-13", "cannot be stated. The too-small attacks leave lecanemab at " ++
      s!"{((weightIn r W ks 2026 lowering 36449413).map num).getD "?"} and donanemab at " ++
      s!"{((weightIn r W ks 2026 lowering 37459141).map num).getD "?"} (17/20 un-attacked)"),
    ("AM-14", "the too-small attack on lecanemab: " ++
      s!"{num (strengthIn r noCochraneReply ks 2026 "mcid>clarity")} without the replies, " ++
      s!"{num (strengthIn r W ks 2026 "mcid>clarity")} with them; belief in 'lowering' " ++
      s!"{(beliefIn r noCochraneReply 2026 lowering).toDecimal 4} without, " ++
      s!"{(beliefIn r W 2026 lowering).toDecimal 4} with"),
    ("AM-15", "the aducanumab paper weighs, in 2022, 2023, 2026: " ++
      ", ".intercalate ([2022, 2023, 2026].map fun y => ((weightIn r W ks y lowering 35542991).map num).getD "?") ++
      " (17/20 un-attacked)"),
    ("AM-16", "'lowering' answers the trial argument with strength " ++
      ", ".intercalate ([2021, 2023, 2026].map fun y => d3 (strengthIn r W ks y "success>trialsC")) ++
      " in 2021, 2023, 2026. Belief in the hypothesis without and with that reply: 2023 " ++
      s!"{d3 (beliefIn r noSuccess 2023 cascade)}, {d3 (beliefIn r W 2023 cascade)}; 2026 " ++
      s!"{d3 (beliefIn r noSuccess 2026 cascade)}, {d3 (beliefIn r W 2026 cascade)}. " ++
      "With the four too-small attacks left out, 2026: reply " ++
      s!"{d3 (strengthIn r noTooSmall ks 2026 "success>trialsC")}, hypothesis {d3 (beliefIn r noTooSmall 2026 cascade)}"),
    ("AM-17", "'lowering' in 2026 at depths 3, 4, 5, 6, 23, 24: " ++
      ", ".intercalate ([3, 4, 5, 6, 23, 24].map fun n => sv (r.opinionAtN Wm kWm n 2026 lowering).verdict) ++
      s!". Verdicts that change with one more round: {(r.flipsAt Wm kWm 2026).length}. " ++
      s!"Bounds on belief after 7 and 6 rounds: {(r.bracketAt Wm kWm 2026 lowering 3).1.toDecimal 6} to " ++
      s!"{(r.bracketAt Wm kWm 2026 lowering 3).2.toDecimal 6}. " ++
      s!"The hypothesis in that world: {sv (r.verdictAt Wm kWm 2026 cascade)}"),
    ("AM-18", "left out one at a time, the 2026 verdict changes: hypothesis " ++
      s!"{flipsS (looFlipsR r 2026 cascade)}; " ++
      s!"'lowering' {flipsS (looFlipsR r 2026 lowering)}; Abeta*56 {flipsS (looFlipsR r 2026 star56)}"),
    ("AM-19", "every item of the hypothesis at full weight in 2026: " ++
      s!"{(r.itemTable W ks 2026 cascade).all fun row => decide (row.2.1 = row.2.2.1)}"),
    ("AM-20", "the trial attack in 2020: " ++
      s!"{num (strengthIn r wTrials ks 2020 "trials>cascade")} without the review, " ++
      s!"{num (strengthIn r wTrialsLate ks 2020 "trials>cascade")} with it. As evidence against: " ++
      s!"{d3 (countAgainst (strengthIn r wTrials ks 2020 "trials>cascade"))} down to " ++
      s!"{d3 (countAgainst (strengthIn r wTrialsLate ks 2020 "trials>cascade"))}, " ++
      s!"{pct (shareRemoved r wTrials wTrialsLate 2020 "trials>cascade")} " ++
      "percent removed. The hypothesis in that sub-world: " ++
      s!"{sv (r.verdictAt wTrials ks 2020 cascade)} without the review, " ++
      s!"{sv (r.verdictAt wTrialsLate ks 2020 cascade)} with it")]

-- One line per case and setting: GRID, case id, setting, what was observed.
#eval IO.println ("\n".intercalate (grid.flatMap fun c =>
  (observed c.2).map fun o => s!"GRID\t{o.1}\t{c.1}\t{o.2}"))

-- The three claims by year under each setting.
#eval IO.println ("\n".intercalate (grid.flatMap fun c =>
  [("cascade", cascade), ("lowering", lowering), ("star56", star56)].map fun s =>
    s!"YEARS\t{s.1}\t{c.1}\t" ++ " ".intercalate (yrs.map fun y => s!"{y}:{sv (c.2.verdictAt W ks y s.2)}")))

end BioLean.Stress.Attack2.Amyloid
