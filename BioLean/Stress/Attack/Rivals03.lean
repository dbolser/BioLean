import BioLean.Proto.Attack
import BioLean.Stress.Rivals

/-!
# Program 11, case study `rivals03`: program 03's withdrawals, redone as sourced attacks

A regression on history. Program 03 (`BioLean/Stress/Rivals.lean`, score column A2H) made an item
stop counting from a year set by hand (`withdrawAt`). Here each such year is replaced by an attack
(`BioLean/Proto/Attack.lean`): a statement with its own real paper, aimed at the item. Where no real
paper makes the attack, the item is left alone and what the system then says is pinned.

Written by hand. Nothing here is imported by `BioLean.lean`; check it with
`lake env lean BioLean/Stress/Attack/Rivals03.lean`. Data: `data/stress/11/rivals03/` (`record.tsv`,
`attacks.tsv`, `cases.tsv`), written by `scripts/stress/attack_rivals03.py`.

**Reviewed 2026-11-14** by a second reader who re-read every record. What changed:
* R08c is re-marked from PASS to no verdict. Its pass needed Kreil and Boyer 1964, a companion
  paper about the E. coli enzyme, counted in full as a second paper about mitochondria. The scored
  attack now cites the one paper that is about the mitochondrial material (`R08c_companion`).
* The re-identification itself is now checked against three texts (two reviews, and Boyer's own
  account); before, it rested on a title.
* Papers the first pass missed are entered as probes: Peter et al. 1963, a second report for the
  intermediate (`R08c_with_peter63`); two modern reviews for the attack (`R08c_later_reviews`);
  Needham's 1769 reply to Spallanzani, an attack on the attack (`R09Reply_*`).
* The "attack that does too much" (R11 news probe) turns out to hang on dating the lecanemab trial
  by its print year (`R11News_first_publication`).
* Kind-by-one-step pins for the scored attacks (`R08c_kind_step`, `R09_kind_step`).

**The target statements are program 03's own** (`a2_*`, "each item entered once"), imported, not
copied. Each case has three readings, pinned side by side:

* today: the core `Rivalry` on the A2 statements, no attacks (program 03's column A2);
* end year: program 03's `withdrawAt` emulation (column A2H);
* attack: a `World` holding the same statements, the same `Rivalry`, and the sourced attacks. The
  rivalry is read in one step over effective opinions (`World.rivalVerdictsAt`), as the core does.

**Cases** (the seven that carry a withdrawal in program 03, plus R03a and R05):

| case | withdrawn by hand in 03 | sourced attack here | result |
|---|---|---|---|
| R08a | an ILLUSTRATIVE 1965 report, in 1967 | none: the item stands for no one paper | as today |
| R08c, R08d | Boyer 1962 (PMID 14014715), in 1964 | Mitchell, Butler and Boyer 1964 (PMID 5871845) | R08c: no verdict, 0.789 |
| R09 | Needham 1748, in 1877 | Spallanzani 1765 (no PMID; two secondary sources read) | no verdict in 1877 |
| R11a, R11b | Lesne 2006 (PMID 16541076), in 2024 | the 2024 retraction note (PMID 38914864) | passes |
| S06 | a synthetic item | none: no real paper can exist | as today |
| R03a | Golgi 1873, in 1955 (unscored in 03) | Palay 1956 (PMID 13357542), a contradiction | no verdict |
| R05 | nothing | nothing; a doubt with no data is tried | as today |

**Score.** On program 03's 41 cases (PASS, FAIL, SILENT, INEXPRESSIBLE): today 22, 1, 15, 3; hand-set
end years 26, 0, 13, 2; sourced attacks only 23, 0, 16, 2 (24, 0, 15, 2 if the E. coli companion
paper is counted in full for R08c). Of the four passes the end years added, one survives on a real
paper (R11b, the retraction). R08a and S06 are lost because their withdrawn item is not a real
paper. R08c is lost because one in-vitro paper only halves Boyer 1962. R09 gives no verdict either
way.

**What goes wrong** (each pinned below): R08c sits on the threshold, and its verdict turns on
whether a companion paper is counted (`R08c_companion`), on the weight of one paper by one step
(`R08c_kind_step`) and on a second report nobody entered (`R08c_with_peter63`); written as a cycle
its verdict depends on the depth (`R08cCycle_by_round`); a news report flips a live dispute to
"unsupported" for a year, but only if the next trial is dated by its print year
(`R11News_timeline`, `R11News_first_publication`); a retraction leaves a fifth of the paper
(`R11_items_2025`); a registry link would retract Lesne 2006 in 2006 (`R11Blind_rewrites_history`);
a synthetic attack passes or fails with the kind invented for it (`S06_synthetic_by_kind`); a reply
to an attack, if given the weight of an experiment, undoes a pass 244 years later
(`R09Reply_if_it_had_weight`).

**Evidence kinds** are `EvidenceModel.standard` as they are. Two papers fit no kind and the choice is
mine: the retraction note is entered as `curatedDb` (Europe PMC's "Retraction of" link is a curated
database assertion), and a news investigation as `review`. Each choice has a pin showing what the
other kinds give.

**Attacking statements** carry a placeholder claim where `Claim` cannot say what the paper says
("that phosphohistidine belongs to another enzyme", "that paper is retracted"). Lean checks that
ids resolve (`World.problems`), not that the attacker is about its target.

Every theorem pins what the prototype does now, not what it should do.
-/

namespace BioLean.Stress.Attack.Rivals03
open BioLean BioLean.Proto.Attack BioLean.Stress.Rivals

/-- Belief and disbelief of each rival in `y`, read through the stored rivalry over effective
opinions (`World.rivalOpinionsAt`). With no attacks this is program 03's `nums`. -/
def rnums (w : World) (y : Nat) (r : Rivalry) : List (ℚ × ℚ) :=
  (w.rivalOpinionsAt y r).map fun p => (p.2.belief, p.2.disbelief)

/-! ## R08a. Chemiosmosis, the worked example: the withdrawn item is illustrative

Program 03 withdrew `intermediate65` in 1967. That item is ILLUSTRATIVE
(`Examples/Chemiosmosis.lean`: "reports of an isolated high-energy intermediate, later artefacts"):
it stands for a class of reports, not for a paper. No real paper can be cited as attacking it, so it
is left un-attacked. The sourced version of the same story is R08c. -/

def wR08a : World where
  statements := [a2_R08a_0_0, a2_R08a_0_1]
  rivalries := [a2r_R08a_0]

theorem R08a_clean : wR08a.problems = [] ∧ wR08a.notes = [] ∧ wR08a.layered = true := by decide +kernel

/-- No attacks: every statement reads as its own evidence gives, in every year. -/
theorem R08a_unattacked (y : Nat) (s : Statement) : wR08a.opinionAt y s = s.opinionAt y :=
  World.opinionAt_of_no_attacks wR08a y s rfl

/-- So the result is today's (A2): contested in 1965, and no verdict in 1974. -/
theorem R08a_verdicts :
    [1961, 1965, 1974].map (fun y => wR08a.rivalVerdictsAt y a2r_R08a_0) =
      [[("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)],
        [("chemiosmotic", .contested), ("chemical intermediate", .contested)],
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]] := by
  decide +kernel

/-- 1974 three ways: today 5/7, hand-set end year 5/6, sourced attacks 5/7 (there are none). -/
theorem R08a_1974_three_ways :
    nums a2r_R08a_0 1974 = [(5 / 7, 1 / 7), (1 / 7, 5 / 7)]
      ∧ numsH w_R08a a2r_R08a_0 1974 = [(5 / 6, 0), (0, 5 / 6)]
      ∧ rnums wR08a 1974 a2r_R08a_0 = [(5 / 7, 1 / 7), (1 / 7, 5 / 7)] := by
  decide +kernel

/-! ## R08c. Boyer's phosphohistidine (1962), re-identified in 1964

The one withdrawal in program 03 with a dated re-identification. The attack: the bound
phosphohistidine belongs to succinate thiokinase (substrate-level phosphorylation), so Boyer's 1962
report is not evidence of an intermediate of oxidative phosphorylation.

**Is that what happened?** Checked at review against three texts. None is the 1964 paper itself,
which has no abstract and could not be read:

* Fuhs and Hunter 2017 (PMID 28129587, full text): "Histidine phosphorylation was first reported in
  1962 when Boyer detected pHis in an enzyme intermediate of oxidative phosphorylation. The enzyme
  was subsequently revealed to be succinyl-CoA synthetase".
* Kalagiri and Hunter 2021 (PMID 34624072, full text): "Subsequent studies showed that the protein
  harboring pHis was succinyl Co-A synthetase".
* Boyer's Nobel autobiography (Les Prix Nobel 1997; nobelprize.org): "We soon found that the
  enzyme-bound phosphohistidine we had discovered was an intermediate in the substrate level
  phosphorylation of the citric acid cycle. It was not a key to oxidative phosphorylation."

**Which paper counts.** Mitchell, Butler and Boyer 1964 (PMID 5871845) is about the mitochondrial
material: it is the scored attack. Kreil and Boyer 1964 (PMID 5332854) is the companion paper on
the next pages, about the E. coli enzyme. It says nothing about mitochondria, so it does not attack
Boyer 1962, and it is not independent (same laboratory, same issue). The first pass counted it in
full, which is what made R08c pass. Here it is a sensitivity, not part of the score.

In program 03's double-entry variant PMID 5871845 was a refutation of the rival; here it is entered
once, on the attacking statement. -/

def mitoPhosphoHis : Entity .chemical :=
  ⟨"BLN:mitochondrial-bound-phosphohistidine", "the bound phosphohistidine of mitochondrial extracts (no term)"⟩
def stkPhosphoenzyme : Entity .chemical :=
  ⟨"BLN:succinate-thiokinase-phosphoenzyme", "phosphorylated succinate thiokinase (no term)"⟩

def mitchell64 : Evidence :=
  { pmid := 5871845, year := 1964, kind := .inVitro,
    note := "Mitchell RA, Butler LG, Boyer PD 1964, Biochem Biophys Res Commun 16(6):545-550: The association of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase (no abstract; direction from the title, and from PMID 28129587, PMID 34624072 and Boyer's Nobel autobiography)" }
def kreil64 : Evidence :=
  { pmid := 5332854, year := 1964, kind := .inVitro,
    note := "Kreil G, Boyer PD 1964, Biochem Biophys Res Commun 16(6):551-555: Detection of bound phosphohistidine in E. coli succinate thiokinase (no abstract; direction from the title). The companion paper: E. coli, not mitochondria" }

/-- The attacking statement. Its claim is a placeholder: `Claim` cannot say "that signal belongs to
another enzyme". One paper: the one about the mitochondrial material. -/
def thiokinase : Statement where
  id := "thiokinase"
  text := "the bound phosphohistidine of mitochondrial extracts is the phosphoenzyme of succinate thiokinase, not an intermediate of oxidative phosphorylation"
  claim := .rel Rel.isA mitoPhosphoHis stkPhosphoenzyme
  evidence := [mitchell64]

def aThiokinase : Attack := .undercut "thiokinase>boyer62" thiokinase "chemical intermediate" 14014715
/-- The first pass's attack: the companion paper counted in full. A sensitivity, not scored. -/
def aThiokinase2 : Attack :=
  .undercut "thiokinase>boyer62" { thiokinase with evidence := [mitchell64, kreil64] } "chemical intermediate" 14014715

def wR08c : World where
  statements := [a2_R08c_0_0, a2_R08c_0_1]
  attacks := [aThiokinase]
  rivalries := [a2r_R08c_0]

theorem R08c_clean : wR08c.problems = [] ∧ wR08c.notes = [] ∧ wR08c.layered = true := by decide +kernel

/-- The attack has no strength before its paper appears, then 1/2 (one in-vitro paper). -/
theorem R08c_strengths :
    wR08c.strengths 1963 = [("thiokinase>boyer62", 0)] ∧ wR08c.strengths 1964 = [("thiokinase>boyer62", 1 / 2)] := by
  decide +kernel

/-- Per item of the chemical-intermediate statement: PMID, original weight, effective weight,
undercut by. Boyer 1962 goes from 1/2 to 1/4 in 1964. It is halved, not removed. -/
theorem R08c_items :
    wR08c.itemTable 1962 a2_R08c_0_1 = [(13111237, 0, 0, []), (14014715, 1 / 2, 1 / 2, ["thiokinase>boyer62"])]
      ∧ wR08c.itemTable 1964 a2_R08c_0_1 = [(13111237, 0, 0, []), (14014715, 1 / 2, 1 / 4, ["thiokinase>boyer62"])]
      ∧ wR08c.itemTable 1974 a2_R08c_0_1 = [(13111237, 0, 0, []), (14014715, 1 / 2, 1 / 4, ["thiokinase>boyer62"])] := by
  decide +kernel

/-- The verdicts by year: none. 1964 is right (nothing was settled). 1974 should be "established"
and "refuted" and is not. 1978, the year of the Nobel Prize, reads the same as 1974: no item of
either statement is dated after 1974. -/
theorem R08c_verdicts :
    [1962, 1964, 1965, 1974, 1978].map (fun y => wR08c.rivalVerdictsAt y a2r_R08c_0) =
      [[("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)],
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)],
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)],
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)],
        [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]] := by
  decide +kernel

/-- 1974 three ways: today 5/7 (0.714), hand-set end year 5/6 (0.833), sourced attack 15/19 (0.789).
The attack moves the number the right way and stops 0.011 short of the 4/5 threshold. -/
theorem R08c_1974_three_ways :
    nums a2r_R08c_0 1974 = [(5 / 7, 1 / 7), (1 / 7, 5 / 7)]
      ∧ numsH w_R08c a2r_R08c_0 1974 = [(5 / 6, 0), (0, 5 / 6)]
      ∧ rnums wR08c 1974 a2r_R08c_0 = [(15 / 19, 1 / 19), (1 / 19, 15 / 19)]
      ∧ rnums wR08c 1978 a2r_R08c_0 = [(15 / 19, 1 / 19), (1 / 19, 15 / 19)] := by
  decide +kernel

theorem R08c_1964_three_ways :
    nums a2r_R08c_0 1964 = [(0, 1 / 2), (1 / 2, 0)]
      ∧ numsH w_R08c a2r_R08c_0 1964 = [(0, 0), (0, 0)]
      ∧ rnums wR08c 1964 a2r_R08c_0 = [(0, 1 / 4), (1 / 4, 0)] := by
  decide +kernel

/-- The same world with any list of papers behind the attack. -/
def wR08cWith (es : List Evidence) : World where
  statements := [a2_R08c_0_0, a2_R08c_0_1]
  attacks := [.undercut "thiokinase>boyer62" { thiokinase with evidence := es } "chemical intermediate" 14014715]
  rivalries := [a2r_R08c_0]

/-- THE COMPANION PAPER DECIDES THE VERDICT. 1974, with the attack resting on:
both 1964 papers in full (the first pass), 25/31 = 0.806, a pass by 0.006;
the E. coli paper alone, 15/19 = 0.789;
both, with the E. coli paper at the weight of a cross-species transfer (3/10), 135/169 = 0.799,
short by 0.001. -/
theorem R08c_companion :
    [[mitchell64, kreil64], [kreil64], [mitchell64, { kreil64 with kind := .crossSpecies }]].map
        (fun es => (rnums (wR08cWith es) 1974 a2r_R08c_0, (wR08cWith es).rivalVerdictsAt 1974 a2r_R08c_0)) =
      [([(25 / 31, 1 / 31), (1 / 31, 25 / 31)], [("chemiosmotic", .established), ("chemical intermediate", .refuted)]),
        ([(15 / 19, 1 / 19), (1 / 19, 15 / 19)], [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]),
        ([(135 / 169, 7 / 169), (7 / 169, 135 / 169)], [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)])] := by
  decide +kernel

/-- ONE STEP IN THE KIND DECIDES IT TOO. Mitchell 1964 alone, entered one weight step down
(3/10), as it is (1/2), one step up (3/5) and two up (7/10): 1974 reads 13/17 = 0.765, 15/19 =
0.789, exactly 4/5 (a pass on the threshold) and 17/21 = 0.810. -/
theorem R08c_kind_step :
    [EvidenceKind.textMined, .inVitro, .review, .mechanistic].map
        (fun k => (rnums (wR08cWith [{ mitchell64 with kind := k }]) 1974 a2r_R08c_0,
          (wR08cWith [{ mitchell64 with kind := k }]).rivalVerdictsAt 1974 a2r_R08c_0)) =
      [([(13 / 17, 7 / 85), (7 / 85, 13 / 17)], [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]),
        ([(15 / 19, 1 / 19), (1 / 19, 15 / 19)], [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]),
        ([(4 / 5, 1 / 25), (1 / 25, 4 / 5)], [("chemiosmotic", .established), ("chemical intermediate", .refuted)]),
        ([(17 / 21, 1 / 35), (1 / 35, 17 / 21)], [("chemiosmotic", .established), ("chemical intermediate", .refuted)])] := by
  decide +kernel

/-- THE ATTACK GROWS WITH THE LATER RECORD. The two modern reviews that state the re-identification,
entered as two more papers for the attack: strength 1/2 in 1974, 5/7 from 2017, 4/5 from 2021. Read
in 2017 or later the case passes (30/37 = 0.811, then 9/11). Read in 1974 it does not. Both reviews
are from one laboratory. -/
def fuhs17 : Evidence :=
  { pmid := 28129587, year := 2017, kind := .review,
    note := "Fuhs SR, Hunter T 2017, Curr Opin Cell Biol 45:8-16 (PMC5482761, full text read): 'The enzyme was subsequently revealed to be succinyl-CoA synthetase'" }
def kalagiri21 : Evidence :=
  { pmid := 34624072, year := 2021, kind := .review,
    note := "Kalagiri R, Hunter T 2021, Biochem J 478(19):3575-3596 (PMC9762275, full text read): 'Subsequent studies showed that the protein harboring pHis was succinyl Co-A synthetase'" }

theorem R08c_later_reviews :
    [1974, 2017, 2021].map (fun y => ((wR08cWith [mitchell64, fuhs17, kalagiri21]).strengths y,
        rnums (wR08cWith [mitchell64, fuhs17, kalagiri21]) y a2r_R08c_0,
        (wR08cWith [mitchell64, fuhs17, kalagiri21]).rivalVerdictsAt y a2r_R08c_0)) =
      [([("thiokinase>boyer62", 1 / 2)], [(15 / 19, 1 / 19), (1 / 19, 15 / 19)],
          [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]),
        ([("thiokinase>boyer62", 5 / 7)], [(30 / 37, 1 / 37), (1 / 37, 30 / 37)],
          [("chemiosmotic", .established), ("chemical intermediate", .refuted)]),
        ([("thiokinase>boyer62", 4 / 5)], [(9 / 11, 1 / 55), (1 / 55, 9 / 11)],
          [("chemiosmotic", .established), ("chemical intermediate", .refuted)])] := by
  decide +kernel

/-- A REPORT NOBODY ENTERED. Program 03's statement holds one report of the phosphohistidine
intermediate. The record has a second: Peter et al. 1963 (PMID 13942705), "Bound phosphohistidine
as an intermediate in a phosphorylation reaction of oxidative phosphorylation catalyzed by
mitochondrial extracts" (title only; program 09 has it). With it on the target, and the same attack
aimed at both reports, 1974 never passes. No attack: 5/8 against 1/4, which reads "contested", a
wrong verdict. One paper: 3/4, no verdict. Both 1964 papers in full: 25/32 = 0.781, no verdict.
The pass of the first pass needed this report to be absent. -/
def peter63 : Evidence :=
  { pmid := 13942705, year := 1963, kind := .inVitro,
    note := "Peter JB, Hultquist DE, DeLuca M, Kreil G, Boyer PD 1963, J Biol Chem 238:1182-1184 (no abstract; direction from the title)" }
def intermediate2 : Statement := { a2_R08c_0_1 with evidence := a2_R08c_0_1.evidence ++ [peter63] }
def rR08c2 : Rivalry := ⟨[a2_R08c_0_0, intermediate2], by decide⟩
def wR08cPeter (es : List Evidence) : World where
  statements := [a2_R08c_0_0, intermediate2]
  attacks := if es.isEmpty then [] else
    [.undercut "thiokinase>boyer62" { thiokinase with evidence := es } "chemical intermediate" 14014715,
      .undercut "thiokinase>peter63" { thiokinase with evidence := es } "chemical intermediate" 13942705]
  rivalries := [rR08c2]

theorem R08c_with_peter63 :
    (wR08cPeter [mitchell64]).problems = [] ∧ (wR08cPeter [mitchell64]).layered = true
      ∧ [[], [mitchell64], [mitchell64, kreil64]].map
        (fun es => (rnums (wR08cPeter es) 1974 rR08c2, (wR08cPeter es).rivalVerdictsAt 1974 rR08c2)) =
      [([(5 / 8, 1 / 4), (1 / 4, 5 / 8)], [("chemiosmotic", .contested), ("chemical intermediate", .contested)]),
        ([(3 / 4, 1 / 10), (1 / 10, 3 / 4)], [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)]),
        ([(25 / 32, 1 / 16), (1 / 16, 25 / 32)], [("chemiosmotic", .unsupported), ("chemical intermediate", .unsupported)])] := by
  decide +kernel

/-- TIMING, with no date on the attack: before 1964 the chemical-intermediate statement reads
exactly as its own evidence gives. -/
theorem R08c_before_1964 (y : Nat) (h : y < 1964) :
    wR08c.opinionAt y a2_R08c_0_1 = a2_R08c_0_1.opinionAt y := by
  refine World.opinionAt_before wR08c y a2_R08c_0_1 ?_
  intro a ha _ e he
  simp only [wR08c, List.mem_singleton] at ha
  subst ha
  simp only [aThiokinase, Attack.undercut, thiokinase, mitchell64, List.mem_singleton] at he
  subst he
  exact h

/-- NEVER ABOVE: in every year the effective belief in the intermediate is at most what its own
evidence gives. -/
theorem R08c_never_above (y : Nat) :
    (wR08c.opinionAt y a2_R08c_0_1).belief ≤ (a2_R08c_0_1.opinionAt y).belief :=
  World.opinionAt_belief_le wR08c y a2_R08c_0_1 (by decide +kernel)

/-- An undercut adds no disbelief: the intermediate's own effective opinion has disbelief 0 in
every year. All of its disbelief comes from the rivalry. -/
theorem R08c_no_own_disbelief (year : Nat) : (wR08c.opinionAt year a2_R08c_0_1).disbelief = 0 :=
  World.forall_opinionAt wR08c (P := (·.disbelief = 0)) (by decide +kernel) year

/-! ### R08c with the rivalry written as attacks: a cycle

`Attack.rivals` turns the stored rivalry into two mutual contradictions, evaluated to a depth
instead of in one step. Each rival is then an attacker and a target: a cycle.

Two worlds. `wR08cCycle` keeps the first pass's attack (both 1964 papers in full), because that is
where the depth matters: the loser's disbelief sits within 0.006 of the threshold.
`wR08cCycle1` is the scored attack (one paper). -/

def wR08cCycle : World where
  statements := [a2_R08c_0_0, a2_R08c_0_1]
  attacks := Attack.rivals a2r_R08c_0 ++ [aThiokinase2]

def wR08cCycle1 : World where
  statements := [a2_R08c_0_0, a2_R08c_0_1]
  attacks := Attack.rivals a2r_R08c_0 ++ [aThiokinase]

/-- The scored attack in the cycle reading, 1974, by round 0 to 8. Chemiosmosis is established at
every round from 2 on (about 0.825), where the one-step rivalry gives 0.789 and no verdict. The
intermediate is never refuted (disbelief 0.789 at round 1, 0.652 at round 2, then 0.77 to 0.78).
So the cycle reading gives half of the answer where the one-step reading gives none, on the same
papers. -/
theorem R08cCycle1_by_round :
    wR08cCycle1.problems = [] ∧ wR08cCycle1.layered = false
      ∧ (List.range 9).map (fun n => (wR08cCycle1.opinionAtN n 1974 a2_R08c_0_0).verdict) =
        [.established, .unsupported, .established, .established, .established, .established, .established,
          .established, .established]
      ∧ (List.range 9).map (fun n => (wR08cCycle1.opinionAtN n 1974 a2_R08c_0_1).disbelief) =
        [0, 15 / 19, 15 / 23, 135 / 173, 315 / 407, 4905 / 6289, 1440 / 1847, 89145 / 114301, 104715 / 134267]
      ∧ (List.range 9).map (fun n => (wR08cCycle1.opinionAtN n 1974 a2_R08c_0_1).verdict) =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported,
          .unsupported, .unsupported]
      ∧ wR08cCycle1.numsAt 1974 a2_R08c_0_0 = (1635 / 1981, 19 / 1981)
      ∧ wR08cCycle1.numsAt 1974 a2_R08c_0_1 = (23 / 407, 315 / 407) := by
  decide +kernel

theorem R08cCycle_checks :
    wR08cCycle.problems = [] ∧ wR08cCycle.layered = false
      ∧ wR08cCycle.cycles = [["chemical intermediate>chemiosmotic", "chemiosmotic>chemical intermediate"]]
      ∧ wR08cCycle.sparesAttackers = true := by
  decide +kernel

/-- With the companion paper counted. 1974 at the default depth (4 rounds): chemiosmosis is
established (0.829) but the intermediate is NOT refuted: disbelief 875/1097 (0.798). The one-step
rivalry with the same attack refutes it (0.806, `R08c_companion`). -/
theorem R08cCycle_1974 :
    wR08cCycle.numsAt 1974 a2_R08c_0_0 = (4525 / 5461, 31 / 5461)
      ∧ wR08cCycle.numsAt 1974 a2_R08c_0_1 = (37 / 1097, 875 / 1097)
      ∧ wR08cCycle.verdictAt 1974 a2_R08c_0_0 = .established
      ∧ wR08cCycle.verdictAt 1974 a2_R08c_0_1 = .unsupported := by
  decide +kernel

/-- THE VERDICT DEPENDS ON THE DEPTH. The intermediate's disbelief by round, 1 to 8: 0.806, 0.676,
0.801, 0.798, 0.801, 0.801, 0.801, 0.801. It settles just above 4/5, but the default depth is round
4, the one round after the first two that falls below. So "refuted" at rounds 1, 3, 5, 6, 7, 8 and
"unsupported" at rounds 2 and 4. -/
theorem R08cCycle_by_round :
    (List.range 9).map (fun n => (wR08cCycle.opinionAtN n 1974 a2_R08c_0_1).disbelief) =
      [0, 25 / 31, 25 / 37, 125 / 156, 875 / 1097, 22625 / 28241, 13250 / 16541, 682625 / 852071,
        799625 / 998117]
      ∧ (List.range 9).map (fun n => (wR08cCycle.opinionAtN n 1974 a2_R08c_0_1).verdict) =
        [.unsupported, .refuted, .unsupported, .refuted, .unsupported, .refuted, .refuted, .refuted, .refuted] := by
  decide +kernel

/-- The proved bracket is on belief, and it is tight here: chemiosmosis lies between 0.8285 and
0.8286 at every depth from 4 on. The bracket says nothing about disbelief, which is where the
verdict flips. -/
theorem R08cCycle_bracket :
    wR08cCycle.bracketAt 1974 a2_R08c_0_0 = (5300 / 6397, 4525 / 5461)
      ∧ wR08cCycle.bracketAt 1974 a2_R08c_0_1 = (936 / 28241, 37 / 1097) := by
  decide +kernel

theorem R08cCycle_between (m : Nat) (hm : 4 ≤ m) :
    5300 / 6397 ≤ (wR08cCycle.opinionAtN m 1974 a2_R08c_0_0).belief
      ∧ (wR08cCycle.opinionAtN m 1974 a2_R08c_0_0).belief ≤ 4525 / 5461 := by
  have h := World.opinionAtN_between wR08cCycle (by decide +kernel) 1974 (s := a2_R08c_0_0)
    (by decide +kernel) 2 m (by omega)
  have h5 : (wR08cCycle.opinionAtN (2 * 2 + 1) 1974 a2_R08c_0_0).belief = 5300 / 6397 := by decide +kernel
  have h4 : (wR08cCycle.opinionAtN (2 * 2) 1974 a2_R08c_0_0).belief = 4525 / 5461 := by decide +kernel
  rw [h5, h4] at h
  exact h

/-! ## R08d. The same attack with conformational coupling as a third statement

Program 03 marks this SILENT under every reading: conformational coupling has three in-vitro
papers and stays at 3/4. The attack does not change that. It does settle the pair by 1974, with
the one-paper attack that leaves R08c short: here the chemiosmotic statement also holds Boyer's
1973 paper (PMID 4517936), a sixth in-vitro item. Read at review, that abstract argues for
conformational coupling and does not mention a proton gradient; counting it for chemiosmosis is
program 03's choice. -/

def wR08d : World where
  statements := [a2_R08d_0_0, a2_R08d_0_1, a2_R08d_1_0]
  attacks := [aThiokinase]
  rivalries := [a2r_R08d_0]

theorem R08d_clean : wR08d.problems = [] ∧ wR08d.notes = [] ∧ wR08d.layered = true := by decide +kernel

theorem R08d_verdicts :
    [1974, 1977, 1997].map (fun y => (wR08d.rivalVerdictsAt y a2r_R08d_0, wR08d.verdictAt y a2_R08d_1_0)) =
      [([("chemiosmotic", .established), ("chemical intermediate", .refuted)], .unsupported),
        ([("chemiosmotic", .established), ("chemical intermediate", .refuted)], .unsupported),
        ([("chemiosmotic", .established), ("chemical intermediate", .refuted)], .unsupported)] := by
  decide +kernel

/-- 1997 three ways: today 19/23, end year 19/21, attack 57/65 (0.877). Conformational coupling is
3/4 in all three. -/
theorem R08d_1997_three_ways :
    nums a2r_R08d_0 1997 = [(19 / 23, 2 / 23), (2 / 23, 19 / 23)]
      ∧ numsH w_R08d a2r_R08d_0 1997 = [(19 / 21, 0), (0, 19 / 21)]
      ∧ rnums wR08d 1997 a2r_R08d_0 = [(57 / 65, 2 / 65), (2 / 65, 57 / 65)]
      ∧ wR08d.numsAt 1997 a2_R08d_1_0 = (3 / 4, 0) := by
  decide +kernel

/-- 1974: today has no verdict (3/4), the attack gives one (9/11 = 0.818). -/
theorem R08d_1974 :
    nums a2r_R08d_0 1974 = [(3 / 4, 1 / 8), (1 / 8, 3 / 4)]
      ∧ rnums wR08d 1974 a2r_R08d_0 = [(9 / 11, 1 / 22), (1 / 22, 9 / 11)] := by
  decide +kernel

/-! ## R09. Needham's broths (1748), attacked by Spallanzani (1765)

Program 03 withdrew Needham in 1877, a year picked near the expected verdict. The historical attack
on Needham's method is Spallanzani's: he repeated the experiments and found errors in them. It has
no PMID and no DOI and was not read. Its title, year and finding are checked against two secondary
sources: the abstract of Mancini et al. 2007 (PMID 17940406), and, at review, the text of
Castellani 1991 (doi:10.3406/dhs.1991.1797, read on persee.fr): the Saggio, Modena 1765, was "un
examen critique sévère et documenté de la théorie et du travail expérimental de Needham et de
Buffon". The same source says the book had few echoes at the time. The prototype has no way to
say that: the attack counts at 1/2 from 1765 whoever read it. -/

def spallanzani65 : Evidence :=
  { pmid := 0, year := 1765, kind := .inVitro,
    note := "Spallanzani L 1765, Saggio di osservazioni microscopiche concernenti il sistema della generazione dei signori di Needham e Buffon, Modena. No PMID or DOI; primary not read. Title: Crossref doi:10.1086/357840. Year and place: Castellani 1991, doi:10.3406/dhs.1991.1797 (text, p. 85) and PMID 11197186. Finding: PMID 17940406 (abstract) and Castellani 1991 (text, pp. 85 and 90)" }

def spallanzani : Statement where
  id := "spallanzani"
  text := "Needham's experiments contain errors: repeated with variations, the heated sealed broths do not teem"
  claim := .notRel ⟨.ro, 1000, false⟩ cell nonLiving
  evidence := [spallanzani65]

def aSpallanzani : Attack := .undercut "spallanzani>needham48" spallanzani "spontaneous generation" 0 "needham48"

def wR09 : World where
  statements := [a2_R09_0_0, a2_R09_0_1]
  attacks := [aSpallanzani]
  rivalries := [a2r_R09_0]

theorem R09_clean : wR09.problems = [] ∧ wR09.notes = [] ∧ wR09.layered = true := by decide +kernel

/-- Needham's item: 1/2 until 1765, 1/4 from then on. One in-vitro paper halves it. -/
theorem R09_items :
    wR09.itemTable 1748 a2_R09_0_1 = [(0, 1 / 2, 1 / 2, ["spallanzani>needham48"])]
      ∧ wR09.itemTable 1765 a2_R09_0_1 = [(0, 1 / 2, 1 / 4, ["spallanzani>needham48"])]
      ∧ wR09.itemTable 1877 a2_R09_0_1 = [(0, 1 / 2, 1 / 4, ["spallanzani>needham48"])] := by
  decide +kernel

/-- No verdict in 1861 or 1877. In 2013, when the textbook item arrives: biogenesis established,
spontaneous generation refuted. -/
theorem R09_verdicts :
    [1748, 1765, 1861, 1877, 2013].map (fun y => wR09.rivalVerdictsAt y a2r_R09_0) =
      [[("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
        [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
        [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
        [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
        [("biogenesis", .established), ("spontaneous generation", .refuted)]] := by
  decide +kernel

/-- 1877 three ways: today contested (a wrong verdict), end year 2/3, attack 3/5. The attack does
less than the hand-set year, because Needham keeps a quarter. -/
theorem R09_1877_three_ways :
    nums a2r_R09_0 1877 = [(1 / 2, 1 / 4), (1 / 4, 1 / 2)]
      ∧ (a2r_R09_0.asOf 1877).verdicts = [("biogenesis", .contested), ("spontaneous generation", .contested)]
      ∧ numsH w_R09 a2r_R09_0 1877 = [(2 / 3, 0), (0, 2 / 3)]
      ∧ rnums wR09 1877 a2r_R09_0 = [(3 / 5, 1 / 10), (1 / 10, 3 / 5)] := by
  decide +kernel

/-- 2013 three ways: today 3/4 (no verdict), end year 6/7, attack 9/11 (0.818). -/
theorem R09_2013_three_ways :
    nums a2r_R09_0 2013 = [(3 / 4, 1 / 8), (1 / 8, 3 / 4)]
      ∧ numsH w_R09 a2r_R09_0 2013 = [(6 / 7, 0), (0, 6 / 7)]
      ∧ rnums wR09 2013 a2r_R09_0 = [(9 / 11, 1 / 22), (1 / 22, 9 / 11)] := by
  decide +kernel

/-- The other way to enter Spallanzani: as a contradiction of spontaneous generation instead of an
undercut of Needham. It is worse. Spontaneous generation reads "contested" from 1765 to 1861 on one
paper each way, and in 2013 it is not refuted (7/9). -/
def wR09Contra : World where
  statements := [a2_R09_0_0, a2_R09_0_1]
  attacks := [.contradict "spallanzani>sg" spallanzani "spontaneous generation"]
  rivalries := [a2r_R09_0]

theorem R09_as_contradiction :
    [1765, 1861, 1877, 2013].map (fun y => (rnums wR09Contra y a2r_R09_0, wR09Contra.rivalVerdictsAt y a2r_R09_0)) =
      [([(0, 1 / 3), (1 / 3, 1 / 3)], [("biogenesis", .unsupported), ("spontaneous generation", .contested)]),
        ([(2 / 5, 1 / 5), (1 / 4, 1 / 2)], [("biogenesis", .unsupported), ("spontaneous generation", .contested)]),
        ([(4 / 7, 1 / 7), (1 / 5, 3 / 5)], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)]),
        ([(4 / 5, 1 / 15), (1 / 9, 7 / 9)], [("biogenesis", .established), ("spontaneous generation", .unsupported)])] := by
  decide +kernel

/-- ONE STEP IN THE KIND. Spallanzani 1765 one weight step down (3/10), as it is (1/2), one up
(3/5), two up (7/10). 1877 gives no verdict in every row (the best is 17/27 = 0.630). 2013 passes
in every row but the first (39/49 = 0.796). -/
def wR09Kind (k : EvidenceKind) : World where
  statements := [a2_R09_0_0, a2_R09_0_1]
  attacks := [.undercut "spallanzani>needham48" { spallanzani with evidence := [{ spallanzani65 with kind := k }] } "spontaneous generation" 0 "needham48"]
  rivalries := [a2r_R09_0]

theorem R09_kind_step :
    [EvidenceKind.textMined, .inVitro, .review, .mechanistic].map
        (fun k => ((rnums (wR09Kind k) 1877 a2r_R09_0).map (·.1), (wR09Kind k).rivalVerdictsAt 1877 a2r_R09_0,
          (rnums (wR09Kind k) 2013 a2r_R09_0).map (·.1), (wR09Kind k).rivalVerdictsAt 2013 a2r_R09_0)) =
      [([13 / 23, 7 / 46], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
          [39 / 49, 1 / 14], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)]),
        ([3 / 5, 1 / 10], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
          [9 / 11, 1 / 22], [("biogenesis", .established), ("spontaneous generation", .refuted)]),
        ([8 / 13, 1 / 13], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
          [24 / 29, 1 / 29], [("biogenesis", .established), ("spontaneous generation", .refuted)]),
        ([17 / 27, 1 / 18], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)],
          [51 / 61, 3 / 122], [("biogenesis", .established), ("spontaneous generation", .refuted)])] := by
  decide +kernel

/-! ### R09: Needham answered. An attack on the attack, from the record

Found at review. Needham had Spallanzani's essay translated into French and published it in 1769
with his own notes: "Les Nouvelles Observations de Needham, qui faisait suivre la traduction
française de la dissertation de Spallanzani d'un volumineux appareil critique, avaient une fonction
purement polémique" (Castellani 1991, p. 91; the edition is his note 5, p. 89). The reply itself
was not read, so what it argues is not entered. A probe, not part of the score.

What kind is a polemical reply? If it reports no new experiment it is `hypothesis`, weight 0, and
nothing moves. If it is given the weight of an experiment, it halves Spallanzani's attack from
1769. -/

def needham69 (k : EvidenceKind) : Evidence :=
  { pmid := 0, year := 1769, kind := k,
    note := "Needham JT 1769, notes to: Nouvelles recherches sur les decouvertes microscopiques et la generation des corps organises, ouvrage traduit de l'italien de M. l'abbe Spallanzani, Londres et Paris, Lacombe. No PMID or DOI; primary not read. Existence, year and character: Castellani 1991, doi:10.3406/dhs.1991.1797 (text, pp. 89 and 91)" }

def needhamReply (k : EvidenceKind) : Statement where
  id := "needham reply"
  text := "Spallanzani's criticism of the 1748 experiments does not hold (Needham's reply; its argument was not read)"
  claim := .rel ⟨.ro, 1000, false⟩ cell nonLiving
  evidence := [needham69 k]

def aReply (k : EvidenceKind) : Attack := .counter "needham69>spallanzani" (needhamReply k) "spallanzani>needham48"

theorem R09Reply_clean :
    (wR09.add (aReply .hypothesis)).problems = [] ∧ (wR09.add (aReply .hypothesis)).notes = []
      ∧ (wR09.add (aReply .inVitro)).problems = [] ∧ (wR09.add (aReply .inVitro)).layered = true := by
  decide +kernel

/-- As a polemic with no data (weight 0): the reply has strength 0 and every number is as without
it. -/
theorem R09Reply_as_polemic :
    [1769, 1877, 2013].map (fun y => ((wR09.add (aReply .hypothesis)).strengths y,
        rnums (wR09.add (aReply .hypothesis)) y a2r_R09_0)) =
      [([("spallanzani>needham48", 1 / 2), ("needham69>spallanzani", 0)], [(0, 1 / 4), (1 / 4, 0)]),
        ([("spallanzani>needham48", 1 / 2), ("needham69>spallanzani", 0)], [(3 / 5, 1 / 10), (1 / 10, 3 / 5)]),
        ([("spallanzani>needham48", 1 / 2), ("needham69>spallanzani", 0)], [(9 / 11, 1 / 22), (1 / 22, 9 / 11)])] := by
  decide +kernel

/-- IF THE REPLY HAD THE WEIGHT OF AN EXPERIMENT (in vitro, 1/2): Spallanzani's attack falls from
1/2 to 1/4 in 1769, Needham's broths come back from 1/4 to 3/8, and the 2013 pass is gone:
biogenesis 15/19 = 0.789, no verdict. A reply from 1769 undoes a verdict 244 years later, because
nothing in the prototype attacks the reply in turn unless someone enters that too. -/
theorem R09Reply_if_it_had_weight :
    (wR09.add (aReply .inVitro)).strengths 1769 = [("spallanzani>needham48", 1 / 4), ("needham69>spallanzani", 1 / 2)]
      ∧ (wR09.add (aReply .inVitro)).itemTable 1877 a2_R09_0_1 = [(0, 1 / 2, 3 / 8, ["spallanzani>needham48"])]
      ∧ [1877, 2013].map (fun y => (rnums (wR09.add (aReply .inVitro)) y a2r_R09_0,
          (wR09.add (aReply .inVitro)).rivalVerdictsAt y a2r_R09_0)) =
        [([(5 / 9, 1 / 6), (1 / 6, 5 / 9)], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)]),
          ([(15 / 19, 3 / 38), (3 / 38, 15 / 19)], [("biogenesis", .unsupported), ("spontaneous generation", .unsupported)])] := by
  decide +kernel

/-- REINSTATEMENT on a real exchange: adding Needham's reply never lowers spontaneous generation,
in any year at any depth, whatever its kind, and never lifts it above its own evidence. -/
theorem R09Reply_restored (k : EvidenceKind) (n y : Nat) :
    (wR09.opinionAtN n y a2_R09_0_1).belief ≤ ((wR09.add (aReply k)).opinionAtN n y a2_R09_0_1).belief :=
  World.reinstate_of_defends wR09 (aReply k) a2_R09_0_1 (by cases k <;> decide +kernel) n y

theorem R09Reply_never_above (y : Nat) :
    ((wR09.add (aReply .inVitro)).opinionAt y a2_R09_0_1).belief ≤ (a2_R09_0_1.opinionAt y).belief :=
  World.opinionAt_belief_le _ y a2_R09_0_1 (by decide +kernel)

/-! ## R11a and R11b. Lesne et al. 2006, retracted in 2024

The attack is the retraction note itself (PMID 38914864; Europe PMC type "Retraction Notice",
linked "Retraction of" PMID 16541076). Its text, read at review on nature.com: "Concerns have been
raised regarding figures in this article, including Fig. 2c and Supplementary Fig. 4, which show
signs of excessive manipulation, including splicing, duplication and the use of an eraser tool. The
data cannot be verified from the records." So it is an undercut of that paper's data and says
nothing about the amyloid hypothesis. It is entered as `curatedDb`, weight 4/5: no kind fits a
retraction note, and the link is a curated database assertion. One statement, no rivalry, as in
program 03. -/

def lesne2006 : Entity .chemical := ⟨"BLN:PMID-16541076", "the publication Lesne et al. 2006 (placeholder)"⟩
def retractedPaper : Entity .chemical := ⟨"BLN:retracted-publication", "a retracted publication (placeholder)"⟩

def retractionNote : Evidence :=
  { pmid := 38914864, year := 2024, kind := .curatedDb,
    note := "Retraction Note, Nature 631(8019):240, published 24 June 2024, doi:10.1038/s41586-024-07691-8. Europe PMC: type Retraction Notice, 'Retraction of' PMID 16541076; no abstract. Text read on nature.com: 'The authors wish to retract this article ... The data cannot be verified from the records'; 'Sylvain Lesne disagrees with the retraction'" }

def retraction : Statement where
  id := "retraction"
  text := "Lesne et al. 2006 (PMID 16541076) is retracted"
  claim := .rel Rel.isA lesne2006 retractedPaper
  evidence := [retractionNote]

def aRetraction : Attack := .undercut "retraction>lesne06" retraction "amyloid causes AD" 16541076

def wR11 : World where
  statements := [a2_R11b_0_0]
  attacks := [aRetraction]

theorem R11_clean : wR11.problems = [] ∧ wR11.notes = [] ∧ wR11.layered = true := by decide +kernel

/-- R11a and R11b are the same statement in program 03. -/
theorem R11_same_statement : a2_R11a_0_0.evidence = a2_R11b_0_0.evidence := rfl

/-- The timeline: contested from 2013 on, before and after the retraction. -/
theorem R11_timeline :
    wR11.timeline a2_R11b_0_0 [1992, 2006, 2013, 2023, 2024, 2025] =
      [(1992, .unsupported), (2006, .unsupported), (2013, .contested), (2023, .contested),
        (2024, .contested), (2025, .contested)] := by
  decide +kernel

/-- R11a: 2023 is untouched (60/109, 43/109). R11b: 2025 differs from 2023 and is still contested:
today (60/109, 43/109), end year (46/95, 43/95), attack (2020/4127, 1849/4127), that is belief 0.550,
0.484 and 0.489. -/
theorem R11_three_ways :
    wR11.numsAt 2023 a2_R11b_0_0 = (60 / 109, 43 / 109)
      ∧ snums a2_R11b_0_0 2025 = [(60 / 109, 43 / 109)]
      ∧ snumsH w_R11b a2_R11b_0_0 2025 = [(46 / 95, 43 / 95)]
      ∧ wR11.numsAt 2025 a2_R11b_0_0 = (2020 / 4127, 1849 / 4127) := by
  decide +kernel

/-- Per item in 2025. Lesne 2006 goes from 7/10 to 7/50: it keeps a fifth of its weight. A
retraction cannot remove a paper. -/
theorem R11_items_2025 :
    wR11.itemTable 2025 a2_R11b_0_0 =
      [(1671712, 1 / 2, 1 / 2, []), (1566067, 0, 0, []), (16541076, 7 / 10, 7 / 50, ["retraction>lesne06"]),
        (22801501, 1 / 2, 1 / 2, []), (23883379, 17 / 20, 17 / 20, []), (26007212, 3 / 5, 3 / 5, []),
        (36449413, 17 / 20, 17 / 20, [])] := by
  decide +kernel

/-- Before 2024 nothing has changed, with no date on the attack. -/
theorem R11_before_2024 (y : Nat) (h : y < 2024) :
    wR11.opinionAt y a2_R11b_0_0 = a2_R11b_0_0.opinionAt y := by
  refine World.opinionAt_before wR11 y a2_R11b_0_0 ?_
  intro a ha _ e he
  simp only [wR11, List.mem_singleton] at ha
  subst ha
  simp only [aRetraction, Attack.undercut, retraction, retractionNote, List.mem_singleton] at he
  subst he
  exact h

/-- In no year is the amyloid statement refuted: disbelief stays below 4/5. -/
theorem R11_never_refuted (year : Nat) : (wR11.opinionAt year a2_R11b_0_0).disbelief < 4 / 5 :=
  World.forall_opinionAt wR11 (P := (·.disbelief < 4 / 5)) (by decide +kernel) year

/-- Seen on the way, and nothing to do with attacks: in 2012 the statement reads "established"
(13/16), today and here. Three supporting papers are in and the first refuting one is a year away.
Program 03 did not score 2012. -/
theorem R11_established_2012 :
    snums a2_R11b_0_0 2012 = [(13 / 16, 0)] ∧ wR11.verdictAt 2012 a2_R11b_0_0 = .established := by
  decide +kernel

/-- THE KIND IS A CHOICE. The same note entered as each kind, belief and disbelief in 2025:
definitional 0.4842 (the hand-set end year gives 46/95 = 0.4842), curatedDb 0.489, review 0.497,
observational 0.501, text-mined 0.514. All contested: this verdict does not hang on the choice. -/
def wR11Kind (k : EvidenceKind) : World where
  statements := [a2_R11b_0_0]
  attacks := [.undercut "retraction>lesne06" { retraction with evidence := [{ retractionNote with kind := k }] } "amyloid causes AD" 16541076]

theorem R11_kind_sensitivity :
    [EvidenceKind.definitional, .curatedDb, .review, .observational, .textMined].map
        (fun k => ((wR11Kind k).numsAt 2025 a2_R11b_0_0, (wR11Kind k).verdictAt 2025 a2_R11b_0_0)) =
      [((153240 / 316459, 143233 / 316459), .contested), ((2020 / 4127, 1849 / 4127), .contested),
        ((145 / 292, 129 / 292), .contested), ((640 / 1277, 559 / 1277), .contested),
        ((880 / 1713, 731 / 1713), .contested)] := by
  decide +kernel

/-! ### R11 with the 2022 news investigation as a first paper for the attack

Piller 2022 (PMID 35862524, Science, type "News", title "Blots on a field?") reports signs of
fabrication in Alzheimer's articles. Its abstract does not name Lesne 2006, so that it bears on this
item is NOT verified from Europe PMC (the article itself could not be fetched). Entered as `review`
(3/5); no kind fits a news report. A probe, not part of the score.

Europe PMC links two replies to it, both letters in Science with no abstract and neither read:
Selkoe and Cummings 2022 (PMID 36007030, "News story miscasts Alzheimer's science") and Ashe 2022
(PMID 36007039, "Alzheimer's target still viable but untested"). They would be attacks on this
attack. They are not entered: their direction is known from titles only. -/

def piller22 : Evidence :=
  { pmid := 35862524, year := 2022, kind := .review,
    note := "Piller C 2022, Science 377(6604):358-363, type News, title 'Blots on a field?'. Abstract: 'A neuroscience image sleuth finds signs of fabrication in scores of Alzheimer's articles, threatening a reigning theory of the disease'. The abstract does not name Lesne 2006: target UNVERIFIED" }

def wR11News : World where
  statements := [a2_R11b_0_0]
  attacks := [.undercut "retraction>lesne06" { retraction with evidence := [piller22, retractionNote] } "amyloid causes AD" 16541076]

/-- The attack builds up with no date set: strength 0, then 3/5 from 2022, then 11/13 from 2024. -/
theorem R11News_strengths :
    [2021, 2022, 2024].map (fun y => wR11News.strengths y) =
      [[("retraction>lesne06", 0)], [("retraction>lesne06", 3 / 5)], [("retraction>lesne06", 11 / 13)]] := by
  decide +kernel

/-- AN ATTACK THAT DOES TOO MUCH. In 2022 the news report takes a live dispute from "contested"
(26/75, 43/75) to "unsupported" (43/190 = 0.226, below the 1/4 line). The 2023 trial brings it back.
The belief side of this statement in 2022 is Lesne 2006 and two observational papers, so one paper
at 3/5 against one item flips the verdict. -/
theorem R11News_timeline :
    wR11News.timeline a2_R11b_0_0 [2021, 2022, 2023, 2024, 2025] =
      [(2021, .contested), (2022, .unsupported), (2023, .contested), (2024, .contested), (2025, .contested)]
      ∧ wR11.numsAt 2022 a2_R11b_0_0 = (26 / 75, 43 / 75)
      ∧ wR11News.numsAt 2022 a2_R11b_0_0 = (43 / 190, 129 / 190)
      ∧ wR11News.numsAt 2023 a2_R11b_0_0 = (145 / 292, 129 / 292)
      ∧ wR11News.numsAt 2025 a2_R11b_0_0 = (1355 / 2776, 1247 / 2776) := by
  decide +kernel

/-- THE FLIP HANGS ON A DATE CONVENTION. The lecanemab trial (PMID 36449413) is dated 2023 here, as
in program 03 and as Europe PMC's publication year: the print issue is 5 January 2023. PubMed's
electronic publication date is November 2022. Dated by first publication, the trial and the news
report fall in the same year, and the statement reads "contested" in every year: 2022 is
(145/292, 129/292). The one wrong verdict above is the gap between a July news report and a print
date, at a resolution of one year. -/
def amyloidFirstPub : Statement :=
  { a2_R11b_0_0 with evidence := a2_R11b_0_0.evidence.map fun e => if e.pmid == 36449413 then { e with year := 2022 } else e }

def wR11NewsFirstPub : World where
  statements := [amyloidFirstPub]
  attacks := [.undercut "retraction>lesne06" { retraction with evidence := [piller22, retractionNote] } "amyloid causes AD" 16541076]

theorem R11News_first_publication :
    wR11NewsFirstPub.problems = []
      ∧ wR11NewsFirstPub.timeline amyloidFirstPub [2021, 2022, 2023, 2024, 2025] =
        [(2021, .contested), (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested)]
      ∧ wR11NewsFirstPub.numsAt 2022 amyloidFirstPub = (145 / 292, 129 / 292) := by
  decide +kernel

/-! ### R11: what a blind import of Europe PMC's retraction links would do

Europe PMC and PubMed list two "Retraction in" records for PMID 16541076. One is the 2024 note. The
other is PMID 16541054, a 2006 News and Views about the paper ("RETRACTED ARTICLE: A needle from
the haystack"), typed "News; Retraction Notice" and linked "Retraction of" 16541076. Read at review
on nature.com: the News and Views was itself retracted by its authors on 24 June 2024, because the
paper it discussed was retracted. So the registry has typed a retracted article as a retraction
notice. Taken at face value it attacks Lesne 2006 from 2006, the year it was published. Not part
of the score. -/

def newsAndViews06 : Evidence :=
  { pmid := 16541054, year := 2006, kind := .curatedDb,
    note := "Morris R, Mucke L 2006, Nature 440(7082):284-285, a News and Views, itself retracted on 24 June 2024 (change history on nature.com, read). Europe PMC and PubMed type it 'News; Retraction Notice' and link it 'Retraction of' 16541076: a registry error. It is a retracted article, not a notice, and nothing was retracted in 2006" }

def wR11Blind : World where
  statements := [a2_R11b_0_0]
  attacks := [.undercut "retraction>lesne06" { retraction with evidence := [newsAndViews06, retractionNote] } "amyloid causes AD" 16541076]

/-- Lesne 2006 is then weakened from 2006: belief 50/93 instead of 10/13 that year, and 2013 reads
"unsupported" (belief 279/1139 = 0.245) instead of "contested". -/
theorem R11Blind_rewrites_history :
    wR11Blind.numsAt 2006 a2_R11b_0_0 = (50 / 93, 0) ∧ snums a2_R11b_0_0 2006 = [(10 / 13, 0)]
      ∧ wR11Blind.numsAt 2013 a2_R11b_0_0 = (279 / 1139, 43 / 67)
      ∧ wR11Blind.verdictAt 2013 a2_R11b_0_0 = .unsupported
      ∧ wR11.verdictAt 2013 a2_R11b_0_0 = .contested := by
  decide +kernel

/-! ## S06. Synthetic: an early artefact, withdrawn by hand in 1970

Every paper here is SYNTHETIC (PMIDs 1 to 4 are not real). No real paper can attack a synthetic
item, so under "sourced attacks only" it is left alone and reads as today. The synthetic attacks
below are a probe, not part of the score. -/

def wS06 : World where
  statements := [a2_S06_0_0, a2_S06_0_1]
  rivalries := [a2r_S06_0]

theorem S06_clean : wS06.problems = [] ∧ wS06.notes = [] ∧ wS06.layered = true := by decide +kernel

/-- 1970 three ways: today 7/10, end year 14/17, sourced attacks 7/10 (there are none). -/
theorem S06_1970_three_ways :
    nums a2r_S06_0 1970 = [(3 / 20, 7 / 10), (7 / 10, 3 / 20)]
      ∧ numsH w_S06 a2r_S06_0 1970 = [(0, 14 / 17), (14 / 17, 0)]
      ∧ rnums wS06 1970 a2r_S06_0 = [(3 / 20, 7 / 10), (7 / 10, 3 / 20)]
      ∧ wS06.rivalVerdictsAt 1970 a2r_S06_0 = [("A", .unsupported), ("B", .unsupported)] := by
  decide +kernel

/-- SYNTHETIC attacking statement: one invented 1970 paper of kind `k` saying the 1960 result was
an artefact. -/
def synthArtefact (k : EvidenceKind) : Statement where
  id := "artefact"
  text := "SYNTHETIC: the 1960 result for A was an artefact"
  claim := .rel Rel.isA sX sB
  evidence := [{ pmid := 4, year := 1970, kind := k, note := "SYNTHETIC" }]

def wS06With (a : Attack) : World where
  statements := [a2_S06_0_0, a2_S06_0_1]
  attacks := [a]
  rivalries := [a2r_S06_0]

/-- THE ANSWER STILL GOES IN BY HAND, through the kind of the invented paper. Disbelief in A in
1970: in-vitro 7/9 (0.778) and mechanistic 119/149 (0.799) give no verdict; an RCT 259/319 (0.812)
and a meta-analysis 133/163 (0.816) pass. The last row uses rival B itself as the attacker (its two
1970 papers, strength 14/17): 217/268 (0.810), a pass, with B's papers used twice. -/
theorem S06_synthetic_by_kind :
    [Attack.undercut "x" (synthArtefact .inVitro) "A" 1, .undercut "x" (synthArtefact .mechanistic) "A" 1,
        .undercut "x" (synthArtefact .rct) "A" 1, .undercut "x" (synthArtefact .metaAnalysis) "A" 1,
        .undercut "x" a2_S06_0_1 "A" 1].map
        (fun a => (rnums (wS06With a) 1970 a2r_S06_0, (wS06With a).rivalVerdictsAt 1970 a2r_S06_0)) =
      [([(1 / 18, 7 / 9), (7 / 9, 1 / 18)], [("A", .unsupported), ("B", .unsupported)]),
        ([(9 / 298, 119 / 149), (119 / 149, 9 / 298)], [("A", .unsupported), ("B", .unsupported)]),
        ([(9 / 638, 259 / 319), (259 / 319, 9 / 638)], [("A", .refuted), ("B", .established)]),
        ([(3 / 326, 133 / 163), (133 / 163, 3 / 326)], [("A", .refuted), ("B", .established)]),
        ([(9 / 536, 217 / 268), (217 / 268, 9 / 536)], [("A", .refuted), ("B", .established)])] := by
  decide +kernel

/-! ## R03a. Golgi 1873 and the neuron doctrine

Program 03 did not score a withdrawal here; its review showed that Golgi withdrawn in 1955 passes at
exactly 4/5. No verified paper was found that undercuts Golgi's 1873 observation as an observation.
What was found:

* Palay 1956 (PMID 13357542): electron microscopy of rat brain synapses, "without any protoplasmic
  continuity across the synapse". It contradicts the reticular claim; it says nothing about Golgi's
  preparation. Entered as a contradiction. This is the scored world.
* Cajal 1888 can be read as an undercut: with Golgi's own stain the fibres end freely. But Cajal
  1888 is already the neuron doctrine's first item (entered once), it has no PMID or DOI, and it
  was not read (its finding is checked against PMID 17027775). The probe below lets the
  neuron-doctrine statement itself undercut Golgi's item. Not part of the score. -/

def palay56paper : Evidence :=
  { pmid := 13357542, year := 1956, kind := .observational,
    note := "Palay SL 1956, J Biophys Biochem Cytol 2(4 Suppl):193-202, doi:10.1083/jcb.2.4.193: 'Close apposition of the limiting membranes of presynaptic and postsynaptic cells without any protoplasmic continuity across the synapse'" }

def palay56 : Statement where
  id := "palay56"
  text := "synapses of rat medulla, cerebellar and cerebral cortex show no protoplasmic continuity: a cleft of about 200 A separates the membranes"
  claim := .notRel ⟨.ro, 2150, false⟩ (neuron.inCtx { taxon := some vertebrata }) neuron
  evidence := [palay56paper]

def aPalay : Attack := .contradict "palay56>reticular" palay56 "reticular"
/-- Probe: the neuron-doctrine statement undercuts Golgi's item (the paper behind it is Cajal 1888). -/
def aCajal : Attack := .undercut "cajal88>golgi73" a2_R03a_0_0 "reticular" 0 "golgi73"

def wR03a (as : List Attack) : World where
  statements := [a2_R03a_0_0, a2_R03a_0_1]
  attacks := as
  rivalries := [a2r_R03a_0]

theorem R03a_clean :
    (wR03a [aPalay]).problems = [] ∧ (wR03a [aPalay]).notes = [] ∧ (wR03a [aPalay]).layered = true
      ∧ (wR03a [aPalay, aCajal]).problems = [] ∧ (wR03a [aPalay, aCajal]).notes = []
      ∧ (wR03a [aPalay, aCajal]).layered = true := by
  decide +kernel

/-- The scored world. 1906 contested, as it should be. 1955 and 1956: no verdict. -/
theorem R03a_verdicts :
    [1906, 1955, 1956].map (fun y => (wR03a [aPalay]).rivalVerdictsAt y a2r_R03a_0) =
      [[("neuron doctrine", .contested), ("reticular", .contested)],
        [("neuron doctrine", .unsupported), ("reticular", .unsupported)],
        [("neuron doctrine", .unsupported), ("reticular", .unsupported)]] := by
  decide +kernel

/-- 1955 and 1956, three ways: today (2/3, 1/6); Golgi withdrawn by hand in 1955 gives exactly 4/5;
with Palay's contradiction 8/11 (0.727) for the neuron doctrine and 5/7 (0.714) against the
reticular theory in 1956. -/
theorem R03a_three_ways :
    nums a2r_R03a_0 1955 = [(2 / 3, 1 / 6), (1 / 6, 2 / 3)]
      ∧ numsH [(0, "golgi73", 1955)] a2r_R03a_0 1955 = [(4 / 5, 0), (0, 4 / 5)]
      ∧ rnums (wR03a [aPalay]) 1955 a2r_R03a_0 = [(2 / 3, 1 / 6), (1 / 6, 2 / 3)]
      ∧ rnums (wR03a [aPalay]) 1956 a2r_R03a_0 = [(8 / 11, 1 / 11), (1 / 7, 5 / 7)] := by
  decide +kernel

/-- The probe, alone and with Palay. The undercut starts in 1888, with the first neuron-doctrine
paper, and grows as that statement grows: Golgi's item is 1/4 in 1888, 1/6 in 1910, 1/10 in 1955.
1906 then reads "unsupported", where history says the dispute was open. 1955: 18/23 (0.783), still
short of 4/5. With both attacks, 1956: the reticular theory is refuted (9/11) but the neuron
doctrine is at 72/91 (0.791). -/
theorem R03a_probe_items :
    (wR03a [aCajal]).itemTable 1888 a2_R03a_0_1 = [(0, 1 / 2, 1 / 4, ["cajal88>golgi73"])]
      ∧ (wR03a [aCajal]).itemTable 1910 a2_R03a_0_1 = [(0, 1 / 2, 1 / 6, ["cajal88>golgi73"])]
      ∧ (wR03a [aCajal]).itemTable 1955 a2_R03a_0_1 = [(0, 1 / 2, 1 / 10, ["cajal88>golgi73"])] := by
  decide +kernel

theorem R03a_probe :
    [1906, 1955].map (fun y => (rnums (wR03a [aCajal]) y a2r_R03a_0, (wR03a [aCajal]).rivalVerdictsAt y a2r_R03a_0)) =
        [([(3 / 7, 1 / 7), (1 / 7, 3 / 7)], [("neuron doctrine", .unsupported), ("reticular", .unsupported)]),
          ([(18 / 23, 1 / 46), (1 / 46, 18 / 23)], [("neuron doctrine", .unsupported), ("reticular", .unsupported)])]
      ∧ rnums (wR03a [aPalay, aCajal]) 1956 a2r_R03a_0 = [(72 / 91, 1 / 91), (1 / 55, 9 / 11)]
      ∧ (wR03a [aPalay, aCajal]).rivalVerdictsAt 1956 a2r_R03a_0 =
        [("neuron doctrine", .unsupported), ("reticular", .refuted)] := by
  decide +kernel

/-- ORDER: the two attacks in either order give the same opinions, every year and depth. -/
theorem R03a_order_free (n y : Nat) (s : Statement) :
    (wR03a [aPalay, aCajal]).opinionAtN n y s = (wR03a [aCajal, aPalay]).opinionAtN n y s :=
  World.opinionAtN_perm (List.Perm.swap aCajal aPalay []) n y s

/-- NEVER ABOVE, for the reticular statement in the two-attack world. -/
theorem R03a_never_above (y : Nat) :
    ((wR03a [aPalay, aCajal]).opinionAt y a2_R03a_0_1).belief ≤ (a2_R03a_0_1.opinionAt y).belief :=
  World.opinionAt_belief_le _ y a2_R03a_0_1 (by decide +kernel)

/-! ## R05. Helicobacter and peptic ulcer

Program 03 withdrew nothing here and A2 already passes. With no attacks the world reads exactly as
today. One probe from the record: in the late 1980s it was an open question whether the organism
was a pathogen or a commensal. McKinlay et al. 1989 (PMID 2813224) asks the question and reports no
data for either answer, so it is entered as `hypothesis`, weight 0. Marshall et al. 1985 (PMID
3982345), the self-ingestion experiment, answers it. -/

def wR05 : World where
  statements := [a2_R05_0_0, a2_R05_0_1, a2_R05_1_0]
  rivalries := [a2r_R05_0]

theorem R05_clean : wR05.problems = [] ∧ wR05.notes = [] ∧ wR05.layered = true := by decide +kernel

theorem R05_unattacked (y : Nat) (s : Statement) : wR05.opinionAt y s = s.opinionAt y :=
  World.opinionAt_of_no_attacks wR05 y s rfl

theorem R05_verdicts :
    [1984, 1994, 2002].map (fun y => (wR05.rivalVerdictsAt y a2r_R05_0, wR05.verdictAt y a2_R05_1_0)) =
      [([("H. pylori", .unsupported), ("acid/stress", .unsupported)], .unsupported),
        ([("H. pylori", .established), ("acid/stress", .refuted)], .unsupported),
        ([("H. pylori", .established), ("acid/stress", .refuted)], .established)] := by
  decide +kernel

theorem R05_nums :
    rnums wR05 1994 a2r_R05_0 = [(49 / 55, 0), (0, 49 / 55)] ∧ nums a2r_R05_0 1994 = [(49 / 55, 0), (0, 49 / 55)]
      ∧ rnums wR05 2002 a2r_R05_0 = [(103 / 109, 0), (0, 103 / 109)] := by
  decide +kernel

def mckinlay89 (k : EvidenceKind) : Evidence :=
  { pmid := 2813224, year := 1989, kind := k,
    note := "McKinlay AW, Upadhyay R, Russell RI 1989, Postgrad Med 86(7):31: 'many questions remain: Is the organism commensal or is it a pathogen?' Asks the question; reports no data for an answer" }

def marshall85 : Evidence :=
  { pmid := 3982345, year := 1985, kind := .observational,
    note := "Marshall BJ, Armstrong JA, McGechie DB, Glancy RJ 1985, Med J Aust 142(8):436-439: 'A volunteer with histologically normal gastric mucosa received pyloric campylobacter by mouth ... Histologically proven gastritis was present on the tenth day'. One volunteer; gastritis, not ulcer" }

def doubt (k : EvidenceKind) : Statement where
  id := "doubt"
  text := "it is not settled whether Campylobacter pylori is a pathogen or a commensal"
  claim := .noEffect hpylori (.phenotype pepticUlcer)
  evidence := [mckinlay89 k]

def koch : Statement where
  id := "koch"
  text := "pyloric Campylobacter taken by mouth by a volunteer with a normal stomach caused gastritis"
  claim := .effect hpylori .pos (.phenotype pepticUlcer)
  evidence := [marshall85]

def aDoubt (k : EvidenceKind) : Attack := .undercut "doubt>marshall84" (doubt k) "H. pylori" 6145023
def aKoch : Attack := .counter "koch>doubt" koch "doubt>marshall84"

def wR05With (as : List Attack) : World where
  statements := [a2_R05_0_0, a2_R05_0_1, a2_R05_1_0]
  attacks := as
  rivalries := [a2r_R05_0]

theorem R05Doubt_clean :
    (wR05With [aDoubt .hypothesis, aKoch]).problems = [] ∧ (wR05With [aDoubt .hypothesis, aKoch]).notes = []
      ∧ (wR05With [aDoubt .hypothesis, aKoch]).layered = true := by
  decide +kernel

/-- A DOUBT WITH NO DATA DOES NOTHING. Entered as `hypothesis` the doubt has strength 0 in every
year listed, and the numbers are today's. -/
theorem R05Doubt_nothing_moves :
    [1988, 1989, 1991, 1994, 2002].map (fun y => ((wR05With [aDoubt .hypothesis, aKoch]).strengths y,
        rnums (wR05With [aDoubt .hypothesis, aKoch]) y a2r_R05_0)) =
      [([("doubt>marshall84", 0), ("koch>doubt", 1 / 2)], [(1 / 2, 0), (0, 1 / 2)]),
        ([("doubt>marshall84", 0), ("koch>doubt", 1 / 2)], [(1 / 2, 0), (0, 1 / 2)]),
        ([("doubt>marshall84", 0), ("koch>doubt", 1 / 2)], [(1 / 2, 0), (0, 1 / 2)]),
        ([("doubt>marshall84", 0), ("koch>doubt", 1 / 2)], [(49 / 55, 0), (0, 49 / 55)]),
        ([("doubt>marshall84", 0), ("koch>doubt", 1 / 2)], [(103 / 109, 0), (0, 103 / 109)])] := by
  decide +kernel

/-- IF THE DOUBT HAD WEIGHT (the same paper entered as `review`, 3/5): Marshall and Warren 1984
falls from 1/2 to 1/5 in 1989; the answer halves the attack (3/5 to 3/10) and brings it back to
7/20, below 1/2. The 1994 and 2002 verdicts do not move in either world: the RCT carries them. -/
theorem R05Doubt_if_it_had_weight :
    [1989, 1994, 2002].map (fun y => (rnums (wR05With [aDoubt .review]) y a2r_R05_0,
        rnums (wR05With [aDoubt .review, aKoch]) y a2r_R05_0)) =
      [([(1 / 5, 0), (0, 1 / 5)], [(7 / 20, 0), (0, 7 / 20)]),
        ([(89 / 101, 0), (0, 89 / 101)], [(601 / 679, 0), (0, 601 / 679)]),
        ([(197 / 209, 0), (0, 197 / 209)], [(1303 / 1381, 0), (0, 1303 / 1381)])]
      ∧ (wR05With [aDoubt .review, aKoch]).strengths 1989 = [("doubt>marshall84", 3 / 10), ("koch>doubt", 1 / 2)]
      ∧ [1994, 2002].map (fun y => (wR05With [aDoubt .review]).rivalVerdictsAt y a2r_R05_0) =
        [[("H. pylori", .established), ("acid/stress", .refuted)],
          [("H. pylori", .established), ("acid/stress", .refuted)]] := by
  decide +kernel

/-- REINSTATEMENT: adding the answer never lowers the Helicobacter statement, in any year at any
depth, and it never lifts it above its own evidence. -/
theorem R05Doubt_restored (n y : Nat) :
    ((wR05With [aDoubt .review]).opinionAtN n y a2_R05_0_0).belief
      ≤ (((wR05With [aDoubt .review]).add aKoch).opinionAtN n y a2_R05_0_0).belief :=
  World.reinstate_of_defends (wR05With [aDoubt .review]) aKoch a2_R05_0_0 (by decide +kernel) n y

theorem R05Doubt_never_above (y : Nat) :
    ((wR05With [aDoubt .review, aKoch]).opinionAt y a2_R05_0_0).belief ≤ (a2_R05_0_0.opinionAt y).belief :=
  World.opinionAt_belief_le _ y a2_R05_0_0 (by decide +kernel)

/-! ## Tables: per item, original weight against effective weight -/

#eval IO.println (wR08c.report 1974 a2_R08c_0_1)

#eval IO.println (wR09.report 1877 a2_R09_0_1)
#eval IO.println (wR11.report 2023 a2_R11b_0_0)
#eval IO.println (wR11.report 2025 a2_R11b_0_0)
#eval IO.println (wR11News.report 2022 a2_R11b_0_0)
#eval IO.println ((wR03a [aPalay, aCajal]).report 1956 a2_R03a_0_1)
#eval IO.println ((wR05With [aDoubt .review, aKoch]).report 1989 a2_R05_0_0)

end BioLean.Stress.Attack.Rivals03
