import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Junkdna

/-!
# Program 11b case study: "junkdna" under the four rule switches

The program 11 case study `BioLean/Stress/Attack/Junkdna.lean` re-run with the rules prototype
`BioLean/Proto/AttackRules.lean`. Nothing in program 11, the prototype or the core is changed. The
statements, worlds, papers, placement and years are program 11's, imported as they are. The only
new input is a kind for each attack on an item. Tables: `data/stress/11b/junkdna/`, written by
`scripts/stress/attack2_junkdna.py`. Check with `lake env lean BioLean/Stress/Attack2/Junkdna.lean`.

**Order of work.** The kinds (`attack_kinds.tsv`) and the predicted mark of every case under every
switch (`predicted.tsv`) were written and saved before anything was evaluated under a new rule.

**Kinds.** 24 attacks over all worlds. 12 `method`, 1 `reidentify`, 4 `contradiction`, 7 `reply`;
no `nonreplication`, no `retraction`. Six were hard to call. The one re-identification is `ge-wk`:
Green and Ewing 2013 say the signal in Ward and Kellis 2012 is "primarily attributable to mutational
variation and technical artifacts rather than selection". The critique of ENCODE's inference
(`infer`) is entered as `method` (its abstract says "logical and methodological transgressions");
read as `reidentify` it changes the headline, and that reading is pinned apart as a sensitivity run
(`sens_infer_reidentify`), not as the result.

**Six settings**, in this order in every list below: baseline, S1 (a reply adds), S2 (a
re-identification also refutes), S3 (a notice weighs as `definitional`), S4 (strength is belief
minus disbelief), all on.

**What was found** (each line is a theorem below; marks are in `grid.tsv`):

* Baseline is program 11 exactly: the general theorem (`baseline_is_program_11`), and each case's
  program 11 numbers recomputed through the new evaluator (first entry of every list, and section
  "Baseline").
* S3 does nothing here: no attack is a retraction (`S3_inert_main`, `no_retraction`).
* S1 alone changes no verdict word on the 80 percent claim. It does what decision 1 asks in size:
  2023 disbelief 0.768 for 0.584 (`JD03`). The year of the critiques still lowers disbelief, 0.692
  to 0.568, where the baseline fell to 0.280 (`JD19`). One review still takes 60 percent off the
  count behind the contradiction (`harm_S1_one_review`).
* S2 alone loses two right answers and gains none. The one re-identification here is of a paper
  that supports only the lower end of "5 to 15 percent", so S2 counts Green and Ewing against a
  claim they do not dispute: 5 to 15 percent is `unsupported` from 2013 to 2020 (`JD04`), and one
  re-grading of the authors' reply by one step unseats it in 2023 too (`JD22`).
* S4 alone changes no verdict. Only one attacker has anything against it (the critique, contradicted
  by Mattick and Dinger).
* All on: the 80 percent claim reads `refuted` in 2017 and in 2023 (0.815 against), the verdict the
  case asked for. It is S1 with S4 that does it, not S2: a reply as heavy as the attack it answers
  cancels that attack outright (belief 1/3, disbelief 1/3, strength 0). The Kellis reply and the
  comment on Ward and Kellis both vanish (`strengths_2023`), and S2 then has nothing to add
  (`all_is_S1_with_S4`; with S1, S2 and S3 on and no S4 the claim is never refuted,
  `S1_S2_S3_without_S4`). The verdict is fragile: 0.015 above the line, lost when any one of five attacks is left out
  (`JD12`), lost under four of 42 one-step re-gradings (`JD22`), and it depends on where the answer
  to Mattick and Dinger is aimed (`JD20`): a right answer of program 11 lost.
* The cycle (`wMutual`): no verdict depends on the round under any setting (`JD13_no_flip`). With
  S4 the cycle goes dead and settles exactly, because more counts against the 80 percent claim than
  for it, so as an attacker it has strength 0 (`JD13_S4_settles`).
* S2 cannot count a paper twice here: no statement in any world holds a refuting item
  (`nothing_on_record_against`), and the kind checker has no note in any world (`kind_notes_all`).

**Re-check, 2026-11-19.** The file and the tables were found complete from 2026-11-14 and were
checked again, not redone: the kinds and the predictions were left as registered. Every quoted
sentence was re-read on Europe PMC. Found and changed: the file as found did not check. It had one
syntax error, a `set_option ... in` between the comment and the statement of `JD22`; the option now
comes first. Every theorem checked apart from that. The comment on `JD01_pheasant` said that with
all on one old review no longer puts belief above disbelief in 2012; it does (0.364 for, 0.273
against), and only S1 alone restores the order (`JD01_pheasant_order`). Added: pins for the sizes
the grid quoted from printed output (`JD02_critique`, `JD12_sizes`, `JD13_sizes`, `JD22_sizes`), the
kind notes of every world (`kind_notes_all`), and all sixteen settings (`sixteen_settings`): the 80
percent claim is `refuted` in 2023 exactly when S1 and S4 are both on. No number, verdict or mark
changed.

**Second re-check, 2026-11-19 (a second reader).** The file as found checked. Every kind was
re-derived from the abstracts on Europe PMC: none changed. No number, verdict or mark of the grid
changed; the marks were recomputed from the mark rules (`marks_from_rules`). Added: what the marks
are when the two doubtful kinds are read the other way (last section). What S2 does in this study
is decided by those two kinds. With the comment on Ward and Kellis read as `method`, S2 alone is the
baseline in every world (`comment_as_method_S2_inert`). With the critique of ENCODE's inference read
as `reidentify`, S2 alone refutes the 80 percent claim from 2015 and the answer then depends on
where one reply is aimed (`flipped_marks`). So "S2 loses two and gains none" is the result under the
registered kinds, not a finding about S2 that survives a second reading of the papers.
-/

namespace BioLean.Stress.Attack2.Junkdna
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Stress.Attack.Junkdna

/-! ## Kinds (`data/stress/11b/junkdna/attack_kinds.tsv`) -/

/-- The kind of every attack on an item, in every world of the study. Judged from the attacking
paper before any run. An attack on a statement is a contradiction and an attack on an attack is a
reply; `Kinds.fill` adds those. -/
def itemKinds : Kinds :=
  [("infer", .method), ("gs-load", .method), ("ge-wk", .reidentify), ("pal-md", .method),
    ("inflated", .method), ("kellis-concede", .method), ("definition", .method),
    ("md-method-20693480", .method), ("md-method-21993624", .method), ("md-method-21875934", .method),
    ("md-method-22956687", .method), ("md-method-25057982", .method), ("md-method-37104599", .method)]

/-- The kind table of a world: the item kinds of the attacks it holds, then the kinds the aim
decides. -/
def ksFor (w : World) : Kinds := Kinds.fill w (itemKinds.filter fun p => w.attacks.any (·.id == p.1))

/-- The kind table of the main world. -/
def ksA : Kinds := ksFor wA

/-- The six settings every case is run under, in the order of every list below. -/
def configs : List (String × Rules) :=
  [("baseline", .baseline), ("S1", .s1), ("S2", .s2), ("S3", .s3), ("S4", .s4), ("all", .all)]

/-- Belief and disbelief under each of the six settings. -/
def numsSix (w : World) (y : Nat) (s : Statement) : List (ℚ × ℚ) :=
  configs.map fun c => c.2.numsAt w (ksFor w) y s

/-- The verdict under each of the six settings. -/
def verdictSix (w : World) (y : Nat) (s : Statement) : List Derivation.Verdict :=
  configs.map fun c => c.2.verdictAt w (ksFor w) y s

/-- Belief and disbelief in each listed year, under one setting. -/
def numsByYear (r : Rules) (w : World) (s : Statement) (ys : List Nat := yrs) : List (ℚ × ℚ) :=
  ys.map fun y => r.numsAt w (ksFor w) y s

/-- The verdict in each listed year, under one setting. -/
def wordsByYear (r : Rules) (w : World) (s : Statement) (ys : List Nat := yrs) : List Derivation.Verdict :=
  ys.map fun y => r.verdictAt w (ksFor w) y s

/-- Every named world of the program 11 study. -/
def worlds : List World :=
  [wA, wB, wHypCrit, wDataOnly, wMutual, wNoKellis, wKellisOnly, wKellisBoth, wMethod, wDef, wNoPal,
    wPalInfer, wPalConserved, wPal14, wTwoSided, wPheasant]

/-! ## The kinds are clean, and what each switch can touch -/

theorem kinds_main :
    ksA = [("infer", .method), ("gs-load", .method), ("ge-wk", .reidentify), ("pal-md", .method),
      ("conserved", .contradiction), ("load", .contradiction), ("md-conserved", .reply),
      ("md-infer", .contradiction), ("kellis", .reply), ("d14-kellis", .reply), ("wk-reply", .reply)] := by
  decide +kernel

/-- Every attack of every world has a kind that fits its aim, and each world passes
`World.problems`. -/
theorem kinds_clean : (worlds.all fun w => (checks w (ksFor w)).isEmpty) = true := by decide +kernel

/-- The same for the 42 re-graded worlds of JD-22. -/
theorem kinds_clean_regraded :
    (notesA.all fun n => [true, false].all fun up => (checks (wKind n up) (ksFor (wKind n up))).isEmpty) = true := by
  decide +kernel

/-- Nothing for the kind checker to remark on in the four worlds that carry a result. -/
theorem kind_notes :
    kindNotes wA ksA = [] ∧ kindNotes wB (ksFor wB) = [] ∧ kindNotes wMethod (ksFor wMethod) = []
      ∧ kindNotes wMutual (ksFor wMutual) = [] := by
  decide +kernel

/-- The same for all sixteen named worlds and for the 42 re-graded worlds: the kind checker has no
note anywhere. In particular the S2 guard never fires and no rival is counted twice. (Added at the
re-check of 2026-11-19.) -/
theorem kind_notes_all :
    (worlds.all fun w => (kindNotes w (ksFor w)).isEmpty) = true
      ∧ (notesA.all fun n => [true, false].all fun up =>
          (kindNotes (wKind n up) (ksFor (wKind n up))).isEmpty) = true := by
  decide +kernel

/-- S3 has nothing to read: no attack in any world is a retraction. -/
theorem no_retraction :
    (worlds.all fun w => w.attacks.all fun a => !isRetractionAttack (ksFor w) a) = true := by
  decide +kernel

/-- S2 has one attack to read, `ge-wk`, in the worlds that hold it. -/
theorem one_refuting_kind :
    worlds.map (fun w => (w.attacks.filter (refutingKind (ksFor w))).map (·.id)) =
      [["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], [],
        ["ge-wk"], ["ge-wk"], ["ge-wk"], ["ge-wk"], [], ["ge-wk"]] := by
  decide +kernel

/-- HARM CHECK, S2 double counting. No statement in any world holds a refuting item, so no
attacking paper is already on record against its target: the S2 guard never fires and S2 cannot
count a paper twice here. -/
theorem nothing_on_record_against :
    (worlds.all fun w => w.all.all fun s => s.evidence.all fun e => decide (e.polarity = .supports)) = true := by
  decide +kernel

/-- S3 changes nothing in the main world: for every setting of the other switches, every depth,
year and statement. -/
theorem S3_inert_main (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN wA ksA n y s
      = ({ r with noticeDefinitional := false } : Rules).opinionAtN wA ksA n y s :=
  r.s3_inert wA ksA (by decide +kernel) n y s

/-- No cycle in the main world, so no verdict depends on the round, under any setting. -/
theorem main_no_flip (r : Rules) (y : Nat) : r.flipsAt wA ksA y = [] :=
  r.flipsAt_of_layered wA ksA (by decide +kernel) y _ _ _ (by decide)

/-- Under every setting and in every year the 80 percent claim is at or below what its own paper
gives. -/
theorem F80_never_above (r : Rules) (y : Nat) :
    (r.opinionAt wA ksA y F80).belief ≤ (F80.opinionAt y).belief :=
  r.opinionAt_belief_le wA ksA y F80 (by decide +kernel)

/-! ## Baseline: program 11 reproduced

`baseline_is_program_11` is the general statement. The theorems after it recompute each case's
program 11 numbers (`observed_attack` in `data/stress/11/junkdna/cases.tsv`) through the new
evaluator with every switch off. JD-08 and JD-16 have no encoding; JD-17 reads no opinion. -/

theorem baseline_is_program_11 (w : World) (y : Nat) (s : Statement) :
    Rules.baseline.opinionAt w (ksFor w) y s = w.opinionAt y s :=
  opinionAt_baseline w (ksFor w) y s

/-- JD-01, JD-02, JD-03, JD-19: the 80 percent claim by year, as `F80_nums_by_year` and
`F80_verdict_by_year`; the ENCODE paper at 5/28 in 2013; the strengths of 2012 and 2023. -/
theorem base_F80 :
    numsByYear .baseline wA F80 =
        [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (173/1346, 943/3365), (9857/159307, 106134/234275),
          (14027/277852, 2849829/5557040), (561080/18394093, 12979671/18394093),
          (2665130/60071893, 68706777/120143786), (3001430/69544323, 81161047/139088646)]
      ∧ wordsByYear .baseline wA F80 = List.replicate 10 .unsupported
      ∧ Rules.baseline.itemTable wA ksA 2013 F80 = [(22955616, 1/2, 5/28, ["infer"])]
      ∧ Rules.baseline.strengths wA ksA 2012 =
        [("infer", 0), ("conserved", 9/11), ("load", 0), ("md-conserved", 0), ("md-infer", 0),
          ("kellis", 0), ("d14-kellis", 0), ("gs-load", 0), ("ge-wk", 0), ("wk-reply", 0), ("pal-md", 0)]
      ∧ Rules.baseline.strengths wA ksA 2023 =
        [("infer", 153/193), ("conserved", 19703/35500), ("load", 6/25), ("md-conserved", 3/20),
          ("md-infer", 3/20), ("kellis", 6/25), ("d14-kellis", 3/5), ("gs-load", 3/5), ("ge-wk", 1/4),
          ("wk-reply", 1/2), ("pal-md", 3/4)] := by
  decide +kernel

/-- JD-04a, JD-04b, JD-05, JD-15: 5 to 15 percent, the load cap and the junk proposal. -/
theorem base_C15_L25_JUNK :
    numsByYear .baseline wA C15 =
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (41/51, 0), (51/61, 0), (51/61, 0), (51/61, 0), (51/61, 0),
          (61/71, 0)]
      ∧ wordsByYear .baseline wA C15 =
        [.unsupported, .unsupported, .unsupported, .established, .established, .established,
          .established, .established, .established, .established]
      ∧ numsByYear .baseline wA L25 [2017, 2020] = [(3/5, 0), (6/25, 0)]
      ∧ wordsByYear .baseline wA L25 [2020] = [.unsupported]
      ∧ numsByYear .baseline wA JUNK =
        [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (3/5, 0), (3/5, 0), (3/5, 0)] := by
  decide +kernel

/-- The main world with neither the comment on Ward and Kellis nor the reply to it. -/
def wNoExchange : World := without (without wA "ge-wk") "wk-reply"
/-- The main world with the comment and no reply. -/
def wCommentOnly : World := without wA "wk-reply"

/-- What the Ward and Kellis 2012 paper weighs in 2013. -/
def wkWeight (r : Rules) (w : World) : List ℚ :=
  ((r.itemTable w (ksFor w) 2013 C15).filter fun row => row.1 == 22956687).map fun row => row.2.2.1

/-- JD-06, JD-07: without and with the 2020 paper; the disputed paper at 1/2, 1/4, 3/8 and the
verdict that turns on the reply. -/
theorem base_JD06_JD07 :
    Rules.baseline.numsAt (without wA "gs-load") (ksFor (without wA "gs-load")) 2020 F80
        = (561080/18394093, 12979671/18394093)
      ∧ Rules.baseline.numsAt wA ksA 2020 F80 = (2665130/60071893, 68706777/120143786)
      ∧ [wNoExchange, wCommentOnly, wA].map (wkWeight .baseline) = [[1/2], [1/4], [3/8]]
      ∧ Rules.baseline.numsAt wCommentOnly (ksFor wCommentOnly) 2013 C15 = (23/29, 0)
      ∧ Rules.baseline.verdictAt wCommentOnly (ksFor wCommentOnly) 2013 C15 = .unsupported
      ∧ Rules.baseline.numsAt wA ksA 2013 C15 = (41/51, 0)
      ∧ Rules.baseline.verdictAt wA ksA 2013 C15 = .established := by
  decide +kernel

/-- JD-09, JD-10, JD-11, JD-14, JD-21 and the variant of JD-01: the other worlds. -/
theorem base_variants :
    Rules.baseline.numsAt wB (ksFor wB) 2023 B80 = (1/5, 0)
      ∧ Rules.baseline.numsAt wB (ksFor wB) 2023 S15 = (61/71, 0)
      ∧ Rules.baseline.numsAt wDef (ksFor wDef) 2013 DEF = (999/5500, 0)
      ∧ Rules.baseline.verdictAt wDef (ksFor wDef) 2013 DEF = .unsupported
      ∧ Rules.baseline.itemTable wHypCrit (ksFor wHypCrit) 2013 F80 = [(22955616, 1/2, 1/2, ["infer"])]
      ∧ Rules.baseline.numsAt wHypCrit (ksFor wHypCrit) 2013 F80 = (173/428, 41/214)
      ∧ Rules.baseline.numsAt wHypCrit (ksFor wHypCrit) 2023 F80 = (300143/1069425, 469139/1069425)
      ∧ Rules.baseline.numsAt wDataOnly (ksFor wDataOnly) 2023 F80 = (10/81, 61/81)
      ∧ Rules.baseline.numsAt wNoKellis (ksFor wNoKellis) 2014 F80 = (139/3128, 2793/4600)
      ∧ Rules.baseline.numsAt wKellisOnly (ksFor wKellisOnly) 2014 F80 = (5687/65467, 22344/96275)
      ∧ Rules.baseline.numsAt wA ksA 2014 F80 = (9857/159307, 106134/234275)
      ∧ Rules.baseline.numsAt wKellisBoth (ksFor wKellisBoth) 2014 F80 = (39428/1648303, 228513/484795)
      ∧ numsByYear .baseline wTwoSided C15two = yrs.map (today C15two)
      ∧ Rules.baseline.numsAt wTwoSided (ksFor wTwoSided) 2023 F80 = (425410/8983201, 9755989/17966402)
      ∧ Rules.baseline.numsAt wPheasant (ksFor wPheasant) 2012 F80 = (37/92, 9/46) := by
  decide +kernel

/-- The 2023 verdict on the 80 percent claim with one attack left out, and whether more counts
against it than for it, under one setting. -/
def looRow2 (r : Rules) (id : String) : Derivation.Verdict × Bool :=
  let w := without wA id
  let n := r.numsAt w (ksFor w) 2023 F80
  (r.verdictAt w (ksFor w) 2023 F80, decide (n.1 < n.2))

/-- The eleven leave-one-out rows, in the order of `wA.attacks`: infer, conserved, load,
md-conserved, md-infer, kellis, d14-kellis, gs-load, ge-wk, wk-reply, pal-md. -/
def looRows (r : Rules) : List (Derivation.Verdict × Bool) := wA.attacks.map fun a => looRow2 r a.id

/-- JD-12: as `JD12_leave_one_out`. -/
theorem base_JD12 :
    looRows .baseline = (.contested, true) :: List.replicate 10 (.unsupported, true) := by
  decide +kernel

/-- JD-18: as `JD18_method`. -/
theorem base_JD18 :
    numsByYear .baseline wMethod C15 =
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (641/1287, 0), (927105/1228549, 0), (457725/580568, 0),
          (457725/580568, 0), (457725/580568, 0), (548522/671365, 0)]
      ∧ wordsByYear .baseline wMethod C15 [2012, 2013, 2014, 2015, 2017, 2020, 2023] =
        [.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established] := by
  decide +kernel

/-- The five worlds of JD-20: no answer to Mattick and Dinger; the answer aimed at their attack on
the critique; at their attack on the contradiction; at the paper with the 2014 answer alone; at
the paper (the main world). -/
def aimWorlds : List World := [wNoPal, wPalInfer, wPalConserved, wPal14, wA]

/-- The strength of the contradiction from conservation in 2012, 2013, 2014, 2015 and 2023. -/
def conservedByYear (r : Rules) : List (List ℚ) :=
  [2012, 2013, 2014, 2015, 2023].map fun y =>
    ((r.strengths wA ksA y).filter fun p => p.1 == "conserved").map fun p => p.2

/-- JD-20: as `JD20_answer` and `JD20_aim`. -/
theorem base_JD20 :
    conservedByYear .baseline = [[9/11], [82/255], [18411/38125], [16473/30500], [19703/35500]]
      ∧ aimWorlds.map (fun w => Rules.baseline.numsAt w (ksFor w) 2023 F80) =
        [(622915/5406156, 68494/193077), (2491660/38469951, 14425432/38469951),
          (1500715/19194201, 10790197/19194201), (5309075/101079477, 54147254/101079477),
          (3001430/69544323, 81161047/139088646)]
      ∧ aimWorlds.map (fun w => Rules.baseline.verdictAt w (ksFor w) 2023 F80) = List.replicate 5 .unsupported := by
  decide +kernel

/-- JD-13: as `JD13_verdicts` and `JD13_bracket`, at the default depth. -/
theorem base_JD13 :
    wordsByYear .baseline wMutual C15 =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established,
          .established, .established, .established, .established]
      ∧ wordsByYear .baseline wMutual F80 = List.replicate 10 .unsupported
      ∧ within (853693883/1000000000) (853693884/1000000000)
          (Rules.baseline.bracketAt wMutual (ksFor wMutual) 2023 C15) = true := by
  decide +kernel

/-- One re-grading of one paper by one step, under one setting: the 2023 verdict on the 80 percent
claim, whether more counts against it than for it, the 2023 verdict on 5 to 15 percent, and
whether disbelief in the 80 percent claim falls in 2013. As `kindRow` of program 11. -/
def regradeRow (r : Rules) (note : String) (up : Bool) : Derivation.Verdict × Bool × Derivation.Verdict × Bool :=
  let w := wKind note up
  let ks := ksFor w
  let f := rekind note up F80
  let o := r.opinionAt w ks 2023 f
  (o.verdict, decide (o.belief < o.disbelief), (r.opinionAt w ks 2023 (rekind note up C15)).verdict,
    decide ((r.opinionAt w ks 2013 f).disbelief < (r.opinionAt w ks 2012 f).disbelief))

/-- The same four readings in the main world. -/
def mainRow (r : Rules) : Derivation.Verdict × Bool × Derivation.Verdict × Bool :=
  let o := r.opinionAt wA ksA 2023 F80
  (o.verdict, decide (o.belief < o.disbelief), (r.opinionAt wA ksA 2023 C15).verdict,
    decide ((r.opinionAt wA ksA 2013 F80).disbelief < (r.opinionAt wA ksA 2012 F80).disbelief))

/-- The re-gradings (paper, up or down) whose row differs from the main world's, with the row. -/
def regradeChanges (r : Rules) :
    List (String × Bool × Derivation.Verdict × Bool × Derivation.Verdict × Bool) :=
  (notesA.flatMap fun n => [true, false].map fun up => (n, up, regradeRow r n up)).filter fun p =>
    decide (p.2.2 ≠ mainRow r)

/-- JD-22: as `JD22_one_step`. No re-grading changes the row. -/
theorem base_JD22 :
    mainRow .baseline = (.unsupported, true, .established, true) ∧ regradeChanges .baseline = [] := by
  decide +kernel

/-! ## The cases under the six settings

Every list has six entries: baseline, S1, S2, S3, S4, all on. -/

/-- JD-01. 2012: nothing but the contradiction from conservation is published, and nothing counts
against the conservation papers. Every setting gives the same numbers. -/
theorem JD01 :
    numsSix wA 2012 F80 = List.replicate 6 (2/13, 9/13)
      ∧ verdictSix wA 2012 F80 = List.replicate 6 .unsupported := by
  decide +kernel

/-- JD-01, the variant with Pheasant and Mattick 2007 aimed at the contradiction. In the baseline
that one old review put belief above disbelief in 2012. With S1 alone it no longer does (0.263 for,
0.474 against): the review adds against the contradiction, it does not multiply it away. With all
on it does again (0.364 for, 0.273 against): S4 takes the same review off the contradiction a
second time. See `JD01_pheasant_order`. [Corrected at the re-check of 2026-11-19: this comment said
"with S1 (and with all on) it no longer does", which the numbers below do not bear out.] -/
theorem JD01_pheasant :
    numsSix wPheasant 2012 F80 =
        [(37/92, 9/46), (5/19, 9/19), (37/92, 9/46), (37/92, 9/46), (37/92, 9/46), (4/11, 3/11)]
      ∧ verdictSix wPheasant 2012 F80 =
        [.unsupported, .contested, .unsupported, .unsupported, .unsupported, .contested]
      ∧ numsSix wPheasant 2013 F80 =
        [(1111/6976, 943/8720), (5/51, 23/51), (3583/22328, 2829/27910), (1111/6976, 943/8720),
          (2222/8597, 820/8597), (28/113, 15/113)] := by
  decide +kernel

/-- JD-01, the same variant: is belief in the 80 percent claim above disbelief, in 2012 and in 2013?
Yes under every setting but S1 alone. So S1 cures the fragility program 11 noted on this case, and
S4 on top of S1 brings it back. (Added at the re-check of 2026-11-19.) -/
theorem JD01_pheasant_order :
    [2012, 2013].map (fun y => (numsSix wPheasant y F80).map fun n => decide (n.2 < n.1)) =
      [[true, false, true, true, true, true], [true, false, true, true, true, true]] := by
  decide +kernel

/-- JD-02. 2013: the ENCODE paper weighs 5/28 with the strength read as belief, 2/7 with S4 (the
critique is contradicted by Mattick and Dinger, so belief minus disbelief is 3/7). Below 1/2 under
every setting. -/
theorem JD02 :
    configs.map (fun c => (c.2.itemTable wA ksA 2013 F80).map fun row => row.2.2.1) =
        [[5/28], [5/28], [5/28], [5/28], [2/7], [2/7]]
      ∧ numsSix wA 2013 F80 =
        [(173/1346, 943/3365), (25/324, 46/81), (569/4318, 2829/10795), (173/1346, 943/3365),
          (346/1621, 410/1621), (8/43, 15/43)]
      ∧ verdictSix wA 2013 F80 = List.replicate 6 .unsupported := by
  decide +kernel

/-- JD-03. The 80 percent claim in 2023. Unsupported under the baseline and under each single
switch; refuted with all on (370685/455026 = 0.815 against). -/
theorem JD03 :
    numsSix wA 2023 F80 =
        [(3001430/69544323, 81161047/139088646), (11476/477365, 1833108/2386825),
          (9954290/220395469, 248673141/440790938), (3001430/69544323, 81161047/139088646),
          (6903289/137681229, 79753630/137681229), (10051/455026, 370685/455026)]
      ∧ verdictSix wA 2023 F80 =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .refuted] := by
  decide +kernel

/-- JD-03 by year, S1. Disbelief peaks at 225419/283705 = 0.795 in 2017: short of 4/5. -/
theorem JD03_S1_by_year :
    numsByYear .s1 wA F80 =
        [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (25/324, 46/81), (325/9523, 6650/9523),
          (755/25667, 73525/102668), (1208/56741, 225419/283705), (5738/210743, 1553713/2107430),
          (11476/477365, 1833108/2386825)]
      ∧ wordsByYear .s1 wA F80 = List.replicate 10 .unsupported := by
  decide +kernel

/-- JD-03 by year, S2 and S4: a little less against than the baseline, unsupported throughout. -/
theorem JD03_S2_S4_by_year :
    numsByYear .s2 wA F80 =
        [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (569/4318, 2829/10795), (16348/252773, 159201/371725),
          (47081/881806, 8549487/17636120), (1883240/59707279, 41534013/59707279),
          (8945390/191978179, 211310331/383956358), (9954290/220395469, 248673141/440790938)]
      ∧ wordsByYear .s2 wA F80 = List.replicate 10 .unsupported
      ∧ numsByYear .s4 wA F80 =
        [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (346/1621, 410/1621), (305567/3927442, 102885/231026),
          (322621/5507621, 2800410/5507621), (322621/9084506, 6377295/9084506),
          (6129799/118952339, 67515330/118952339), (6903289/137681229, 79753630/137681229)]
      ∧ wordsByYear .s4 wA F80 = List.replicate 10 .unsupported := by
  decide +kernel

/-- JD-03 by year, all on. Refuted in 2017 (0.827), unsupported again in 2020 when the load cap is
disputed (0.789), refuted in 2023 with the Zoonomia paper (0.815). -/
theorem JD03_all_by_year :
    numsByYear .all wA F80 =
        [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (8/43, 15/43), (961/25566, 18715/25566),
          (529/19824, 15385/19824), (529/25689, 21250/25689), (10051/400116, 315775/400116),
          (10051/455026, 370685/455026)]
      ∧ wordsByYear .all wA F80 =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported,
          .unsupported, .refuted, .unsupported, .refuted] := by
  decide +kernel

/-- JD-03. With S1 alone the claim is not refuted in any year whatever. -/
theorem JD03_S1_never_refuted (year : Nat) : (Rules.s1.opinionAt wA ksA year F80).verdict ≠ .refuted :=
  Rules.forall_opinionAt .s1 wA ksA (P := fun o => o.verdict ≠ .refuted) (by decide +kernel) year

/-- Under each of the six settings, in every year whatever, the claim is not established. -/
theorem F80_never_established (c : String × Rules) (hc : c ∈ configs) (year : Nat) :
    (c.2.opinionAt wA ksA year F80).verdict ≠ .established := by
  have h : ∀ c ∈ configs, ∀ y ∈ 0 :: wA.yearsFor F80, (c.2.opinionAt wA ksA y F80).verdict ≠ .established := by
    decide +kernel
  exact Rules.forall_opinionAt c.2 wA ksA (P := fun o => o.verdict ≠ .established) (h c hc) year

/-- The strength of every attack in 2023, in the order of `wA.attacks`: infer, conserved, load,
md-conserved, md-infer, kellis, d14-kellis, gs-load, ge-wk, wk-reply, pal-md. With all on, the
Kellis reply and the comment on Ward and Kellis are at exactly 0: each is answered by a statement
of its own weight. -/
theorem strengths_2023 :
    configs.map (fun c => (c.2.strengths wA ksA 2023).map fun p => p.2) =
      [[153/193, 19703/35500, 6/25, 3/20, 3/20, 6/25, 3/5, 3/5, 1/4, 1/2, 3/4],
        [153/193, 510/661, 6/25, 3/20, 3/20, 3/8, 3/5, 3/5, 1/3, 1/2, 3/4],
        [153/193, 59109/111500, 6/25, 3/20, 3/20, 6/25, 3/5, 3/5, 1/4, 1/2, 3/4],
        [153/193, 19703/35500, 6/25, 3/20, 3/20, 6/25, 3/5, 3/5, 1/4, 1/2, 3/4],
        [147/193, 19703/35500, 6/25, 3/20, 3/20, 6/25, 3/5, 3/5, 1/4, 1/2, 3/4],
        [147/193, 215/261, 6/25, 3/20, 3/20, 0, 3/5, 3/5, 0, 1/2, 3/4]] := by
  decide +kernel

/-- The same in 2013. -/
theorem strengths_2013 :
    configs.map (fun c => (c.2.strengths wA ksA 2013).map fun p => p.2) =
      [[9/14, 82/255, 0, 3/5, 3/5, 0, 0, 0, 1/4, 1/2, 0], [9/14, 8/13, 0, 3/5, 3/5, 0, 0, 0, 1/3, 1/2, 0],
        [9/14, 246/815, 0, 3/5, 3/5, 0, 0, 0, 1/4, 1/2, 0], [9/14, 82/255, 0, 3/5, 3/5, 0, 0, 0, 1/4, 1/2, 0],
        [3/7, 82/255, 0, 3/5, 3/5, 0, 0, 0, 1/4, 1/2, 0], [3/7, 3/7, 0, 3/5, 3/5, 0, 0, 0, 0, 1/2, 0]] := by
  decide +kernel

/-- JD-04a, JD-04b. 5 to 15 percent by year. S1: 4/5 exactly in 2013, then 5/6 and 6/7. S2: Green
and Ewing count once against it (10/163, then 10/193, then 10/223), and it is `unsupported` from
2013 to 2020. All on: the comment is cancelled outright, so the numbers are today's core. -/
theorem JD04 :
    configs.map (fun c => numsByYear c.2 wA C15) =
      [[(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (41/51, 0), (51/61, 0), (51/61, 0), (51/61, 0), (51/61, 0), (61/71, 0)],
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (4/5, 0), (5/6, 0), (5/6, 0), (5/6, 0), (5/6, 0), (6/7, 0)],
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (123/163, 10/163), (153/193, 10/193), (153/193, 10/193),
          (153/193, 10/193), (153/193, 10/193), (183/223, 10/223)],
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (41/51, 0), (51/61, 0), (51/61, 0), (51/61, 0), (51/61, 0), (61/71, 0)],
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (41/51, 0), (51/61, 0), (51/61, 0), (51/61, 0), (51/61, 0), (61/71, 0)],
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (9/11, 0), (11/13, 0), (11/13, 0), (11/13, 0), (11/13, 0), (13/15, 0)]] := by
  decide +kernel

/-- JD-04b. The verdicts in 2011, 2012, 2013, 2014, 2020 and 2023. Only S2 differs. -/
theorem JD04_verdicts :
    configs.map (fun c => wordsByYear c.2 wA C15 [2011, 2012, 2013, 2014, 2020, 2023]) =
      [[.unsupported, .established, .established, .established, .established, .established],
        [.unsupported, .established, .established, .established, .established, .established],
        [.unsupported, .established, .unsupported, .unsupported, .unsupported, .established],
        [.unsupported, .established, .established, .established, .established, .established],
        [.unsupported, .established, .established, .established, .established, .established],
        [.unsupported, .established, .established, .established, .established, .established]] := by
  decide +kernel

/-- What S2 counts against 5 to 15 percent in 2023: the comment's statement, once, at the comment's
strength. 1/4 with S2 alone; 0 with all on. Nothing without S2. -/
theorem JD04_what_S2_adds :
    configs.map (fun c => c.2.countersAt wA ksA 2023 C15) =
      [[], [], [("GE", ["ge-wk"], 1/4)], [], [], [("GE", ["ge-wk"], 0)]] := by
  decide +kernel

/-- JD-05. The load cap: 3/5 in 2017, 6/25 from 2020, under every setting. -/
theorem JD05 :
    numsSix wA 2017 L25 = List.replicate 6 (3/5, 0) ∧ numsSix wA 2020 L25 = List.replicate 6 (6/25, 0)
      ∧ verdictSix wA 2020 L25 = List.replicate 6 .unsupported := by
  decide +kernel

/-- JD-06. Under every setting, at any depth and in any year, adding the 2020 attack on the load
cap never lowers belief in the 80 percent claim and never raises disbelief in it. -/
theorem JD06_restored (r : Rules) (n y : Nat) :
    (r.opinionAtN (without wA "gs-load") ksA n y F80).belief
        ≤ (r.opinionAtN ((without wA "gs-load").add aGsLoad) ksA n y F80).belief
      ∧ (r.opinionAtN ((without wA "gs-load").add aGsLoad) ksA n y F80).disbelief
        ≤ (r.opinionAtN (without wA "gs-load") ksA n y F80).disbelief :=
  r.reinstate_of_defends _ ksA aGsLoad F80 (by decide +kernel) n y

/-- JD-06. 2020 without and with the attack on the load cap. With all on the 2020 paper takes the
claim from refuted (0.827 against) back to unsupported (0.789). -/
theorem JD06 :
    numsSix (without wA "gs-load") 2020 F80 =
        [(561080/18394093, 12979671/18394093), (1208/56741, 225419/283705),
          (1883240/59707279, 41534013/59707279), (561080/18394093, 12979671/18394093),
          (322621/9084506, 6377295/9084506), (529/25689, 21250/25689)]
      ∧ verdictSix (without wA "gs-load") 2020 F80 =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .refuted]
      ∧ numsSix wA 2020 F80 =
        [(2665130/60071893, 68706777/120143786), (5738/210743, 1553713/2107430),
          (8945390/191978179, 211310331/383956358), (2665130/60071893, 68706777/120143786),
          (6129799/118952339, 67515330/118952339), (10051/400116, 315775/400116)]
      ∧ verdictSix wA 2020 F80 = List.replicate 6 .unsupported := by
  decide +kernel

/-- JD-07. The Ward and Kellis paper in 2013 with no exchange, with the comment alone, with comment
and reply; then 5 to 15 percent in the same three worlds.

* baseline, S3, S4: 1/2, 1/4, 3/8. The reply alone decides the verdict (0.793 to 0.804).
* S1: 1/2, 1/4, 1/3. The reply still decides it, now by landing exactly on 4/5.
* S2: 1/2, 1/4, 3/8. The comment unseats the claim and the reply does not bring it back
  (23/35 = 0.657, then 123/163 = 0.755).
* all on: 1/2, 1/4, 1/2. The reply cancels the comment outright, so the paper is back at full
  weight, and the reply alone moves the claim from 0.657 to 0.818. -/
theorem JD07 :
    configs.map (fun c => [wNoExchange, wCommentOnly, wA].map (wkWeight c.2)) =
        [[[1/2], [1/4], [3/8]], [[1/2], [1/4], [1/3]], [[1/2], [1/4], [3/8]], [[1/2], [1/4], [3/8]],
          [[1/2], [1/4], [3/8]], [[1/2], [1/4], [1/2]]]
      ∧ configs.map (fun c => [wNoExchange, wCommentOnly, wA].map fun w => c.2.numsAt w (ksFor w) 2013 C15) =
        [[(9/11, 0), (23/29, 0), (41/51, 0)], [(9/11, 0), (23/29, 0), (4/5, 0)],
          [(9/11, 0), (23/35, 6/35), (123/163, 10/163)], [(9/11, 0), (23/29, 0), (41/51, 0)],
          [(9/11, 0), (23/29, 0), (41/51, 0)], [(9/11, 0), (23/35, 6/35), (9/11, 0)]]
      ∧ configs.map (fun c => [wNoExchange, wCommentOnly, wA].map fun w => c.2.verdictAt w (ksFor w) 2013 C15) =
        [[.established, .unsupported, .established], [.established, .unsupported, .established],
          [.established, .unsupported, .unsupported], [.established, .unsupported, .established],
          [.established, .unsupported, .established], [.established, .unsupported, .established]] := by
  decide +kernel

/-- JD-09. World B in 2023. Biochemical activity stays at 1/5 under every setting (one paper, a
method critique, no reply). Selection is established under every setting; with S2 it is
`unsupported` from 2013 to 2020, as in world A. -/
theorem JD09 :
    numsSix wB 2023 B80 = List.replicate 6 (1/5, 0)
      ∧ numsSix wB 2023 S15 = [(61/71, 0), (6/7, 0), (183/223, 10/223), (61/71, 0), (61/71, 0), (13/15, 0)]
      ∧ verdictSix wB 2023 S15 = List.replicate 6 .established
      ∧ wordsByYear .s2 wB S15 [2012, 2013, 2014, 2020, 2023] =
        [.established, .unsupported, .unsupported, .unsupported, .established] := by
  decide +kernel

/-- JD-10. The definition undercut: 999/5500 under every setting. -/
theorem JD10 :
    numsSix wDef 2013 DEF = List.replicate 6 (999/5500, 0)
      ∧ verdictSix wDef 2013 DEF = List.replicate 6 .unsupported := by
  decide +kernel

/-- JD-11. The critiques as kind `hypothesis`: the ENCODE paper keeps 1/2 under every setting. The
verdict word on the claim does move: with S1 (and all on) it is `contested` in 2013 and
`unsupported` after, where the baseline has it `contested` in 2014, 2015, 2020 and 2023. -/
theorem JD11 :
    configs.map (fun c => (c.2.itemTable wHypCrit (ksFor wHypCrit) 2013 F80).map fun row => row.2.2.1) =
        List.replicate 6 [1/2]
      ∧ numsSix wHypCrit 2013 F80 =
        [(173/428, 41/214), (5/18, 4/9), (569/1384, 123/692), (173/428, 41/214), (173/428, 41/214), (4/11, 3/11)]
      ∧ numsSix wHypCrit 2023 F80 =
        [(300143/1069425, 469139/1069425), (2869/16334, 5298/8167), (995429/3428275, 1437417/3428275),
          (300143/1069425, 469139/1069425), (300143/1069425, 469139/1069425), (874/6109, 4361/6109)]
      ∧ configs.map (fun c => wordsByYear c.2 wHypCrit F80 [2012, 2013, 2014, 2015, 2017, 2020, 2023]) =
        [[.unsupported, .unsupported, .contested, .contested, .unsupported, .contested, .contested],
          [.unsupported, .contested, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported],
          [.unsupported, .unsupported, .contested, .contested, .unsupported, .contested, .contested],
          [.unsupported, .unsupported, .contested, .contested, .unsupported, .contested, .contested],
          [.unsupported, .unsupported, .contested, .contested, .unsupported, .contested, .contested],
          [.unsupported, .contested, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported]]
      ∧ numsSix wDataOnly 2023 F80 =
        [(10/81, 61/81), (1/8, 3/4), (40/263, 183/263), (10/81, 61/81), (10/81, 61/81), (2/17, 13/17)] := by
  decide +kernel

/-- JD-12. Each attack left out in turn, 2023, in the order infer, conserved, load, md-conserved,
md-infer, kellis, d14-kellis, gs-load, ge-wk, wk-reply, pal-md. Under every setting more counts
against the claim than for it in all eleven rows, and it is never established. The verdict word
moves: baseline, S2, S3, S4 one row of eleven (`contested` without the undercut); S1 two rows
(`refuted` without the Kellis reply, and without the attack on the load cap); all on five rows,
where the main world's `refuted` falls back to `unsupported` (without the undercut, without the
contradiction from conservation, without Doolittle 2014's note, without Ward and Kellis's reply,
without the answer to Mattick and Dinger). -/
theorem JD12 :
    configs.map (fun c => looRows c.2) =
      [(.contested, true) :: List.replicate 10 (.unsupported, true),
        [(.unsupported, true), (.unsupported, true), (.unsupported, true), (.unsupported, true),
          (.unsupported, true), (.refuted, true), (.unsupported, true), (.refuted, true),
          (.unsupported, true), (.unsupported, true), (.unsupported, true)],
        (.contested, true) :: List.replicate 10 (.unsupported, true),
        (.contested, true) :: List.replicate 10 (.unsupported, true),
        (.contested, true) :: List.replicate 10 (.unsupported, true),
        [(.unsupported, true), (.unsupported, true), (.refuted, true), (.refuted, true),
          (.refuted, true), (.refuted, true), (.unsupported, true), (.refuted, true),
          (.refuted, true), (.unsupported, true), (.unsupported, true)]] := by
  decide +kernel

/-- JD-12, the other two statements. With S2 on (alone or with all), leaving out Ward and Kellis's
reply takes 5 to 15 percent to `unsupported` in 2023; under the other settings no single attack
changes it. The load cap is `unsupported` in every row. -/
theorem JD12_others :
    configs.map (fun c => (wA.attacks.filter fun a =>
        decide (c.2.verdictAt (without wA a.id) (ksFor (without wA a.id)) 2023 C15 ≠ .established)).map (·.id)) =
        [[], [], ["wk-reply"], [], [], ["wk-reply"]]
      ∧ (configs.all fun c => wA.attacks.all fun a =>
        c.2.verdictAt (without wA a.id) (ksFor (without wA a.id)) 2023 L25 == .unsupported) = true := by
  decide +kernel

/-- JD-13. The cycle. In no listed year, under no setting, does a verdict change with one more
round. -/
theorem JD13_no_flip :
    configs.map (fun c => yrs.map fun y => c.2.flipsAt wMutual (ksFor wMutual) y) =
      List.replicate 6 (List.replicate 10 []) := by
  decide +kernel

/-- JD-13. 2023: 5 to 15 percent established under every setting, the 80 percent claim never. By
year: the cycle delays "established" to 2014 under the baseline, S1 and S3; with S2 to 2023; with
S4 or all on there is no delay (2012). -/
theorem JD13 :
    wMutual.cycles = [["conserved", "f80>c15"]]
      ∧ verdictSix wMutual 2023 C15 = List.replicate 6 .established
      ∧ verdictSix wMutual 2023 F80 =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .refuted]
      ∧ configs.map (fun c => wordsByYear c.2 wMutual C15 [2011, 2012, 2013, 2014, 2020, 2023]) =
        [[.unsupported, .unsupported, .unsupported, .established, .established, .established],
          [.unsupported, .unsupported, .unsupported, .established, .established, .established],
          [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established],
          [.unsupported, .unsupported, .unsupported, .established, .established, .established],
          [.unsupported, .established, .established, .established, .established, .established],
          [.unsupported, .established, .established, .established, .established, .established]] := by
  decide +kernel

/-- JD-13. With S4 (alone or with all on) the rounds stop changing: the cycle settles exactly, at
the numbers of the main world. More counts against the 80 percent claim than for it, so as an
attacker its strength is 0. -/
theorem JD13_S4_settles :
    configs.map (fun c => c.2.settledAt wMutual (ksFor wMutual) 2023) = [false, false, false, false, true, true]
      ∧ Rules.s4.numsAt wMutual (ksFor wMutual) 2023 C15 = (61/71, 0)
      ∧ Rules.all.numsAt wMutual (ksFor wMutual) 2023 C15 = (13/15, 0)
      ∧ Rules.all.numsAt wMutual (ksFor wMutual) 2023 F80 = (10051/455026, 370685/455026) := by
  decide +kernel

/-- JD-14. The 80 percent claim in 2014 in four worlds: no reply from ENCODE; the reply
unanswered; the reply answered (the main world); the reply entered on both sides. Unsupported with
more against than for in all 24. With all on the answered reply is cancelled outright, so the main
world equals the world with no reply. -/
theorem JD14 :
    [wNoKellis, wKellisOnly, wA, wKellisBoth].map (fun w => numsSix w 2014 F80) =
        [[(139/3128, 2793/4600), (125/4829, 3724/4829), (137/2839, 2394/4175), (139/3128, 2793/4600),
            (8618/153493, 5415/9029), (961/25566, 18715/25566)],
          [(5687/65467, 22344/96275), (2675/60887, 37240/60887), (18311/207451, 67032/305075),
            (5687/65467, 22344/96275), (176297/1625047, 21660/95591), (682/8187, 3325/8187)],
          [(9857/159307, 106134/234275), (325/9523, 6650/9523), (16348/252773, 159201/371725),
            (9857/159307, 106134/234275), (305567/3927442, 102885/231026), (961/25566, 18715/25566)],
          [(39428/1648303, 228513/484795), (1820/140447, 100225/140447), (130784/5221159, 685539/1535635),
            (39428/1648303, 228513/484795), (1222268/40986643, 1129569/2410979), (3844/273981, 205471/273981)]]
      ∧ ([wNoKellis, wKellisOnly, wA, wKellisBoth].all fun w =>
          (verdictSix w 2014 F80).all (· == .unsupported) && (numsSix w 2014 F80).all fun n => decide (n.1 < n.2)) = true := by
  decide +kernel

/-- JD-15. The junk proposal: nothing attacks it, so every setting gives today's core. -/
theorem JD15 :
    configs.map (fun c => numsByYear c.2 wA JUNK) =
      List.replicate 6 [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (3/5, 0), (3/5, 0), (3/5, 0)] := by
  decide +kernel

/-- JD-18. The method objection aimed at all six papers. 5 to 15 percent is `unsupported` from 2013
to 2020 under every setting; with S2 in 2023 too. All on, 2015 to 2020: 4505/5632 = 0.7999. -/
theorem JD18 :
    configs.map (fun c => numsByYear c.2 wMethod C15 [2013, 2014, 2015, 2023]) =
        [[(641/1287, 0), (927105/1228549, 0), (457725/580568, 0), (548522/671365, 0)],
          [(479/973, 0), (89015/118527, 0), (177055/225516, 0), (212874/261335, 0)],
          [(1923/4507, 646/4507), (2781315/3987091, 301444/3987091), (1373175/1864547, 122843/1864547),
            (822783/1068469, 122843/2136938)],
          [(641/1287, 0), (927105/1228549, 0), (457725/580568, 0), (548522/671365, 0)],
          [(641/1287, 0), (927105/1228549, 0), (457725/580568, 0), (548522/671365, 0)],
          [(81/157, 0), (6935/9043, 0), (4505/5632, 0), (5338/6465, 0)]]
      ∧ configs.map (fun c => wordsByYear c.2 wMethod C15 [2012, 2013, 2014, 2015, 2017, 2020, 2023]) =
        [[.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established],
          [.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established],
          [.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported],
          [.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established],
          [.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established],
          [.established, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .established]] := by
  decide +kernel

/-- JD-19. Disbelief in the 80 percent claim in 2012 and in 2013. It falls under every setting:
9/13 (0.692) to 0.280 baseline, 0.568 with S1, 0.262 with S2, 0.253 with S4, 0.349 with all on. -/
theorem JD19 :
    configs.map (fun c => (c.2.numsAt wA ksA 2012 F80).2) = List.replicate 6 (9/13)
      ∧ configs.map (fun c => (c.2.numsAt wA ksA 2013 F80).2) =
        [943/3365, 46/81, 2829/10795, 943/3365, 410/1621, 15/43]
      ∧ (configs.all fun c => decide ((c.2.numsAt wA ksA 2013 F80).2 < (c.2.numsAt wA ksA 2012 F80).2)) = true := by
  decide +kernel

/-- JD-19. The first year in which disbelief is back above its 2012 value: 2017 under the baseline,
S2, S3 and S4; 2014 with S1 and with all on. -/
theorem JD19_recovers :
    configs.map (fun c => ([2013, 2014, 2015, 2017].filter fun y =>
        decide ((c.2.numsAt wA ksA 2012 F80).2 < (c.2.numsAt wA ksA y F80).2)).head?) =
      [some 2017, some 2014, some 2017, some 2017, some 2017, some 2014] := by
  decide +kernel

/-- JD-20. The strength of the contradiction from conservation in 2012, 2013, 2014, 2015, 2023.
With S1 it loses a quarter in 2013 (0.818 to 0.615) and is at 0.772 by 2023; the baseline loses
three fifths and is at 0.555 by 2023. -/
theorem JD20_conserved :
    configs.map (fun c => conservedByYear c.2) =
      [[[9/11], [82/255], [18411/38125], [16473/30500], [19703/35500]],
        [[9/11], [8/13], [475/657], [425/576], [510/661]],
        [[9/11], [246/815], [55233/120625], [49419/96500], [59109/111500]],
        [[9/11], [82/255], [18411/38125], [16473/30500], [19703/35500]],
        [[9/11], [82/255], [18411/38125], [16473/30500], [19703/35500]],
        [[9/11], [3/7], [197/259], [181/227], [215/261]]] := by
  decide +kernel

/-- JD-20. The 80 percent claim in 2023 by where the answer to Mattick and Dinger is aimed: no
answer; at their attack on the critique; at their attack on the contradiction; at the paper, 2014
answer alone; at the paper. Under the baseline and each single switch all five are `unsupported`
with more against than for. With all on the word depends on the aim: `refuted` when the answer is
aimed at the paper or at the attack on the contradiction, `unsupported` when it is aimed at the
attack on the critique (0.587) or rests on the 2014 paper alone (0.779). -/
theorem JD20 :
    configs.map (fun c => aimWorlds.map fun w => c.2.numsAt w (ksFor w) 2023 F80) =
        [[(622915/5406156, 68494/193077), (2491660/38469951, 14425432/38469951),
            (1500715/19194201, 10790197/19194201), (5309075/101079477, 54147254/101079477),
            (3001430/69544323, 81161047/139088646)],
          [(589/9398, 15249/23495), (6479/165424, 55029/82712), (1501/31562, 57891/78905),
            (1235/44299, 166908/221495), (11476/477365, 1833108/2386825)],
          [(1987495/17055968, 1481499/4263992), (7949980/121291103, 44573796/121291103),
            (4977145/60932603, 33060591/60932603), (8705800/160017653, 83058381/160017653),
            (9954290/220395469, 248673141/440790938)],
          [(622915/5406156, 68494/193077), (2491660/38469951, 14425432/38469951),
            (1500715/19194201, 10790197/19194201), (5309075/101079477, 54147254/101079477),
            (3001430/69544323, 81161047/139088646)],
          [(249166/1289001, 59560/184143), (2865409/38219799, 14175280/38219799),
            (300143/2223348, 2345695/4446696), (346487/5232732, 2762615/5232732),
            (6903289/137681229, 79753630/137681229)],
          [(152/1127, 85/161), (38/1013, 595/1013), (76/1561, 185/223), (961/31036, 24185/31036),
            (10051/455026, 370685/455026)]]
      ∧ configs.map (fun c => aimWorlds.map fun w => c.2.verdictAt w (ksFor w) 2023 F80) =
        [List.replicate 5 .unsupported, List.replicate 5 .unsupported, List.replicate 5 .unsupported,
          List.replicate 5 .unsupported, List.replicate 5 .unsupported,
          [.unsupported, .unsupported, .refuted, .unsupported, .refuted]]
      ∧ (configs.all fun c => aimWorlds.all fun w =>
          decide ((c.2.numsAt w (ksFor w) 2023 F80).1 < (c.2.numsAt w (ksFor w) 2023 F80).2)) = true := by
  decide +kernel

/-- JD-21. The contradiction resting on the three two-sided papers. Nothing is aimed at that
statement, so it is today's core (7/9, never established) under every setting. -/
theorem JD21 :
    (configs.all fun c => numsByYear c.2 wTwoSided C15two == yrs.map (today C15two)) = true
      ∧ (yrs.map fun y => (C15two.opinionAt y).verdict) = List.replicate 10 .unsupported
      ∧ numsSix wTwoSided 2012 F80 = List.replicate 6 (2/9, 5/9)
      ∧ numsSix wTwoSided 2023 F80 =
        [(425410/8983201, 9755989/17966402), (22952/675335, 2269241/3376675),
          (425410/8983201, 9755989/17966402), (425410/8983201, 9755989/17966402),
          (978443/17797223, 9586810/17797223), (10051/290296, 205955/290296)]
      ∧ verdictSix wTwoSided 2023 F80 = List.replicate 6 .unsupported := by
  decide +kernel

/-- JD-21. S2 is inert in that world for every setting of the other switches: it holds no
re-identification. -/
theorem JD21_S2_inert (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN wTwoSided (ksFor wTwoSided) n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN wTwoSided (ksFor wTwoSided) n y s :=
  r.s2_inert wTwoSided (ksFor wTwoSided) (by decide +kernel) (by decide +kernel) n y s

/-- JD-22, the main world's row under each setting: the 2023 verdict on the 80 percent claim,
whether more counts against it than for it, the 2023 verdict on 5 to 15 percent, whether disbelief
falls in 2013. -/
theorem JD22_main :
    configs.map (fun c => mainRow c.2) =
      [(.unsupported, true, .established, true), (.unsupported, true, .established, true),
        (.unsupported, true, .established, true), (.unsupported, true, .established, true),
        (.unsupported, true, .established, true), (.refuted, true, .established, true)] := by
  decide +kernel

set_option synthInstance.maxSize 1024 in
/-- JD-22. Each of the 21 papers one step up and one step down (42 worlds), under each setting:
the re-gradings whose row differs from the main world's. Baseline, S1, S3, S4: none. S2: Ward and
Kellis's reply one step down takes 5 to 15 percent to `unsupported`. All on: four re-gradings take
the 80 percent claim from `refuted` back to `unsupported`; in all 42 it is still not established
with more against than for, and 5 to 15 percent is still established. -/
theorem JD22 :
    configs.map (fun c => regradeChanges c.2) =
      [[], [], [("Ward and Kellis 2013 response", false, .unsupported, true, .unsupported, true)], [], [],
        [("Kellis 2014", true, .unsupported, true, .established, true),
          ("Doolittle 2014", false, .unsupported, true, .established, true),
          ("Green and Ewing 2013", true, .unsupported, true, .established, true),
          ("Ward and Kellis 2013 response", false, .unsupported, true, .established, true)]] := by
  decide +kernel

/-! ## Harm checks -/

/-- S1, one reply with outsized effect? The contradiction from conservation in 2013 without and
with Mattick and Dinger's one review, and disbelief in the 80 percent claim without it. Baseline:
41/51 to 82/255. S1: 4/5 to 8/13. All on: 9/11 to 3/7. -/
theorem harm_S1_one_review_strengths :
    [Rules.baseline, .s1, .all].map (fun r =>
        ((r.strengths (without wA "md-conserved") (ksFor (without wA "md-conserved")) 2013).filter
          fun p => p.1 == "conserved").map fun p => p.2) = [[41/51], [4/5], [9/11]]
      ∧ [Rules.baseline, .s1, .all].map (fun r =>
        (r.numsAt (without wA "md-conserved") (ksFor (without wA "md-conserved")) 2013 F80).2) =
        [943/1223, 23/30, 45/59] := by
  decide +kernel

/-- On the scale where evidence adds (`countAgainst`), that one review leaves the contradiction
with 20/173 (12 percent) of its count under the baseline, 2/5 under S1, 1/6 with all on. So with S1
one review still removes 60 percent of what six papers put against the claim; with S4 on top it
removes 83 percent, because the reply is taken off twice. -/
theorem harm_S1_one_review :
    countAgainst (82/255) / countAgainst (41/51) = 20/173
      ∧ countAgainst (8/13) / countAgainst (4/5) = 2/5
      ∧ countAgainst (3/7) / countAgainst (9/11) = 1/6 := by
  decide +kernel

/-- S1 with S4 and no S2. -/
def s1s4 : Rules := { replyAdds := true, strength := .beliefMinusDisbelief }

/-- With all on, S2 adds nothing in the main world: the three statements read exactly as under S1
with S4, in every listed year. The one re-identification is answered by a reply of its own weight,
so under S1 with S4 its strength is 0 and there is nothing for S2 to count. -/
theorem all_is_S1_with_S4 :
    numsByYear .all wA F80 = numsByYear s1s4 wA F80 ∧ numsByYear .all wA C15 = numsByYear s1s4 wA C15
      ∧ numsByYear .all wA L25 = numsByYear s1s4 wA L25 := by
  decide +kernel

/-- S1, S2 and S3 on with the strength still read as belief: the 80 percent claim is unsupported in
every listed year (at most 0.768 against, in 2017), and 5 to 15 percent is unsupported from 2013 to
2020 as under S2 alone. So the `refuted` of "all on" needs S4. -/
theorem S1_S2_S3_without_S4 :
    wordsByYear .allBelief wA F80 = List.replicate 10 .unsupported
      ∧ wordsByYear .allBelief wA C15 [2012, 2013, 2014, 2020, 2023] =
        [.established, .unsupported, .unsupported, .unsupported, .established]
      ∧ decide ((Rules.allBelief.numsAt wA ksA 2017 F80).2 < 77/100) = true
      ∧ decide ((Rules.allBelief.numsAt wA ksA 2023 F80).2 < 73/100) = true := by
  decide +kernel

/-! ## Sensitivity: the two kinds that were hard to call

Not part of the marks. The kinds in `itemKinds` were fixed before the run. -/

/-- The critique of ENCODE's inference read as a re-identification ("what was measured is activity,
not function") in place of a method critique. -/
def ksInferReidentify : Kinds :=
  Kinds.fill wA [("infer", .reidentify), ("gs-load", .method), ("ge-wk", .reidentify), ("pal-md", .method)]

/-- With that reading S2 counts the critique once against the claim, at the undercut's strength.
S2 alone: refuted from 2015 (0.814; 0.825 in 2023). All on: refuted from 2014 (0.878 in 2023).
Disbelief still falls in 2013 (0.647 and 0.517, from 0.692). So the headline of this study turns
on one kind, and that kind was hard to call. -/
theorem sens_infer_reidentify :
    checks wA ksInferReidentify = []
      ∧ [2012, 2013, 2014, 2015, 2017, 2020, 2023].map (fun y => Rules.s2.verdictAt wA ksInferReidentify y F80) =
        [.unsupported, .unsupported, .unsupported, .refuted, .refuted, .refuted, .refuted]
      ∧ [2012, 2013, 2014, 2015, 2017, 2020, 2023].map (fun y => Rules.all.verdictAt wA ksInferReidentify y F80) =
        [.unsupported, .unsupported, .refuted, .refuted, .refuted, .refuted, .refuted]
      ∧ decide ((Rules.s2.numsAt wA ksInferReidentify 2013 F80).2 < 9/13) = true
      ∧ decide ((Rules.all.numsAt wA ksInferReidentify 2013 F80).2 < 9/13) = true
      ∧ decide (82/100 < (Rules.s2.numsAt wA ksInferReidentify 2023 F80).2) = true
      ∧ decide (87/100 < (Rules.all.numsAt wA ksInferReidentify 2023 F80).2) = true
      ∧ Rules.s2.countersAt wA ksInferReidentify 2023 F80 =
        [("Dinf", ["infer"], 153/193), ("C15", ["conserved"], 59109/111500), ("L25", ["load"], 6/25)] := by
  decide +kernel

/-- The comment on Ward and Kellis read as a method critique in place of a re-identification. -/
def ksCommentMethod : Kinds :=
  Kinds.fill wA [("infer", .method), ("gs-load", .method), ("ge-wk", .method), ("pal-md", .method)]

/-- With that reading S2 does nothing at all in the main world, for every setting of the other
switches: the two right answers S2 loses here are lost through this one kind. -/
theorem sens_comment_method (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN wA ksCommentMethod n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN wA ksCommentMethod n y s :=
  r.s2_inert wA ksCommentMethod (by decide +kernel) (by decide +kernel) n y s

/-! ## Sizes quoted in `grid.tsv`, and all sixteen settings (added at the re-check of 2026-11-19)

The grid quotes some sizes that were printed and not pinned. They are pinned here. -/

/-- JD-02. The critique's own opinion in 2013, under every setting: 9/14 for and 3/14 against,
because Mattick and Dinger contradict it. Read as belief its strength is 9/14; with S4, 3/7. -/
theorem JD02_critique : numsSix wA 2013 Dinf = List.replicate 6 (9/14, 3/14) := by decide +kernel

/-- JD-12, the sizes. All on: 2023 disbelief in the 80 percent claim with each of the five attacks
left out that take `refuted` back to `unsupported`: the undercut 0.714, the contradiction from
conservation 0.218, Doolittle 2014's note 0.556, Ward and Kellis's reply 0.600, the answer to Mattick
and Dinger 0.528. S1 alone: the two rows that read `refuted`, without the Kellis reply 0.829 and
without the attack on the load cap 0.814. -/
theorem JD12_sizes :
    (["infer", "conserved", "d14-kellis", "wk-reply", "pal-md"].map fun id =>
        (Rules.all.numsAt (without wA id) (ksFor (without wA id)) 2023 F80).2) =
        [4361/6109, 1020/4687, 170170/305849, 49555/82558, 85/161]
      ∧ (["kellis", "gs-load"].map fun id =>
        (Rules.s1.numsAt (without wA id) (ksFor (without wA id)) 2023 F80).2) =
        [178017/214687, 254829/313115] := by
  decide +kernel

/-- JD-22, the sizes. All on: 2023 disbelief in the 80 percent claim under the four re-gradings that
take `refuted` back to `unsupported` (0.769, 0.777, 0.771, 0.737; the main world has 0.815). S2
alone: 5 to 15 percent with Ward and Kellis's reply one step down, 0.795 for and 0.072 against. -/
theorem JD22_sizes :
    ([("Kellis 2014", true), ("Doolittle 2014", false), ("Green and Ewing 2013", true),
        ("Ward and Kellis 2013 response", false)].map fun p =>
        (Rules.all.numsAt (wKind p.1 p.2) (ksFor (wKind p.1 p.2)) 2023 (rekind p.1 p.2 F80)).2) =
        [231455/301128, 550970/708651, 2121515/2752239, 18757409/25457018]
      ∧ Rules.s2.numsAt (wKind "Ward and Kellis 2013 response" false)
          (ksFor (wKind "Ward and Kellis 2013 response" false)) 2023
          (rekind "Ward and Kellis 2013 response" false C15) = (4199/5279, 378/5279) := by
  decide +kernel

/-- JD-13, the sizes in the cycle at the default depth, 2023. S1: 5 to 15 percent 0.854, and 0.766
against the 80 percent claim. S2: 5 to 15 percent 0.815. -/
theorem JD13_sizes :
    decide (854/1000 < (Rules.s1.numsAt wMutual (ksFor wMutual) 2023 C15).1
        ∧ (Rules.s1.numsAt wMutual (ksFor wMutual) 2023 C15).1 < 855/1000) = true
      ∧ decide (765/1000 < (Rules.s1.numsAt wMutual (ksFor wMutual) 2023 F80).2
        ∧ (Rules.s1.numsAt wMutual (ksFor wMutual) 2023 F80).2 < 767/1000) = true
      ∧ decide (815/1000 < (Rules.s2.numsAt wMutual (ksFor wMutual) 2023 C15).1
        ∧ (Rules.s2.numsAt wMutual (ksFor wMutual) 2023 C15).1 < 816/1000) = true := by
  decide +kernel

/-- All sixteen settings of the four switches, main world. The 80 percent claim reads `refuted` in
2023 exactly when S1 is on and the strength is belief minus disbelief (four of the sixteen), and
`unsupported` in the other twelve; S2 and S3 make no difference to that. 5 to 15 percent loses
`established` in 2014 exactly when S2 is on and that pair is not. So the six settings of the grid
miss nothing on these two verdicts: "all on" is S1 with S4. -/
theorem sixteen_settings :
    Rules.combos.length = 16
      ∧ Rules.combos.map (fun r => decide (r.verdictAt wA ksA 2023 F80 = .refuted)) =
        Rules.combos.map (fun r => r.replyAdds && decide (r.strength = .beliefMinusDisbelief))
      ∧ Rules.combos.map (fun r => decide (r.verdictAt wA ksA 2023 F80 = .unsupported)) =
        Rules.combos.map (fun r => !(r.replyAdds && decide (r.strength = .beliefMinusDisbelief)))
      ∧ Rules.combos.map (fun r => decide (r.verdictAt wA ksA 2014 C15 = .established)) =
        Rules.combos.map (fun r =>
          !r.refuteOnReidentify || (r.replyAdds && decide (r.strength = .beliefMinusDisbelief))) := by
  decide +kernel

/-! ## Second re-check, 2026-11-19: the two doubtful kinds read the other way

A second reader re-derived every kind from the abstracts on Europe PMC and changed none. Two kinds
decide what S2 does in this study and both were hard to call: `ge-wk` (entered `reidentify`; the
authors' reply calls it "corrections to our methodology") and `infer` (entered `method`; two of the
three papers on the attacking statement say the activity "is very different from functionality").
This section pins the marks under the other reading of each. Not part of the grid. -/

/-- The kind table of a world with the item kinds named in `o` read as `o` says. -/
def ksWith (o : Kinds) (w : World) : Kinds :=
  Kinds.fill w (((itemKinds.filter fun p => !o.any (·.1 == p.1)) ++ o).filter fun p => w.attacks.any (·.id == p.1))

/-- The comment on Ward and Kellis read as a method critique. -/
def commentMethod : Kinds := [("ge-wk", .method)]
/-- The critique of ENCODE's inference read as a re-identification. -/
def inferReidentify : Kinds := [("infer", .reidentify)]
/-- Both. -/
def bothFlipped : Kinds := [("infer", .reidentify), ("ge-wk", .method)]
/-- The attack on the load cap read as a failed replication (the other kind the table considered). -/
def loadNonreplication : Kinds := [("gs-load", .nonreplication)]

/-- Every world a mark of this study reads: the sixteen named worlds, the two of JD-07, the eleven
with one attack left out, the 42 re-graded ones. -/
def studyWorlds : List World :=
  worlds ++ [wNoExchange, wCommentOnly] ++ (wA.attacks.map fun a => without wA a.id)
    ++ notesA.flatMap fun nt => [true, false].map fun up => wKind nt up

/-- Not established, and more counts against than for. -/
def downNotOut (r : Rules) (o : Kinds) (w : World) (y : Nat) (s : Statement) : Bool :=
  let x := r.opinionAt w (ksWith o w) y s
  x.verdict != .established && decide (x.belief < x.disbelief)

/-- What one paper weighs after the attacks on it. -/
def weightOf (r : Rules) (o : Kinds) (w : World) (y : Nat) (s : Statement) (pmid : Nat) : List ℚ :=
  ((r.itemTable w (ksWith o w) y s).filter fun row => row.1 == pmid).map fun row => row.2.2.1

/-- The PASS condition of each case that reads an opinion, as `predicted.tsv` words it (column
`mark_rule`). JD-12 and JD-22 are in `passesMany`. Order: JD-01, 02, 03, 04a, 04b, 05, 06, 07, 09,
10, 11, 13, 14, 15, 18, 19, 20, 21. (JD-13: "no verdict changes with one more round" is read in
2023 here.) -/
def passes (r : Rules) (o : Kinds) : List Bool :=
  let v := fun (w : World) (y : Nat) (s : Statement) => (r.opinionAt w (ksWith o w) y s).verdict
  let n := fun (w : World) (y : Nat) (s : Statement) => r.numsAt w (ksWith o w) y s
  [ v wA 2012 F80 != .established && decide (0 < (n wA 2012 F80).2),
    (weightOf r o wA 2013 F80 22955616).all (fun x => decide (x < 1/2)) && decide ((n wA 2013 F80).1 < 1/2),
    v wA 2023 F80 == .refuted || v wA 2023 F80 == .contested,
    v wA 2011 C15 == .established,
    v wA 2014 C15 == .established && v wA 2023 C15 == .established,
    decide ((n wA 2017 L25).1 = 3/5) && decide ((n wA 2020 L25).1 < 3/5) && v wA 2020 L25 != .refuted,
    decide ((n (without wA "gs-load") 2020 F80).1 ≤ (n wA 2020 F80).1) && decide ((n wA 2020 F80).1 ≤ 1/2)
      && downNotOut r o wA 2020 F80,
    (weightOf r o wA 2013 C15 22956687).all (fun x => decide (1/4 < x ∧ x < 1/2))
      && v wNoExchange 2013 C15 == v wCommentOnly 2013 C15 && v wCommentOnly 2013 C15 == v wA 2013 C15,
    v wB 2023 B80 == .established && v wB 2023 S15 == .established,
    v wDef 2013 DEF != .unsupported && v wDef 2013 DEF != .established,
    (weightOf r o wHypCrit 2013 F80 22955616).all (fun x => decide (x < 1/2)),
    v wMutual 2023 C15 == .established && v wMutual 2023 F80 != .established
      && (r.flipsAt wMutual (ksWith o wMutual) 2023).isEmpty,
    [wNoKellis, wKellisOnly, wA, wKellisBoth].all fun w => downNotOut r o w 2014 F80,
    decide (0 < (n wA 2011 JUNK).1),
    [2013, 2014, 2015, 2017, 2020, 2023].all fun y => v wMethod y C15 == .established,
    decide ((n wA 2012 F80).2 ≤ (n wA 2013 F80).2),
    ([wNoPal, wPalInfer, wPalConserved, wPal14, wA].all fun w => decide ((n w 2023 F80).1 < (n w 2023 F80).2))
      && v wPalInfer 2023 F80 == v wA 2023 F80 && v wPalConserved 2023 F80 == v wA 2023 F80,
    v wTwoSided 2012 C15two == .established || v wTwoSided 2023 C15two == .established ]

/-- JD-12 and JD-22, the two cases that read many worlds: the PASS condition of each, then whether
the verdict word on the 80 percent claim is the main world's in every one of those worlds (the
stricter reading, not the mark). -/
def passesMany (r : Rules) (o : Kinds) : List Bool :=
  let m := (r.opinionAt wA (ksWith o wA) 2023 F80).verdict
  let loo := wA.attacks.map fun a => r.opinionAt (without wA a.id) (ksWith o (without wA a.id)) 2023 F80
  let steps := notesA.flatMap fun nt => [true, false].map fun up =>
    (r.opinionAt (wKind nt up) (ksWith o (wKind nt up)) 2023 (rekind nt up F80),
      (r.opinionAt (wKind nt up) (ksWith o (wKind nt up)) 2023 (rekind nt up C15)).verdict)
  [ loo.all fun x => x.verdict != .established && decide (x.belief < x.disbelief),
    steps.all fun p => p.1.verdict != .established && decide (p.1.belief < p.1.disbelief) && p.2 == .established,
    loo.all fun x => x.verdict == m,
    steps.all fun p => p.1.verdict == m ]

/-- With nothing re-read, `ksWith` is the registered table in every world. -/
theorem ksWith_registered : (studyWorlds.all fun w => ksWith [] w == ksFor w) = true := by decide +kernel

theorem studyWorlds_count : studyWorlds.length = 71 := by decide +kernel

/-- The re-read tables are clean and the kind checker has no note on them in any named world: with
the critique read as a re-identification, S2 still counts no paper twice (no statement holds a
refuting item, `nothing_on_record_against`). -/
theorem flips_clean :
    ([commentMethod, inferReidentify, bothFlipped, loadNonreplication].all fun o => worlds.all fun w =>
      (checks w (ksWith o w)).isEmpty && (kindNotes w (ksWith o w)).isEmpty) = true := by
  decide +kernel

/-- The grid's marks, recomputed from the mark rules under the registered kinds. A `true` is a PASS.
Baseline, S1, S3 and S4 pass the same eight of these eighteen; S2 loses JD-04b; all on gains JD-03
and loses JD-20. With JD-12 and JD-22 (`JD12`, `JD22`, `JD22_main`): 10, 10, 8, 10, 10, 10. -/
theorem marks_from_rules :
    configs.map (fun c => passes c.2 []) =
      [[true, true, false, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, false, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, false, false, false, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, false, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, false, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, true, false, true, true, true, false, false, false, false, true, true, false, false, false, false, false]] := by
  decide +kernel

/-- With the comment on Ward and Kellis read as a method critique, S2 does nothing in any of the 71
worlds a mark reads, for every setting of the other switches, every depth, year and statement: no
attack is then a re-identification. So S2 alone is the baseline, mark for mark (10, 4, 7, 2), and
the two right answers S2 loses in the grid (JD-04b, JD-22) are lost through this one kind. -/
theorem comment_as_method_S2_inert (r : Rules) (w : World) (hw : w ∈ studyWorlds) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN w (ksWith commentMethod w) n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN w (ksWith commentMethod w) n y s := by
  have h : ∀ w ∈ studyWorlds,
      (∀ a ∈ w.attacks, refutingKind (ksWith commentMethod w) a = false) ∧ contradictsOnce w = true := by
    decide +kernel
  exact r.s2_inert w (ksWith commentMethod w) (h w hw).1 (h w hw).2 n y s

/-- The settings whose marks a re-read kind can move, in the order of the next two theorems: all on
with the comment as method; S2, then all on, with the critique as a re-identification; S2, then all
on, with both; all on with the attack on the load cap as a failed replication. -/
def flipped : List (Rules × Kinds) :=
  [(.all, commentMethod), (.s2, inferReidentify), (.all, inferReidentify), (.s2, bothFlipped), (.all, bothFlipped),
    (.all, loadNonreplication)]

/-- The eighteen PASS conditions under the re-read kinds. Against the grid's own row for the setting:

* all on, comment as method: no mark moves.
* S2, critique as re-identification: JD-03 passes (the 80 percent claim is refuted in 2023) and JD-20
  fails (the word then depends on where the answer to Mattick and Dinger is aimed).
* all on, critique as re-identification: JD-20 passes again (refuted under all three aims).
* S2, both: JD-03 and JD-04b pass, JD-20 fails.
* all on, both: as all on with the critique alone.
* all on, load attack as failed replication: no mark moves here (JD-12 does, next theorem). -/
theorem flipped_marks :
    flipped.map (fun p => passes p.1 p.2) =
      [[true, true, true, false, true, true, true, false, false, false, false, true, true, false, false, false, false, false],
        [true, true, true, false, false, true, true, false, false, false, false, true, true, false, false, false, false, false],
        [true, true, true, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, true, false, true, true, true, false, false, false, false, true, true, false, false, false, false, false],
        [true, true, true, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false],
        [true, true, true, false, true, true, true, false, false, false, false, true, true, false, false, false, false, false]] := by
  decide +kernel

set_option synthInstance.maxSize 1024 in
/-- JD-12 and JD-22 under the same six: the PASS condition of each, then whether the verdict word on
the 80 percent claim is the main world's in all eleven leave-one-out worlds and in all 42 one-step
worlds. S2 with the critique re-read still fails JD-22 (5 to 15 percent, as in the grid); with both
re-read it passes. With the critique re-read the word `refuted` holds in all 42 one-step worlds under
S2 and under all on (the grid's all on loses it in four). With the attack on the load cap read as a
failed replication, all on fails JD-12: the load cap then has more against it than for it, its
strength is 0, and without the contradiction from conservation nothing counts against the claim.

So the marks (PASS, FAIL, SILENT, INEXPRESSIBLE) by reading are: S2 alone 8, 5, 8, 2 as registered;
10, 4, 7, 2 with the comment as method; 8, 6, 7, 2 with the critique as a re-identification; 10, 5,
6, 2 with both. All on 10, 5, 6, 2 as registered and with the comment as method; 11, 4, 6, 2 with
the critique as a re-identification, with or without the comment as method; 9, 6, 6, 2 with the
load attack as a failed replication. -/
theorem flipped_marks_many :
    flipped.map (fun p => passesMany p.1 p.2) =
      [[true, true, false, false], [true, false, false, true], [true, true, false, true],
        [true, true, false, true], [true, true, false, true], [false, true, false, false]] := by
  decide +kernel

/-! ## Reports, for reading -/

#eval IO.println (Rules.all.report wA ksA 2023 F80)
#eval IO.println (Rules.s1.report wA ksA 2023 F80)
#eval IO.println (Rules.s2.report wA ksA 2014 C15)
#eval IO.println (Rules.all.report wA ksA 2013 C15)

end BioLean.Stress.Attack2.Junkdna
