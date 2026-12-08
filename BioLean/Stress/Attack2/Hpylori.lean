import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Hpylori

/-!
# Program 11b case study "hpylori": the program 11 study rerun under the four rule switches

Written by hand (the long literals were printed by `#eval` and pasted). It imports the program 11
case file `BioLean/Stress/Attack/Hpylori.lean` and the rules prototype `BioLean/Proto/AttackRules.lean`
and changes neither. Same statements, same papers, same placement, same years. Tables:
`data/stress/11b/hpylori/`, written by `scripts/stress/attack2_hpylori.py`. Check with
`lake env lean BioLean/Stress/Attack2/Hpylori.lean` (no output). Nothing here is imported by `BioLean.lean`.

**The switches.** S1 a reply adds as evidence against the attacker. S2 a re-identification or a
failed replication undercuts its item and also counts once against the claim. S3 a retraction notice
weighs as `definitional`. S4 an attacker's strength is belief minus disbelief. "all" is S1, S2, S3 and
S4 together.

**The kinds** (`itemKinds`; `data/stress/11b/hpylori/attack_kinds.tsv`, saved before any run).
Palmer's two attacks on the early reports are `reidentify` ("oral contaminants"). The answer to Palmer
and the cimetidine undercut are `method`. Five attacks are contradictions by their aim. There is no
reply and no retraction in this study.

**What the theorems below pin.**

* The baseline IS program 11, on every case: each case is one observation read through program 11
  and through the rules evaluator with all switches off, and the two give the same numbers
  (`H01_baseline` to `H18c_baseline`; in general `baseline_is_program11`).
* S1 and S3 do nothing here, and that is a theorem, not eighteen coincidences: no attack is aimed at
  an attack and none is a retraction (`s1_idle`, `s3_idle`). Program 11 entered the answer to Palmer
  as an attack on his PAPER, so "a reply adds" has no reply to act on.
* S2 moves numbers in the main world and fixes nothing. Palmer's paper now also counts against the
  statement: 1954 reads (1/4, 3/8) contested, not (2/5, 0) unsupported; 1984 reads 12/17 with 5/68
  against, not 16/21; from 1990 established at 133/153 with 5/153 standing against (`H02_s2_all`,
  `H05_s2_all`, `H06_s2_all`). Two PASSes are lost, H05 and H13.
* S4 changes nothing in the main world (no attacker there has anything against it). In the variants
  it removes a disputed attacker outright: the disputed answer to Palmer drops to 0 in 1997 and the
  early reports lose all that was restored (`H18_s4`); in the cycle variant Palmer's attack is 0 from
  1954 and the reports never fall (`H13_s4_no_curve`).
* Marks, PASS and FAIL of 18: baseline 15 and 3; S1 15 and 3; S2 13 and 5; S3 15 and 3; S4 15 and 3;
  all 13 and 5. No FAIL becomes a PASS under any setting. The three FAILs (H08 half reinstatement, H12
  one paper used twice, H18 a quarrel about stains reaching 1938) stand under every setting.

**What goes wrong** (each pinned).

* S2 IS THE DOUBLE USE THAT H12 MARKS AS A FAILURE. Under S2 the main world gives, in every year of
  the record, exactly what program 11 gives when Palmer's paper is entered as an undercut AND as a
  contradiction (`s2_is_palmer_twice`). By design: one paper, two uses.
* S2 AND A CYCLE: in the cycle variant the 1954 verdict under S2 is unsupported at the default depth
  and contested at each of the next four rounds (`H13_s2_by_round`). The rounds close in; the default
  depth is the round that disagrees.
* S2 WITH S4 AND A CYCLE: the 1954 rounds alternate for ever between 2/3 unsupported and (1/4, 3/8)
  contested (`H13_all_alternates`). No depth gives an answer.
* S4 AND THE RIVALRY AS TWO CONTRADICTIONS: in 1988, not an asked year, both rivals read established
  on even rounds, for ever (`rival_cycle_s4_1988`).
* WHERE THE ANSWER IS FILED DECIDES. A probe, not a case: the same letter entered as a reply to
  Palmer's two attacks. Baseline: the same half. S1: less comes back (1/3, not 3/8). S1 with S4: the
  reply cancels Palmer outright and the reports are back at 1/2 from 1983 (`reply_probe`).
* The S2 guard holds on a probe with Palmer entered both as a refuting item and as an attacker: S2
  adds nothing (`s2_guard`). No program 11 world of this study trips it.

**Review by a second reader** (section 8; `data/stress/11b/hpylori/kinds_review.tsv`). Every kind was
re-derived from the abstracts and none is changed. Each doubtful kind is flipped and pinned: Palmer's
attacks as `nonreplication` move nothing; as `method` they make S2 program 11 exactly
(`palmer_method_is_program11`), so everything S2 does here rests on that one reading; the cimetidine
undercut as `reidentify` moves no mark (`cimetidine_reidentify`).

Sources and what is unverified: `data/stress/11b/hpylori/attack_kinds.tsv`, and program 11's
`data/stress/11/hpylori/record.tsv`.
-/

namespace BioLean.Stress.Attack2.Hpylori
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Stress.Attack.Hpylori

-- An observation is a tuple of lists of tuples; deciding an equality of two of them, and a
-- conjunction of such equalities, needs more instances than the default limit of 128. A resource
-- limit only: every theorem below is still closed by `decide +kernel` or by a general theorem.
set_option synthInstance.maxSize 4096

/-! ## 1. Kinds -/

/-- The curator's kinds for the attacks on items, by attack id (`data/stress/11b/hpylori/attack_kinds.tsv`,
saved before anything was run). The same id has the same kind in every world. -/
def itemKinds : Kinds :=
  [("palmer>doenges", .reidentify), ("palmer>freedberg", .reidentify), ("stain>palmer", .method),
    ("stain>palmer-item", .method), ("H. pylori>cimetidine", .method), ("relapse>cimetidine", .method)]

/-- The kind table of a world: the item kinds of the attacks it holds, then the kinds the aim decides
(`contradiction`; no attack in this study is aimed at an attack, so there is no `reply`). -/
def K (v : World) : Kinds := Kinds.fill v (itemKinds.filter fun p => v.attacks.any (·.id == p.1))

/-- The evidence kinds the review variants step through. -/
def answerKinds : List EvidenceKind := [.textMined, .observational, .review, .mechanistic]
def palmerKinds : List EvidenceKind := [.textMined, .review]

/-- Every world of the program 11 case study: the main world, eleven variants, the four leave-one-out
worlds, and the review's worlds with the 1983 letter or Palmer's paper entered as another kind. One
program 11 world is left out, `{ w with attacks := [aHeal, aStain] }` (both of Palmer's attacks out,
used once in H17): `World.problems` reports it, because the answer to Palmer then aims at a statement
no attack carries (`both_out_has_a_problem`). It is still evaluated in H17, as program 11 did. -/
def worlds : List World :=
  [w, wUnanswered, wItem, wWarned, wBoth, wCycle, wDisputed, wCycleDisputed, wOneWay, wRivalAttacks, wOnce, wR] ++
    w.attacks.map (fun a => without a.id) ++ answerKinds.map wAnswerAs ++ palmerKinds.map wPalmerAs

/-- The six settings asked for. "all" is S1, S2 and S3 on with strength read as belief minus disbelief. -/
def six : List (String × Rules) :=
  [("baseline", Rules.baseline), ("S1", Rules.s1), ("S2", Rules.s2), ("S3", Rules.s3), ("S4", Rules.s4),
    ("all", Rules.all)]

/-- Every world passes both checkers: every attack has a kind and each kind fits its aim. -/
theorem kinds_clean : ∀ v ∈ worlds, checks v (K v) = [] := by decide +kernel

/-- Twenty-two worlds. Six item attacks: two re-identifications, four method attacks. -/
theorem kinds_count :
    worlds.length = 22
      ∧ itemKinds.map (·.2.name) = ["reidentify", "reidentify", "method", "method", "method", "method"] := by
  decide +kernel

/-- What the kind checker notes. One thing only: under S2 Palmer's statement counts against the
statement through two attacks (three in `wBoth`), once, at its strongest. No guard fires and no rival
is counted twice in any world. Three worlds have no note: `wItem` and the two worlds with one of
Palmer's attacks left out. -/
theorem kinds_notes :
    kindNotes w (K w) =
        ["palmer counts against bacteria through palmer>doenges, palmer>freedberg: once under S2, at its strongest"]
      ∧ kindNotes wBoth (K wBoth) =
        ["palmer counts against bacteria through palmer>doenges, palmer>freedberg, palmer>bacteria: once under S2, at its strongest"]
      ∧ worlds.map (fun v => (kindNotes v (K v)).length) =
        [1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1] := by
  decide +kernel

/-- The one program 11 world left out of `worlds`: with both of Palmer's attacks removed, the answer to
Palmer aims at a statement the world no longer holds. Program 11 did not run the checker on it. -/
theorem both_out_has_a_problem :
    checks { w with attacks := [aHeal, aStain] } (K { w with attacks := [aHeal, aStain] }) =
      ["attack stain>palmer: no statement palmer"] := by
  decide +kernel

/-! ## 2. One observation per case, read through either evaluator -/

/-- The readings a case uses. `Ev.p11` is program 11 (`Attack.lean`); `Ev.of r` is the rules evaluator
under setting `r`. Each case below is ONE definition over `Ev`, so "the baseline reproduces program 11"
is an equality between the same observation read two ways. -/
structure Ev where
  nums : World → Nat → Statement → ℚ × ℚ
  verdict : World → Nat → Statement → Derivation.Verdict
  strengths : World → Nat → List (String × ℚ)
  items : World → Nat → Statement → List (Nat × ℚ × ℚ × List String)
  rivals : World → Nat → Rivalry → List (String × Derivation.Verdict)
  rivalNums : World → Nat → Rivalry → List (ℚ × ℚ)
  bracket : World → Nat → Statement → ℚ × ℚ

namespace Ev

/-- Program 11 as built. -/
def p11 : Ev where
  nums := fun v y s => v.numsAt y s
  verdict := fun v y s => v.verdictAt y s
  strengths := fun v y => v.strengths y
  items := fun v y s => v.itemTable y s
  rivals := fun v y rv => v.rivalVerdictsAt y rv
  rivalNums := fun v y rv => (v.rivalOpinionsAt y rv).map fun p => (p.2.belief, p.2.disbelief)
  bracket := fun v y s => v.bracketAt y s

/-- The rules evaluator under `r`, with each world's own kind table. -/
def of (r : Rules) : Ev where
  nums := fun v y s => r.numsAt v (K v) y s
  verdict := fun v y s => r.verdictAt v (K v) y s
  strengths := fun v y => r.strengths v (K v) y
  items := fun v y s => r.itemTable v (K v) y s
  rivals := fun v y rv => r.rivalVerdictsAt v (K v) y rv
  rivalNums := fun v y rv => (r.rivalOpinionsAt v (K v) y rv).map fun p => (p.2.belief, p.2.disbelief)
  bracket := fun v y s => r.bracketAt v (K v) y s

/-- Belief, disbelief and verdict on `s` in each year. -/
def nv (e : Ev) (v : World) (years : List Nat) (s : Statement) : List ((ℚ × ℚ) × Derivation.Verdict) :=
  years.map fun y => (e.nums v y s, e.verdict v y s)

/-- The effective weight of the two early reports (Doenges 1938, Freedberg and Barron 1940): the first
two rows of the item table. Under S2 the belief of a one-report statement is no longer its weight
(Palmer also counts against it), so the weight is read from the table. -/
def early (e : Ev) (v : World) (y : Nat) : List ℚ := ((e.items v y bacteria).take 2).map (·.2.2.1)

/-- The strength of Palmer's two attacks. -/
def palmerStrength (e : Ev) (v : World) (y : Nat) : List ℚ := ((e.strengths v y).take 2).map (·.2)

end Ev

/-- H01. 1940: belief, disbelief, verdict; weight of each early report. -/
def oH01 (e : Ev) := (e.nv w [1940] bacteria, e.early w 1940)
/-- H02. 1954: the same, and the strength of Palmer's two attacks. -/
def oH02 (e : Ev) := (e.nv w [1954] bacteria, e.early w 1954, e.palmerStrength w 1954)
/-- H03. Every year from 1954 to 1974 (the distinct values), and the 1970 verdict. -/
def oH03 (e : Ev) := (((List.range' 1954 21).map (e.nums w · bacteria)).eraseDups, e.verdict w 1970 bacteria)
/-- H04. 1975 against 1970, and the weight of every item in 1975. -/
def oH04 (e : Ev) := (e.nv w [1970, 1975] bacteria, (e.items w 1975 bacteria).map (·.2.2.1))
/-- H05. 1984 and 1985; the early reports in 1970 and 1984; Palmer's strength in 1984. -/
def oH05 (e : Ev) := (e.nv w [1984, 1985] bacteria, e.early w 1970, e.early w 1984, e.palmerStrength w 1984)
/-- H05, the review's richer records: 1984 with Rollason et al., then with Jones et al. as well, each
without and with the answer to Palmer. -/
def oH05r (e : Ev) :=
  (e.nv wUnanswered [1984] bacteriaR, e.nv w [1984] bacteriaR, e.nv wUnanswered [1984] bacteriaRJ,
    e.nv w [1984] bacteriaRJ)
/-- H06. 1990, 1994, 2005. -/
def oH06 (e : Ev) := e.nv w [1990, 1994, 2005] bacteria
/-- H08. The early reports in 2005 and 2014; the answering statement and Palmer's in 2005. -/
def oH08 (e : Ev) := (e.early w 2005, e.early w 2014, e.nv w [2005] stain, e.nv w [2005] palmer)
/-- H08, review: the 1983 letter entered as another kind. Early report in 2005, verdicts in the asked years. -/
def oH08k (e : Ev) :=
  answerKinds.map fun k => (e.early (wAnswerAs k) 2005, ys.map (e.verdict (wAnswerAs k) · bacteria))
/-- H09. The strength of each attack by year. -/
def oH09 (e : Ev) := [1953, 1954, 1982, 1983, 2005, 2014].map (e.strengths w)
/-- H10. The 1940 warning entered: strengths in 1954, the statement by year, the early reports, and the
main world in 1954 for comparison. -/
def oH10 (e : Ev) :=
  (e.strengths wWarned 1954, e.nv wWarned [1954, 1984, 1985, 2005] bacteria,
    [1954, 1984, 2005].map (e.early wWarned), e.nv w [1954] bacteria)
/-- H11. Palmer as a refuting item, undercut by the answer. -/
def oH11 (e : Ev) :=
  (e.nv wItem [1954, 1983, 1984, 1985, 2005] bacteriaToday, e.items wItem 1984 bacteriaToday)
/-- H12. Palmer's paper also contradicts the statement; the main world beside it. -/
def oH12 (e : Ev) := (e.nv wBoth [1954, 1984, 1985, 2005] bacteria, e.nv w [1954, 1984, 1985, 2005] bacteria)
/-- H13. The cycle: verdicts on the statement and on Palmer's. -/
def oH13 (e : Ev) :=
  ((e.nv wCycle [1954, 1984, 1985, 2005] bacteria).map (·.2), (e.nv wCycle [1954, 1984, 2005] palmer).map (·.2))
/-- H13. The cycle: the bracket on the statement, Palmer's statement in 2005, the early reports. -/
def oH13n (e : Ev) :=
  ([1954, 1984, 2005].map (e.bracket wCycle · bacteria), e.nums wCycle 2005 palmer,
    [1954, 1984, 2005].map (e.early wCycle))
/-- H14. The causal claim on its own papers. -/
def oH14 (e : Ev) := (ys.map (e.verdict w · ulcer), ry.map (e.nums w · ulcer))
/-- H15. The rivalry in 1984. -/
def oH15 (e : Ev) := (e.rivals w 1984 rivalry, e.rivalNums w 1984 rivalry)
/-- H16. The rivalry after the trials; the acid view's items in 1994. -/
def oH16 (e : Ev) :=
  ([1990, 1994, 2005].map (e.rivals w · rivalry), e.rivalNums w 1994 rivalry, e.items w 1994 acid)
/-- H16, the variants: once-only encoding, Rollason against the cause, one contradiction, the rivalry
as two contradictions. -/
def oH16v (e : Ev) :=
  ([1984, 1990, 1992, 1994, 2005].map (e.rivals wOnce · rivalryOnce), ry.map (e.rivals wR · rivalryR),
    e.nv wOneWay ry acid, ry.map fun y => (e.verdict wRivalAttacks y ulcer, e.verdict wRivalAttacks y acid))
/-- H17. Leave each attack out: the statement in 1954, 1984, 1985, 2005; whether any verdict in an
asked year changes; both of Palmer's attacks out in 1984; the rivalry without the cimetidine undercut
and whether any other attack matters to it; one modern paper out in 1985. -/
def oH17 (e : Ev) :=
  (w.attacks.map (fun a => (a.id, [1954, 1984, 1985, 2005].map (e.nums (without a.id) · bacteria))),
    w.attacks.all (fun a => ys.all fun y => decide (e.verdict (without a.id) y bacteria = e.verdict w y bacteria)),
    e.verdict { w with attacks := [aHeal, aStain] } 1984 bacteria,
    ry.map (e.rivals (without "H. pylori>cimetidine") · rivalry),
    ["palmer>doenges", "palmer>freedberg", "stain>palmer"].all (fun id =>
      ry.all fun y => decide (e.rivals (without id) y rivalry = e.rivals w y rivalry)),
    e.nv w [1985] (lacking 3982345))
/-- H18. The answer to Palmer disputed: the answering statement, every strength and the early reports
in 1996, 1997 and 2005; the statement in those years. -/
def oH18 (e : Ev) :=
  ([1996, 1997, 2005].map (fun y => (e.nums wDisputed y stainDisputed, e.strengths wDisputed y, e.early wDisputed y)),
    e.nv wDisputed [1996, 1997, 2005] bacteria)
/-- H18 with the cycle: do the early reports lose weight in 1997? -/
def oH18c (e : Ev) :=
  (decide ((e.early wCycleDisputed 1997).sum < (e.early wCycleDisputed 1996).sum),
    (e.nv wCycleDisputed [1996, 1997] bacteria).map (·.2))

/-! ## 3. S1 and S3 have nothing to act on in this study -/

/-- S1 IS INERT where no attack is aimed at an attack: same opinions, every statement, year and depth,
whatever the other switches. (`AttackRules.lean` has this for S2 and S3; this is the S1 twin.) -/
theorem s1_inert (r : Rules) (v : World) (ks : Kinds)
    (h : ∀ b ∈ v.attacks, ∀ a ∈ v.attacks, b.target.hitsId a.id = false) (n y : Nat) (s : Statement) :
    ({ r with replyAdds := true } : Rules).opinionAtN v ks n y s
      = ({ r with replyAdds := false } : Rules).opinionAtN v ks n y s := by
  have hst : ∀ n, ({ r with replyAdds := true } : Rules).state v ks y n
      = ({ r with replyAdds := false } : Rules).state v ks y n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      show v.attacks.map (fun a => (a, ({ r with replyAdds := true } : Rules).attackOpinion ks
          (({ r with replyAdds := true } : Rules).state v ks y n) y a))
        = v.attacks.map (fun a => (a, ({ r with replyAdds := false } : Rules).attackOpinion ks
          (({ r with replyAdds := false } : Rules).state v ks y n) y a))
      rw [ih]
      apply List.map_congr_left
      intro a ha
      have hl : linkAttackers (({ r with replyAdds := false } : Rules).state v ks y n) a = [] := by
        unfold linkAttackers
        rw [List.filter_eq_nil_iff]
        intro p hp
        simp [h p.1 (Rules.mem_state _ hp).1 a ha]
      simp only [Rules.attackOpinion, hl, List.foldl_nil, List.map_nil, weaken_nil, Bool.false_eq_true,
        ↓reduceIte]
      rfl
  unfold Rules.opinionAtN
  rw [hst]
  rfl

/-- No attack in any world of the study is aimed at an attack, and none is a retraction. -/
theorem nothing_for_s1_s3 :
    (∀ v ∈ worlds, ∀ b ∈ v.attacks, ∀ a ∈ v.attacks, b.target.hitsId a.id = false)
      ∧ ∀ v ∈ worlds, ∀ a ∈ v.attacks, isRetractionAttack (K v) a = false := by
  decide +kernel

/-- S1 changes nothing here: every world, statement, year and depth, whatever the other switches. -/
theorem s1_idle (r : Rules) (v : World) (hv : v ∈ worlds) (n y : Nat) (s : Statement) :
    ({ r with replyAdds := true } : Rules).opinionAtN v (K v) n y s
      = ({ r with replyAdds := false } : Rules).opinionAtN v (K v) n y s :=
  s1_inert r v (K v) (nothing_for_s1_s3.1 v hv) n y s

/-- S3 changes nothing here, likewise. -/
theorem s3_idle (r : Rules) (v : World) (hv : v ∈ worlds) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN v (K v) n y s
      = ({ r with noticeDefinitional := false } : Rules).opinionAtN v (K v) n y s :=
  r.s3_inert v (K v) (nothing_for_s1_s3.2 v hv) n y s

/-! ## 4. The eighteen cases under the six settings

Each case has an observation `oHxx : Ev → _` (section 2) and one theorem per distinct value:

* `Hxx_baseline`: program 11 (`Ev.p11`), the rules evaluator with every switch off, and every
  setting that leaves the observation as it is, all give the numbers stated;
* `Hxx_s2_all`, `Hxx_s4`, ...: the settings under which it differs, with the numbers.

So "the baseline reproduces program 11" is the first two entries of each `Hxx_baseline` list.
Marks against program 11's unchanged "correct" column are in `data/stress/11b/hpylori/grid.tsv`.
H07 is in section 5 (it is proved for every setting, not read off numbers).
-/

/-- H01. 1940. Two series give 2/3, unsupported; each early report weighs 1/2. No attack is published yet, so no switch can act. PASS under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H01_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH01 e =
      ([((2 / 3, 0), .unsupported)], [1 / 2, 1 / 2]) := by
  decide +kernel

/-- H02. 1954, after Palmer. Program 11: belief 2/5, nothing against, unsupported; each early report 1/2 to 1/4; Palmer's attacks at 1/2.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H02_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH02 e =
      ([((2 / 5, 0), .unsupported)], [1 / 4, 1 / 4], [1 / 2, 1 / 2]) := by
  decide +kernel

/-- H02 with S2. Palmer's paper also counts once against the statement: (1/4, 3/8), CONTESTED. The reports weigh 1/4 as before. Still below 1940 and not established, so the mark stays PASS; these are the numbers H12 marks as a double count (`s2_is_palmer_twice`). -/
theorem H02_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH02 e =
      ([((1 / 4, 3 / 8), .contested)], [1 / 4, 1 / 4], [1 / 2, 1 / 2]) := by
  decide +kernel

/-- H03. No decay. One value in every year from 1954 to 1974, and the 1970 verdict.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H03_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH03 e =
      ([(2 / 5, 0)], .unsupported) := by
  decide +kernel

/-- H03 with S2. Still one value in every year from 1954 to 1974: (1/4, 3/8), contested. No decay under any setting. PASS. -/
theorem H03_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH03 e =
      ([(1 / 4, 3 / 8)], .contested) := by
  decide +kernel

/-- H04. 1975. Steer's sighting counts in full on the weakened statement: 2/5 to 5/8, early reports still 1/4.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H04_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH04 e =
      ([((2 / 5, 0), .unsupported), ((5 / 8, 0), .unsupported)], [1 / 4, 1 / 4, 1 / 2]) := by
  decide +kernel

/-- H04 with S2. Belief rises from 1/4 to 5/11 with 3/11 against: contested, not established, early reports still 1/4. PASS. -/
theorem H04_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH04 e =
      ([((1 / 4, 3 / 8), .contested), ((5 / 11, 3 / 11), .contested)], [1 / 4, 1 / 4, 1 / 2]) := by
  decide +kernel

/-- H05. 1984. Program 11: 16/21 (0.762), unsupported, just short of the line; early reports 1/4 to 3/8; Palmer's attack 1/2 to 1/4; established in 1985.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H05_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH05 e =
      ([((16 / 21, 0), .unsupported), ((98 / 113, 0), .established)], [1 / 4, 1 / 4], [3 / 8, 3 / 8],
      [1 / 4, 1 / 4]) := by
  decide +kernel

/-- H05 WITH S2: A PASS IS LOST. In the year the organism was cultured, Palmer's half-answered paper still counts against: 12/17 (0.706) with 5/68 against, unsupported. The weights of the early reports are as before. By the rule fixed before the run (PASS needs belief at least 3/4 when not established) this is FAIL. 1985 is established either way. -/
theorem H05_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH05 e =
      ([((12 / 17, 5 / 68), .unsupported), ((49 / 59, 5 / 118), .established)], [1 / 4, 1 / 4], [3 / 8,
      3 / 8], [1 / 4, 1 / 4]) := by
  decide +kernel

/-- H05, the review's richer records. 1984 with Rollason et al. entered (unanswered, answered), then Jones et al. as well (unanswered, answered). Program 11: unsupported, established, established, established.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H05r_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH05r e =
      ([((11 / 14, 0), .unsupported)], [((21 / 26, 0), .established)], [((14 / 17, 0), .established)],
      [((26 / 31, 0), .established)]) := by
  decide +kernel

/-- With S2 none of the four reads established in 1984: 11/17, 63/83 (0.759), 7/10, 39/49 (0.796). In program 11 two more real 1984 confirmations carried the verdict; with S2 they do not. -/
theorem H05r_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH05r e =
      ([((11 / 17, 3 / 17), .unsupported)], [((63 / 83, 5 / 83), .unsupported)], [((7 / 10, 3 / 20),
      .unsupported)], [((39 / 49, 5 / 98), .unsupported)]) := by
  decide +kernel

/-- H06. 1990, 1994, 2005: established at 133/148, nothing against.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H06_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH06 e =
      [((133 / 148, 0), .established), ((133 / 148, 0), .established), ((133 / 148, 0), .established)] := by
  decide +kernel

/-- H06 with S2. Established in all three years at 133/153 (0.869), with 5/153 standing against from Palmer. The verdict clause holds (PASS, as program 11 marked today's core); the clause 'no standing disbelief from Palmer' does not (`H06_standing_disbelief`). -/
theorem H06_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH06 e =
      [((133 / 153, 5 / 153), .established), ((133 / 153, 5 / 153), .established), ((133 / 153, 5 / 153),
      .established)] := by
  decide +kernel

/-- H08. Half, not full: each early report 3/8 in 2005 and 3/7 in 2014; the answering statement (1/2, 0) and Palmer's (1/4, 0), both unsupported. FAIL, and no switch moves a number: the answer is one letter of weight 1/2 undercutting Palmer's paper.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H08_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH08 e =
      ([3 / 8, 3 / 8], [3 / 7, 3 / 7], [((1 / 2, 0), .unsupported)], [((1 / 4, 0), .unsupported)]) := by
  decide +kernel

/-- H08, review. The 1983 letter as text-mined, observational, review, mechanistic: the early report in 2005 weighs 13/40, 3/8, 2/5, 17/40; no verdict changes.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H08k_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH08k e =
      [([13 / 40, 13 / 40], [.unsupported, .unsupported, .unsupported, .unsupported, .established,
      .established, .established]), ([3 / 8, 3 / 8], [.unsupported, .unsupported, .unsupported,
      .unsupported, .established, .established, .established]), ([2 / 5, 2 / 5], [.unsupported,
      .unsupported, .unsupported, .unsupported, .established, .established, .established]), ([17 / 40,
      17 / 40], [.unsupported, .unsupported, .unsupported, .unsupported, .established, .established,
      .established])] := by
  decide +kernel

/-- With S2 the same weights; the verdicts are contested in 1954 and 1970 whatever the letter's kind. -/
theorem H08k_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH08k e =
      [([13 / 40, 13 / 40], [.unsupported, .contested, .contested, .unsupported, .established, .established,
      .established]), ([3 / 8, 3 / 8], [.unsupported, .contested, .contested, .unsupported, .established,
      .established, .established]), ([2 / 5, 2 / 5], [.unsupported, .contested, .contested, .unsupported,
      .established, .established, .established]), ([17 / 40, 17 / 40], [.unsupported, .contested,
      .contested, .unsupported, .established, .established, .established])] := by
  decide +kernel

/-- H09. Palmer's attacks: 0 in 1953, 1/2 in 1954 and 1982, 1/4 in 1983 and 2005, 1/7 in 2014. No switch moves a strength in the main world. PASS under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H09_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH09 e =
      [[("palmer>doenges", 0), ("palmer>freedberg", 0), ("H. pylori>cimetidine", 0), ("stain>palmer", 0)],
      [("palmer>doenges", 1 / 2), ("palmer>freedberg", 1 / 2), ("H. pylori>cimetidine", 0), ("stain>palmer",
      0)], [("palmer>doenges", 1 / 2), ("palmer>freedberg", 1 / 2), ("H. pylori>cimetidine", 0),
      ("stain>palmer", 0)], [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4),
      ("H. pylori>cimetidine", 0), ("stain>palmer", 1 / 2)], [("palmer>doenges", 1 / 4),
      ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 1 / 2)],
      [("palmer>doenges", 1 / 7), ("palmer>freedberg", 1 / 7), ("H. pylori>cimetidine", 199 / 205),
      ("stain>palmer", 5 / 7)]] := by
  decide +kernel

/-- H10. The 1940 warning entered: Palmer's attack is 1/4 in 1954, not 1/2; each early report 3/8; belief 6/11 against 2/5 without the warning.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H10_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH10 e =
      ([("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine", 0),
      ("stain>palmer", 1 / 2)], [((6 / 11, 0), .unsupported), ((24 / 31, 0), .unsupported), ((142 / 163, 0),
      .established), ((191 / 212, 0), .established)], [[3 / 8, 3 / 8], [5 / 12, 5 / 12], [5 / 12, 5 / 12]],
      [((2 / 5, 0), .unsupported)]) := by
  decide +kernel

/-- H10 with S2. Direction still right: (9/19, 5/38) with the warning against (1/4, 3/8) without it. PASS. -/
theorem H10_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH10 e =
      ([("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine", 0),
      ("stain>palmer", 1 / 2)], [((9 / 19, 5 / 38), .unsupported), ((20 / 27, 7 / 162), .unsupported),
      ((355 / 418, 21 / 836), .established), ((955 / 1081, 21 / 1081), .established)], [[3 / 8, 3 / 8],
      [5 / 12, 5 / 12], [5 / 12, 5 / 12]], [((1 / 4, 3 / 8), .contested)]) := by
  decide +kernel

/-- H11. Palmer as a refuting item, undercut by the answer. The one attack is kind method on a refuting item, so no switch acts. PASS under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H11_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH11 e =
      ([((1 / 2, 1 / 4), .contested), ((9 / 13, 1 / 13), .unsupported), ((3 / 4, 1 / 16), .unsupported),
      ((11 / 13, 1 / 26), .established), ((29 / 33, 1 / 33), .established)], [(0, 1 / 2, 1 / 2, []), (0,
      1 / 2, 1 / 2, []), (1184762, 1 / 2, 1 / 2, []), (6145023, 1 / 2, 1 / 2, []), (13183283, 1 / 2, 1 / 4,
      ["stain>palmer-item"])]) := by
  decide +kernel

/-- H12. Palmer's paper as undercut and as contradiction: (1/4, 3/8) in 1954, against (2/5, 0) for the undercut alone. FAIL.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H12_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH12 e =
      ([((1 / 4, 3 / 8), .contested), ((12 / 17, 5 / 68), .unsupported), ((49 / 59, 5 / 118), .established),
      ((133 / 153, 5 / 153), .established)], [((2 / 5, 0), .unsupported), ((16 / 21, 0), .unsupported),
      ((98 / 113, 0), .established), ((133 / 148, 0), .established)]) := by
  decide +kernel

/-- H12 with S2. `wBoth` is unchanged, because S2 counts an attacking statement once per target, its contradiction included. But now the MAIN world reads the same in every year: the extra contradiction adds nothing because S2 has already added it. Still FAIL: 1954 is as low as before. -/
theorem H12_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH12 e =
      ([((1 / 4, 3 / 8), .contested), ((12 / 17, 5 / 68), .unsupported), ((49 / 59, 5 / 118), .established),
      ((133 / 153, 5 / 153), .established)], [((1 / 4, 3 / 8), .contested), ((12 / 17, 5 / 68),
      .unsupported), ((49 / 59, 5 / 118), .established), ((133 / 153, 5 / 153), .established)]) := by
  decide +kernel

/-- H13. The cycle. Verdicts on the statement (1954, 1984, 1985, 2005) and on Palmer's (1954, 1984, 2005) at the default depth.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3. -/
theorem H13_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3], oH13 e =
      ([.unsupported, .unsupported, .established, .established], [.contested, .unsupported, .refuted]) := by
  decide +kernel

/-- H13 with S2, default depth: Palmer's statement reads unsupported in 1954 (program 11: contested). The 1954 verdict on the statement depends on the depth (`H13_depth`, `H13_s2_by_round`), so the mark is FAIL. -/
theorem H13_s2 :
    ∀ e ∈ [Ev.of Rules.s2], oH13 e =
      ([.unsupported, .unsupported, .established, .established], [.unsupported, .unsupported, .refuted]) := by
  decide +kernel

/-- H13 with S4: the statement is established in 1984 (program 11: unsupported), because Palmer's net strength is 0 (`H13_s4_no_curve`). No verdict depends on the depth (`H13_s4_any_depth`). PASS. -/
theorem H13_s4 :
    ∀ e ∈ [Ev.of Rules.s4], oH13 e =
      ([.unsupported, .established, .established, .established], [.contested, .unsupported, .refuted]) := by
  decide +kernel

/-- H13 with every switch on, default depth. The 1954 verdicts are those of an even round; an odd round gives others, for ever (`H13_all_alternates`). FAIL. -/
theorem H13_all :
    ∀ e ∈ [Ev.of Rules.all], oH13 e =
      ([.unsupported, .established, .established, .established], [.unsupported, .unsupported, .refuted]) := by
  decide +kernel

/-- H13, the numbers. The bracket on the statement (1954, 1984, 2005), Palmer's statement in 2005, the early reports.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3. -/
theorem H13n_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3], oH13n e =
      ([(170 / 341, 86 / 171), (12752 / 16149, 16912 / 21417), (1499 / 1656, 137803 / 152236)], (14 / 457,
      401 / 457), [[43 / 128, 43 / 128], [3951 / 8456, 3951 / 8456], [4525 / 9336, 4525 / 9336]]) := by
  decide +kernel

/-- With S2 the 1954 bracket is 0.340 to 0.359 (program 11: 0.499 to 0.503); Palmer ends refuted (0.032, 0.874); the early reports reach 0.484 of 0.5 in 2005. -/
theorem H13n_s2 :
    ∀ e ∈ [Ev.of Rules.s2], oH13n e =
      ([(60902416 / 179331151, 3433609 / 9573189), (2292 / 2951, 14268 / 18365),
      (746455954374959119537 / 827214480523159030966, 3095863223285628931837 / 3430779603254755588516)],
      (161225642 / 5108414751, 4463512183 / 5108414751), [[1853 / 5968, 1853 / 5968], [3567 / 7664,
      3567 / 7664], [10075438859 / 20806555902, 10075438859 / 20806555902]]) := by
  decide +kernel

/-- With S4 the bracket has no width, Palmer ends refuted (1/33, 29/33) and the early reports weigh exactly 1/2 in every year: never lowered. -/
theorem H13n_s4 :
    ∀ e ∈ [Ev.of Rules.s4], oH13n e =
      ([(2 / 3, 2 / 3), (4 / 5, 4 / 5), (29 / 32, 29 / 32)], (1 / 33, 29 / 33), [[1 / 2, 1 / 2], [1 / 2,
      1 / 2], [1 / 2, 1 / 2]]) := by
  decide +kernel

/-- With every switch on the 1954 bracket is 1/4 to 2/3 and never closes. -/
theorem H13n_all :
    ∀ e ∈ [Ev.of Rules.all], oH13n e =
      ([(1 / 4, 2 / 3), (4 / 5, 4 / 5), (29 / 32, 29 / 32)], (1 / 33, 29 / 33), [[1 / 2, 1 / 2], [1 / 2,
      1 / 2], [1 / 2, 1 / 2]]) := by
  decide +kernel

/-- H14. The causal claim on its own papers. Nothing attacks it. PASS under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H14_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH14 e =
      ([.unsupported, .unsupported, .unsupported, .unsupported, .established, .established, .established],
      [(0, 0), (34 / 37, 0), (145 / 151, 0), (199 / 205, 0)]) := by
  decide +kernel

/-- H15. The rivalry in 1984: no attack is published. PASS under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H15_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH15 e =
      ([("H. pylori", .refuted), ("acid/stress", .established)], [(0, 20 / 23), (20 / 23, 0)]) := by
  decide +kernel

/-- H16. The rivalry after the trials: H. pylori established, acid/stress refuted in 1990, 1994, 2005; the cimetidine trial 17/20 to 51/1510. The undercut is kind method and its attacker has nothing against it, so no switch acts. PASS under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H16_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH16 e =
      ([[("H. pylori", .established), ("acid/stress", .refuted)], [("H. pylori", .established),
      ("acid/stress", .refuted)], [("H. pylori", .established), ("acid/stress", .refuted)]],
      [(211555 / 229369, 60 / 1519), (60 / 1519, 211555 / 229369)], [(0, 0, 0, []), (21005197, 1 / 2, 1 / 2,
      []), (73797, 17 / 20, 51 / 1510, ["H. pylori>cimetidine"])]) := by
  decide +kernel

/-- H16, the variants. Once-only encoding, Rollason against the cause, one contradiction, the rivalry as two contradictions: the verdicts in the asked years are the same under all six.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under all five switched settings. -/
theorem H16v_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3, Ev.of Rules.s4, Ev.of Rules.all], oH16v e =
      ([[("H. pylori", .refuted), ("acid/stress", .established)], [("H. pylori", .unsupported),
      ("acid/stress", .unsupported)], [("H. pylori", .established), ("acid/stress", .refuted)],
      [("H. pylori", .established), ("acid/stress", .refuted)], [("H. pylori", .established),
      ("acid/stress", .refuted)]], [[("H. pylori", .refuted), ("acid/stress", .established)], [("H. pylori",
      .unsupported), ("acid/stress", .unsupported)], [("H. pylori", .established), ("acid/stress",
      .refuted)], [("H. pylori", .established), ("acid/stress", .refuted)]], [((20 / 23, 0), .established),
      ((20 / 57, 34 / 57), .contested), ((40 / 191, 145 / 191), .unsupported), ((8 / 49, 199 / 245),
      .refuted)], [(.refuted, .established), (.established, .refuted), (.established, .refuted),
      (.established, .refuted)]) := by
  decide +kernel

/-- H17. Leave each attack out. No single attack changes a verdict on the statement in an asked year; only the cimetidine undercut matters to the rivalry.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3, S4. -/
theorem H17_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3, Ev.of Rules.s4], oH17 e =
      ([("palmer>doenges", [(4 / 7, 0), (18 / 23, 0), (104 / 119, 0), (139 / 154, 0)]), ("palmer>freedberg",
      [(4 / 7, 0), (18 / 23, 0), (104 / 119, 0), (139 / 154, 0)]), ("H. pylori>cimetidine", [(2 / 5, 0),
      (16 / 21, 0), (98 / 113, 0), (133 / 148, 0)]), ("stain>palmer", [(2 / 5, 0), (8 / 11, 0), (6 / 7, 0),
      (25 / 28, 0)])], true, .established, [[("H. pylori", .refuted), ("acid/stress", .established)],
      [("H. pylori", .contested), ("acid/stress", .contested)], [("H. pylori", .unsupported),
      ("acid/stress", .unsupported)], [("H. pylori", .established), ("acid/stress", .refuted)]], true,
      [((21 / 26, 0), .established)]) := by
  decide +kernel

/-- H17 with S2. Still no single attack changes a verdict in an asked year; 2005 without the answer is 25/31 (0.806), just established. PASS. Lost: without the first volunteer paper 1985 is no longer established (63/83). -/
theorem H17_s2_all :
    ∀ e ∈ [Ev.of Rules.s2, Ev.of Rules.all], oH17 e =
      ([("palmer>doenges", [(2 / 5, 3 / 10), (27 / 37, 5 / 74), (26 / 31, 5 / 124), (139 / 159, 5 / 159)]),
      ("palmer>freedberg", [(2 / 5, 3 / 10), (27 / 37, 5 / 74), (26 / 31, 5 / 124), (139 / 159, 5 / 159)]),
      ("H. pylori>cimetidine", [(1 / 4, 3 / 8), (12 / 17, 5 / 68), (49 / 59, 5 / 118), (133 / 153,
      5 / 153)]), ("stain>palmer", [(1 / 4, 3 / 8), (4 / 7, 3 / 14), (3 / 4, 1 / 8), (25 / 31, 3 / 31)])],
      true, .established, [[("H. pylori", .refuted), ("acid/stress", .established)], [("H. pylori",
      .contested), ("acid/stress", .contested)], [("H. pylori", .unsupported), ("acid/stress",
      .unsupported)], [("H. pylori", .established), ("acid/stress", .refuted)]], true, [((63 / 83, 5 / 83),
      .unsupported)]) := by
  decide +kernel

/-- H18. The answer to Palmer disputed in 1997: the answering statement falls to (1/4, 1/2), Palmer's attack rises 1/4 to 3/8, each early report falls 3/8 to 5/16. FAIL.
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S3. -/
theorem H18_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s3], oH18 e =
      ([((1 / 2, 0), [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine",
      145 / 151), ("stain>palmer", 1 / 2)], [3 / 8, 3 / 8]), ((1 / 4, 1 / 2), [("palmer>doenges", 3 / 8),
      ("palmer>freedberg", 3 / 8), ("H. pylori>cimetidine", 145 / 151), ("stain>palmer", 1 / 4)], [5 / 16,
      5 / 16]), ((1 / 4, 1 / 2), [("palmer>doenges", 3 / 8), ("palmer>freedberg", 3 / 8),
      ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 1 / 4)], [5 / 16, 5 / 16])], [((133 / 148, 0),
      .established), ((283 / 316, 0), .established), ((283 / 316, 0), .established)]) := by
  decide +kernel

/-- H18 with S2. The same weights; and Palmer now counts more against the statement in 1997: (133/153, 5/153) to (1415/1679, 99/1679). FAIL. -/
theorem H18_s2 :
    ∀ e ∈ [Ev.of Rules.s2], oH18 e =
      ([((1 / 2, 0), [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine",
      145 / 151), ("stain>palmer", 1 / 2)], [3 / 8, 3 / 8]), ((1 / 4, 1 / 2), [("palmer>doenges", 3 / 8),
      ("palmer>freedberg", 3 / 8), ("H. pylori>cimetidine", 145 / 151), ("stain>palmer", 1 / 4)], [5 / 16,
      5 / 16]), ((1 / 4, 1 / 2), [("palmer>doenges", 3 / 8), ("palmer>freedberg", 3 / 8),
      ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 1 / 4)], [5 / 16, 5 / 16])], [((133 / 153,
      5 / 153), .established), ((1415 / 1679, 99 / 1679), .established), ((1415 / 1679, 99 / 1679),
      .established)]) := by
  decide +kernel

/-- H18 WITH S4 IS WORSE. The disputed answer (1/4 for, 1/2 against) has net strength 0, so in 1997 the answer to Palmer is gone: his attack is back at 1/2 and each early report at 1/4, all that was restored. FAIL. -/
theorem H18_s4 :
    ∀ e ∈ [Ev.of Rules.s4], oH18 e =
      ([((1 / 2, 0), [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine",
      145 / 151), ("stain>palmer", 1 / 2)], [3 / 8, 3 / 8]), ((1 / 4, 1 / 2), [("palmer>doenges", 1 / 2),
      ("palmer>freedberg", 1 / 2), ("H. pylori>cimetidine", 145 / 151), ("stain>palmer", 0)], [1 / 4,
      1 / 4]), ((1 / 4, 1 / 2), [("palmer>doenges", 1 / 2), ("palmer>freedberg", 1 / 2),
      ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 0)], [1 / 4, 1 / 4])], [((133 / 148, 0),
      .established), ((25 / 28, 0), .established), ((25 / 28, 0), .established)]) := by
  decide +kernel

/-- H18 with every switch on: the reports fall to 1/4 and Palmer counts against at full strength; the statement drops to 25/31 (0.806) with 3/31 against. FAIL. -/
theorem H18_all :
    ∀ e ∈ [Ev.of Rules.all], oH18 e =
      ([((1 / 2, 0), [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine",
      145 / 151), ("stain>palmer", 1 / 2)], [3 / 8, 3 / 8]), ((1 / 4, 1 / 2), [("palmer>doenges", 1 / 2),
      ("palmer>freedberg", 1 / 2), ("H. pylori>cimetidine", 145 / 151), ("stain>palmer", 0)], [1 / 4,
      1 / 4]), ((1 / 4, 1 / 2), [("palmer>doenges", 1 / 2), ("palmer>freedberg", 1 / 2),
      ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 0)], [1 / 4, 1 / 4])], [((133 / 153, 5 / 153),
      .established), ((25 / 31, 3 / 31), .established), ((25 / 31, 3 / 31), .established)]) := by
  decide +kernel

/-- H18 with the cycle. Do the early reports lose weight in 1997 in the cycle variant? Program 11: yes (0.485 to 0.473).
Program 11 (`Ev.p11`) and the rules evaluator with every switch off give the same. The same under S1, S2, S3. -/
theorem H18c_baseline :
    ∀ e ∈ [Ev.p11, Ev.of Rules.baseline, Ev.of Rules.s1, Ev.of Rules.s2, Ev.of Rules.s3], oH18c e =
      (true, [.established, .established]) := by
  decide +kernel

/-- With S4 they do not: in the cycle variant Palmer's net strength is already 0, so the quarrel about stains has nothing to pass on. -/
theorem H18c_s4_all :
    ∀ e ∈ [Ev.of Rules.s4, Ev.of Rules.all], oH18c e =
      (false, [.established, .established]) := by
  decide +kernel

/-! ## 5. For every setting of the switches, every year, every depth (H07, H09) -/

/-- The six settings in general. Program 11's theorems carry over word for word. -/
theorem baseline_is_program11 (v : World) (y : Nat) (s : Statement) :
    Rules.baseline.opinionAt v (K v) y s = v.opinionAt y s :=
  opinionAt_baseline v (K v) y s

/-- H07. Never above: under every setting, in no year does the statement exceed what its own papers give. -/
theorem H07_never_above (r : Rules) (y : Nat) :
    (r.opinionAt w (K w) y bacteria).belief ≤ (bacteria.opinionAt y).belief :=
  r.opinionAt_belief_le w (K w) y bacteria (by decide +kernel)

/-- H07. Under every setting, in no year does a one-report statement exceed 1/2. -/
theorem H07_early_never_above (r : Rules) (y : Nat) :
    (r.opinionAt w (K w) y doengesOnly).belief ≤ 1 / 2 ∧ (r.opinionAt w (K w) y freedbergOnly).belief ≤ 1 / 2 :=
  ⟨(r.opinionAt_belief_le w (K w) y doengesOnly (by decide +kernel)).trans
      (Statement.forall_opinionAt (s := doengesOnly) (P := (·.belief ≤ 1 / 2)) (by decide +kernel) y),
    (r.opinionAt_belief_le w (K w) y freedbergOnly (by decide +kernel)).trans
      (Statement.forall_opinionAt (s := freedbergOnly) (P := (·.belief ≤ 1 / 2)) (by decide +kernel) y)⟩

/-- H07. The weight of every item of the statement is at most its original weight, in every year of
the record, under each of the six settings. -/
theorem H07_item_weights :
    ∀ p ∈ six, ∀ y ∈ 0 :: w.years, ∀ row ∈ p.2.itemTable w (K w) y bacteria, row.2.2.1 ≤ row.2.1 := by
  decide +kernel

/-- H07. Reinstatement, under every setting, at any depth, in any year: the answer to Palmer never
lowers belief in the statement and never raises its disbelief. The second half is what S2 needs. -/
theorem H07_reinstated (r : Rules) (n y : Nat) :
    (r.opinionAtN wUnanswered (K w) n y bacteria).belief ≤ (r.opinionAtN w (K w) n y bacteria).belief
      ∧ (r.opinionAtN w (K w) n y bacteria).disbelief ≤ (r.opinionAtN wUnanswered (K w) n y bacteria).disbelief :=
  r.reinstate_of_defends wUnanswered (K w) aStain bacteria (by decide +kernel) n y

/-- H09. Timing, under every setting: before 1954 the statement is untouched. -/
theorem H09_before_palmer (r : Rules) (y : Nat) (h : y < 1954) :
    r.opinionAt w (K w) y bacteria = bacteria.opinionAt y :=
  r.opinionAt_before w (K w) y bacteria fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ w.attacks, a.aimsAt bacteria = true → ∀ e ∈ a.stmt.evidence, 1954 ≤ e.year)
        a ha hs e he)

/-- H06. "Disbelief is 0 in every year" (program 11, `never_disbelieved`) holds without S2 and is lost
with it, by design: from 1954 on Palmer's paper stands against the statement, 3/8 at first, 5/153 from
1987, 1/62 from 2014. -/
theorem H06_standing_disbelief :
    (∀ p ∈ [Rules.baseline, Rules.s1, Rules.s3, Rules.s4], ∀ y ∈ 0 :: w.years,
        (p.opinionAt w (K w) y bacteria).disbelief = 0)
      ∧ [1953, 1954, 1983, 1987, 2005, 2014].map (fun y => (Rules.s2.opinionAt w (K w) y bacteria).disbelief) =
        [0, 3 / 8, 5 / 53, 5 / 153, 5 / 153, 1 / 62] := by
  decide +kernel

/-! ## 6. Depth: the three worlds with a cycle -/

/-- Three worlds have a cycle; the other nineteen are layered. -/
theorem cycles_where :
    (worlds.filter fun v => !v.layered).map (·.cycles) =
      [[["palmer>doenges", "palmer>freedberg", "bacteria>palmer"]],
       [["palmer>doenges", "palmer>freedberg", "bacteria>palmer"]],
       [["H. pylori>cimetidine", "acid/stress>H. pylori", "H. pylori>acid/stress"]]]
      ∧ (worlds.filter (·.layered)).length = 19 := by
  decide +kernel

/-- In a layered world no verdict depends on the depth, under any setting, in any year. -/
theorem no_flip_without_cycle (r : Rules) (v : World) (hl : v.layered = true) (y : Nat) :
    r.flipsAt v (K v) y = [] :=
  r.flipsAt_of_layered v (K v) hl y _ _ _ (Nat.le_succ _)

/-- H13 under S2, 1954, round by round. The default depth is 6. There the statement reads unsupported
(disbelief 0.243); at every round from 7 to 10 it reads contested (0.264, 0.254, 0.261 at rounds 7 to 9).
The rounds do close in here, so this is the baseline's kind of flip, not an alternation: but the
verdict `verdictAt` reports is the one round that disagrees. Rounds 11 to 16 are pinned at review
(`H13_s2_later_rounds`): all contested; by `#eval` they close in on (0.342, 0.260). -/
theorem H13_s2_by_round :
    [6, 7, 8, 9, 10].map (fun n => (Rules.s2.opinionAtN wCycle (K wCycle) n 1954 bacteria).verdict) =
        [.unsupported, .contested, .contested, .contested, .contested]
      ∧ (Rules.s2.opinionAtN wCycle (K wCycle) 6 1954 bacteria).disbelief = 1551355 / 6382126
      ∧ (Rules.s2.opinionAtN wCycle (K wCycle) 7 1954 bacteria).disbelief = 47373315 / 179331151
      ∧ Rules.s2.alternatesAt wCycle (K wCycle) 1954 = false := by
  decide +kernel

/-- H13 with every switch on, 1954: THE ROUNDS ALTERNATE FOR EVER. On every even round from the 6th
Palmer's attack and the statement's contradiction of Palmer both have strength 0, and the statement
reads 2/3, unsupported, as if Palmer had never published. On every odd round both are at full strength
and it reads (1/4, 3/8), contested. No depth settles it. -/
theorem H13_all_alternates (k : Nat) :
    Rules.all.numsAt wCycle (K wCycle) 1954 bacteria = (2 / 3, 0)
      ∧ (Rules.all.opinionAtN wCycle (K wCycle) (6 + 2 * k) 1954 bacteria).verdict = .unsupported
      ∧ (Rules.all.opinionAtN wCycle (K wCycle) (6 + 2 * k + 1) 1954 bacteria).belief = 1 / 4
      ∧ (Rules.all.opinionAtN wCycle (K wCycle) (6 + 2 * k + 1) 1954 bacteria).disbelief = 3 / 8
      ∧ (Rules.all.opinionAtN wCycle (K wCycle) (6 + 2 * k + 1) 1954 bacteria).verdict = .contested := by
  have h := Rules.all.opinionAtN_of_alternates wCycle (K wCycle) 1954 6 (by decide +kernel) k bacteria
  rw [h.1, h.2]
  decide +kernel

/-- H13 under S4 alone: settled by the default depth in each asked year, so every deeper round agrees. -/
theorem H13_s4_settled : ∀ y ∈ [1954, 1984, 2005], Rules.s4.settledAt wCycle (K wCycle) y 6 = true := by
  decide +kernel

theorem H13_s4_any_depth (y : Nat) (hy : y ∈ [1954, 1984, 2005]) (m : Nat) (hm : 6 ≤ m) (s : Statement) :
    Rules.s4.opinionAtN wCycle (K wCycle) m y s = Rules.s4.opinionAtN wCycle (K wCycle) 6 y s :=
  Rules.s4.opinionAtN_of_settled wCycle (K wCycle) y 6 (H13_s4_settled y hy) m hm s

/-- H13 under S4 alone, what it settles on. Palmer's net strength is 0 from the day he publishes: the
two reports he undercuts count against him and outweigh him (1/4 for, 1/2 against). So the early
reports never lose weight, the statement keeps its un-attacked value in every year, and the curve of
the main world (1/2, 1/4, 3/8) is gone. -/
theorem H13_s4_no_curve :
    ∀ y ∈ 0 :: wCycle.years, Rules.s4.numsAt wCycle (K wCycle) y bacteria
        = ((bacteria.opinionAt y).belief, (bacteria.opinionAt y).disbelief)
      ∧ (Rules.s4.strengths wCycle (K wCycle) y).take 2 = [("palmer>doenges", 0), ("palmer>freedberg", 0)] := by
  decide +kernel

/-- Depth check on the cycle world, per setting and asked year: the statements whose verdict changes
with one more round. -/
def oFlips (v : World) (years : List Nat) :=
  six.map fun p => (p.1, years.map fun y => p.2.flipsAt v (K v) y)

/-- Has the evaluation settled by the default depth, and do the rounds repeat with period two? -/
def oSettled (v : World) (years : List Nat) :=
  six.map fun p => (p.1, years.map fun y => (p.2.settledAt v (K v) y, p.2.alternatesAt v (K v) y))

/-- PROBE, not a program 11 world. Palmer's series as a refuting item of the statement (today's
curation) together with Palmer's two attacks. -/
def wGuard : World := { w with statements := [bacteriaToday, ulcer, acid] }

/-- PROBE, not a program 11 world and not marked. The answer to Palmer entered as a REPLY to each of
his two attacks, instead of an undercut of his paper. Same statement, same papers, same years. -/
def wReply : World :=
  (wUnanswered.add (.counter "stain>palmer>doenges" stain "palmer>doenges")).add
    (.counter "stain>palmer>freedberg" stain "palmer>freedberg")

/-- The reply probe: weight of the early reports, strength of Palmer's attacks, and the statement, in
1984, 2005 and 2014. -/
def oReply (r : Rules) :=
  [1984, 2005, 2014].map fun y =>
    (((r.itemTable wReply (K wReply) y bacteria).take 2).map (·.2.2.1),
      ((r.strengths wReply (K wReply) y).take 2).map (·.2), r.numsAt wReply (K wReply) y bacteria,
      r.verdictAt wReply (K wReply) y bacteria)

/-! ## 7. Looking for harm -/

/-- H13. The depth check on the cycle world in the asked years, per setting: the statements whose
verdict changes with one more round; then whether the rounds have settled, and whether they repeat
with period two. Baseline, S1, S3: no flip. S2: the statement flips in 1954. S4: settled. All: the
statement and Palmer's both flip in 1954, not settled and repeating: an alternation. -/
theorem H13_depth :
    oFlips wCycle [1954, 1984, 2005] =
      [("baseline", [[], [], []]), ("S1", [[], [], []]), ("S2", [[("bacteria", .unsupported, .contested)],
      [], []]), ("S3", [[], [], []]), ("S4", [[], [], []]), ("all", [[("bacteria", .unsupported,
      .contested), ("palmer", .unsupported, .contested)], [], []])]
      ∧ oSettled wCycle [1954, 1984, 2005] =
      [("baseline", [(false, false), (false, false), (false, false)]), ("S1", [(false, false), (false,
      false), (false, false)]), ("S2", [(false, false), (false, false), (false, false)]), ("S3", [(false,
      false), (false, false), (false, false)]), ("S4", [(true, true), (true, true), (true, true)]), ("all",
      [(false, true), (true, true), (true, true)])] := by
  decide +kernel

/-- H18. The cycle variant of the disputed answer: no verdict depends on the depth in 1996 or 1997
under any of the six settings. -/
theorem H18c_depth :
    oFlips wCycleDisputed [1996, 1997] =
      [("baseline", [[], []]), ("S1", [[], []]), ("S2", [[], []]), ("S3", [[], []]), ("S4", [[], []]),
        ("all", [[], []])] := by
  decide +kernel

/-- H16. The rivalry written as two contradictions. In the asked years (1984, 1990, 1994, 2005) no
verdict depends on the depth under any setting. In 1988, the year of the first trial, it does under S4
and under all: H. pylori contested then established, acid/stress unsupported then established. That
one repeats for ever (`rival_cycle_s4_1988`). -/
theorem rival_cycle_depth :
    oFlips wRivalAttacks [1984, 1988, 1990, 1994, 2005] =
      [("baseline", [[], [], [], [], []]), ("S1", [[], [], [], [], []]), ("S2", [[], [], [], [], []]),
      ("S3", [[], [], [], [], []]), ("S4", [[], [("H. pylori", .contested, .established), ("acid/stress",
      .unsupported, .established)], [], [], []]), ("all", [[], [("H. pylori", .contested, .established),
      ("acid/stress", .unsupported, .established)], [], [], []])] := by
  decide +kernel

/-- S4 AND THE RIVALRY AS TWO CONTRADICTIONS, 1988: on every odd round from the 7th H. pylori is
contested and acid/stress unsupported; on every even round BOTH RIVALS ARE ESTABLISHED. For ever. The
stored rivalry of the main world reads both unsupported in 1988 under all six settings. 1988 is not
an asked year, so no mark moves. -/
theorem rival_cycle_s4_1988 (k : Nat) :
    (Rules.s4.opinionAtN wRivalAttacks (K wRivalAttacks) (7 + 2 * k) 1988 ulcer).verdict = .contested
      ∧ (Rules.s4.opinionAtN wRivalAttacks (K wRivalAttacks) (7 + 2 * k) 1988 acid).verdict = .unsupported
      ∧ (Rules.s4.opinionAtN wRivalAttacks (K wRivalAttacks) (7 + 2 * k + 1) 1988 ulcer).verdict = .established
      ∧ (Rules.s4.opinionAtN wRivalAttacks (K wRivalAttacks) (7 + 2 * k + 1) 1988 acid).verdict = .established := by
  have hu := Rules.s4.opinionAtN_of_alternates wRivalAttacks (K wRivalAttacks) 1988 7 (by decide +kernel) k ulcer
  have ha := Rules.s4.opinionAtN_of_alternates wRivalAttacks (K wRivalAttacks) 1988 7 (by decide +kernel) k acid
  rw [hu.1, hu.2, ha.1, ha.2]
  decide +kernel

theorem rivalry_1988_stored :
    ∀ p ∈ six, p.2.rivalVerdictsAt w (K w) 1988 rivalry =
      [("H. pylori", .unsupported), ("acid/stress", .unsupported)] := by
  decide +kernel

/-- S2 IS THE DOUBLE USE THAT H12 MARKS AS A FAILURE. In every year of the record, the main world
under S2 gives exactly what program 11 gives for `wBoth`, where Palmer's paper undercuts the reports
and also contradicts the statement. And under S2 `wBoth` itself is unchanged: the contradiction adds
nothing that S2 has not added. One paper, two uses, by design. -/
theorem s2_is_palmer_twice :
    (∀ y ∈ 0 :: wBoth.years, Rules.s2.numsAt w (K w) y bacteria = wBoth.numsAt y bacteria)
      ∧ ∀ y ∈ 0 :: wBoth.years, Rules.s2.numsAt wBoth (K wBoth) y bacteria = wBoth.numsAt y bacteria := by
  decide +kernel

/-- DOES S2 COUNT A PAPER TWICE THAT IS ALREADY A REFUTING ITEM? No program 11 world of this study
has a re-identifying attacker whose paper is also a refuting item of its target, so the guard never
fires in them. -/
theorem s2_guard_never_fires :
    ∀ v ∈ worlds, ∀ s ∈ v.all, ∀ a ∈ v.attacks, refutingKind (K v) a = false ∨ recordedAgainst s a = [] := by
  decide +kernel

/-- The probe `wGuard` has both: Palmer's series is a refuting item of the statement and Palmer's
statement re-identifies the two early reports. The guard fires, the checker says so, and S2 gives
program 11's numbers in every year of the record: Palmer counts against once, as the item. Without
the guard 1954 would read (2/11, 6/11), not (1/4, 3/8). -/
theorem s2_guard :
    checks wGuard (K wGuard) = []
      ∧ kindNotes wGuard (K wGuard) =
        ["attack palmer>doenges: pmid 13183283 of palmer is already a refuting item of bacteria, so S2 adds nothing for it",
         "attack palmer>freedberg: pmid 13183283 of palmer is already a refuting item of bacteria, so S2 adds nothing for it"]
      ∧ (∀ y ∈ 0 :: wGuard.years, Rules.s2.numsAt wGuard (K wGuard) y bacteriaToday = wGuard.numsAt y bacteriaToday)
      ∧ [1954, 1984, 2005].map (fun y => Rules.s2.numsAt wGuard (K wGuard) y bacteriaToday) =
        [(1 / 4, 3 / 8), (8 / 13, 5 / 26), (133 / 163, 15 / 163)] := by
  decide +kernel

/-- DOES S1 LEAVE ONE REPLY WITH OUTSIZED EFFECT? In the study as entered there is no reply, so S1
does nothing (`s1_idle`). The probe `wReply` files the same 1983 letter as a reply to Palmer's two
attacks. Per setting, in 1984, 2005 and 2014: weight of each early report, strength of Palmer's
attacks, the statement, its verdict.

* baseline, S3, S4: as the main world. Half comes back (3/8).
* S1: LESS comes back. The reply takes Palmer's attack from 1/2 to 1/3, not to 1/4, and the report
  weighs 1/3. No outsized effect.
* S2: as the main world under S2.
* all: with S4 on top of S1 the one letter CANCELS Palmer outright. He stands at 1/3 for and 1/3
  against, net 0. The reports are back at exactly 1/2 from 1983 and the statement is established in
  1984 at its un-attacked 4/5. One observational letter removes an equal paper entirely.

So the same letter gives half, a third or everything, by where it is filed and which rule reads it. -/
theorem reply_probe :
    checks wReply (K wReply) = []
      ∧ six.map (fun p => (p.1, oReply p.2)) =
      [("baseline", [([3 / 8, 3 / 8], [1 / 4, 1 / 4], (16 / 21, 0), .unsupported), ([3 / 8, 3 / 8], [1 / 4,
      1 / 4], (133 / 148, 0), .established), ([3 / 7, 3 / 7], [1 / 7, 1 / 7], (55 / 61, 0), .established)]),
      ("S1", [([1 / 3, 1 / 3], [1 / 3, 1 / 3], (3 / 4, 0), .unsupported), ([1 / 3, 1 / 3], [1 / 3, 1 / 3],
      (26 / 29, 0), .established), ([7 / 18, 7 / 18], [2 / 9, 2 / 9], (295 / 328, 0), .established)]),
      ("S2", [([3 / 8, 3 / 8], [1 / 4, 1 / 4], (12 / 17, 5 / 68), .unsupported), ([3 / 8, 3 / 8], [1 / 4,
      1 / 4], (133 / 153, 5 / 153), .established), ([3 / 7, 3 / 7], [1 / 7, 1 / 7], (55 / 62, 1 / 62),
      .established)]), ("S3", [([3 / 8, 3 / 8], [1 / 4, 1 / 4], (16 / 21, 0), .unsupported), ([3 / 8,
      3 / 8], [1 / 4, 1 / 4], (133 / 148, 0), .established), ([3 / 7, 3 / 7], [1 / 7, 1 / 7], (55 / 61, 0),
      .established)]), ("S4", [([3 / 8, 3 / 8], [1 / 4, 1 / 4], (16 / 21, 0), .unsupported), ([3 / 8,
      3 / 8], [1 / 4, 1 / 4], (133 / 148, 0), .established), ([3 / 7, 3 / 7], [1 / 7, 1 / 7], (55 / 61, 0),
      .established)]), ("all", [([1 / 2, 1 / 2], [0, 0], (4 / 5, 0), .established), ([1 / 2, 1 / 2], [0, 0],
      (29 / 32, 0), .established), ([1 / 2, 1 / 2], [0, 0], (29 / 32, 0), .established)])] := by
  decide +kernel

/-! ## 8. Review by a second reader: what a flipped kind does

The kind decides whether S2 adds disbelief, so a wrong kind is a wrong verdict. Each doubtful kind is
flipped here and the result pinned. The curated table (`itemKinds`) is not changed: the second reader
read the same abstracts through Europe PMC and agrees with every kind. What the flips show:

* Palmer's two attacks as `nonreplication` (the other reading the first reader named): nothing moves.
* Palmer's two attacks as `method`: S2 is program 11 exactly, in every world, year and depth, and "all"
  is S4. The two PASSes S2 loses (H05, H13) are then not lost. So everything S2 does in this study
  rests on reading Palmer's paper as more than a method attack.
* The cimetidine undercut as `reidentify`: no mark moves and no verdict in H16's asked years. The
  once-only and Rollason variants do move in 1990, and the main world in 1988; the checker says the
  rivalry already counts the same trials.
* Not a doubtful kind, a probe of the rule: the ANSWER to Palmer as `reidentify` ("his null result
  was really a staining failure"). With every switch on, the early reports are back at 1/2 from 1983
  and 1984 is established: one word on one attack decides H05 and H08.
-/

/-- The item kinds with some replaced. -/
def withKinds (alt : Kinds) : Kinds :=
  itemKinds.map fun p =>
    match alt.lookup p.1 with
    | some k => (p.1, k)
    | none => p

/-- The kind table of a world under a flipped reading. -/
def Kw (alt : Kinds) (v : World) : Kinds :=
  Kinds.fill v ((withKinds alt).filter fun p => v.attacks.any (·.id == p.1))

/-- Palmer's two attacks read as failed replications (his 1,140 biopsies of living stomachs). -/
def palmerNonrep : Kinds := [("palmer>doenges", .nonreplication), ("palmer>freedberg", .nonreplication)]
/-- Palmer's two attacks read as method attacks ("necropsy material cannot show residents"). -/
def palmerMethod : Kinds := [("palmer>doenges", .method), ("palmer>freedberg", .method)]
/-- The cimetidine undercuts read as re-identifications ("the healing was remission, not cure"). -/
def healReident : Kinds := [("H. pylori>cimetidine", .reidentify), ("relapse>cimetidine", .reidentify)]
/-- The answer to Palmer read as a re-identification of his null result. -/
def answerReident : Kinds := [("stain>palmer", .reidentify), ("stain>palmer-item", .reidentify)]

/-- The rules evaluator under `r` with a flipped kind table. -/
def Ev.ofK (alt : Kinds) (r : Rules) : Ev where
  nums := fun v y s => r.numsAt v (Kw alt v) y s
  verdict := fun v y s => r.verdictAt v (Kw alt v) y s
  strengths := fun v y => r.strengths v (Kw alt v) y
  items := fun v y s => r.itemTable v (Kw alt v) y s
  rivals := fun v y rv => r.rivalVerdictsAt v (Kw alt v) y rv
  rivalNums := fun v y rv => (r.rivalOpinionsAt v (Kw alt v) y rv).map fun p => (p.2.belief, p.2.disbelief)
  bracket := fun v y s => r.bracketAt v (Kw alt v) y s

/-- Every flipped table passes both checkers in every world, and flipping nothing is the curated table. -/
theorem flips_clean :
    (∀ alt ∈ [palmerNonrep, palmerMethod, healReident, answerReident], ∀ v ∈ worlds, checks v (Kw alt v) = [])
      ∧ ∀ v ∈ worlds, Kw [] v = K v := by
  decide +kernel

/-- THE MAIN WORLD UNDER S2, the seven asked years, by reading. Curated: contested in 1954 and 1970.
Palmer as `method`: program 11's verdicts, so two of seven change. The other three flips: none. -/
theorem flip_main_verdicts :
    ys.map (Rules.s2.verdictAt w (K w) · bacteria) =
        [.unsupported, .contested, .contested, .unsupported, .established, .established, .established]
      ∧ ys.map (Rules.s2.verdictAt w (Kw palmerMethod w) · bacteria) = mainVerdicts
      ∧ ∀ alt ∈ [palmerNonrep, healReident, answerReident],
          ys.map (Rules.s2.verdictAt w (Kw alt w) · bacteria) = ys.map (Rules.s2.verdictAt w (K w) · bacteria) := by
  decide +kernel

/-- PALMER AS `nonreplication`: NOTHING MOVES. The evaluator reads a kind table only through
`refutingKind` (S2) and the retraction match (S3), and both are the same for every attack of every
world. Pinned on the cases S2 moves: H05, H12 and the cycle of H13, under S2 and under all. -/
theorem palmer_nonreplication_same :
    (∀ v ∈ worlds, ∀ a ∈ v.attacks,
        refutingKind (Kw palmerNonrep v) a = refutingKind (K v) a ∧ isRetractionAttack (Kw palmerNonrep v) a = false)
      ∧ ∀ r ∈ [Rules.s2, Rules.all],
          oH05 (Ev.ofK palmerNonrep r) = oH05 (Ev.of r) ∧ oH12 (Ev.ofK palmerNonrep r) = oH12 (Ev.of r)
            ∧ oH13 (Ev.ofK palmerNonrep r) = oH13 (Ev.of r) := by
  decide +kernel

/-- With Palmer's attacks read as `method` no attack of any world has a refuting kind or is a
retraction, and no statement contradicts another twice. -/
theorem palmer_method_nothing_for_s2 :
    ∀ v ∈ worlds, (∀ a ∈ v.attacks, refutingKind (Kw palmerMethod v) a = false)
      ∧ contradictsOnce v = true ∧ ∀ a ∈ v.attacks, isRetractionAttack (Kw palmerMethod v) a = false := by
  decide +kernel

/-- PALMER AS `method`: S2 IS PROGRAM 11. Every world, statement, year and depth. So the whole effect
of S2 in this study, good and bad, is the reading of Palmer's paper as a re-identification. -/
theorem palmer_method_is_program11 (v : World) (hv : v ∈ worlds) (n y : Nat) (s : Statement) :
    Rules.s2.opinionAtN v (Kw palmerMethod v) n y s = v.opinionAtN n y s :=
  (Rules.baseline.s2_inert v (Kw palmerMethod v) (palmer_method_nothing_for_s2 v hv).1
    (palmer_method_nothing_for_s2 v hv).2.1 n y s).trans (opinionAtN_baseline v _ n y s)

/-- PALMER AS `method`: "all" IS S4. Every world, statement, year and depth. -/
theorem palmer_method_all_is_s4 (v : World) (hv : v ∈ worlds) (n y : Nat) (s : Statement) :
    Rules.all.opinionAtN v (Kw palmerMethod v) n y s = Rules.s4.opinionAtN v (Kw palmerMethod v) n y s :=
  ((Rules.all.s2_inert v (Kw palmerMethod v) (palmer_method_nothing_for_s2 v hv).1
      (palmer_method_nothing_for_s2 v hv).2.1 n y s).trans
    (s1_inert { Rules.all with refuteOnReidentify := false } v (Kw palmerMethod v) (nothing_for_s1_s3.1 v hv) n y s)).trans
    (Rules.s3_inert { Rules.all with refuteOnReidentify := false, replyAdds := false } v (Kw palmerMethod v)
      (palmer_method_nothing_for_s2 v hv).2.2 n y s)

/-- PALMER AS `method`, the two cases S2 loses. With every switch on, H05 reads program 11's numbers
(16/21, just short) and H13 reads as under S4 alone, with no verdict depending on the depth under any
of the six settings. Both would be PASS: S2 15 and 3, all 15 and 3. -/
theorem palmer_method_marks :
    oH05 (Ev.ofK palmerMethod Rules.all) =
        ([((16 / 21, 0), .unsupported), ((98 / 113, 0), .established)], [1 / 4, 1 / 4], [3 / 8, 3 / 8], [1 / 4, 1 / 4])
      ∧ oH13 (Ev.ofK palmerMethod Rules.all) =
        ([.unsupported, .established, .established, .established], [.contested, .unsupported, .refuted])
      ∧ six.map (fun p => (p.1, [1954, 1984, 2005].map fun y => p.2.flipsAt wCycle (Kw palmerMethod wCycle) y)) =
        six.map (fun p => (p.1, [[], [], []])) := by
  decide +kernel

/-- THE CIMETIDINE UNDERCUT AS `reidentify`, under S2 and under all. H15 and H16 as marked: the main
world's rivalry reads the same in 1984, 1990, 1994 and 2005. What does move: in the once-only variant
and in the Rollason variant 1990 reads established and refuted (curated: both unsupported), and the
main world reads established and refuted in 1988, the year of the first trial (curated: both
unsupported). The checker names the cause: the stored rivalry already counts the same trials against
the acid view, so this reading counts them three times (undercut, S2, rivalry). The numbers move in
every year from 1988: in 1994 the acid view keeps 2265/110231 (0.021), curated 60/1519 (0.039)
(`#eval`, not pinned). No mark moves. -/
theorem cimetidine_reidentify :
    ∀ r ∈ [Rules.s2, Rules.all],
      oH15 (Ev.ofK healReident r) = oH15 (Ev.of r) ∧ (oH16 (Ev.ofK healReident r)).1 = (oH16 (Ev.of r)).1
        ∧ (oH16v (Ev.ofK healReident r)).1 =
          [[("H. pylori", .refuted), ("acid/stress", .established)], [("H. pylori", .established),
          ("acid/stress", .refuted)], [("H. pylori", .established), ("acid/stress", .refuted)],
          [("H. pylori", .established), ("acid/stress", .refuted)], [("H. pylori", .established),
          ("acid/stress", .refuted)]]
        ∧ (oH16v (Ev.ofK healReident r)).2.1 =
          [[("H. pylori", .refuted), ("acid/stress", .established)], [("H. pylori", .established),
          ("acid/stress", .refuted)], [("H. pylori", .established), ("acid/stress", .refuted)],
          [("H. pylori", .established), ("acid/stress", .refuted)]]
        ∧ (oH16v (Ev.ofK healReident r)).2.2 = (oH16v (Ev.of r)).2.2
        ∧ r.rivalVerdictsAt w (Kw healReident w) 1988 rivalry =
          [("H. pylori", .established), ("acid/stress", .refuted)]
        ∧ kindNotes w (Kw healReident w) =
          ["palmer counts against bacteria through palmer>doenges, palmer>freedberg: once under S2, at its strongest",
           "attack H. pylori>cimetidine: H. pylori counts against its rival acid/stress under S2, and the rivalry does the same"] := by
  decide +kernel

/-- A PROBE OF THE RULE, not a doubtful kind: the answer to Palmer read as `reidentify`. "He used no
silver stain" is a method attack by the definition and both readers call it so. But it attacks a NULL
result, and "your method could not see it" then says the null was really something else.

* S2 alone: the answer also counts against Palmer's statement, (1/7, 3/7) from 1983. Each early
  report is back at 3/7, not 3/8; 1984 reads (3/4, 1/28), still unsupported.
* all: Palmer's net strength is 0 from 1983. Each early report is back at exactly 1/2 in 2005 and
  2014 (H08 asks for that) and 1984 is established at 4/5 (H05 asks for that).

H13 still depends on the depth in 1954 under S2 and under all, and H18 still loses weight in 1997. -/
theorem answer_reidentify :
    oH05 (Ev.ofK answerReident Rules.s2) =
        ([((3 / 4, 1 / 28), .unsupported), ((41 / 48, 1 / 48), .established)], [1 / 4, 1 / 4], [3 / 7, 3 / 7],
          [1 / 7, 1 / 7])
      ∧ oH05 (Ev.ofK answerReident Rules.all) =
        ([((4 / 5, 0), .established), ((22 / 25, 0), .established)], [1 / 4, 1 / 4], [1 / 2, 1 / 2], [0, 0])
      ∧ oH08 (Ev.ofK answerReident Rules.s2) =
        ([3 / 7, 3 / 7], [21 / 44, 21 / 44], [((1 / 2, 0), .unsupported)], [((1 / 7, 3 / 7), .unsupported)])
      ∧ oH08 (Ev.ofK answerReident Rules.all) =
        ([1 / 2, 1 / 2], [1 / 2, 1 / 2], [((1 / 2, 0), .unsupported)], [((1 / 7, 3 / 7), .unsupported)])
      ∧ [Rules.s2, Rules.all].map (fun r => r.flipsAt wCycle (Kw answerReident wCycle) 1954) =
        [[("bacteria", .unsupported, .contested)],
         [("bacteria", .unsupported, .contested), ("palmer", .unsupported, .contested)]]
      ∧ [Rules.s2, Rules.all].map (fun r => ((oH18 (Ev.ofK answerReident r)).1.map (·.2.2))) =
        [[[3 / 7, 3 / 7], [10 / 29, 10 / 29], [10 / 29, 10 / 29]], [[1 / 2, 1 / 2], [1 / 4, 1 / 4], [1 / 4, 1 / 4]]] := by
  decide +kernel

/-- H13 under S2, 1954, six more rounds (the first reader ran two of them by `#eval`): contested at
every round from 11 to 16. With `H13_s2_by_round`: from round 5 on, the default depth 6 is the only
round that reads unsupported. -/
theorem H13_s2_later_rounds :
    (List.range' 11 6).map (fun n => (Rules.s2.opinionAtN wCycle (K wCycle) n 1954 bacteria).verdict) =
        List.replicate 6 .contested
      ∧ (Rules.s2.opinionAtN wCycle (K wCycle) 5 1954 bacteria).verdict = .contested := by
  decide +kernel

end BioLean.Stress.Attack2.Hpylori
