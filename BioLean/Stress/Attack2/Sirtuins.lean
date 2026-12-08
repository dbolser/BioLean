import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Sirtuins
import BioLean.Stress.Attack.Weights10a
import BioLean.Stress.Weights

/-!
# Program 11b, case study "sirtuins": the program 11 world under the four rule switches

Written by hand. Data: `data/stress/11b/sirtuins/` (`attack_kinds.tsv`, `predicted.tsv`, `grid.tsv`,
`end_year_rows.tsv`, `dropped.tsv`), written by `scripts/stress/attack2_sirtuins.py`. Check with
`lake env lean BioLean/Stress/Attack2/Sirtuins.lean`. Nothing here is imported by `BioLean.lean`.

**Frozen.** The statements, the worlds, the papers, their placement and their years are those of
`BioLean/Stress/Attack/Sirtuins.lean` (program 11), imported and not changed. The only new input is
the kind of each attack (`itemKinds`), which was written to `attack_kinds.tsv` BEFORE anything was
run under a new rule, with the predicted marks (`predicted.tsv`). No case's "correct" was changed.

**The kinds** (main world, 16 attacks). Five that S2 also counts against the claim: the
fluorophore artefact on Howitz 2003 and on Milne 2007 (`reidentify`), and Burnett 2011 on the two old
worm papers and the old fly paper (`reidentify`, `nonreplication`, `reidentify`). Three method
attacks: Zhao 2019's FUdR finding, on the two old worm papers and on the 2011 reply. Eight replies.
No retraction, no contradiction. Two readings were hard to call and each is run the other way in
section 7: Burnett on the fly paper (wrong controls: method or re-identification?) and Zhao 2019 (a
condition of the method, or a failed replication without FUdR?).

**Predictions.** All 119 predicted marks (17 cases, seven settings) matched. They were worked out by
hand from the rules before the run, so this says the rules do what they were specified to do. What
was not predicted is in sections 4, 6 and 8: verdicts in years no case asks about, and the variants.

**What it shows** (every number is a theorem; the settings are `Rules.grid`: baseline, S1, S2, S3,
S4, S1+S2+S3, all).

* Baseline is program 11 exactly: every strength, every item weight and every verdict in every
  year (`baseline_is_11`, `baseline_tables_are_11`, `baseline_observed`).
* S3 and S4 alone change nothing at all here: no attack is a retraction and no attacker carries
  disbelief (`s3_changes_nothing`, `s3_s4_alone_are_baseline`).
* No case becomes right under any setting. One wrong answer becomes "no verdict": the fly claim
  (S15) reads "unsupported" and not "established" under S1 (0.779), under S2 (0.789) and under
  S1+S2+S3 (0.731). Under S2 that rests on one hard reading (section 7).
* With every switch on, two right answers are lost and no case is gained. S1 with S4 cancels an
  attack outright when its replies weigh as much as it does: belief minus disbelief is 0. Burnett's
  three attacks all reach exactly 0. So Rogina 2004 returns to its full 7/10 in 2012 (S16), Zhao's
  answer to Burnett has nothing left to weaken (S13), the worm claim reads ESTABLISHED from 2011 to
  2018 and the fly claim from 2012 (`changed_verdicts`). The reply that does it in 2011 is the
  authors' own, which concedes the artefact (S12).
* "Contested" is still out of reach on this placement. S2 does add disbelief, but the same papers
  first take the support away, so belief falls under the 1/4 floor: the resveratrol claim in 2005
  reads 1/16 for and 5/8 against, unsupported (S04). In 2026 every setting misses one of the two
  floors (S05); all on is the nearest, 25/88 for and 9/44 against.
* The same papers placed another way do read "contested" in 2026 for the resveratrol claim: the
  answering papers as support, under S2 (`placement_decides`); the attackers as contradictions,
  under S1. So placement still decides, as in program 11.
* S2 counts no paper twice in the main world (`no_paper_counted_twice`). It does in the variant
  `wNull`, where two papers sit in two attacking statements: "refuted" in 2010 (`two_statements_one_paper`).
* A cycle: in the variant `wSelf` the verdict in 2011 depends on the number of rounds under
  S1+S2+S3 and under all (`self_cycle_flips`). The main world has no cycle (`no_flip`).

Sections: 1 kinds, 2 baseline is program 11, 3 the cases under each setting, 4 verdicts (all on, and
every change), 5 the end year re-run on this record, 6 harm, 7 the two hard readings the other way,
8 other placements.

**Second reader (2026-11-14).** The kind of each of the eight item attacks was read again from the
sixteen attacking abstracts on Europe PMC, without the first reader's notes. No kind changed.

* Burnett 2011 on the fly paper is less doubtful than section 7 makes it. The abstract reports a
  null against the right controls and in a new line, and the title is "Absence of effects of Sir2
  overexpression". That is a result against the claim, not only a doubt about a method.
* Flipping it to `method` all the same changes 5 of 455 verdicts and one case mark (S15 under S2).
  Flipping Zhao 2019 to `nonreplication` changes 3, none on a claim a case asks about. Flipping
  Burnett on the low-copy line changes none (`fly_as_method_every_verdict`,
  `zhao_as_nonreplication_every_verdict`, `low_copy_as_method_every_verdict`). CORRECTED AT THE
  RE-CHECK: the Zhao flip does move one case mark, S13 under S1+S2+S3 (see below).
* The S2 gain on S15 is not a double count: Burnett 2011 is not an item of the fly claim in this
  record (`no_paper_counted_twice`). It is thin: S2 adds 0.018 of disbelief, and the verdict moves only
  because belief slips from 0.804 to 0.789, under a bar of 0.8.
* Europe PMC lists the authors' 2011 reply (PMID 21938026) as a comment on their own 2001 paper
  (PMID 11242085), not on Burnett 2011. It is entered here, as in program 11, as a reply to Burnett.
  With S1 and S4 on it is the paper that cancels Burnett's attack in 2011.
* The two right answers lost with all on come from S1 with S4. S2 has no part in them
  (`s1_with_s4_does_the_harm`).

**Re-check (2026-11-19), by a reader who did neither of the above.** The sixteen attacking abstracts
were fetched again from Europe PMC and every kind read again. No kind changed; every sentence marked
"abstract" or "title" is in the record. The file checks (no output), the marks recounted from
`grid.tsv` are the ones reported, and the "correct" column is program 11's, letter for letter.

* ONE CLAIM WAS WRONG AND IS CORRECTED. "Flipping Zhao 2019 to `nonreplication` moves no case mark"
  counted verdicts only. S13 is marked on strengths, and under S1+S2+S3 Burnett's attack on the 2001
  paper then gets STRONGER from 2013 to 2019 (0.226 to 0.327), where S13 asks for weaker: PASS would
  be FAIL (`zhao_as_nonreplication_S13`). So each of the two hard readings moves one case mark.
* The Zhao flip is a probe more than a doubt. Zhao 2019's full text (Europe PMC, PMC6841690) reports
  the extension again with FUdR in the medium ("+27% mean lifespan" in a fln-2(+) background), so it
  is not a failed replication of the old papers under their own conditions. `method` stands.
* All the doubtful kinds flipped at once change 8 of 455 verdicts, the 5 and the 3: the readings do
  not interact (`all_doubtful_kinds_every_verdict`).
* Checked in the full text this time, not second hand: the Rizki 2011 sentence (PMC3164695); that
  Burnett's low-copy line is pkIs1642 of Viswanathan 2005, and the three FUdR sentences (Zhao 2019).
  Zhao 2019 also says the 2011 reply "confirmed the presence and action of the second site
  mutation" and saw "a residual, smaller" effect: the reply concedes the attack it is entered as
  answering.
* That placement, not a rule, is behind S12. With the conceding reply left out, the 2001 paper keeps
  30 percent in 2011 under every setting, which is what S12 asks for, and the worm claim reads
  "contested" in 2011 under S2 and with all on (`conceding_reply_out_2011`). A variant, not a mark.
* S15 under S1 or S2 goes from FAIL to SILENT. That is today's core's own mark for S15 (unsupported
  at 7/9 and 7/45, with Burnett 2011 as a plain refuting item): the switches undo a wrong answer that
  program 11's placement made. They do not reach "contested".
* The predictions: 119 of 119 marks, and every number in the reasoning column, match. Only 5 of the
  119 predict a mark other than the baseline's. Nothing missed, so the file cannot show that it was
  written blind. Two fractions in it are not in lowest terms (44/86, 18/88), which Lean never prints.
-/

namespace BioLean.Stress.Attack2.Sirtuins
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Stress.Attack.Sirtuins

-- Equality of a table of tables is decidable but past the default search size.
set_option synthInstance.maxSize 1024

/-! ## 1. The kinds (`data/stress/11b/sirtuins/attack_kinds.tsv`) -/

/-- The kind of each attack on an item, read from the attacking paper's abstract. One table serves
every world: an entry for an attack that a world does not hold is not a mistake. -/
def itemKinds : Kinds :=
  [("fluor>howitz", .reidentify), ("fluor>milne", .reidentify), ("bg>tissenbaum", .reidentify),
   ("bg>viswanathan", .nonreplication), ("bg>rogina", .reidentify),
   ("zhao>vg", .method), ("zhao>tissenbaum", .method), ("zhao>viswanathan", .method)]

/-- The kinds for the main world: the eight above, and `reply` for the eight attacks on an attack. -/
def ks : Kinds := Kinds.fill w itemKinds

/-- Every attack has a kind, each kind fits its aim, no id is listed twice. -/
theorem kinds_clean : checks w ks = [] := by decide +kernel

/-- One thing to know: Burnett's worm statement hits two papers of the worm claim. Under S2 it
counts against the claim once, at the stronger of its two attacks. -/
theorem kinds_notes : kindNotes w ks =
    ["bgW counts against sirW through bg>tissenbaum, bg>viswanathan: once under S2, at its strongest"] := by
  decide +kernel

/-- Five attacks are of a kind that S2 also counts against the claim (four `reidentify`, one
`nonreplication`); eight are replies, three are method attacks; none is a retraction. -/
theorem kinds_count : (w.attacks.filter (refutingKind ks)).map (·.id) =
      ["fluor>howitz", "fluor>milne", "bg>tissenbaum", "bg>viswanathan", "bg>rogina"] ∧
    (w.attacks.filter (isRetractionAttack ks)).map (·.id) = [] ∧
    (w.attacks.filter fun a => kindOf ks a == some .reply).length = 8 ∧
    (w.attacks.filter fun a => kindOf ks a == some .method).length = 3 := by decide +kernel

/-- The main world has no cycle, so under every setting, in every year, one more round changes no
verdict. -/
theorem no_flip (r : Rules) (y : Nat) : r.flipsAt w ks y = [] :=
  r.flipsAt_of_layered w ks (by decide +kernel) y _ _ _ (by decide)

/-! ### Tables by setting -/

/-- The effective weight of one paper as an item of `s` in `y`. -/
def weight (r : Rules) (y : Nat) (s : Statement) (pmid : Nat) : ℚ :=
  (((r.itemTable w ks y s).filter (·.1 == pmid)).map (·.2.2.1)).headD 0
/-- The effective weight of one paper in each year, under each of the seven settings. -/
def weightBy (s : Statement) (pmid : Nat) (ys : List Nat) : List (String × List ℚ) :=
  Rules.grid.map fun (n, r) => (n, ys.map fun y => weight r y s pmid)
/-- The strength of one attack in `y`. -/
def strengthOf (r : Rules) (v : World) (k : Kinds) (y : Nat) (id : String) : ℚ := ((r.strengths v k y).lookup id).getD 0
/-- The strength of one attack in each year, under each of the seven settings. -/
def strengthBy (id : String) (ys : List Nat) : List (String × List ℚ) :=
  Rules.grid.map fun (n, r) => (n, ys.map fun y => strengthOf r w ks y id)

/-! ## 2. Baseline: every switch off is program 11 -/

/-- The general theorem, for this world: every statement, every year. -/
theorem baseline_is_11 (y : Nat) (s : Statement) : Rules.baseline.opinionAt w ks y s = w.opinionAt y s :=
  opinionAt_baseline w ks y s

/-- The tables program 11 pins are the same too: every attack strength and every item weight of the
four disputed claims and of the worm reply, in year 0 and in every year in which anything changes. -/
theorem baseline_tables_are_11 : ∀ y ∈ 0 :: w.years, Rules.baseline.strengths w ks y = w.strengths y ∧
    ∀ s ∈ disputed ++ [resid], Rules.baseline.itemTable w ks y s = w.itemTable y s := by decide +kernel

/-- What program 11 recorded as `observed_attack`, case by case, read back from `Rules.baseline`.
S01 to S03 Howitz 2003 by year; S04, S05 the resveratrol claim; S06 SRT1720; S07 to S11 the five
lifespan claims; S12, S13 the worm papers, the reply paper and Burnett's attack; S14 the worm claim;
S15 the fly claim; S16 Rogina 2004. (S17 is `S17_every_setting`.) -/
theorem baseline_observed :
    [2004, 2005, 2009, 2010, 2012, 2013, 2026].map (fun y => weight .baseline y actH 12939617) =
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 2 / 5, 2 / 5] ∧
    [2005, 2010, 2013].map (fun y => strengthOf .baseline w ks y "fluor>howitz") = [2 / 3, 4 / 5, 1 / 5] ∧
    (Rules.baseline.numsAt w ks 2005 actH, Rules.baseline.verdictAt w ks 2005 actH) = ((1 / 6, 0), .unsupported) ∧
    (Rules.baseline.numsAt w ks 2026 actH, Rules.baseline.verdictAt w ks 2026 actH) = ((2 / 5, 0), .unsupported) ∧
    (Rules.baseline.numsAt w ks 2026 actSRT, Rules.baseline.verdictAt w ks 2026 actSRT) = ((7 / 16, 0), .unsupported) ∧
    [2007, 2010, 2013].map (fun y => weight .baseline y actSRT 18046409) = [1 / 2, 3 / 8, 7 / 16] ∧
    [lifeY, lifeW, lifeF, lifeM, lifeMhf].map (fun T => (Rules.baseline.numsAt w ks 2026 T, Rules.baseline.verdictAt w ks 2026 T)) =
      [((7 / 17, 7 / 17), .contested), ((7 / 12, 7 / 24), .contested), ((7 / 17, 7 / 17), .contested),
       ((0, 7 / 8), .refuted), ((7 / 10, 0), .unsupported)] ∧
    [2011, 2013, 2019].map (fun y => weight .baseline y sirW 11242085) = [553 / 1000, 511 / 800, 2848083 / 14060000] ∧
    [2011, 2013, 2019].map (fun y => strengthOf .baseline w ks y "bg>tissenbaum") = [21 / 100, 7 / 80, 4977 / 140600] ∧
    [2013, 2019].map (fun y => weight .baseline y resid 21938026) = [7 / 10, 21 / 100] ∧
    [2013, 2019].map (fun y => weight .baseline y sirW 16256736) = [553 / 1000, 1659 / 10000] ∧
    [2013, 2019].map (fun y => Rules.baseline.numsAt w ks y sirW) = [(388234 / 517417, 0), (42356430606 / 135875030303, 0)] ∧
    (Rules.baseline.numsAt w ks 2026 sirW, Rules.baseline.verdictAt w ks 2026 sirW) =
      ((42356430606 / 135875030303, 0), .unsupported) ∧
    (Rules.baseline.numsAt w ks 2026 sirF, Rules.baseline.verdictAt w ks 2026 sirF) = ((3556 / 4423, 0), .established) ∧
    [2004, 2011, 2012, 2013].map (fun y => weight .baseline y sirF 15520384) = [7 / 10, 21 / 100, 553 / 1000, 511 / 800] := by
  decide +kernel

/-- S3 changes nothing in this world under any other setting, at any depth: no attack is a
retraction. -/
theorem s3_changes_nothing (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN w ks n y s =
      ({ r with noticeDefinitional := false } : Rules).opinionAtN w ks n y s :=
  r.s3_inert w ks (by decide +kernel) n y s

/-- S3 alone and S4 alone give the baseline: every strength and every opinion, in every year in
which anything changes. S4 does nothing because no attacking statement carries disbelief until a
reply is fused in, and that needs S1. -/
theorem s3_s4_alone_are_baseline : ∀ r ∈ [Rules.s3, Rules.s4], ∀ y ∈ 0 :: w.years,
    r.strengths w ks y = Rules.baseline.strengths w ks y ∧
    ∀ T ∈ targets, r.numsAt w ks y T = Rules.baseline.numsAt w ks y T := by decide +kernel

/-! ## 3. The cases under each setting (`data/stress/11b/sirtuins/grid.tsv`) -/

/-! ### S01 to S03: Howitz 2003 by year -/

/-- S01. In 2004 nothing has been published against Howitz 2003, under every setting. -/
theorem S01_every_setting (r : Rules) : r.opinionAt w ks 2004 actH = actH.opinionAt 2004 :=
  r.opinionAt_before w ks 2004 actH (by decide +kernel)

/-- S02, S03. THE WEIGHT OF HOWITZ 2003 BY YEAR, by setting. To 2012 every setting agrees (1/2, 1/6,
1/8, 1/10): no reply exists yet. From 2013: baseline 2/5; S1 3/14 (two replies of count 1 added
against four papers of count 4); all on 5/14. -/
theorem S02_S03_howitz : weightBy actH 12939617 [2004, 2005, 2009, 2010, 2012, 2013, 2026] =
    [("baseline", [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 2 / 5, 2 / 5]), ("S1",
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 3 / 14, 3 / 14]), ("S2",
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 2 / 5, 2 / 5]), ("S3",
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 2 / 5, 2 / 5]), ("S4",
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 2 / 5, 2 / 5]), ("S1+S2+S3",
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 3 / 14, 3 / 14]), ("all",
      [1 / 2, 1 / 6, 1 / 8, 1 / 10, 1 / 10, 5 / 14, 5 / 14])] := by decide +kernel

/-- S03. The strength of the artefact attack by setting, 2005, 2010, 2013. -/
theorem S03_attack : strengthBy "fluor>howitz" [2005, 2010, 2013] =
    [("baseline", [2 / 3, 4 / 5, 1 / 5]), ("S1", [2 / 3, 4 / 5, 4 / 7]), ("S2", [2 / 3, 4 / 5, 1 / 5]), ("S3",
      [2 / 3, 4 / 5, 1 / 5]), ("S4", [2 / 3, 4 / 5, 1 / 5]), ("S1+S2+S3", [2 / 3, 4 / 5, 4 / 7]), ("all",
      [2 / 3, 4 / 5, 2 / 7])] := by decide +kernel

/-- S03. NEVER ABOVE THE ORIGINAL, every claim, every year, every setting (not only the seven). -/
theorem never_above (r : Rules) (T : Statement) (hT : T ∈ targets) (y : Nat) :
    (r.opinionAt w ks y T).belief ≤ (T.opinionAt y).belief :=
  r.opinionAt_belief_le w ks y T (spares_all T hT)

/-! ### S04, S05: resveratrol and human SIRT1 -/

/-- S04. 2005. S2 adds disbelief (5/8) and the undercut still removes the support (1/16, under the
1/4 floor). Unsupported under every setting; "contested" was expected. -/
theorem S04_2005 : numsBy w ks 2005 actH =
    [("baseline", 1 / 6, 0), ("S1", 1 / 6, 0), ("S2", 1 / 16, 5 / 8), ("S3", 1 / 6, 0), ("S4", 1 / 6, 0),
      ("S1+S2+S3", 1 / 16, 5 / 8), ("all", 1 / 16, 5 / 8)] := by decide +kernel

theorem S04_2005_verdicts : verdictsBy w ks 2005 actH =
    [("baseline", .unsupported), ("S1", .unsupported), ("S2", .unsupported), ("S3", .unsupported),
      ("S4", .unsupported), ("S1+S2+S3", .unsupported), ("all", .unsupported)] := by decide +kernel

/-- S05. 2026. Each setting misses one of the two 1/4 floors. All on is the nearest: 25/88 for,
9/44 against. -/
theorem S05_2026 : numsBy w ks 2026 actH =
    [("baseline", 2 / 5, 0), ("S1", 3 / 14, 0), ("S2", 8 / 23, 3 / 23), ("S3", 2 / 5, 0), ("S4", 2 / 5, 0),
      ("S1+S2+S3", 9 / 86, 22 / 43), ("all", 25 / 88, 9 / 44)] := by decide +kernel

theorem S05_2026_verdicts : verdictsBy w ks 2026 actH =
    [("baseline", .unsupported), ("S1", .unsupported), ("S2", .unsupported), ("S3", .unsupported),
      ("S4", .unsupported), ("S1+S2+S3", .unsupported), ("all", .unsupported)] := by decide +kernel

/-- S04, S05. Under no setting does the resveratrol claim read anything but "unsupported", in any
year. -/
theorem actH_never_any_verdict : ∀ r ∈ Rules.grid.map (·.2), ∀ y ∈ 0 :: w.years,
    r.verdictAt w ks y actH = .unsupported := by decide +kernel

/-! ### S06: SRT1720 -/

/-- S06. 2026. With S1 and S4 the one attacking paper is cancelled by its two replies (belief 1/4,
disbelief 1/2), so the claim is back at its un-attacked 1/2. -/
theorem S06_2026 : numsBy w ks 2026 actSRT =
    [("baseline", 7 / 16, 0), ("S1", 3 / 8, 0), ("S2", 49 / 121, 9 / 121), ("S3", 7 / 16, 0), ("S4", 7 / 16, 0),
      ("S1+S2+S3", 9 / 29, 5 / 29), ("all", 1 / 2, 0)] := by decide +kernel

theorem S06_2026_verdicts : verdictsBy w ks 2026 actSRT =
    [("baseline", .unsupported), ("S1", .unsupported), ("S2", .unsupported), ("S3", .unsupported),
      ("S4", .unsupported), ("S1+S2+S3", .unsupported), ("all", .unsupported)] := by decide +kernel

/-- S06. Milne 2007 by year, by setting. All on: 1/2 in every year, as if never attacked. -/
theorem S06_milne : weightBy actSRT 18046409 [2007, 2010, 2013, 2026] =
    [("baseline", [1 / 2, 3 / 8, 7 / 16, 7 / 16]), ("S1", [1 / 2, 1 / 3, 3 / 8, 3 / 8]), ("S2",
      [1 / 2, 3 / 8, 7 / 16, 7 / 16]), ("S3", [1 / 2, 3 / 8, 7 / 16, 7 / 16]), ("S4",
      [1 / 2, 3 / 8, 7 / 16, 7 / 16]), ("S1+S2+S3", [1 / 2, 1 / 3, 3 / 8, 3 / 8]), ("all",
      [1 / 2, 1 / 2, 1 / 2, 1 / 2])] := by decide +kernel

/-! ### S07 to S11: lifespan under resveratrol -/

/-- No attack is aimed at the five lifespan claims, so under every setting they read exactly as in
today's core, in every year and at every depth. -/
theorem lifespan_claims_untouched (r : Rules) (T : Statement) (hT : T ∈ [lifeY, lifeW, lifeF, lifeMhf, lifeM])
    (n y : Nat) : r.opinionAtN w ks n y T = T.opinionAt y :=
  r.opinionAtN_of_not_aimed w ks n y T
    ((by decide +kernel : ∀ T ∈ [lifeY, lifeW, lifeF, lifeMhf, lifeM], ∀ a ∈ w.attacks, a.aimsAt T = false) T hT)

/-- S07 to S11 in 2026, each setting: contested, contested, contested, refuted, unsupported. -/
theorem S07_S11_verdicts : ∀ r ∈ Rules.grid.map (·.2),
    [lifeY, lifeW, lifeF, lifeM, lifeMhf].map (fun T => r.verdictAt w ks 2026 T) =
      [.contested, .contested, .contested, .refuted, .unsupported] := by decide +kernel

/-! ### S12 to S14: sir-2.1 in worms -/

/-- S12, S13. TISSENBAUM AND GUARENTE 2001 BY YEAR, by setting. 2011: baseline 553/1000 (79 percent
kept); S1 7/17 (59 percent); all on 7/10 (the reply cancels Burnett's attack outright). -/
theorem S12_S13_tissenbaum : weightBy sirW 11242085 [2005, 2011, 2013, 2019] =
    [("baseline", [7 / 10, 553 / 1000, 511 / 800, 2848083 / 14060000]), ("S1",
      [7 / 10, 7 / 17, 84 / 155, 41139 / 251200]), ("S2", [7 / 10, 553 / 1000, 511 / 800, 2848083 / 14060000]),
      ("S3", [7 / 10, 553 / 1000, 511 / 800, 2848083 / 14060000]), ("S4",
      [7 / 10, 553 / 1000, 511 / 800, 2848083 / 14060000]), ("S1+S2+S3",
      [7 / 10, 7 / 17, 84 / 155, 41139 / 251200]), ("all", [7 / 10, 7 / 10, 7 / 10, 21 / 100])] := by decide +kernel

/-- S12, S13. Burnett's attack on the 2001 paper, by setting. S1: 7/17, then 7/31, then 553/2512
(0.226 to 0.220: Zhao's answer still shows, barely). All on: 0 in every year. -/
theorem S12_S13_burnett : strengthBy "bg>tissenbaum" [2011, 2013, 2019] =
    [("baseline", [21 / 100, 7 / 80, 4977 / 140600]), ("S1", [7 / 17, 7 / 31, 553 / 2512]), ("S2",
      [21 / 100, 7 / 80, 4977 / 140600]), ("S3", [21 / 100, 7 / 80, 4977 / 140600]), ("S4",
      [21 / 100, 7 / 80, 4977 / 140600]), ("S1+S2+S3", [7 / 17, 7 / 31, 553 / 2512]), ("all", [0, 0, 0])] := by decide +kernel

/-- S13 under S1: Burnett's attack is weaker in 2019 than in 2013, by 0.006. -/
theorem S13_s1_still_shows : (553 / 2512 : ℚ) < 7 / 31 ∧ (7 / 31 - 553 / 2512 : ℚ) < 6 / 1000 := by norm_num

/-- S13. Viswanathan 2005 by year, by setting. -/
theorem S13_viswanathan : weightBy sirW 16256736 [2005, 2011, 2013, 2019] =
    [("baseline", [7 / 10, 553 / 1000, 553 / 1000, 1659 / 10000]), ("S1", [7 / 10, 7 / 17, 7 / 17, 21 / 170]),
      ("S2", [7 / 10, 553 / 1000, 553 / 1000, 1659 / 10000]), ("S3",
      [7 / 10, 553 / 1000, 553 / 1000, 1659 / 10000]), ("S4", [7 / 10, 553 / 1000, 553 / 1000, 1659 / 10000]),
      ("S1+S2+S3", [7 / 10, 7 / 17, 7 / 17, 21 / 170]), ("all", [7 / 10, 7 / 10, 7 / 10, 21 / 100])] := by decide +kernel

/-- S13. The reply paper, Viswanathan and Guarente 2011, by setting: 7/10 to 21/100 under every one
(Zhao's attack on it is a method attack that nothing answers). -/
theorem S13_reply_paper : weightBy resid 21938026 [2013, 2019] =
    [("baseline", [7 / 10, 21 / 100]), ("S1", [7 / 10, 21 / 100]), ("S2", [7 / 10, 21 / 100]), ("S3",
      [7 / 10, 21 / 100]), ("S4", [7 / 10, 21 / 100]), ("S1+S2+S3", [7 / 10, 21 / 100]), ("all",
      [7 / 10, 21 / 100])] := by decide +kernel

/-- S13. The worm claim in 2013 and in 2019, by setting. -/
theorem S13_claim : [2013, 2019].map (fun y => numsBy w ks y sirW) =
    [[("baseline", 388234 / 517417, 0), ("S1", 1337 / 2047, 0), ("S2", 15335243 / 21794393, 2712843 / 43588786),
      ("S3", 388234 / 517417, 0), ("S4", 388234 / 517417, 0), ("S1+S2+S3", 1337 / 2544, 497 / 2544),
      ("all", 14 / 17, 0)], [("baseline", 42356430606 / 135875030303, 0), ("S1", 10540992 / 41840081, 0),
      ("S2", 21178215303 / 80367202453, 24859374603 / 160734404906), ("S3", 42356430606 / 135875030303, 0),
      ("S4", 42356430606 / 135875030303, 0), ("S1+S2+S3", 105409920 / 637494433, 219093623 / 637494433),
      ("all", 42 / 121, 0)]] := by decide +kernel

/-- S14. The worm claim in 2026. Unsupported under every setting; "contested" was expected. -/
theorem S14_2026 : numsBy w ks 2026 sirW =
    [("baseline", 42356430606 / 135875030303, 0), ("S1", 10540992 / 41840081, 0),
      ("S2", 21178215303 / 80367202453, 24859374603 / 160734404906), ("S3", 42356430606 / 135875030303, 0),
      ("S4", 42356430606 / 135875030303, 0), ("S1+S2+S3", 105409920 / 637494433, 219093623 / 637494433),
      ("all", 42 / 121, 0)] := by decide +kernel

theorem S14_2026_verdicts : verdictsBy w ks 2026 sirW =
    [("baseline", .unsupported), ("S1", .unsupported), ("S2", .unsupported), ("S3", .unsupported),
      ("S4", .unsupported), ("S1+S2+S3", .unsupported), ("all", .unsupported)] := by decide +kernel

/-! ### S15, S16: dSir2 in flies -/

/-- S15. The fly claim in 2026. Established in the baseline (0.804), under S3, under S4 and with all
on (14/17). Unsupported under S1 (749/962 = 0.779), S2 (0.789) and S1+S2+S3 (0.731). -/
theorem S15_2026 : numsBy w ks 2026 sirF =
    [("baseline", 3556 / 4423, 0), ("S1", 749 / 962, 0), ("S2", 64897 / 82237, 6069 / 328948),
      ("S3", 3556 / 4423, 0), ("S4", 3556 / 4423, 0), ("S1+S2+S3", 5992 / 8193, 497 / 8193), ("all", 14 / 17, 0)] := by decide +kernel

theorem S15_2026_verdicts : verdictsBy w ks 2026 sirF =
    [("baseline", .established), ("S1", .unsupported), ("S2", .unsupported), ("S3", .established),
      ("S4", .established), ("S1+S2+S3", .unsupported), ("all", .established)] := by decide +kernel

/-- S16. ROGINA AND HELFAND 2004 BY YEAR, by setting. S1: 21/100, 7/17, 84/155. All on: 21/100 in
2011, then the full 7/10 from 2012: one reply of equal weight cancels the attack. -/
theorem S16_rogina : weightBy sirF 15520384 [2004, 2011, 2012, 2013, 2026] =
    [("baseline", [7 / 10, 21 / 100, 553 / 1000, 511 / 800, 511 / 800]), ("S1",
      [7 / 10, 21 / 100, 7 / 17, 84 / 155, 84 / 155]), ("S2",
      [7 / 10, 21 / 100, 553 / 1000, 511 / 800, 511 / 800]), ("S3",
      [7 / 10, 21 / 100, 553 / 1000, 511 / 800, 511 / 800]), ("S4",
      [7 / 10, 21 / 100, 553 / 1000, 511 / 800, 511 / 800]), ("S1+S2+S3",
      [7 / 10, 21 / 100, 7 / 17, 84 / 155, 84 / 155]), ("all", [7 / 10, 21 / 100, 7 / 10, 7 / 10, 7 / 10])] := by decide +kernel

/-- S16. Burnett's attack on the fly paper, by setting. -/
theorem S16_burnett : strengthBy "bg>rogina" [2011, 2012, 2013] =
    [("baseline", [7 / 10, 21 / 100, 7 / 80]), ("S1", [7 / 10, 7 / 17, 7 / 31]), ("S2",
      [7 / 10, 21 / 100, 7 / 80]), ("S3", [7 / 10, 21 / 100, 7 / 80]), ("S4", [7 / 10, 21 / 100, 7 / 80]),
      ("S1+S2+S3", [7 / 10, 7 / 17, 7 / 31]), ("all", [7 / 10, 0, 0])] := by decide +kernel

/-! ### S17: answering an attacker never lowers the target, under every setting -/

/-- S17. REINSTATEMENT under every setting. Adding any of the eight answers to the world without it
never lowers a disputed claim's belief and never raises its disbelief, in any year, at any depth.
The condition (`World.defends`) is about the world, not the rules, so program 11's check serves. -/
theorem S17_every_setting (r : Rules) (c : Attack) (hc : c ∈ answers) (T : Statement) (hT : T ∈ disputed)
    (n y : Nat) :
    (r.opinionAtN (without w c.id) ks n y T).belief ≤ (r.opinionAtN ((without w c.id).add c) ks n y T).belief ∧
      (r.opinionAtN ((without w c.id).add c) ks n y T).disbelief ≤ (r.opinionAtN (without w c.id) ks n y T).disbelief :=
  r.reinstate_of_defends (without w c.id) ks c T (answers_defend c hc T hT) n y

/-! ## 4. Verdicts: all on, and every change -/

/-- ALL ON: the verdict on each of the nine claims in each year asked, and in 2012. -/
theorem all_on_verdicts : [2004, 2005, 2011, 2012, 2013, 2019, 2026].map (fun y =>
      (y, targets.map fun T => (T.id, Rules.all.verdictAt w ks y T))) =
    [(2004, [("actH", .unsupported), ("actSRT", .unsupported), ("lifeY", .unsupported), ("lifeW", .unsupported),
      ("lifeF", .unsupported), ("lifeMhf", .unsupported), ("lifeM", .unsupported), ("sirW", .unsupported),
      ("sirF", .unsupported)]), (2005, [("actH", .unsupported), ("actSRT", .unsupported), ("lifeY", .contested),
      ("lifeW", .established), ("lifeF", .unsupported), ("lifeMhf", .unsupported), ("lifeM", .unsupported),
      ("sirW", .established), ("sirF", .unsupported)]), (2011, [("actH", .unsupported), ("actSRT", .unsupported),
      ("lifeY", .contested), ("lifeW", .contested), ("lifeF", .contested), ("lifeMhf", .unsupported),
      ("lifeM", .refuted), ("sirW", .established), ("sirF", .contested)]), (2012, [("actH", .unsupported),
      ("actSRT", .unsupported), ("lifeY", .contested), ("lifeW", .contested), ("lifeF", .contested),
      ("lifeMhf", .unsupported), ("lifeM", .refuted), ("sirW", .established), ("sirF", .established)]), (2013,
      [("actH", .unsupported), ("actSRT", .unsupported), ("lifeY", .contested), ("lifeW", .contested),
      ("lifeF", .contested), ("lifeMhf", .unsupported), ("lifeM", .refuted), ("sirW", .established),
      ("sirF", .established)]), (2019, [("actH", .unsupported), ("actSRT", .unsupported), ("lifeY", .contested),
      ("lifeW", .contested), ("lifeF", .contested), ("lifeMhf", .unsupported), ("lifeM", .refuted),
      ("sirW", .unsupported), ("sirF", .established)]), (2026, [("actH", .unsupported), ("actSRT", .unsupported),
      ("lifeY", .contested), ("lifeW", .contested), ("lifeF", .contested), ("lifeMhf", .unsupported),
      ("lifeM", .refuted), ("sirW", .unsupported), ("sirF", .established)])] := by decide +kernel

/-- The verdicts on the four disputed claims that differ from program 11's own evaluator
(`World.verdictAt`), in the years in which anything changes: claim, year, program 11, this setting.
A changed verdict holds until the next listed year. -/
def changed (r : Rules) : List (String × Nat × V × V) :=
  disputed.flatMap fun T => w.years.filterMap fun y =>
    let v0 := w.verdictAt y T
    let v1 := r.verdictAt w ks y T
    if v0 = v1 then none else some (T.id, y, v0, v1)

/-- EVERY CHANGED VERDICT, by setting. Baseline, S3, S4: none. S1: the fly claim is no longer
"established" from 2013. S2: the same, and the fly claim is "contested" in 2011. S1+S2+S3: both of
those, and SRT1720 is "contested" from 2010 to 2012 (exactly on both floors, `srt_2010`). All on: the
worm claim is ESTABLISHED from 2011 to 2018, the fly claim is "contested" in 2011 and ESTABLISHED in
2012 (from 2013 it is "established" in program 11 too, so it is not listed). The five lifespan
claims never change (`lifespan_claims_untouched`). -/
theorem changed_verdicts : Rules.grid.map (fun p => (p.1, changed p.2)) =
    [("baseline", []), ("S1", [("sirF", 2013, .established, .unsupported),
      ("sirF", 2019, .established, .unsupported)]), ("S2", [("sirF", 2011, .unsupported, .contested),
      ("sirF", 2013, .established, .unsupported), ("sirF", 2019, .established, .unsupported)]), ("S3", []), ("S4",
      []), ("S1+S2+S3", [("actSRT", 2010, .unsupported, .contested), ("actSRT", 2011, .unsupported, .contested),
      ("actSRT", 2012, .unsupported, .contested), ("sirF", 2011, .unsupported, .contested),
      ("sirF", 2013, .established, .unsupported), ("sirF", 2019, .established, .unsupported)]), ("all",
      [("sirW", 2011, .unsupported, .established), ("sirW", 2012, .unsupported, .established),
      ("sirW", 2013, .unsupported, .established), ("sirF", 2011, .unsupported, .contested),
      ("sirF", 2012, .unsupported, .established)])] := by decide +kernel

/-- The fly claim in 2011 and 2012, by setting. Under S2 alone, 2011 is the one year in which a
disputed claim reads "contested" in the main world: Burnett unanswered, counted once against. -/
theorem fly_2011_2012 : [2011, 2012].map (fun y => numsBy w ks y sirF) =
    [[("baseline", 616 / 853, 0), ("S1", 616 / 853, 0), ("S2", 308 / 703, 553 / 1406), ("S3", 616 / 853, 0),
      ("S4", 616 / 853, 0), ("S1+S2+S3", 308 / 703, 553 / 1406), ("all", 308 / 703, 553 / 1406)],
      [("baseline", 532 / 681, 0), ("S1", 91 / 121, 0), ("S2", 10507 / 14232, 1043 / 18976), ("S3", 532 / 681, 0),
      ("S4", 532 / 681, 0), ("S1+S2+S3", 91 / 142, 21 / 142), ("all", 14 / 17, 0)]] := by decide +kernel

/-- The worm claim in 2011, by setting. All on: 14/17, established, in the year of Burnett's paper. -/
theorem worm_2011 : numsBy w ks 2011 sirW =
    [("baseline", 1106 / 1553, 0), ("S1", 7 / 12, 0), ("S2", 43687 / 66037, 9387 / 132074), ("S3", 1106 / 1553, 0),
      ("S4", 1106 / 1553, 0), ("S1+S2+S3", 14 / 31, 7 / 31), ("all", 14 / 17, 0)] := by decide +kernel

/-- SRT1720 in 2010, by setting. With S1 and S2 together: 1/4 for and 1/4 against, "contested" on
both floors, until Hubbard 2013 joins the replies. -/
theorem srt_2010 : numsBy w ks 2010 actSRT =
    [("baseline", 3 / 8, 0), ("S1", 1 / 3, 0), ("S2", 9 / 29, 5 / 29), ("S3", 3 / 8, 0), ("S4", 3 / 8, 0),
      ("S1+S2+S3", 1 / 4, 1 / 4), ("all", 1 / 2, 0)] := by decide +kernel

/-! ## 5. The end year, re-run on this record

Program 11's one end-year mark in this study (S05) was copied from program 10a's case R05, a
five-paper statement (`Core.actH10a_today`). Here the end year is run on THIS record: the seven
papers of the resveratrol dispute as today's core takes them (`Core.actH`), with the dates program
10a used: the year of a retraction notice (`Weights10a.retractedIn`, the dated form of its option H)
and its supersession table (`Proto.Weights.supersessions`, option N1). -/

open BioLean.Stress.Attack.Weights10a (endYear? endYearAt) in
/-- No paper of this study is on either of program 10a's lists, so no item has an end year. -/
theorem no_end_year_here :
    ((papersOf w ++ [Core.actH, Core.actSRT, Core.sirW, Core.sirF].flatMap (·.pmids)).filter fun p =>
      (endYear? p).isSome) = [] ∧
    (((targets ++ w.attacks.map (·.stmt) ++ [Core.actH, Core.actSRT, Core.sirW, Core.sirF]).flatMap (·.evidence)).filter
      (BioLean.Proto.Weights.supersededAt 2026)) = [] := by decide +kernel

open BioLean.Stress.Attack.Weights10a (endYearAt) in
/-- S05 with an end year, on this record: belief, disbelief, verdict in 2005, 2013 and 2026. The
same as today's core in every year (`Core.actH_by_year`): contested in 2026 at 3/8 and 1/2. -/
theorem end_year_S05 : [2005, 2013, 2026].map (fun y =>
      (y, (endYearAt Core.actH y).belief, (endYearAt Core.actH y).disbelief, (endYearAt Core.actH y).verdict)) =
    [(2005, 1 / 4, 1 / 2, .contested), (2013, 3 / 8, 1 / 2, .contested), (2026, 3 / 8, 1 / 2, .contested)] ∧
    [2005, 2013, 2026].map (Core.row Core.actH) =
    [(2005, 1 / 4, 1 / 2, .contested), (2013, 3 / 8, 1 / 2, .contested), (2026, 3 / 8, 1 / 2, .contested)] := by
  decide +kernel

open BioLean.Stress.Attack.Weights10a (endYearAt) in
/-- The end year also leaves the attack world's own nine claims as they are, in 2026. -/
theorem end_year_leaves_targets : ∀ T ∈ targets,
    ((endYearAt T 2026).belief, (endYearAt T 2026).disbelief) = ((T.opinionAt 2026).belief, (T.opinionAt 2026).disbelief) := by
  decide +kernel

/-! ## 6. Harm -/

/-! ### S2: is a paper counted twice? -/

/-- MAIN WORLD: NO. No attack carries a paper that its target already holds as a refuting item, so
the S2 guard never fires and nothing is counted twice. (Kaeberlein 2005 is a refuting item of the
yeast claim and one of the four papers behind the artefact attack. That attack is aimed at the
enzyme claim, so the two findings count against two different claims, once each.) -/
theorem no_paper_counted_twice :
    (targets.flatMap fun T => (w.attacks.filter (·.aimsAt T)).flatMap (recordedAgainst T)) = [] ∧
    (w.attacks.filter fun a => !(recordedAgainst lifeY a).isEmpty).map (·.id) = ["fluor>howitz"] := by decide +kernel

/-- What S2 counts against each disputed claim in 2026: the attacking statement, its attacks, the
strength used. One row per attacking statement. -/
theorem s2_counters : disputed.map (fun T => (T.id, Rules.s2.countersAt w ks 2026 T)) =
    [("actH", [("fluorRes", ["fluor>howitz"], 1 / 5)]), ("actSRT", [("fluorSRT", ["fluor>milne"], 1 / 8)]),
      ("sirW", [("bgW", ["bg>tissenbaum", "bg>viswanathan"], 21 / 100)]), ("sirF", [("bgF",
      ["bg>rogina"], 7 / 80)])] := by decide +kernel

/-- The variant `wNull` of program 11: Beher 2009 and Pacholec 2010 sit in the artefact statement
(an undercut) and again in a second statement that contradicts the claim. -/
def ksNull : Kinds := Kinds.fill wNull [("fluor>howitz", .reidentify)]

/-- VARIANT: YES. Under S2 the two papers count against the resveratrol claim through both
statements, and 2010 reads "REFUTED" (belief 1/64, disbelief 27/32), where the baseline reads
"unsupported". S2 counts by attacking statement, so it does not see this, and `kindNotes` is empty. -/
theorem two_statements_one_paper : checks wNull ksNull = [] ∧ kindNotes wNull ksNull = [] ∧
    [2010, 2026].map (fun y => (Rules.baseline.numsAt wNull ksNull y actH, Rules.baseline.verdictAt wNull ksNull y actH,
      Rules.s2.numsAt wNull ksNull y actH, Rules.s2.verdictAt wNull ksNull y actH)) =
    [((1 / 28, 9 / 14), .unsupported, (1 / 64, 27 / 32), .refuted), ((2 / 11, 6 / 11), .unsupported,
      (8 / 47, 27 / 47), .unsupported)] := by decide +kernel

/-! ### S1: does a single reply have an outsized effect? -/

/-- For each of the eight answers: the attack it answers, and that attack's strength in 2026 without
the answer and with it, in the baseline, under S1 and with all on. -/
def replyEffect : List (String × String × List (String × ℚ × ℚ)) :=
  answers.map fun c =>
    let t := match c.target with | .attack i => i | _ => ""
    (c.id, t, [("baseline", Rules.baseline), ("S1", Rules.s1), ("all", Rules.all)].map fun (n, r) =>
      (n, strengthOf r (without w c.id) ks 2026 t, strengthOf r w ks 2026 t))

/-- S1 takes less off than the baseline in every row. The largest single effect under S1 is the
three fly papers on Burnett's attack, 7/10 to 7/31; one paper of equal weight takes 7/10 to 7/17
(`rizki>bgWlow`). With all on, six of the eight rows end at exactly 0. In two the answer does it
alone, from 7/10 (`rizki>bgWlow`, one paper against one; `induc>bgF`). In the other four the attack
is at 0 without this answer too, because another answer already cancels it. -/
theorem reply_effect : replyEffect =
    [("dai>fluorSRT", "fluor>milne", [("baseline", 1 / 4, 1 / 8), ("S1", 1 / 3, 1 / 4), ("all", 0, 0)]),
      ("allo>fluorRes", "fluor>howitz", [("baseline", 2 / 5, 1 / 5), ("S1", 2 / 3, 4 / 7), ("all", 1 / 2, 2 / 7)]),
      ("allo>fluorSRT", "fluor>milne", [("baseline", 1 / 4, 1 / 8), ("S1", 1 / 3, 1 / 4), ("all", 0, 0)]),
      ("seq>fluorRes", "fluor>howitz", [("baseline", 2 / 5, 1 / 5), ("S1", 2 / 3, 4 / 7), ("all", 1 / 2, 2 / 7)]),
      ("resid>bgW", "bg>tissenbaum", [("baseline", 21 / 100, 4977 / 140600), ("S1", 7 / 17, 553 / 2512),
      ("all", 0, 0)]), ("rizki>bgWlow", "bg>viswanathan", [("baseline", 7 / 10, 21 / 100), ("S1", 7 / 10, 7 / 17),
      ("all", 7 / 10, 0)]), ("induc>bgF", "bg>rogina", [("baseline", 7 / 10, 7 / 80), ("S1", 7 / 10, 7 / 31),
      ("all", 7 / 10, 0)]), ("zhao>bgW", "bg>tissenbaum", [("baseline", 1659 / 14060, 4977 / 140600),
      ("S1", 553 / 1959, 553 / 2512), ("all", 0, 0)])] := by decide +kernel

/-- ONE REPLY OF EQUAL WEIGHT, in the year it appears. 2011: the authors' reply (one paper, 7/10)
against Burnett's attack on the 2001 paper (one paper, 7/10). 2012: Banerjee 2012 against Burnett's
attack on the fly paper. Strength left: baseline 21/100, S1 7/17, all on 0. -/
theorem one_reply_of_equal_weight :
    [Rules.baseline, Rules.s1, Rules.all].map (fun r => (strengthOf r w ks 2011 "bg>tissenbaum", strengthOf r w ks 2012 "bg>rogina")) =
    [(21 / 100, 21 / 100), (7 / 17, 7 / 17), (0, 0)] := by decide +kernel

/-- WHICH SWITCHES DO THE HARM (added at review). S1 with S4 and S2 off, a combination the grid does
not list, beside all on: Burnett's attacks on the 2001 paper (2013) and on the fly paper (2012) are at
exactly 0 under both, and the worm claim (2011, 2013) and the fly claim (2012, 2026) read
"established" under both. So the two right answers lost with all on (S13, S16) and the wrong
"established" verdicts come from S1 with S4. S2 has no part in them. -/
theorem s1_with_s4_does_the_harm :
    [({ replyAdds := true, strength := .beliefMinusDisbelief } : Rules), Rules.all].map (fun r =>
      (strengthOf r w ks 2013 "bg>tissenbaum", strengthOf r w ks 2012 "bg>rogina",
        [(sirW, 2011), (sirW, 2013), (sirF, 2012), (sirF, 2026)].map fun (T, y) => r.verdictAt w ks y T)) =
    [(0, 0, [.established, .established, .established, .established]),
      (0, 0, [.established, .established, .established, .established])] := by decide +kernel

/-! ### The conceding reply: a placement, not a rule (added at the re-check, 2026-11-19) -/

/-- First and second links with the authors' 2011 reply to Burnett left out. In 2011 it is the main
world less that one answer: Zhao 2019 is not yet published. -/
def wNoReply : World := without w2 "resid>bgW"

/-- The 2011 reply concedes the second-site mutation (program 11 record; Zhao 2019, full text: it
"confirmed the presence and action of the second site mutation"), and Europe PMC lists it as a comment
on the 2001 paper. Program 11 enters it as an answer to Burnett. WITH THAT ANSWER LEFT OUT, in 2011,
by setting: the weight of the 2001 paper, the worm claim, its verdict. The 2001 paper keeps 21/100 (30
percent) under every setting, which is what S12 asks for ("well below its original", "not to
nothing"). The worm claim reads "contested" under S2 and with all on, "unsupported" under the rest. So
S12's FAIL under every setting, and the "established" of 2011 with all on, come from where program 11
filed this paper. No mark is changed by this: the placement is frozen. -/
theorem conceding_reply_out_2011 : checks wNoReply ks = [] ∧
    Rules.grid.map (fun p => (p.1,
      (((p.2.itemTable wNoReply ks 2011 sirW).filter (·.1 == 11242085)).map (·.2.2.1)).headD 0,
      p.2.numsAt wNoReply ks 2011 sirW, p.2.verdictAt wNoReply ks 2011 sirW)) =
    [("baseline", 21 / 100, (53074 / 88387, 0), .unsupported), ("S1", 21 / 100, (763 / 1553, 0), .unsupported),
      ("S2", 21 / 100, (26537 / 85392, 82397 / 170784), .contested),
      ("S3", 21 / 100, (53074 / 88387, 0), .unsupported), ("S4", 21 / 100, (53074 / 88387, 0), .unsupported),
      ("S1+S2+S3", 21 / 100, (2289 / 10189, 5530 / 10189), .unsupported),
      ("all", 21 / 100, (308 / 703, 553 / 1406), .contested)] := by decide +kernel

/-! ### A cycle: the variant `wSelf` -/

/-- The kinds for `wSelf` (the fly claim answers Burnett for itself: a cycle of two attacks). -/
def ksSelf : Kinds := Kinds.fill wSelf [("bg>rogina", .reidentify)]

/-- In 2011 the verdict on the fly claim in `wSelf` changes with one more round under S1+S2+S3
(contested, then unsupported) and with all on (contested, then ESTABLISHED). It does not under the
other five settings. So with S2 and S1 together a cyclic world has no verdict here. -/
theorem self_cycle_flips : checks wSelf ksSelf = [] ∧ wSelf.cycles = [["bg>rogina", "self>bgF"]] ∧
    Rules.grid.map (fun p => (p.1, p.2.flipsAt wSelf ksSelf 2011)) =
    [("baseline", []), ("S1", []), ("S2", []), ("S3", []), ("S4", []), ("S1+S2+S3",
      [("sirF", .contested, .unsupported)]), ("all", [("sirF", .contested, .established)])] := by decide +kernel

/-! ## 7. The two hard readings, the other way -/

/-- Zhao 2019 read as a failed replication (no extension without FUdR), not as a method attack. -/
def ksZhaoRefutes : Kinds := Kinds.fill w
  [("fluor>howitz", .reidentify), ("fluor>milne", .reidentify), ("bg>tissenbaum", .reidentify),
   ("bg>viswanathan", .nonreplication), ("bg>rogina", .reidentify),
   ("zhao>vg", .nonreplication), ("zhao>tissenbaum", .nonreplication), ("zhao>viswanathan", .nonreplication)]

/-- Burnett 2011 on the fly paper read as a method attack (the controls were wrong), not as a
re-identification. -/
def ksFlyMethod : Kinds := Kinds.fill w
  [("fluor>howitz", .reidentify), ("fluor>milne", .reidentify), ("bg>tissenbaum", .reidentify),
   ("bg>viswanathan", .nonreplication), ("bg>rogina", .method),
   ("zhao>vg", .method), ("zhao>tissenbaum", .method), ("zhao>viswanathan", .method)]

/-- With Zhao as a failed replication the worm claim in 2026 carries real disbelief under S2 (0.644)
but its belief is 0.108, under the floor: still "unsupported" under every setting. S14 does not
turn on this reading. -/
theorem zhao_as_nonreplication : checks w ksZhaoRefutes = [] ∧
    numsBy w ksZhaoRefutes 2026 sirW =
    [("baseline", 42356430606 / 135875030303, 0), ("S1", 10540992 / 41840081, 0),
      ("S2", 5766094782 / 53272101803, 34306799912 / 53272101803), ("S3", 42356430606 / 135875030303, 0),
      ("S4", 42356430606 / 135875030303, 0), ("S1+S2+S3", 1986891480 / 28203815917, 19716860527 / 28203815917),
      ("all", 63 / 458, 553 / 916)] := by decide +kernel

theorem zhao_as_nonreplication_verdicts : verdictsBy w ksZhaoRefutes 2026 sirW =
    [("baseline", .unsupported), ("S1", .unsupported), ("S2", .unsupported), ("S3", .unsupported),
      ("S4", .unsupported), ("S1+S2+S3", .unsupported), ("all", .unsupported)] := by decide +kernel

/-- With Burnett's fly attack as a method attack, S2 adds nothing against the fly claim and 2026 is
"established" again under S2 (0.804). S1 still gives "unsupported". So the S2 gain on S15 turns on
this one reading; the S1 gain does not. -/
theorem fly_as_method : checks w ksFlyMethod = [] ∧
    numsBy w ksFlyMethod 2026 sirF =
    [("baseline", 3556 / 4423, 0), ("S1", 749 / 962, 0), ("S2", 3556 / 4423, 0), ("S3", 3556 / 4423, 0),
      ("S4", 3556 / 4423, 0), ("S1+S2+S3", 749 / 962, 0), ("all", 14 / 17, 0)] := by decide +kernel

theorem fly_as_method_verdicts : verdictsBy w ksFlyMethod 2026 sirF =
    [("baseline", .established), ("S1", .unsupported), ("S2", .established), ("S3", .established),
      ("S4", .established), ("S1+S2+S3", .unsupported), ("all", .established)] := by decide +kernel

/-! ### Every verdict, with a doubtful kind flipped (added at review)

The two theorems above look at one claim in one year. These count every verdict that moves. -/

/-- Burnett 2011 on the low-copy worm line read as a method attack. (Read as a re-identification it
is of the same class as `nonreplication`, so nothing can change.) -/
def ksLowMethod : Kinds := Kinds.fill w
  [("fluor>howitz", .reidentify), ("fluor>milne", .reidentify), ("bg>tissenbaum", .reidentify),
   ("bg>viswanathan", .method), ("bg>rogina", .reidentify),
   ("zhao>vg", .method), ("zhao>tissenbaum", .method), ("zhao>viswanathan", .method)]

/-- The verdict on each of the four disputed claims and on the worm reply statement (`resid`, the one
attacking statement that is itself the target of an item attack), in each of the 13 years in which
anything changes, under each of the seven settings: 455 verdicts. The five lifespan claims are left
out: nothing is aimed at them (`lifespan_claims_untouched`). -/
def verdictTable (k : Kinds) : List (String × String × Nat × V) :=
  Rules.grid.flatMap fun (n, r) => (disputed ++ [resid]).flatMap fun T => w.years.map fun y => (n, T.id, y, r.verdictAt w k y T)

/-- The verdicts that differ from the kinds as curated (`ks`): setting, statement, year, the verdict
as curated, the verdict with the other kinds. -/
def kindDiff (k : Kinds) : List (String × String × Nat × V × V) :=
  ((verdictTable ks).zip (verdictTable k)).filterMap fun (a, b) =>
    if a.2.2.2 = b.2.2.2 then none else some (a.1, a.2.1, a.2.2.1, a.2.2.2, b.2.2.2)

/-- BURNETT ON THE FLY PAPER AS A METHOD ATTACK: 5 OF 455 VERDICTS CHANGE, all on the fly claim. Under
S2 alone the "contested" of 2011 goes and "established" comes back from 2013 (a verdict holds until
the next listed year, so 2019 is also 2026). Under S1+S2+S3 and under all only 2011 changes. One case
mark moves: S15 under S2, from SILENT back to FAIL. -/
theorem fly_as_method_every_verdict : (verdictTable ks).length = 455 ∧ kindDiff ksFlyMethod =
    [("S2", "sirF", 2011, .contested, .unsupported), ("S2", "sirF", 2013, .unsupported, .established),
      ("S2", "sirF", 2019, .unsupported, .established), ("S1+S2+S3", "sirF", 2011, .contested, .unsupported),
      ("all", "sirF", 2011, .contested, .unsupported)] := by decide +kernel

/-- ZHAO 2019 AS A FAILED REPLICATION: 3 OF 455 VERDICTS CHANGE, none on a claim any case asks about.
The reply statement itself goes from "established" to "contested" from 2019 under the three settings
that have S2 on, because Zhao then counts against it. No VERDICT a case asks about moves. One case
mark does: S13, which is marked on strengths (`zhao_as_nonreplication_S13`, corrected at the
re-check). -/
theorem zhao_as_nonreplication_every_verdict : kindDiff ksZhaoRefutes =
    [("S2", "resid", 2019, .established, .contested), ("S1+S2+S3", "resid", 2019, .established, .contested),
      ("all", "resid", 2019, .established, .contested)] := by decide +kernel

/-- ZHAO 2019 AS A FAILED REPLICATION MOVES ONE CASE MARK (added at the re-check, 2026-11-19). Burnett's
attack on the 2001 paper in 2013 and in 2019, by setting. S13 asks for it to get weaker. Under
S1+S2+S3 it gets STRONGER, 7/31 (0.226) to 5530/16937 (0.327): Zhao then also counts against the reply
statement, so the reply weighs less against Burnett, and under S1 that outweighs Zhao's own answer to
Burnett. S13 under S1+S2+S3 would be FAIL, not PASS. Under S2 alone the attack still falls, by 0.003
(curated: by 0.052). The other five settings are as curated (`S12_S13_burnett`). -/
theorem zhao_as_nonreplication_S13 :
    Rules.grid.map (fun p => (p.1, [2013, 2019].map fun y => strengthOf p.2 w ksZhaoRefutes y "bg>tissenbaum")) =
      [("baseline", [7 / 80, 4977 / 140600]), ("S1", [7 / 31, 553 / 2512]), ("S2", [7 / 80, 553 / 6530]),
        ("S3", [7 / 80, 4977 / 140600]), ("S4", [7 / 80, 4977 / 140600]), ("S1+S2+S3", [7 / 31, 5530 / 16937]),
        ("all", [0, 0])] ∧
    (7 / 31 : ℚ) < 5530 / 16937 ∧ (553 / 6530 : ℚ) < 7 / 80 := by
  refine ⟨by decide +kernel, ?_, ?_⟩ <;> norm_num

/-- Every doubtful kind the other way at once (added at the re-check): Burnett on the fly paper and on
the low-copy line as method attacks, Zhao 2019 as a failed replication. -/
def ksAllDoubt : Kinds := Kinds.fill w
  [("fluor>howitz", .reidentify), ("fluor>milne", .reidentify), ("bg>tissenbaum", .reidentify),
   ("bg>viswanathan", .method), ("bg>rogina", .method),
   ("zhao>vg", .nonreplication), ("zhao>tissenbaum", .nonreplication), ("zhao>viswanathan", .nonreplication)]

/-- ALL THE DOUBTFUL KINDS FLIPPED AT ONCE: 8 OF 455 VERDICTS CHANGE, the five of the fly reading and
the three of the Zhao reading. The readings do not interact. Two case marks move: S15 under S2
(`fly_as_method_every_verdict`) and S13 under S1+S2+S3 (`zhao_as_nonreplication_S13`). -/
theorem all_doubtful_kinds_every_verdict : checks w ksAllDoubt = [] ∧ kindDiff ksAllDoubt =
    [("S2", "sirF", 2011, .contested, .unsupported), ("S2", "sirF", 2013, .unsupported, .established),
      ("S2", "sirF", 2019, .unsupported, .established), ("S2", "resid", 2019, .established, .contested),
      ("S1+S2+S3", "sirF", 2011, .contested, .unsupported), ("S1+S2+S3", "resid", 2019, .established, .contested),
      ("all", "sirF", 2011, .contested, .unsupported), ("all", "resid", 2019, .established, .contested)] := by
  decide +kernel

/-- BURNETT ON THE LOW-COPY WORM LINE AS A METHOD ATTACK: NO VERDICT CHANGES, but the numbers do. His
statement then counts against the worm claim only through his attack on the 2001 paper, which three
replies have answered: in 2026 at strength 4977/140600 (0.035), not 21/100. So most of the disbelief
that S2 gives the worm claim (`S14_2026`) comes through this one attack. The abstract reports a null
result after outcrossing, so `method` is not a reading it supports; this is a probe, not a doubt. -/
theorem low_copy_as_method_every_verdict : checks w ksLowMethod = [] ∧ kindDiff ksLowMethod = [] ∧
    Rules.s2.countersAt w ksLowMethod 2026 sirW = [("bgW", ["bg>tissenbaum"], 4977 / 140600)] := by
  decide +kernel

/-! ## 8. Other placements of the same papers (program 11's variant worlds)

Not cases. Program 11 found that where a paper is entered decides the verdict. It still does. -/

/-- The answering papers as new support, the first links kept and nothing answering them. -/
def ksSupport : Kinds := Kinds.fill AsSupport.ws itemKinds
/-- The first links as contradictions. Its one item attack is Zhao 2019 on the 2011 reply. -/
def ksContra : Kinds := Kinds.fill wContra [("zhao>vg", .method)]
/-- Burnett 2011 entered twice, as undercut and as contradiction. -/
def ksTwice : Kinds := Kinds.fill Twice.wt itemKinds

/-- THE RESVERATROL CLAIM IN 2026 READS "CONTESTED" (S05's expected answer) in two placements the
main world does not use: answers as support under S2 (belief 0.296, disbelief 0.562), and attackers
as contradictions under S1 (3/10 and 2/5). In the baseline both read "unsupported". -/
theorem placement_decides : checks AsSupport.ws ksSupport = [] ∧ checks wContra ksContra = [] ∧
    (verdictsBy AsSupport.ws ksSupport 2026 AsSupport.actH, verdictsBy wContra ksContra 2026 actH) =
    ([("baseline", .unsupported), ("S1", .unsupported), ("S2", .contested), ("S3", .unsupported),
      ("S4", .unsupported), ("S1+S2+S3", .contested), ("all", .contested)], [("baseline", .unsupported),
      ("S1", .contested), ("S2", .unsupported), ("S3", .unsupported), ("S4", .unsupported),
      ("S1+S2+S3", .contested), ("all", .unsupported)]) := by decide +kernel

theorem placement_numbers :
    (Rules.s2.numsAt AsSupport.ws ksSupport 2026 AsSupport.actH, Rules.s1.numsAt wContra ksContra 2026 actH) =
    ((19 / 64, 9 / 16), 3 / 10, 2 / 5) := by decide +kernel

/-- Answers as support, under S2: the worm and fly claims, which program 11 found wrongly
"established" there, read "contested" in 2011 and "unsupported" in 2013 and 2026. -/
theorem support_under_s2 : [AsSupport.sirW, AsSupport.sirF].map (fun s => [2011, 2013, 2026].map fun y =>
      (Rules.baseline.verdictAt AsSupport.ws ksSupport y s, Rules.s2.verdictAt AsSupport.ws ksSupport y s)) =
    [[(.established, .contested), (.established, .unsupported), (.established, .unsupported)],
      [(.unsupported, .contested), (.established, .unsupported), (.established, .unsupported)]] := by decide +kernel

/-- Burnett entered twice: S2 does not count him a third time (2011 and 2013 are the baseline). In
2026 S2 differs: Zhao answers Burnett's contradiction, but Burnett's unanswered undercuts are now the
strongest thing he has against the claim, so the disbelief stays (0.217) and "established" becomes
"unsupported". -/
theorem twice_under_s2 : checks Twice.wt ksTwice = [] ∧
    [2011, 2013, 2026].map (fun y => (Rules.baseline.numsAt Twice.wt ksTwice y AsSupport.sirW,
      Rules.baseline.verdictAt Twice.wt ksTwice y AsSupport.sirW, Rules.s2.numsAt Twice.wt ksTwice y AsSupport.sirW,
      Rules.s2.verdictAt Twice.wt ksTwice y AsSupport.sirW)) =
    [((616 / 1011, 553 / 2022), .contested, (616 / 1011, 553 / 2022), .contested),
      ((1169 / 1564, 553 / 3128), .unsupported, (1169 / 1564, 553 / 3128), .unsupported),
      ((136948 / 160373, 19677 / 641492), .established, (821688 / 1191803, 518161 / 2383606), .unsupported)] := by decide +kernel

end BioLean.Stress.Attack2.Sirtuins
