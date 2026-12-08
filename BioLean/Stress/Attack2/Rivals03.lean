import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Rivals03

/-!
# Program 11b, case study `rivals03`: program 11's worlds under four rule switches

Program 11 (`BioLean/Stress/Attack/Rivals03.lean`) redid program 03's withdrawals as sourced
attacks. Its statements, worlds, papers and years are imported here and not changed. This file
re-reads them with the rules prototype (`BioLean/Proto/AttackRules.lean`) under six settings:
baseline (program 11 as built), S1 (a reply adds), S2 (a re-identification or a failed replication
also counts against the claim), S3 (a retraction notice weighs 999/1000), S4 (strength is belief
minus disbelief) and all four on.

Written by hand. Nothing here is imported by `BioLean.lean`; check it with
`lake env lean BioLean/Stress/Attack2/Rivals03.lean`. Data: `data/stress/11b/rivals03/`, written by
`scripts/stress/attack2_rivals03.py`. The kinds (`attack_kinds.tsv`) and the predicted marks
(`predicted.tsv`) were written before anything here was run.

**The kinds** (`kinds`). Seven attacks are aimed at an item and need a kind from the curator:

| attack | kind | why |
|---|---|---|
| `thiokinase>boyer62`, `thiokinase>peter63` | reidentify | the bound phosphohistidine is another enzyme's |
| `spallanzani>needham48` | nonreplication | he repeated Needham's experiments and the broths did not teem (hard to call: also a method attack) |
| `retraction>lesne06` | retraction, notice PMID 38914864 | a retraction notice by record type |
| `cajal88>golgi73` (probe) | reidentify | Golgi's network was contiguity (hard to call) |
| `doubt>marshall84` (probe) | method | a question with no data (hard to call) |
| `x` (synthetic probe) | reidentify | "the 1960 result was an artefact" (hard to call) |

**Result.** 13 cases. PASS, FAIL, SILENT, INEXPRESSIBLE:

| setting | marks | what moved |
|---|---|---|
| baseline | 5, 0, 8, 0 | program 11, reproduced on every case (`baseline_reproduces_program_11`) |
| S1 | 5, 0, 8, 0 | nothing: no scored world holds a reply with weight |
| S2 | 7, 0, 6, 0 | R08c and R08c-cycle pass |
| S3 | 5, 0, 8, 0 | no mark; Lesne 2006 keeps 7/10000 instead of 7/50 |
| S4 | 5, 0, 8, 0 | no mark; the cycle world settles exactly |
| all on | 7, 0, 6, 0 | as S2 |

No baseline PASS is lost under any of the sixteen combinations (`sixteen_*`).

**What S2 does here** is exactly a second entry of one paper. Mitchell 1964 entered by hand as a
refuting item of the intermediate, beside its attack, gives under the BASELINE the numbers S2 gives
on the once-entered record (`S2_is_one_paper_entered_twice`); the S2 guard then adds nothing more.

**The S2 pass is as thin as the baseline's miss** (0.811 against 0.789; the line is 0.800):
* it needs the kind: read as a method attack nothing moves (`R08c_S2_as_method`);
* one weight step down for Mitchell 1964 loses it, 0.784 (`R08c_S2_kind_step`);
* with Peter et al. 1963 entered, the second report program 03 left out, it is lost again: 15/19
  (`R08c_S2_with_peter63`).

**R09 cannot pass in 1877 under any rule about attacks**: biogenesis has two in-vitro papers by
then, 2/3, and no attack on its rival can lift it (`R09_1877_cannot_pass`).

**Harm found, in probes only.** With S1 and S4 together a single reply as heavy as the attack
cancels it outright. Needham's 1769 reply, if given the weight of an experiment, puts 1877 back to
"contested", today's wrong verdict (`R09Reply_six`). Under S1 alone the same reply does less than
in program 11 and the 2013 pass survives, exactly on the line.

**The `correct` column of R08c** says the 1964 paper "should add no disbelief of its own". S2 breaks
that clause by design. R08c is marked on its verdicts; read strictly on that clause it would be
FAIL under S2 and all-on. The column is not edited.

**Review (second reader, 2026-11-14).** Every kind was derived again from the Europe PMC records.
No kind changed. No mark changed. Five theorems were added, none was altered:
* `sixteen_rest`: the two scored readings the sixteen-combination theorems left out (R08c in 1964,
  R08d in 1997) keep their verdicts under all sixteen;
* `R08cCycle1_S2_rounds_3_to_24` and `R08cCycle1_S2_margin`: under S2 alone the cyclic world keeps
  its verdicts from round 3 to round 24, and the disbelief in the intermediate stays between 0.81
  and 0.82 from round 5 (it closes on 0.8122). Still pinned, not proved for every depth;
* `R08cCycle1_S2_as_method`: the cyclic world also loses its pass when the kind is `method`;
* `S2_gives_back_program_03_two_sided_record`: program 03's first record of R08c held Mitchell 1964
  as a refuting item of the intermediate and passes 1974 under today's core with no attack at all.
  The "each paper once" rule took that item out; S2 puts its weight back. So the S2 gain is not a
  double count on the record scored here, and it is not new information either.

The kind that decides both gains (`thiokinase>boyer62` = reidentify) holds up: the title of the
1964 paper says it, and Fuhs and Hunter 2017 (PMID 28129587, full text read again at review) says
the 1962 enzyme "was subsequently revealed to be succinyl-CoA synthetase". Read as `method` six
verdicts in four grid rows go back to the baseline. No other kind in the study moves a verdict in
a scored world.

Every theorem pins what the prototype does now, not what it should do.
-/

namespace BioLean.Stress.Attack2.Rivals03
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules BioLean.Stress.Rivals
open BioLean.Stress.Attack.Rivals03

/-! ## 1. Kinds, settings, readers -/

/-- The curator's kinds for the attacks on items, by attack id, for every world of the study
(`data/stress/11b/rivals03/attack_kinds.tsv`). Attacks on a statement or on an attack get their
kind from the aim. -/
def kinds : Kinds :=
  [("thiokinase>boyer62", .reidentify), ("thiokinase>peter63", .reidentify),
    ("spallanzani>needham48", .nonreplication), ("retraction>lesne06", .retraction 38914864),
    ("cajal88>golgi73", .reidentify), ("doubt>marshall84", .method), ("x", .reidentify)]

/-- The kind table for one world: the rows of `kinds` for its attacks, then the kinds the aim
decides. -/
def ksOf (w : World) : Kinds := Kinds.fill w (kinds.filter fun p => w.attacks.any (·.id == p.1))

/-- Sensitivity: every attack on an item read as a method attack. -/
def ksMethod (w : World) : Kinds :=
  Kinds.fill w (w.attacks.filterMap fun a =>
    match a.target with
    | .item _ _ _ => some (a.id, .method)
    | _ => none)

/-! Three long conjunctions below need `synthInstance.maxSize` raised: the `Decidable` instance of a
nested list of tuples is built from more than the default 128 instances. It changes no proof. -/

/-- The six settings of this run, in the order of `grid.tsv`: baseline, S1, S2, S3, S4, all on. -/
def six {α : Type} (f : Rules → α) : List α := [f .baseline, f .s1, f .s2, f .s3, f .s4, f .all]

/-- Belief, disbelief and verdict of each rival in `y`, read once through the stored rivalry over
effective opinions. -/
def rivalRead (r : Rules) (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    List (ℚ × ℚ × Derivation.Verdict) :=
  (r.rivalOpinionsAt w ks y rv).map fun p => (p.2.belief, p.2.disbelief, p.2.verdict)

/-- Belief, disbelief and verdict of one statement in `y`. -/
def stmtRead (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) : ℚ × ℚ × Derivation.Verdict :=
  ((r.opinionAt w ks y s).belief, (r.opinionAt w ks y s).disbelief, r.verdictAt w ks y s)

/-- The eleven scored worlds: the checker finds no mistake in any, and the kinds raise one note,
the named notice of the news world. -/
theorem scored_worlds_clean :
    [wR08a, wR08c, wR08cCycle1, wR08d, wR09, wR11, wR11News, wS06, wR03a [aPalay], wR05,
        wR05With [aDoubt .hypothesis, aKoch]].map (fun w => (checks w (ksOf w), kindNotes w (ksOf w))) =
      [([], []), ([], []), ([], []), ([], []), ([], []), ([], []),
        ([], ["attack retraction>lesne06: S3 weighs pmid 38914864 as the notice; the other supporting items of retraction keep their kinds"]),
        ([], []), ([], []), ([], []), ([], [])] := by
  decide +kernel

/-! ## 2. The baseline is program 11 -/

/-- With every switch off the rivalry read is program 11's, for every world, table and year. -/
theorem rival_baseline (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    Rules.baseline.rivalOpinionsAt w ks y rv = w.rivalOpinionsAt y rv := by
  simp only [Rules.rivalOpinionsAt, World.rivalOpinionsAt, opinionAt_baseline]

/-- So the baseline numbers are program 11's `rnums`, in every year. -/
theorem rivalRead_baseline (w : World) (ks : Kinds) (y : Nat) (rv : Rivalry) :
    (rivalRead .baseline w ks y rv).map (fun t => (t.1, t.2.1)) = rnums w y rv := by
  simp [rivalRead, rnums, rival_baseline]

set_option synthInstance.maxSize 4096 in
/-- BASELINE REPRODUCES PROGRAM 11, case by case: the numbers and verdicts in the `observed_attack`
column of `data/stress/11/rivals03/cases.tsv`, read here through the rules evaluator with every
switch off. In order: R08a, R08c, R08c-cycle (scored attack, then with the companion paper), R08d,
R09 and R09-2013, R11a and R11b, R11-news, S06, R03a, R05, R05-doubt. -/
theorem baseline_reproduces_program_11 :
    ([1965, 1974].map (fun y => rivalRead .baseline wR08a (ksOf wR08a) y a2r_R08a_0) =
        [[(1 / 3, 1 / 3, .contested), (1 / 3, 1 / 3, .contested)],
          [(5 / 7, 1 / 7, .unsupported), (1 / 7, 5 / 7, .unsupported)]])
      ∧ ([1964, 1974, 1978].map (fun y => rivalRead .baseline wR08c (ksOf wR08c) y a2r_R08c_0) =
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)]])
      ∧ (stmtRead .baseline wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_0 = (1635 / 1981, 19 / 1981, .established)
        ∧ stmtRead .baseline wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_1 = (23 / 407, 315 / 407, .unsupported)
        ∧ stmtRead .baseline wR08cCycle (ksOf wR08cCycle) 1974 a2_R08c_0_0 = (4525 / 5461, 31 / 5461, .established)
        ∧ stmtRead .baseline wR08cCycle (ksOf wR08cCycle) 1974 a2_R08c_0_1 = (37 / 1097, 875 / 1097, .unsupported))
      ∧ ([1974, 1997].map (fun y => (rivalRead .baseline wR08d (ksOf wR08d) y a2r_R08d_0,
            stmtRead .baseline wR08d (ksOf wR08d) y a2_R08d_1_0)) =
        [([(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 65, 2 / 65, .established), (2 / 65, 57 / 65, .refuted)], (3 / 4, 0, .unsupported))])
      ∧ ([1877, 2013].map (fun y => rivalRead .baseline wR09 (ksOf wR09) y a2r_R09_0) =
        [[(3 / 5, 1 / 10, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)]])
      ∧ ([2023, 2025].map (fun y => stmtRead .baseline wR11 (ksOf wR11) y a2_R11b_0_0) =
        [(60 / 109, 43 / 109, .contested), (2020 / 4127, 1849 / 4127, .contested)])
      ∧ ([2022, 2023, 2025].map (fun y => stmtRead .baseline wR11News (ksOf wR11News) y a2_R11b_0_0) =
        [(43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (1355 / 2776, 1247 / 2776, .contested)])
      ∧ ([1965, 1970].map (fun y => rivalRead .baseline wS06 (ksOf wS06) y a2r_S06_0) =
        [[(1 / 2, 0, .unsupported), (0, 1 / 2, .unsupported)],
          [(3 / 20, 7 / 10, .unsupported), (7 / 10, 3 / 20, .unsupported)]])
      ∧ ([1906, 1955, 1956].map (fun y => rivalRead .baseline (wR03a [aPalay]) (ksOf (wR03a [aPalay])) y a2r_R03a_0) =
        [[(1 / 3, 1 / 3, .contested), (1 / 3, 1 / 3, .contested)],
          [(2 / 3, 1 / 6, .unsupported), (1 / 6, 2 / 3, .unsupported)],
          [(8 / 11, 1 / 11, .unsupported), (1 / 7, 5 / 7, .unsupported)]])
      ∧ ([1994, 2002].map (fun y => (rivalRead .baseline wR05 (ksOf wR05) y a2r_R05_0,
            stmtRead .baseline wR05 (ksOf wR05) y a2_R05_1_0)) =
        [([(49 / 55, 0, .established), (0, 49 / 55, .refuted)], (0, 0, .unsupported)),
          ([(103 / 109, 0, .established), (0, 103 / 109, .refuted)], (9 / 10, 0, .established))])
      ∧ ([1989, 1994, 2002].map (fun y => rivalRead .baseline (wR05With [aDoubt .hypothesis, aKoch])
            (ksOf (wR05With [aDoubt .hypothesis, aKoch])) y a2r_R05_0) =
        [[(1 / 2, 0, .unsupported), (0, 1 / 2, .unsupported)],
          [(49 / 55, 0, .established), (0, 49 / 55, .refuted)],
          [(103 / 109, 0, .established), (0, 103 / 109, .refuted)]]) := by
  decide +kernel

/-! ## 3. The cases, under the six settings

Each theorem lists baseline, S1, S2, S3, S4, all on, in that order (`six`). -/

/-- R08a. No attack in the world: every setting reads as today. 1965 contested, 1974 no verdict. -/
theorem R08a_six :
    six (fun r => [1965, 1974].map fun y => rivalRead r wR08a (ksOf wR08a) y a2r_R08a_0) =
      List.replicate 6 [[(1 / 3, 1 / 3, .contested), (1 / 3, 1 / 3, .contested)],
        [(5 / 7, 1 / 7, .unsupported), (1 / 7, 5 / 7, .unsupported)]] := by
  decide +kernel

/-- R08c. S2 and all-on change it; S1, S3 and S4 have nothing to act on. Under S2 Mitchell 1964
also counts once against the intermediate, at 1/2. 1964: nothing settled, the intermediate reads
(1/7, 3/7). 1974 and 1978: chemiosmotic 30/37 = 0.811 established, intermediate 9/11 = 0.818
against, refuted. -/
theorem R08c_six :
    six (fun r => [1964, 1974, 1978].map fun y => rivalRead r wR08c (ksOf wR08c) y a2r_R08c_0) =
      [[[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)]],
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)]],
        [[(0, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)],
          [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)]],
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)]],
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)],
          [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)]],
        [[(0, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)],
          [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)]]] := by
  decide +kernel

/-- R08c under S2, per item and per counter: the ONE paper is used twice, by design. It halves
Boyer 1962 (1/2 to 1/4) and it counts against the claim at 1/2. In the baseline nothing counts
against the claim. The intermediate alone then reads (1/7, 3/7), in 1964 and in 1974. -/
theorem R08c_S2_one_paper_twice :
    Rules.s2.itemTable wR08c (ksOf wR08c) 1974 a2_R08c_0_1 =
        [(13111237, 0, 0, []), (14014715, 1 / 2, 1 / 4, ["thiokinase>boyer62"])]
      ∧ Rules.s2.countersAt wR08c (ksOf wR08c) 1974 a2_R08c_0_1 = [("thiokinase", ["thiokinase>boyer62"], 1 / 2)]
      ∧ Rules.baseline.countersAt wR08c (ksOf wR08c) 1974 a2_R08c_0_1 = []
      ∧ Rules.s2.numsAt wR08c (ksOf wR08c) 1964 a2_R08c_0_1 = (1 / 7, 3 / 7)
      ∧ Rules.s2.numsAt wR08c (ksOf wR08c) 1974 a2_R08c_0_1 = (1 / 7, 3 / 7) := by
  decide +kernel

/-- R08c-cycle, the scored attack (one paper), 1974 at the default depth (4 rounds): chemiosmotic,
the intermediate, and the statements whose verdict changes one round deeper (none, in every
setting). Baseline, S1, S3: established, and the intermediate not refuted (0.774). S2: refuted,
123/152 = 0.809. S4: chemiosmotic exactly 5/6 and the intermediate 15/19 = 0.789, not refuted.
All on: 5/6 and 9/11 = 0.818, refuted. -/
theorem R08cCycle1_six :
    six (fun r => (stmtRead r wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_0,
        stmtRead r wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_1,
        r.flipsAt wR08cCycle1 (ksOf wR08cCycle1) 1974)) =
      [((1635 / 1981, 19 / 1981, .established), (23 / 407, 315 / 407, .unsupported), []),
        ((1635 / 1981, 19 / 1981, .established), (23 / 407, 315 / 407, .unsupported), []),
        ((2235 / 2704, 11 / 1352, .established), (29 / 608, 123 / 152, .refuted), []),
        ((1635 / 1981, 19 / 1981, .established), (23 / 407, 315 / 407, .unsupported), []),
        ((5 / 6, 0, .established), (1 / 19, 15 / 19, .unsupported), []),
        ((5 / 6, 0, .established), (1 / 22, 9 / 11, .refuted), [])] := by
  decide +kernel

/-- R08c-cycle by round, 0 to 8: the verdict on chemiosmotic and on the intermediate. Chemiosmotic
is established from round 2 in every setting. The intermediate is never refuted in the baseline,
S1, S3 or S4, and refuted at round 1 and from round 3 on under S2 and all-on. -/
theorem R08cCycle1_rounds :
    six (fun r => (List.range 9).map fun n =>
        ((r.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) n 1974 a2_R08c_0_0).verdict,
          (r.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) n 1974 a2_R08c_0_1).verdict)) =
      [[(.established, .unsupported), (.unsupported, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported)],
        [(.established, .unsupported), (.unsupported, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported)],
        [(.established, .unsupported), (.unsupported, .refuted), (.established, .unsupported),
          (.established, .refuted), (.established, .refuted), (.established, .refuted),
          (.established, .refuted), (.established, .refuted), (.established, .refuted)],
        [(.established, .unsupported), (.unsupported, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported)],
        [(.established, .unsupported), (.unsupported, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported),
          (.established, .unsupported), (.established, .unsupported), (.established, .unsupported)],
        [(.established, .unsupported), (.unsupported, .refuted), (.established, .unsupported),
          (.established, .refuted), (.established, .refuted), (.established, .refuted),
          (.established, .refuted), (.established, .refuted), (.established, .refuted)]] := by
  decide +kernel

/-- With S4 this cycle closes exactly, where the baseline only closes in. The loser is more
disbelieved than believed, so its strength is 0 and the winner is no longer attacked. Has the
evaluation stopped changing at the default depth? Baseline, S1, S2, S3: no. S4, all on: yes. -/
theorem R08cCycle1_settled :
    six (fun r => r.settledAt wR08cCycle1 (ksOf wR08cCycle1) 1974) = [false, false, false, false, true, true] := by
  decide +kernel

/-- Added at review. S2 ALONE, deeper: the two verdicts of R08c-cycle are the same at every round
from 3 to 24. Pinned round by round; not a proof for every depth (the rounds never settle exactly
under S2 alone). -/
theorem R08cCycle1_S2_rounds_3_to_24 :
    ((List.range 22).map fun k =>
        ((Rules.s2.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) (k + 3) 1974 a2_R08c_0_0).verdict,
          (Rules.s2.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) (k + 3) 1974 a2_R08c_0_1).verdict)) =
      List.replicate 22 (.established, .refuted) := by
  decide +kernel

/-- Added at review. S2 alone: the disbelief in the intermediate is between 0.81 and 0.82 at every
round from 5 to 24 (it closes on 0.8122; the line is 0.80). The default depth, round 4, is the
lowest late round: 123/152 = 0.809. -/
theorem R08cCycle1_S2_margin :
    ((List.range 20).map fun k =>
        (Rules.s2.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) (k + 5) 1974 a2_R08c_0_1).disbelief).all
      (fun d => decide ((81 : ℚ) / 100 < d ∧ d < 82 / 100)) = true := by
  decide +kernel

/-- So with all four on the verdict of R08c-cycle is the same at EVERY depth from 4: proved, not
sampled. (Under S2 alone it is pinned for rounds 3 to 24, above, and not proved beyond.) -/
theorem R08cCycle1_all_every_depth (m : Nat) (hm : 4 ≤ m) :
    (Rules.all.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) m 1974 a2_R08c_0_0).verdict = .established
      ∧ (Rules.all.opinionAtN wR08cCycle1 (ksOf wR08cCycle1) m 1974 a2_R08c_0_1).verdict = .refuted := by
  have h : Rules.all.settledAt wR08cCycle1 (ksOf wR08cCycle1) 1974 4 = true := by decide +kernel
  rw [Rules.all.opinionAtN_of_settled wR08cCycle1 (ksOf wR08cCycle1) 1974 4 h m hm a2_R08c_0_0,
    Rules.all.opinionAtN_of_settled wR08cCycle1 (ksOf wR08cCycle1) 1974 4 h m hm a2_R08c_0_1]
  decide +kernel

/-- R08c-cycle with the companion paper counted (program 11's probe: the verdict on the loser
flipped with the depth). Baseline, S1, S3: the flip is still there. S2 and S4 each remove it: the
intermediate is refuted at the default depth and one round deeper (S2 0.850; S4 25/31 = 0.806;
all on 35/41 = 0.854). -/
theorem R08cCycle_companion_six :
    six (fun r => (stmtRead r wR08cCycle (ksOf wR08cCycle) 1974 a2_R08c_0_0,
        stmtRead r wR08cCycle (ksOf wR08cCycle) 1974 a2_R08c_0_1,
        r.flipsAt wR08cCycle (ksOf wR08cCycle) 1974)) =
      [((4525 / 5461, 31 / 5461, .established), (37 / 1097, 875 / 1097, .unsupported),
          [("chemical intermediate", .unsupported, .refuted)]),
        ((4525 / 5461, 31 / 5461, .established), (37 / 1097, 875 / 1097, .unsupported),
          [("chemical intermediate", .unsupported, .refuted)]),
        ((8075 / 9731, 41 / 9731, .established), (57 / 2287, 1945 / 2287, .refuted), []),
        ((4525 / 5461, 31 / 5461, .established), (37 / 1097, 875 / 1097, .unsupported),
          [("chemical intermediate", .unsupported, .refuted)]),
        ((5 / 6, 0, .established), (1 / 31, 25 / 31, .refuted), []),
        ((5 / 6, 0, .established), (1 / 41, 35 / 41, .refuted), [])] := by
  decide +kernel

/-- R08d. The pair moves under S2 (1974: 36/43, 21/25; 1997: 57/64, 63/71). Conformational
coupling does not: 3/4 in 1997, no verdict, in every setting. -/
theorem R08d_six :
    six (fun r => [1974, 1997].map fun y => (rivalRead r wR08d (ksOf wR08d) y a2r_R08d_0,
        stmtRead r wR08d (ksOf wR08d) y a2_R08d_1_0)) =
      [[([(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 65, 2 / 65, .established), (2 / 65, 57 / 65, .refuted)], (3 / 4, 0, .unsupported))],
        [([(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 65, 2 / 65, .established), (2 / 65, 57 / 65, .refuted)], (3 / 4, 0, .unsupported))],
        [([(36 / 43, 1 / 43, .established), (1 / 25, 21 / 25, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 64, 1 / 64, .established), (2 / 71, 63 / 71, .refuted)], (3 / 4, 0, .unsupported))],
        [([(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 65, 2 / 65, .established), (2 / 65, 57 / 65, .refuted)], (3 / 4, 0, .unsupported))],
        [([(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 65, 2 / 65, .established), (2 / 65, 57 / 65, .refuted)], (3 / 4, 0, .unsupported))],
        [([(36 / 43, 1 / 43, .established), (1 / 25, 21 / 25, .refuted)], (1 / 2, 0, .unsupported)),
          ([(57 / 64, 1 / 64, .established), (2 / 71, 63 / 71, .refuted)], (3 / 4, 0, .unsupported))]] := by
  decide +kernel

/-- R09 (1877) and R09-2013, with 1765 and 1861 for the timeline. S2 counts Spallanzani 1765 once
against spontaneous generation, from 1765. 1877: biogenesis 12/19 = 0.632, spontaneous generation
9/13 = 0.692 against: closer than the baseline's 3/5, still no verdict. 2013: 36/43 and 21/25, a
wider pass than the baseline's 9/11. -/
theorem R09_six :
    six (fun r => [1765, 1861, 1877, 2013].map fun y => rivalRead r wR09 (ksOf wR09) y a2r_R09_0) =
      [[[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(3 / 7, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(3 / 5, 1 / 10, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)]],
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(3 / 7, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(3 / 5, 1 / 10, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)]],
        [[(0, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(6 / 13, 1 / 13, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(12 / 19, 1 / 19, .unsupported), (1 / 13, 9 / 13, .unsupported)],
          [(36 / 43, 1 / 43, .established), (1 / 25, 21 / 25, .refuted)]],
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(3 / 7, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(3 / 5, 1 / 10, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)]],
        [[(0, 1 / 4, .unsupported), (1 / 4, 0, .unsupported)],
          [(3 / 7, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(3 / 5, 1 / 10, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)]],
        [[(0, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(6 / 13, 1 / 13, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(12 / 19, 1 / 19, .unsupported), (1 / 13, 9 / 13, .unsupported)],
          [(36 / 43, 1 / 43, .established), (1 / 25, 21 / 25, .refuted)]]] := by
  decide +kernel

/-- R11a (2023) and R11b (2025), with 2024. S3 weighs the notice 999/1000: from 2024 the statement
reads belief 153240/316459 = 0.4842, the number program 11 pinned for a definitional notice and the
number the hand-set end year gives (46/95 = 0.4842). Contested in every setting and year. -/
theorem R11_six :
    six (fun r => [2023, 2024, 2025].map fun y => stmtRead r wR11 (ksOf wR11) y a2_R11b_0_0) =
      [[(60 / 109, 43 / 109, .contested), (2020 / 4127, 1849 / 4127, .contested), (2020 / 4127, 1849 / 4127, .contested)],
        [(60 / 109, 43 / 109, .contested), (2020 / 4127, 1849 / 4127, .contested), (2020 / 4127, 1849 / 4127, .contested)],
        [(60 / 109, 43 / 109, .contested), (2020 / 4127, 1849 / 4127, .contested), (2020 / 4127, 1849 / 4127, .contested)],
        [(60 / 109, 43 / 109, .contested), (153240 / 316459, 143233 / 316459, .contested),
          (153240 / 316459, 143233 / 316459, .contested)],
        [(60 / 109, 43 / 109, .contested), (2020 / 4127, 1849 / 4127, .contested), (2020 / 4127, 1849 / 4127, .contested)],
        [(60 / 109, 43 / 109, .contested), (153240 / 316459, 143233 / 316459, .contested),
          (153240 / 316459, 143233 / 316459, .contested)]] := by
  decide +kernel

/-- R11b, the retracted paper itself in 2025: original weight 7/10; effective weight 7/50 in the
baseline (a fifth is left) and 7/10000 under S3 and all-on (a thousandth). Never 0. -/
theorem R11_lesne_weight_2025 :
    six (fun r => ((r.itemTable wR11 (ksOf wR11) 2025 a2_R11b_0_0).filter (·.1 == 16541076)).map (·.2.2.1)) =
      [[7 / 50], [7 / 50], [7 / 50], [7 / 10000], [7 / 50], [7 / 10000]] := by
  decide +kernel

/-- R11-news, 2021 to 2025. The wrong year is 2022, "unsupported" where the dispute was live. No
setting changes it: in 2022 only the news report is published, and S3 re-weighs the notice alone.
From 2024 S3 gives 76735/158467 = 0.484. -/
theorem R11News_six :
    six (fun r => [2021, 2022, 2023, 2024, 2025].map fun y => stmtRead r wR11News (ksOf wR11News) y a2_R11b_0_0) =
      [[(26 / 75, 43 / 75, .contested), (43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (1355 / 2776, 1247 / 2776, .contested), (1355 / 2776, 1247 / 2776, .contested)],
        [(26 / 75, 43 / 75, .contested), (43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (1355 / 2776, 1247 / 2776, .contested), (1355 / 2776, 1247 / 2776, .contested)],
        [(26 / 75, 43 / 75, .contested), (43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (1355 / 2776, 1247 / 2776, .contested), (1355 / 2776, 1247 / 2776, .contested)],
        [(26 / 75, 43 / 75, .contested), (43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (76735 / 158467, 71724 / 158467, .contested), (76735 / 158467, 71724 / 158467, .contested)],
        [(26 / 75, 43 / 75, .contested), (43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (1355 / 2776, 1247 / 2776, .contested), (1355 / 2776, 1247 / 2776, .contested)],
        [(26 / 75, 43 / 75, .contested), (43 / 190, 129 / 190, .unsupported), (145 / 292, 129 / 292, .contested),
          (76735 / 158467, 71724 / 158467, .contested), (76735 / 158467, 71724 / 158467, .contested)]] := by
  decide +kernel

/-- S06. No attack in the world: as today in every setting. -/
theorem S06_six :
    six (fun r => [1965, 1970].map fun y => rivalRead r wS06 (ksOf wS06) y a2r_S06_0) =
      List.replicate 6 [[(1 / 2, 0, .unsupported), (0, 1 / 2, .unsupported)],
        [(3 / 20, 7 / 10, .unsupported), (7 / 10, 3 / 20, .unsupported)]] := by
  decide +kernel

/-- R03a. The one sourced attack is a contradiction dated 1956, after both years asked: 1906 and
1955 read the same in every setting, and so does 1956. -/
theorem R03a_six :
    six (fun r => [1906, 1955, 1956].map fun y => rivalRead r (wR03a [aPalay]) (ksOf (wR03a [aPalay])) y a2r_R03a_0) =
      List.replicate 6 [[(1 / 3, 1 / 3, .contested), (1 / 3, 1 / 3, .contested)],
        [(2 / 3, 1 / 6, .unsupported), (1 / 6, 2 / 3, .unsupported)],
        [(8 / 11, 1 / 11, .unsupported), (1 / 7, 5 / 7, .unsupported)]] := by
  decide +kernel

/-- R05. No attack in the world: as today in every setting. -/
theorem R05_six :
    six (fun r => [1994, 2002].map fun y => (rivalRead r wR05 (ksOf wR05) y a2r_R05_0,
        stmtRead r wR05 (ksOf wR05) y a2_R05_1_0)) =
      List.replicate 6 [([(49 / 55, 0, .established), (0, 49 / 55, .refuted)], (0, 0, .unsupported)),
        ([(103 / 109, 0, .established), (0, 103 / 109, .refuted)], (9 / 10, 0, .established))] := by
  decide +kernel

set_option synthInstance.maxSize 4096 in
/-- R05-doubt. The doubt weighs 0 (a question, kind `hypothesis`), so its strength is 0 under every
setting and nothing moves: a reply fused into nothing leaves belief 0, and 0 minus anything is 0. -/
theorem R05Doubt_six :
    six (fun r => [1989, 1994, 2002].map fun y =>
        (rivalRead r (wR05With [aDoubt .hypothesis, aKoch]) (ksOf (wR05With [aDoubt .hypothesis, aKoch])) y a2r_R05_0,
          stmtRead r (wR05With [aDoubt .hypothesis, aKoch]) (ksOf (wR05With [aDoubt .hypothesis, aKoch])) y a2_R05_1_0)) =
      List.replicate 6 [([(1 / 2, 0, .unsupported), (0, 1 / 2, .unsupported)], (0, 0, .unsupported)),
        ([(49 / 55, 0, .established), (0, 49 / 55, .refuted)], (0, 0, .unsupported)),
        ([(103 / 109, 0, .established), (0, 103 / 109, .refuted)], (9 / 10, 0, .established))]
      ∧ six (fun r => r.strengths (wR05With [aDoubt .hypothesis, aKoch]) (ksOf (wR05With [aDoubt .hypothesis, aKoch])) 1989) =
        List.replicate 6 [("doubt>marshall84", 0), ("koch>doubt", 1 / 2)] := by
  decide +kernel

/-! ## 4. The changed verdicts, and every verdict with all four on -/

/-- CHANGED: R08c, 1974. Baseline no verdict; S2 and all-on: chemiosmotic established, the chemical
intermediate refuted. 1964 stays unsettled. -/
theorem R08c_changed :
    Rules.baseline.rivalVerdictsAt wR08c (ksOf wR08c) 1974 a2r_R08c_0 =
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]
      ∧ Rules.s2.rivalVerdictsAt wR08c (ksOf wR08c) 1974 a2r_R08c_0 =
        [("chemiosmotic", .established), ("chemical intermediate", .refuted)]
      ∧ Rules.all.rivalVerdictsAt wR08c (ksOf wR08c) 1974 a2r_R08c_0 =
        [("chemiosmotic", .established), ("chemical intermediate", .refuted)]
      ∧ Rules.s2.rivalVerdictsAt wR08c (ksOf wR08c) 1964 a2r_R08c_0 =
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]
      ∧ Rules.all.rivalVerdictsAt wR08c (ksOf wR08c) 1964 a2r_R08c_0 =
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)] := by
  decide +kernel

/-- CHANGED: R08c-cycle, 1974. The intermediate: baseline unsupported; S2 and all-on refuted, with
no flip one round deeper. -/
theorem R08cCycle1_changed :
    Rules.baseline.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_1 = .unsupported
      ∧ Rules.s2.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_1 = .refuted
      ∧ Rules.all.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_1 = .refuted
      ∧ Rules.s2.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_0 = .established
      ∧ Rules.all.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_0 = .established
      ∧ Rules.s2.flipsAt wR08cCycle1 (ksOf wR08cCycle1) 1974 = []
      ∧ Rules.all.flipsAt wR08cCycle1 (ksOf wR08cCycle1) 1974 = [] := by
  decide +kernel

/-- ALL FOUR ON: the verdicts of every case in the years asked. In order: R08a (1965, 1974), R08c
(1964, 1974), R08c-cycle (1974), R08d (1997, with conformational coupling), R09 (1877), R09-2013,
R11a (2023), R11b (2025), R11-news (2022, 2023, 2025), S06 (1965, 1970), R03a (1906, 1955), R05
(1994, 2002, with NSAID), R05-doubt (1989, 1994, 2002). -/
theorem all_on_verdicts :
    ([1965, 1974].map (fun y => Rules.all.rivalVerdictsAt wR08a (ksOf wR08a) y a2r_R08a_0) =
        [[("chemiosmotic", .contested), ("chemical intermediate", .contested)],
          [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]])
      ∧ ([1964, 1974].map (fun y => Rules.all.rivalVerdictsAt wR08c (ksOf wR08c) y a2r_R08c_0) =
        [[("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)],
          [("chemiosmotic", .established), ("chemical intermediate", .refuted)]])
      ∧ (Rules.all.verdicts wR08cCycle1 (ksOf wR08cCycle1) 1974 =
        [("chemiosmotic", .established), ("chemical intermediate", .refuted), ("thiokinase", .unsupported)])
      ∧ ((Rules.all.rivalVerdictsAt wR08d (ksOf wR08d) 1997 a2r_R08d_0,
          Rules.all.verdictAt wR08d (ksOf wR08d) 1997 a2_R08d_1_0) =
        ([("chemiosmotic", .established), ("chemical intermediate", .refuted)], .unsupported))
      ∧ ([1877, 2013].map (fun y => Rules.all.rivalVerdictsAt wR09 (ksOf wR09) y a2r_R09_0) =
        [[("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
          [("biogenesis", .established), ("spontaneous generation", .refuted)]])
      ∧ (Rules.all.timeline wR11 (ksOf wR11) a2_R11b_0_0 [2023, 2025] = [(2023, .contested), (2025, .contested)])
      ∧ (Rules.all.timeline wR11News (ksOf wR11News) a2_R11b_0_0 [2022, 2023, 2025] =
        [(2022, .unsupported), (2023, .contested), (2025, .contested)])
      ∧ ([1965, 1970].map (fun y => Rules.all.rivalVerdictsAt wS06 (ksOf wS06) y a2r_S06_0) =
        [[("A", .unsupported), ("B", .unsupported)], [("A", .unsupported), ("B", .unsupported)]])
      ∧ ([1906, 1955].map (fun y => Rules.all.rivalVerdictsAt (wR03a [aPalay]) (ksOf (wR03a [aPalay])) y a2r_R03a_0) =
        [[("neuron doctrine", .contested), ("reticular", .contested)],
          [("neuron doctrine", .unsupported), ("reticular", .unsupported)]])
      ∧ ([1994, 2002].map (fun y => (Rules.all.rivalVerdictsAt wR05 (ksOf wR05) y a2r_R05_0,
            Rules.all.verdictAt wR05 (ksOf wR05) y a2_R05_1_0)) =
        [([("H. pylori", .established), ("acid/stress", .refuted)], .unsupported),
          ([("H. pylori", .established), ("acid/stress", .refuted)], .established)])
      ∧ ([1989, 1994, 2002].map (fun y => Rules.all.rivalVerdictsAt (wR05With [aDoubt .hypothesis, aKoch])
            (ksOf (wR05With [aDoubt .hypothesis, aKoch])) y a2r_R05_0) =
        [[("H. pylori", .unsupported), ("acid/stress", .unsupported)],
          [("H. pylori", .established), ("acid/stress", .refuted)],
          [("H. pylori", .established), ("acid/stress", .refuted)]]) := by
  decide +kernel

/-! ## 5. All sixteen combinations

`Rules.combos` lists them with S1 outermost, then S2, S3, S4; so the combinations with S2 on are
the 5th to 8th and the 13th to 16th. -/

/-- R08c 1974 passes in exactly the eight combinations that have S2 on. -/
theorem sixteen_R08c :
    Rules.combos.map (fun r => (r.rivalVerdictsAt wR08c (ksOf wR08c) 1974 a2r_R08c_0).map (·.2)) =
      List.replicate 4 [.unsupported, .unsupported] ++ List.replicate 4 [.established, .refuted]
        ++ List.replicate 4 [.unsupported, .unsupported] ++ List.replicate 4 [.established, .refuted] := by
  decide +kernel

/-- R08c-cycle 1974: the same eight, and no combination has a flip one round deeper. -/
theorem sixteen_R08cCycle1 :
    Rules.combos.map (fun r => (r.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_0,
        r.verdictAt wR08cCycle1 (ksOf wR08cCycle1) 1974 a2_R08c_0_1,
        r.flipsAt wR08cCycle1 (ksOf wR08cCycle1) 1974)) =
      List.replicate 4 (.established, .unsupported, []) ++ List.replicate 4 (.established, .refuted, [])
        ++ List.replicate 4 (.established, .unsupported, []) ++ List.replicate 4 (.established, .refuted, []) := by
  decide +kernel

/-- No combination changes a verdict of R09 (1877 and 2013), R11 (2023, 2025), R11-news (2022,
2023, 2025), R03a (1906, 1955) or R05-doubt (1989, 1994, 2002). So no baseline PASS is lost under
any combination, and no other SILENT case is gained. -/
theorem sixteen_unchanged :
    Rules.combos.map (fun r => [1877, 2013].map fun y => (r.rivalVerdictsAt wR09 (ksOf wR09) y a2r_R09_0).map (·.2)) =
        List.replicate 16 [[.unsupported, .unsupported], [.established, .refuted]]
      ∧ Rules.combos.map (fun r => [2023, 2025].map fun y => r.verdictAt wR11 (ksOf wR11) y a2_R11b_0_0) =
        List.replicate 16 [.contested, .contested]
      ∧ Rules.combos.map (fun r => [2022, 2023, 2025].map fun y => r.verdictAt wR11News (ksOf wR11News) y a2_R11b_0_0) =
        List.replicate 16 [.unsupported, .contested, .contested]
      ∧ Rules.combos.map (fun r => [1906, 1955].map fun y =>
          (r.rivalVerdictsAt (wR03a [aPalay]) (ksOf (wR03a [aPalay])) y a2r_R03a_0).map (·.2)) =
        List.replicate 16 [[.contested, .contested], [.unsupported, .unsupported]]
      ∧ Rules.combos.map (fun r => [1989, 1994, 2002].map fun y =>
          (r.rivalVerdictsAt (wR05With [aDoubt .hypothesis, aKoch]) (ksOf (wR05With [aDoubt .hypothesis, aKoch])) y
            a2r_R05_0).map (·.2)) =
        List.replicate 16 [[.unsupported, .unsupported], [.established, .refuted], [.established, .refuted]] := by
  decide +kernel

/-- Added at review: the two scored readings the theorems above leave out. R08c in 1964 stays
"both unsupported" and R08d in 1997 stays established, refuted and (conformational coupling) no
verdict under all sixteen combinations. With `sixteen_R08c`, `sixteen_R08cCycle1`,
`sixteen_unchanged` and `no_attack_no_change` every verdict the thirteen cases ask for is now
pinned under all sixteen. -/
theorem sixteen_rest :
    Rules.combos.map (fun r => (r.rivalVerdictsAt wR08c (ksOf wR08c) 1964 a2r_R08c_0).map (·.2)) =
        List.replicate 16 [.unsupported, .unsupported]
      ∧ Rules.combos.map (fun r => ((r.rivalVerdictsAt wR08d (ksOf wR08d) 1997 a2r_R08d_0).map (·.2),
          r.verdictAt wR08d (ksOf wR08d) 1997 a2_R08d_1_0)) =
        List.replicate 16 ([.established, .refuted], .unsupported) := by
  decide +kernel

/-! ## 6. What holds for every setting, as theorems and not as samples -/

/-- R08a, S06, R05: no attack, so every statement reads as its own evidence gives, under every
setting, every kind table and in every year. -/
theorem no_attack_no_change (r : Rules) (ks : Kinds) (y : Nat) (s : Statement) :
    r.opinionAt wR08a ks y s = s.opinionAt y ∧ r.opinionAt wS06 ks y s = s.opinionAt y
      ∧ r.opinionAt wR05 ks y s = s.opinionAt y :=
  ⟨r.opinionAt_of_no_attacks wR08a ks y s rfl, r.opinionAt_of_no_attacks wS06 ks y s rfl,
    r.opinionAt_of_no_attacks wR05 ks y s rfl⟩

/-- R08d: conformational coupling is aimed at by no attack, so it reads as its own evidence gives
under every setting and every kind table: 3/4 in 1997, no verdict. The case is a weights problem,
as program 03 said, and no rule about attacks can pass it. -/
theorem R08d_conformational_untouched (r : Rules) (ks : Kinds) (y : Nat) :
    r.opinionAt wR08d ks y a2_R08d_1_0 = a2_R08d_1_0.opinionAt y := by
  refine r.opinionAt_before wR08d ks y a2_R08d_1_0 ?_
  intro a ha haim
  simp only [wR08d, List.mem_singleton] at ha
  subst ha
  exact absurd haim (by decide)

theorem R08d_conformational_1997 : (a2_R08d_1_0.opinionAt 1997).belief = 3 / 4 := by decide +kernel

/-- TIMING under every setting, S2 included: before 1964 the intermediate reads exactly as its own
evidence gives. S2 adds no disbelief before the re-identifying paper exists. -/
theorem R08c_before_1964 (r : Rules) (ks : Kinds) (y : Nat) (h : y < 1964) :
    r.opinionAt wR08c ks y a2_R08c_0_1 = a2_R08c_0_1.opinionAt y := by
  refine r.opinionAt_before wR08c ks y a2_R08c_0_1 ?_
  intro a ha _ e he
  simp only [wR08c, List.mem_singleton] at ha
  subst ha
  simp only [aThiokinase, Attack.undercut, thiokinase, mitchell64, List.mem_singleton] at he
  subst he
  exact h

/-- NEVER ABOVE under every setting: the effective belief in the intermediate is at most what its
own evidence gives. -/
theorem R08c_never_above (r : Rules) (ks : Kinds) (y : Nat) :
    (r.opinionAt wR08c ks y a2_R08c_0_1).belief ≤ (a2_R08c_0_1.opinionAt y).belief :=
  r.opinionAt_belief_le wR08c ks y a2_R08c_0_1 (by decide +kernel)

/-- R11a under every setting: before 2024 the amyloid statement reads as its own evidence gives. -/
theorem R11_before_2024 (r : Rules) (ks : Kinds) (y : Nat) (h : y < 2024) :
    r.opinionAt wR11 ks y a2_R11b_0_0 = a2_R11b_0_0.opinionAt y := by
  refine r.opinionAt_before wR11 ks y a2_R11b_0_0 ?_
  intro a ha _ e he
  simp only [wR11, List.mem_singleton] at ha
  subst ha
  simp only [aRetraction, Attack.undercut, retraction, retractionNote, List.mem_singleton] at he
  subst he
  exact h

/-- R09 CANNOT PASS IN 1877 under any setting or any kind table. The effective belief in biogenesis
is at most its own evidence, two in-vitro papers, 2/3; the rivalry read on top never raises a
rival (`Rules.rival_belief_le`). Attacks can only weaken the rival, and a rival at nothing leaves
biogenesis at 2/3. The 1877 answer needs weight on the winner, not an attack on the loser. -/
theorem R09_1877_cannot_pass (r : Rules) (ks : Kinds) :
    (r.opinionAt wR09 ks 1877 a2_R09_0_0).belief ≤ 2 / 3 := by
  have h := r.opinionAt_belief_le wR09 ks 1877 a2_R09_0_0 (by decide +kernel)
  have e : (a2_R09_0_0.opinionAt 1877).belief = 2 / 3 := by decide +kernel
  rw [e] at h
  exact h

/-- S3 is inert where no attack is a retraction (here: R08c), at every depth and year. -/
theorem R08c_S3_inert (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN wR08c (ksOf wR08c) n y s
      = ({ r with noticeDefinitional := false } : Rules).opinionAtN wR08c (ksOf wR08c) n y s :=
  r.s3_inert wR08c (ksOf wR08c) (by decide) n y s

/-- S2 is inert where no attack re-identifies or fails to replicate (here: the retraction world). -/
theorem R11_S2_inert (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN wR11 (ksOf wR11) n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN wR11 (ksOf wR11) n y s :=
  r.s2_inert wR11 (ksOf wR11) (by decide) (by decide) n y s

/-! ## 7. How much the S2 pass of R08c hangs on -/

/-- THE KIND DECIDES. The same attack read as a method attack: S2 and all-on give the baseline,
15/19, no verdict. The pass is the curator's word "reidentify". -/
theorem R08c_S2_as_method :
    [Rules.baseline, .s2, .all].map (fun r => rivalRead r wR08c (ksMethod wR08c) 1974 a2r_R08c_0) =
      List.replicate 3 [(15 / 19, 1 / 19, .unsupported), (1 / 19, 15 / 19, .unsupported)] := by
  decide +kernel

/-- Added at review. The same for the cyclic world: read as a method attack, S2 gives the baseline
verdicts (the intermediate is not refuted), and so does all-on (S4 still settles it, at 15/19). -/
theorem R08cCycle1_S2_as_method :
    [Rules.baseline, .s2, .all].map (fun r => (r.verdictAt wR08cCycle1 (ksMethod wR08cCycle1) 1974 a2_R08c_0_0,
        r.verdictAt wR08cCycle1 (ksMethod wR08cCycle1) 1974 a2_R08c_0_1)) =
      List.replicate 3 (.established, .unsupported) := by
  decide +kernel

/-- ONE WEIGHT STEP DECIDES. Mitchell 1964 under S2, one step down (3/10), as it is (1/2), one up
(3/5), two up (7/10): 1974 reads 650/829 = 0.784 (no verdict), 30/37 = 0.811, 50/61 = 0.820,
850/1029 = 0.826. In the baseline the line fell between 1/2 and 3/5; under S2 it falls between
3/10 and 1/2. -/
theorem R08c_S2_kind_step :
    [EvidenceKind.textMined, .inVitro, .review, .mechanistic].map
        (fun k => rivalRead .s2 (wR08cWith [{ mitchell64 with kind := k }]) (ksOf wR08c) 1974 a2r_R08c_0) =
      [[(650 / 829, 49 / 829, .unsupported), (49 / 634, 247 / 317, .unsupported)],
        [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)],
        [(50 / 61, 1 / 61, .established), (1 / 31, 26 / 31, .refuted)],
        [(850 / 1029, 3 / 343, .established), (9 / 434, 187 / 217, .refuted)]] := by
  decide +kernel

/-- The companion paper no longer decides. Under S2, 1974 with the attack resting on both 1964
papers in full, on the E. coli paper alone, and on both with the E. coli paper at 3/10: all pass
(0.824, 0.811, 0.819). In the baseline only the first did. -/
theorem R08c_S2_companion :
    [[mitchell64, kreil64], [kreil64], [mitchell64, { kreil64 with kind := .crossSpecies }]].map
        (fun es => rivalRead .s2 (wR08cWith es) (ksOf wR08c) 1974 a2r_R08c_0) =
      [[(75 / 91, 1 / 91, .established), (1 / 41, 35 / 41, .refuted)],
        [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)],
        [(2295 / 2803, 49 / 2803, .established), (49 / 1453, 1215 / 1453, .refuted)]] := by
  decide +kernel

/-- A REPORT NOBODY ENTERED STILL DECIDES. With Peter et al. 1963 on the target (program 11's
probe) and the same attack aimed at both reports, S2 counts the attacking statement ONCE (the note
says so). No attack: contested, as baseline. One paper: 15/19 = 0.789 and 18/23 = 0.783, no
verdict. Both 1964 papers in full: 75/92 = 0.815 and 5/6, a pass. So the S2 pass of R08c needs the
1963 report to be absent, as the first reader's baseline pass did. -/
theorem R08c_S2_with_peter63 :
    checks (wR08cPeter [mitchell64]) (ksOf (wR08cPeter [mitchell64])) = []
      ∧ kindNotes (wR08cPeter [mitchell64]) (ksOf (wR08cPeter [mitchell64])) =
        ["thiokinase counts against chemical intermediate through thiokinase>boyer62, thiokinase>peter63: once under S2, at its strongest"]
      ∧ [[], [mitchell64], [mitchell64, kreil64]].map
          (fun es => rivalRead .s2 (wR08cPeter es) (ksOf (wR08cPeter es)) 1974 rR08c2) =
        [[(5 / 8, 1 / 4, .contested), (1 / 4, 5 / 8, .contested)],
          [(15 / 19, 1 / 19, .unsupported), (2 / 23, 18 / 23, .unsupported)],
          [(75 / 92, 1 / 46, .established), (1 / 21, 5 / 6, .refuted)]] := by
  decide +kernel

/-- The two modern reviews as further papers for the attack, under S2: 1974 passes already (30/37);
2017 gives 105/127 = 0.827 and 2021 gives 225/271 = 0.830. -/
theorem R08c_S2_later_reviews :
    [1974, 2017, 2021].map (fun y => rivalRead .s2 (wR08cWith [mitchell64, fuhs17, kalagiri21]) (ksOf wR08c) y a2r_R08c_0) =
      [[(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)],
        [(105 / 127, 1 / 127, .established), (1 / 52, 45 / 52, .refuted)],
        [(225 / 271, 1 / 271, .established), (1 / 91, 81 / 91, .refuted)]] := by
  decide +kernel

/-! ### Does S2 count a paper twice that the record already holds as a refuting item?

Not in this study's scored worlds: program 03's "entered once" statements hold no refuting copy of
an attacking paper. Two probes show what happens when one does. -/

/-- The intermediate with Mitchell 1964 entered by hand as a refuting item too. -/
def intermediateTwice : Statement :=
  { a2_R08c_0_1 with evidence := a2_R08c_0_1.evidence ++ [{ mitchell64 with polarity := .refutes }] }
def rTwice : Rivalry := ⟨[a2_R08c_0_0, intermediateTwice], by decide⟩
/-- R08c with the one paper entered twice by hand: as an attack and as a refuting item. -/
def wTwice : World where
  statements := [a2_R08c_0_0, intermediateTwice]
  attacks := [aThiokinase]
  rivalries := [rTwice]

/-- No scored attack of a refuting kind has a paper on its target as a refuting item. -/
theorem no_refuting_copy_on_record :
    recordedAgainst a2_R08c_0_1 aThiokinase = [] ∧ recordedAgainst a2_R08d_0_1 aThiokinase = []
      ∧ recordedAgainst a2_R09_0_1 aSpallanzani = [] := by
  decide +kernel

/-- S2 IS ONE PAPER ENTERED TWICE. Mitchell 1964 entered by hand as a refuting item beside its
attack, read under the BASELINE, gives exactly what S2 gives on the once-entered record: 1964
(0, 1/7), (1/7, 3/7); 1974 30/37 and 9/11. And S2 on the twice-entered record adds nothing more:
the guard sees the paper on the target and the note says so. -/
theorem S2_is_one_paper_entered_twice :
    [1964, 1974].map (fun y => rivalRead .baseline wTwice (ksOf wTwice) y rTwice) =
        [1964, 1974].map (fun y => rivalRead .s2 wR08c (ksOf wR08c) y a2r_R08c_0)
      ∧ [1964, 1974].map (fun y => rivalRead .s2 wTwice (ksOf wTwice) y rTwice) =
        [1964, 1974].map (fun y => rivalRead .baseline wTwice (ksOf wTwice) y rTwice)
      ∧ checks wTwice (ksOf wTwice) = []
      ∧ kindNotes wTwice (ksOf wTwice) =
        ["attack thiokinase>boyer62: pmid 5871845 of thiokinase is already a refuting item of chemical intermediate, so S2 adds nothing for it"] := by
  decide +kernel

/-- Program 03's own double-entry statements (`s_R08c_both_*`, where PMID 5871845 is a refuting
item of the intermediate) with the attack added. -/
def wBoth : World where
  statements := [s_R08c_both_0, s_R08c_both_1]
  attacks := [aThiokinase]
  rivalries := [r_R08c_both]

/-- On program 03's double-entry record the guard fires and S2 changes nothing. -/
theorem S2_guard_on_program_03_double_entry :
    recordedAgainst s_R08c_both_1 aThiokinase = [5871845]
      ∧ [Rules.baseline, .s2, .all].map (fun r => [1964, 1974].map fun y => rivalRead r wBoth (ksOf wBoth) y r_R08c_both) =
        List.replicate 3 [[(0, 1 / 7, .unsupported), (1 / 7, 3 / 7, .unsupported)],
          [(90 / 109, 1 / 109, .established), (1 / 34, 15 / 17, .refuted)]] := by
  decide +kernel

/-- Added at review. WHAT THE S2 GAIN IS. Program 03's first record of R08c (`r_R08c_both`) holds
Mitchell 1964 as a refuting item of the intermediate. Read by today's core, with no attack, it
already passes 1974: chemiosmotic 30/37, intermediate refuted at 5/6. The "each paper once" rule
moved that paper off the claim, and program 11 made it an attacker. S2 on the once-entered record
gives chemiosmosis the same 30/37. So the gain is the weight of a refuting item that the record
once had, given back by a rule: not a double count on the record scored here (the guard would stop
one, `S2_guard_on_program_03_double_entry`), and not a new finding. -/
theorem S2_gives_back_program_03_two_sided_record :
    recordedAgainst s_R08c_both_1 aThiokinase = [5871845]
      ∧ nums r_R08c_both 1974 = [(30 / 37, 1 / 37), (1 / 12, 5 / 6)]
      ∧ (r_R08c_both.asOf 1974).verdicts = [("chemiosmotic", .established), ("chemical intermediate", .refuted)]
      ∧ rivalRead .s2 wR08c (ksOf wR08c) 1974 a2r_R08c_0 =
        [(30 / 37, 1 / 37, .established), (1 / 22, 9 / 11, .refuted)] := by
  decide +kernel

/-! ## 8. R09: the kind, the weight, and Needham's reply -/

/-- Spallanzani read as a method attack: S2 and all-on give the baseline in 1877 and 2013. The
marks of R09 and R09-2013 do not hang on this hard call. -/
theorem R09_S2_as_method :
    [Rules.baseline, .s2, .all].map (fun r => [1877, 2013].map fun y => rivalRead r wR09 (ksMethod wR09) y a2r_R09_0) =
      List.replicate 3 [[(3 / 5, 1 / 10, .unsupported), (1 / 10, 3 / 5, .unsupported)],
        [(9 / 11, 1 / 22, .established), (1 / 22, 9 / 11, .refuted)]] := by
  decide +kernel

/-- One weight step under S2. Spallanzani 1765 at 3/10, 3/5 and 7/10: 1877 gives no verdict in any
row (the best is 340/519 = 0.655). 2013 passes in every row, 780/959 = 0.813 at 3/10, where the
baseline lost the pass (39/49 = 0.796). -/
theorem R09_S2_kind_step :
    [EvidenceKind.textMined, .review, .mechanistic].map
        (fun k => [1877, 2013].map fun y => rivalRead .s2 (wR09Kind k) (ksOf wR09) y a2r_R09_0) =
      [[[(260 / 439, 49 / 439, .unsupported), (49 / 361, 221 / 361, .unsupported)],
          [(780 / 959, 7 / 137, .established), (49 / 725, 117 / 145, .refuted)]],
        [[(20 / 31, 1 / 31, .unsupported), (1 / 19, 14 / 19, .unsupported)],
          [(60 / 71, 1 / 71, .established), (1 / 35, 6 / 7, .refuted)]],
        [[(340 / 519, 3 / 173, .unsupported), (9 / 281, 221 / 281, .unsupported)],
          [(1020 / 1199, 9 / 1199, .established), (9 / 485, 85 / 97, .refuted)]]] := by
  decide +kernel

/-- NEEDHAM'S 1769 REPLY, IF IT HAD THE WEIGHT OF AN EXPERIMENT (program 11's probe; as recorded it
weighs 0 and moves nothing in any setting). Strength of Spallanzani's attack in 1877, then 1877 and
2013.

* baseline, S3, S4: 1/4. 2013 loses its pass (15/19).
* S1: 1/3. The reply takes a third off, not a half. 2013 passes exactly on the line (4/5).
* S2: 1/4. 2013: biogenesis established (120/149), spontaneous generation not refuted (95/119 =
  0.798): half an answer.
* all on: 0. A reply as heavy as the attack cancels it outright (belief 1/3 minus disbelief 1/3).
  1877 is back to "contested" (1/2, 1/4), today's WRONG verdict, and 2013 back to 3/4. One unread
  polemic, if weighed as an experiment, undoes the whole attack. -/
theorem R09Reply_six :
    six (fun r => (r.strengths (wR09.add (aReply .inVitro)) (ksOf (wR09.add (aReply .inVitro))) 1877,
        [1877, 2013].map fun y => rivalRead r (wR09.add (aReply .inVitro)) (ksOf (wR09.add (aReply .inVitro))) y a2r_R09_0)) =
      [([("spallanzani>needham48", 1 / 4), ("needham69>spallanzani", 1 / 2)],
          [[(5 / 9, 1 / 6, .unsupported), (1 / 6, 5 / 9, .unsupported)],
            [(15 / 19, 3 / 38, .unsupported), (3 / 38, 15 / 19, .unsupported)]]),
        ([("spallanzani>needham48", 1 / 3), ("needham69>spallanzani", 1 / 2)],
          [[(4 / 7, 1 / 7, .unsupported), (1 / 7, 4 / 7, .unsupported)],
            [(4 / 5, 1 / 15, .established), (1 / 15, 4 / 5, .refuted)]]),
        ([("spallanzani>needham48", 1 / 4), ("needham69>spallanzani", 1 / 2)],
          [[(40 / 69, 3 / 23, .unsupported), (9 / 59, 35 / 59, .unsupported)],
            [(120 / 149, 9 / 149, .established), (9 / 119, 95 / 119, .unsupported)]]),
        ([("spallanzani>needham48", 1 / 4), ("needham69>spallanzani", 1 / 2)],
          [[(5 / 9, 1 / 6, .unsupported), (1 / 6, 5 / 9, .unsupported)],
            [(15 / 19, 3 / 38, .unsupported), (3 / 38, 15 / 19, .unsupported)]]),
        ([("spallanzani>needham48", 1 / 4), ("needham69>spallanzani", 1 / 2)],
          [[(5 / 9, 1 / 6, .unsupported), (1 / 6, 5 / 9, .unsupported)],
            [(15 / 19, 3 / 38, .unsupported), (3 / 38, 15 / 19, .unsupported)]]),
        ([("spallanzani>needham48", 0), ("needham69>spallanzani", 1 / 2)],
          [[(1 / 2, 1 / 4, .contested), (1 / 4, 1 / 2, .contested)],
            [(3 / 4, 1 / 8, .unsupported), (1 / 8, 3 / 4, .unsupported)]])] := by
  decide +kernel

/-- As recorded (a polemic, weight 0) the reply moves nothing: with it in the world every setting
reads as without it, in 1877 and 2013. -/
theorem R09Reply_as_polemic_six :
    six (fun r => [1877, 2013].map fun y =>
        rivalRead r (wR09.add (aReply .hypothesis)) (ksOf (wR09.add (aReply .hypothesis))) y a2r_R09_0) =
      six (fun r => [1877, 2013].map fun y => rivalRead r wR09 (ksOf wR09) y a2r_R09_0) := by
  decide +kernel

/-- REINSTATEMENT under every setting: adding Needham's reply never lowers spontaneous generation
and never raises the disbelief in it, whatever its kind, in any year at any depth. -/
theorem R09Reply_restored (r : Rules) (ks : Kinds) (k : EvidenceKind) (n y : Nat) :
    (r.opinionAtN wR09 ks n y a2_R09_0_1).belief ≤ (r.opinionAtN (wR09.add (aReply k)) ks n y a2_R09_0_1).belief
      ∧ (r.opinionAtN (wR09.add (aReply k)) ks n y a2_R09_0_1).disbelief ≤ (r.opinionAtN wR09 ks n y a2_R09_0_1).disbelief :=
  r.reinstate_of_defends wR09 ks (aReply k) a2_R09_0_1 (by cases k <;> decide +kernel) n y

/-- R05-doubt, if the doubt had weight (entered as a review, 3/5) and the ingestion experiment
answers it. Strength of the doubt in 1989 and belief in H. pylori: baseline 3/10 and 7/20; S1 3/7
and 2/7 (the answer restores less); all on 1/7 and 3/7 (it restores more than in program 11). The
1994 and 2002 verdicts hold in every setting. -/
theorem R05Doubt_if_it_had_weight_six :
    six (fun r => (r.strengths (wR05With [aDoubt .review, aKoch]) (ksOf (wR05With [aDoubt .review, aKoch])) 1989,
        [1989, 1994, 2002].map fun y =>
          rivalRead r (wR05With [aDoubt .review, aKoch]) (ksOf (wR05With [aDoubt .review, aKoch])) y a2r_R05_0)) =
      [([("doubt>marshall84", 3 / 10), ("koch>doubt", 1 / 2)],
          [[(7 / 20, 0, .unsupported), (0, 7 / 20, .unsupported)],
            [(601 / 679, 0, .established), (0, 601 / 679, .refuted)],
            [(1303 / 1381, 0, .established), (0, 1303 / 1381, .refuted)]]),
        ([("doubt>marshall84", 3 / 7), ("koch>doubt", 1 / 2)],
          [[(2 / 7, 0, .unsupported), (0, 2 / 7, .unsupported)],
            [(227 / 257, 0, .established), (0, 227 / 257, .refuted)],
            [(497 / 527, 0, .established), (0, 497 / 527, .refuted)]]),
        ([("doubt>marshall84", 3 / 10), ("koch>doubt", 1 / 2)],
          [[(7 / 20, 0, .unsupported), (0, 7 / 20, .unsupported)],
            [(601 / 679, 0, .established), (0, 601 / 679, .refuted)],
            [(1303 / 1381, 0, .established), (0, 1303 / 1381, .refuted)]]),
        ([("doubt>marshall84", 3 / 10), ("koch>doubt", 1 / 2)],
          [[(7 / 20, 0, .unsupported), (0, 7 / 20, .unsupported)],
            [(601 / 679, 0, .established), (0, 601 / 679, .refuted)],
            [(1303 / 1381, 0, .established), (0, 1303 / 1381, .refuted)]]),
        ([("doubt>marshall84", 3 / 10), ("koch>doubt", 1 / 2)],
          [[(7 / 20, 0, .unsupported), (0, 7 / 20, .unsupported)],
            [(601 / 679, 0, .established), (0, 601 / 679, .refuted)],
            [(1303 / 1381, 0, .established), (0, 1303 / 1381, .refuted)]]),
        ([("doubt>marshall84", 1 / 7), ("koch>doubt", 1 / 2)],
          [[(3 / 7, 0, .unsupported), (0, 3 / 7, .unsupported)],
            [(95 / 107, 0, .established), (0, 95 / 107, .refuted)],
            [(203 / 215, 0, .established), (0, 203 / 215, .refuted)]])] := by
  decide +kernel

/-! ## 9. R11: what S3 touches -/

/-- R11-news, Lesne 2006 by year under S3: 7/25 in 2022 and 2023 (the news report alone, as
entered), 7/10015 from 2024 (the notice at 999/1000 beside it). S3 does not start early. -/
theorem R11News_S3_lesne_by_year :
    [2022, 2023, 2024, 2025].map (fun y =>
        ((Rules.s3.itemTable wR11News (ksOf wR11News) y a2_R11b_0_0).filter (·.1 == 16541076)).map (·.2.2.1)) =
      [[7 / 25], [7 / 25], [7 / 10015], [7 / 10015]] := by
  decide +kernel

/-- The news probe with the trial dated by first publication: contested in every year under S3 and
all-on too. -/
theorem R11News_first_publication_S3 :
    [Rules.s3, .all].map (fun r => r.timeline wR11NewsFirstPub (ksOf wR11NewsFirstPub) amyloidFirstPub
        [2021, 2022, 2023, 2024, 2025]) =
      List.replicate 2 [(2021, .contested), (2022, .contested), (2023, .contested), (2024, .contested),
        (2025, .contested)] := by
  decide +kernel

/-- THE BLIND IMPORT, under S3. The 2006 News and Views that the registry types as a retraction
notice (program 11's trap), in 2006 and 2013.

* notice named correctly (PMID 38914864): S3 leaves the 2006 item as entered, so 2006 and 2013 read
  as the baseline's blind import (50/93; 279/1139, unsupported);
* the 2006 record named as the notice (what a blind import would do): S3 weighs it 999/1000, and
  Lesne 2006 is all but removed from the year it was published: 10000/19993 in 2006, 0.230 in 2013;
* no notice named: the checker reports it and S3 changes nothing. -/
theorem R11Blind_S3 :
    [2006, 2013].map (fun y => stmtRead .s3 wR11Blind (ksOf wR11Blind) y a2_R11b_0_0) =
        [(50 / 93, 0, .unsupported), (279 / 1139, 43 / 67, .unsupported)]
      ∧ [2006, 2013].map (fun y => stmtRead .s3 wR11Blind
          (Kinds.fill wR11Blind [("retraction>lesne06", .retraction 16541054)]) y a2_R11b_0_0) =
        [(10000 / 19993, 0, .unsupported), (19993 / 86613, 56627 / 86613, .unsupported)]
      ∧ checks wR11Blind (Kinds.fill wR11Blind [("retraction>lesne06", .retraction)]) =
        ["attack retraction>lesne06: kind retraction, and its statement has 2 supporting items; name the notice with `.retraction <pmid>` (until then S3 leaves this attack as entered)"]
      ∧ [2006, 2013].map (fun y => stmtRead .s3 wR11Blind
          (Kinds.fill wR11Blind [("retraction>lesne06", .retraction)]) y a2_R11b_0_0) =
        [(50 / 93, 0, .unsupported), (279 / 1139, 43 / 67, .unsupported)] := by
  decide +kernel

/-! ## 10. S06 and R03a: the probes with a re-identification -/

/-- The synthetic attacking world of program 11's probe, by the kind of the invented paper. -/
def wSynth (k : EvidenceKind) : World := wS06With (.undercut "x" (synthArtefact k) "A" 1)

/-- THE ANSWER STILL GOES IN BY HAND, one notch lower. The invented 1970 paper read as a
re-identification under S2: text-mined 0.768 against A, no verdict; in vitro 17/21 against A and B
at exactly 4/5, a pass on the line; mechanistic, RCT and meta-analysis pass. In the baseline in
vitro and mechanistic did not pass. Read as a method attack, in vitro gives the baseline 7/9. -/
theorem S06_synthetic_S2 :
    [EvidenceKind.textMined, .inVitro, .mechanistic, .rct, .metaAnalysis].map
        (fun k => rivalRead .s2 (wSynth k) (ksOf (wSynth k)) 1970 a2r_S06_0) =
      [[(147 / 1811, 1391 / 1811, .unsupported), (1820 / 2357, 147 / 2357, .unsupported)],
        [(1 / 21, 17 / 21, .refuted), (4 / 5, 1 / 35, .established)],
        [(3 / 139, 119 / 139, .refuted), (2380 / 2917, 27 / 2917, .established)],
        [(9 / 1267, 1147 / 1267, .refuted), (1480 / 1801, 27 / 12607, .established)],
        [(3 / 839, 779 / 839, .refuted), (2660 / 3233, 3 / 3233, .established)]]
      ∧ rivalRead .s2 (wSynth .inVitro) (ksMethod (wSynth .inVitro)) 1970 a2r_S06_0 =
        [(1 / 18, 7 / 9, .unsupported), (7 / 9, 1 / 18, .unsupported)] := by
  decide +kernel

/-- A RIVAL COUNTED TWICE. Rival B itself as the attacker (program 11's last probe): under S2 B
counts against A as a re-identifier and again through the rivalry read on top. The note says so; it
is not guarded. Disbelief in A: 217/268 = 0.810 in the baseline, 434/485 = 0.895 under S2. -/
theorem S06_rival_twice :
    kindNotes (wS06With (.undercut "x" a2_S06_0_1 "A" 1)) (ksOf (wS06With (.undercut "x" a2_S06_0_1 "A" 1))) =
        ["attack x: B counts against its rival A under S2, and the rivalry does the same"]
      ∧ [Rules.baseline, .s2].map (fun r => rivalRead r (wS06With (.undercut "x" a2_S06_0_1 "A" 1))
          (ksOf (wS06With (.undercut "x" a2_S06_0_1 "A" 1))) 1970 a2r_S06_0) =
        [[(9 / 536, 217 / 268, .refuted), (217 / 268, 9 / 536, .established)],
          [(9 / 970, 434 / 485, .refuted), (3689 / 4493, 27 / 8986, .established)]] := by
  decide +kernel

/-- R03a, the Cajal probe (the neuron-doctrine statement re-identifies Golgi's item) under S2. The
reticular theory is refuted in 1955 (36/41 = 0.878; the baseline probe gave 18/23) but the neuron
doctrine stops at 90/113 = 0.796: its own evidence is exactly 4/5 and whatever is left of its rival
keeps it below. With Palay too, 1956: 216/271 = 0.797. 1906 reads "unsupported" where history says
the dispute was open, as in the baseline probe. Half an answer, and the rival is counted twice. -/
theorem R03a_probe_S2 :
    kindNotes (wR03a [aCajal]) (ksOf (wR03a [aCajal])) =
        ["attack cajal88>golgi73: neuron doctrine counts against its rival reticular under S2, and the rivalry does the same"]
      ∧ [1906, 1955].map (fun y => rivalRead .s2 (wR03a [aCajal]) (ksOf (wR03a [aCajal])) y a2r_R03a_0) =
        [[(6 / 13, 1 / 13, .unsupported), (1 / 10, 3 / 5, .unsupported)],
          [(90 / 113, 1 / 226, .unsupported), (1 / 82, 36 / 41, .refuted)]]
      ∧ rivalRead .s2 (wR03a [aPalay, aCajal]) (ksOf (wR03a [aPalay, aCajal])) 1956 a2r_R03a_0 =
        [(216 / 271, 1 / 271, .unsupported), (1 / 91, 81 / 91, .refuted)] := by
  decide +kernel

/-! ## 11. The end year, the baseline and the best setting, side by side

The six rows of this study where program 03's hand-set end year changed today's mark. The end year
is run here on the SAME statements the attack worlds use (program 03's `withdrawAt` with program
03's dates: `w_R08a` 1967, `w_R08c` 1964, `w_R09` 1877, `w_R11b` 2024, `w_S06` 1970). -/

set_option synthInstance.maxSize 4096 in
/-- R08a 1974, R08c 1974, R09 1877, R09-2013, R11b 2025, S06 1970: end year; baseline attacks; the
best setting (S2 for the rivalries, S3 for the retraction). -/
theorem end_year_side_by_side :
    -- R08a, 1974: end year passes; attacks have nothing to enter
    (((rivalryW w_R08a 1974 a2r_R08a_0).asOf 1974).verdicts = [("chemiosmotic", .established), ("chemical intermediate", .refuted)]
        ∧ Rules.baseline.rivalVerdictsAt wR08a (ksOf wR08a) 1974 a2r_R08a_0 =
          [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]
        ∧ Rules.all.rivalVerdictsAt wR08a (ksOf wR08a) 1974 a2r_R08a_0 =
          [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)])
      -- R08c, 1974: end year passes; baseline does not; S2 does
      ∧ (((rivalryW w_R08c 1974 a2r_R08c_0).asOf 1974).verdicts = [("chemiosmotic", .established), ("chemical intermediate", .refuted)]
        ∧ numsH w_R08c a2r_R08c_0 1974 = [(5 / 6, 0), (0, 5 / 6)]
        ∧ Rules.baseline.rivalVerdictsAt wR08c (ksOf wR08c) 1974 a2r_R08c_0 =
          [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]
        ∧ Rules.s2.rivalVerdictsAt wR08c (ksOf wR08c) 1974 a2r_R08c_0 =
          [("chemiosmotic", .established), ("chemical intermediate", .refuted)])
      -- R09, 1877: no verdict three ways (2/3; 3/5; 12/19)
      ∧ (((rivalryW w_R09 1877 a2r_R09_0).asOf 1877).verdicts = [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)]
        ∧ numsH w_R09 a2r_R09_0 1877 = [(2 / 3, 0), (0, 2 / 3)]
        ∧ Rules.baseline.rivalVerdictsAt wR09 (ksOf wR09) 1877 a2r_R09_0 =
          [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)]
        ∧ Rules.s2.rivalVerdictsAt wR09 (ksOf wR09) 1877 a2r_R09_0 =
          [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)])
      -- R09-2013: all three pass (6/7; 9/11; 36/43)
      ∧ (((rivalryW w_R09 2013 a2r_R09_0).asOf 2013).verdicts = [("biogenesis", .established), ("spontaneous generation", .refuted)]
        ∧ numsH w_R09 a2r_R09_0 2013 = [(6 / 7, 0), (0, 6 / 7)]
        ∧ Rules.baseline.rivalVerdictsAt wR09 (ksOf wR09) 2013 a2r_R09_0 =
          [("biogenesis", .established), ("spontaneous generation", .refuted)]
        ∧ Rules.s2.rivalVerdictsAt wR09 (ksOf wR09) 2013 a2r_R09_0 =
          [("biogenesis", .established), ("spontaneous generation", .refuted)])
      -- R11b, 2025: contested three ways; S3 lands on the end year's number to four places
      ∧ (snumsH w_R11b a2_R11b_0_0 2025 = [(46 / 95, 43 / 95)]
        ∧ ((withdrawAt w_R11b 2025 a2_R11b_0_0).opinionAt 2025).verdict = .contested
        ∧ stmtRead .baseline wR11 (ksOf wR11) 2025 a2_R11b_0_0 = (2020 / 4127, 1849 / 4127, .contested)
        ∧ stmtRead .s3 wR11 (ksOf wR11) 2025 a2_R11b_0_0 = (153240 / 316459, 143233 / 316459, .contested)
        ∧ (153240 : ℚ) / 316459 - 46 / 95 < 1 / 10000)
      -- S06, 1970: end year passes; attacks have nothing to enter
      ∧ (((rivalryW w_S06 1970 a2r_S06_0).asOf 1970).verdicts = [("A", .refuted), ("B", .established)]
        ∧ Rules.baseline.rivalVerdictsAt wS06 (ksOf wS06) 1970 a2r_S06_0 = [("A", .unsupported), ("B", .unsupported)]
        ∧ Rules.all.rivalVerdictsAt wS06 (ksOf wS06) 1970 a2r_S06_0 = [("A", .unsupported), ("B", .unsupported)]) := by
  decide +kernel

/-! ## Tables: per item, original weight against effective weight, with all four on -/

#eval IO.println (Rules.all.report wR08c (ksOf wR08c) 1974 a2_R08c_0_1)
#eval IO.println (Rules.all.report wR09 (ksOf wR09) 1877 a2_R09_0_1)
#eval IO.println (Rules.all.report wR11 (ksOf wR11) 2025 a2_R11b_0_0)
#eval IO.println (Rules.all.report wR11News (ksOf wR11News) 2022 a2_R11b_0_0)

end BioLean.Stress.Attack2.Rivals03
