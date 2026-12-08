import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Chemiosmosis09

/-!
# Program 11b case study `chemiosmosis09`: program 11's worlds under four rule switches

Data: `data/stress/11b/chemiosmosis09/` (`attack_kinds.tsv`, `predicted.tsv`, `grid.tsv`,
`end_year_rows.tsv`, `dropped.tsv`, written by `scripts/stress/attack2_chemiosmosis09.py`). The
rules are `BioLean/Proto/AttackRules.lean`. Nothing in it, in `BioLean/Proto/Attack.lean`, in the
program 11 case file or in the core is changed here. The statements, attacks, worlds and years are
program 11's, imported as they stand. The only new input is a kind for each attack (section 1),
written down in `attack_kinds.tsv` before anything below was run.

**The four switches on this study.**

* S1 (a reply adds) and S3 (a notice is `definitional`) do nothing here, in any world, year or
  statement: no attack is aimed at an attack, and no attack is a retraction. Proved, not sampled
  (`s1_changes_nothing`, `s3_changes_nothing`). So only two switches act: S2 and S4.
* S2 (a re-identification or failed replication also counts against the claim) is the one that
  moves verdicts. With the six verified attacks, Slater's own evidence goes from `established`
  (0.834, no disbelief) to `contested` (0.502 / 0.398) in 1974, and chemiosmosis under the rivalry
  goes from `contested` to `unsupported` in 1978 (0.774 / 0.181) and to `established` in 1977 only
  (0.806, by 0.006). Slater is still not refuted in any year (`S_never_refuted_s2`): 1978 reads
  0.371 / 0.561, `contested`.
* S4 (strength = belief minus disbelief) acts on one attacker, the disputed lipoic acid statement
  (one paper each way): its strength goes from 1/3 to 0, so Griffiths 1976 keeps all its weight
  where the case asks for some loss. No verdict moves in the main worlds. In the cycle world it
  adds a verdict that changes with one more round (`cycle_s4_flip`).

**Marks, 19 cases** (PASS, FAIL, SILENT, INEXPRESSIBLE; the `correct` column is program 11's,
unchanged): baseline 8, 9, 1, 1, which is program 11. S1 and S3 the same. S2 9, 7, 2, 1. S4
7, 10, 1, 1. All on 8, 8, 2, 1.

**What S2 gains and loses.** Gained: C9-07 (Slater no longer `established` on his own evidence),
C9-12 (chemiosmosis `established` in 1977), C9-16 (the double entry is seen and reported); C9-03
and C9-13 go from a wrong verdict to no verdict. Lost: C9-06 (the 1964 papers again count against
the hypothesis as a whole, which that case says they should not) and C9-17 (two verdicts now hang
on single attacks: `loo_s2`). C9-12 hangs on one kind that was hard to call: with the glutathione
attack read as `method`, chemiosmosis is `unsupported` in 1977 (`gs_as_method`). It also hangs on
the E. coli paper of the phosphohistidine attacker counting against Slater (`ph_one_paper_s2`).

**What no switch reaches.** Griffiths and Chaplain 1962, Pinchot 1960 and 1962 and the 1962
review have no verified attacking paper. Those four items alone read `established` for Slater
(9/11, `residue_alone`). No rule about attacks can touch them.

**The S2 guard works.** In program 11's double-entry world (`wDouble`, the 1964 papers both
refuting items of Slater and the attacker's evidence) S2 adds nothing for them and `kindNotes`
says so. Under S2 the single-entry world and the double-entry world give the same numbers, to the
fraction (`s2_single_is_double`): where the paper is filed no longer matters for this pair.

Headline numbers and every changed verdict are theorems closed by `decide +kernel`. Sweeps over
every year are `#guard`s, which the interpreter evaluates, as in program 11. No `sorry`, no axiom.
Decimals in comments are truncated to three places.

**Checked again 2026-11-19.** The file as written on 2026-11-14 was compiled from source with
`lake env lean`: exit 0, no error, no warning, 6 min 10 s. Every number in `grid.tsv` that had no
pin was evaluated again and agrees. Every attacking and attacked paper was looked up again on
Europe PMC (PMID, year, authors, title); the abstracts of Massey 1971 and Bäuerlein 1972, which
Europe PMC does not hold, were read again on CORE by DOI and match the quotes word for word. No
kind, prediction or mark was changed. Added, and marked "2026-11-19" where they stand:

* the third hard-to-call kind now has its variant too (`la_as_nonreplication`; until the second
  review below this was `la_as_method`, with the two readings the other way round): the two
  readings of Singh and Bragg 1978 give the same verdict on either rival, in any year, under any of
  the six settings, in the verified world;
* the verdicts in the two wider worlds (unverified material) as a theorem (`wider_worlds`), and
  the decimals `grid.tsv` quotes for them as `#guard`s;
* the two end-year numbers that program 11 quoted from program 09 or held only as a `#guard`
  (`end_year_other_rows`): the second typed retirement in 1974, and the exit with the six memory
  items dropped;
* what S2 counts against Slater, in evidence counts, beside what the attacked reports ever gave
  for him (`s2_counts`).

**Second reader, 2026-11-19.** Each kind was derived again from the attacking paper (Europe PMC
record; abstract where one exists; Massey 1971 and Bäuerlein 1972 on CORE by DOI). One kind was
changed and everything was run again:

* `la>griffiths76` is now `method` (undercut only), not `nonreplication`. Singh and Bragg 1978 is
  a failed replication of the E. coli report (Partis 1977), not of Griffiths 1976, and its direction
  is read from a title. No mark and no verdict in the verified world changes, in any year, under
  any setting (`la_as_nonreplication`). The S2 numbers from 1978 move in the third decimal (1978:
  chemiosmosis 0.774 / 0.181, was 0.777 / 0.178; Slater 0.371 / 0.561, was 0.359 / 0.575). In the
  widest world (unverified material, no mark) "Slater refuted from 1990" under S2 is gone: it
  rested on this kind (`#guard`s in sections 7 and 8).
* Added `ph_one_paper_s2`: with the phosphohistidine attacker cut to its one mitochondrial paper
  (program 11's `wPH1`), S2 no longer gives `established` in 1977 (0.792). Program 11 proved that
  cut moves no verdict in the baseline; under S2 it moves three years.
* Added `s2_no_double_count`: no paper of an attacking statement is an item of Slater's statement
  or of chemiosmosis in the worlds that carry the marks, so no S2 gain counts a paper twice.
* The other kinds stand. The glutathione attack stays `reidentify` and stays doubtful.
-/

namespace BioLean.Stress.Attack2.Chemiosmosis09
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules Derivation
open BioLean.Stress.Attack.Chemiosmosis09
open BioLean.Stress.ChemiosmosisReal (Enc vs)
open BioLean.Proto.ChemiosmosisReal (supRiv ernsterDates supersede phosphoBoth)

/-! ## 1. The kinds (the pre-registration: `attack_kinds.tsv`)

One kind per attack on an item; `Kinds.fill` adds `contradiction` for the attacks on a whole
statement. There is no reply and no retraction in this study. Three kinds were hard to call (the
glutathione attack, the lipoic acid attack, the Nobel sentence), and each has its other reading as
a named variant below, never used for a mark. -/

/-- The six verified attacks. The phosphohistidine pair, the glutathione impurity and the
adenylate kinase reaction say the result was really something else. Van der Bend 1985 says the test
cannot tell the two models apart: `method`.

Singh and Bragg 1978 is `method`, the undercut-only kind (changed at review, 2026-11-19; it was
`nonreplication`). The 11b kind `nonreplication` is a DIRECT failed replication. This paper is on
E. coli; what it fails to reproduce is Partis 1977, which is not an item of Slater's record (it is
a refuting item of the attacker). Griffiths 1976 is a bovine heart preparation, and program 11's
record says the 1978 paper "bears on the 'role for lipoic acid', not on that preparation". Its
direction is read from a title; no abstract exists on Europe PMC or CORE. The first reading is the
variant `itemsStrictLAnr` (section 8). -/
def itemsStrict : Kinds :=
  [("ph>boyer62", .reidentify), ("ph>peter63", .reidentify), ("gs>painter70", .reidentify),
   ("ak>painter70", .reidentify), ("la>griffiths76", .method), ("vb>hitchens82", .method)]

/-- With the attacks whose direction is unverified: Adolfsen 1972 on Pinchot (a re-identification,
if the machine summary is right), and the borderline attack on Maloff 1978. -/
def itemsAll : Kinds :=
  itemsStrict ++ [("ex>pinchot60", .reidentify), ("ex>pinchot62", .reidentify), ("mg>maloff78", .method)]

/-- The Nobel sentence, with the given kind for each of its seven aims. -/
def nobelAs (k : BioLean.Proto.AttackRules.Kind) : Kinds := reports.map fun p => (s!"nobel>{p}", k)

/-- With the Nobel sentence. "No evidence could be obtained" is none of the six kinds; it is
entered as the undercut-only default, `method`. -/
def itemsBlanket : Kinds := itemsAll ++ nobelAs .method

def ksStrict : Kinds := Kinds.fill wStrict itemsStrict
def ksAll : Kinds := Kinds.fill wAll itemsAll
def ksBlanket : Kinds := Kinds.fill wBlanket itemsBlanket

/-- VARIANT, hard to call: the glutathione attack read as `method` (it re-identifies the catalyst,
not the phosphorylation). -/
def itemsStrictGSm : Kinds :=
  itemsStrict.map fun p => if p.1 == "gs>painter70" then (p.1, .method) else p

/-- VARIANT, hard to call: the Nobel sentence read as a failed replication of each report. -/
def itemsBlanketNR : Kinds := itemsAll ++ nobelAs .nonreplication

/-- VARIANT, hard to call: Singh and Bragg 1978 read as `nonreplication`, the kind first entered
(2026-11-14). It is a failed replication of the E. coli report (Partis 1977), not of Griffiths 1976
(bovine heart), so the kind used for the marks is `method` (changed at review, 2026-11-19). -/
def itemsStrictLAnr : Kinds :=
  itemsStrict.map fun p => if p.1 == "la>griffiths76" then (p.1, .nonreplication) else p

/-- The same variant in the two wider worlds, where the attacker holds two more papers. -/
def itemsAllLAnr : Kinds :=
  itemsAll.map fun p => if p.1 == "la>griffiths76" then (p.1, .nonreplication) else p

/-- Every attack has a kind that fits its aim, in the three main worlds and in the worlds built on
them. (`World.problems` on the cycle world costs the kernel about a minute: `#guard` below.) -/
theorem clean :
    checks wStrict ksStrict = [] ∧ checks wAll ksAll = [] ∧ checks wBlanket ksBlanket = []
      ∧ kindProblems wDouble (Kinds.fill wDouble itemsStrict) = []
      ∧ kindProblems wCycle (Kinds.fill wCycle itemsStrict) = []
      ∧ kindProblems (withC wStrict) (Kinds.fill (withC wStrict) itemsStrict) = []
      ∧ kindProblems wStrictN (Kinds.fill wStrictN itemsStrict) = []
      ∧ kindProblems wBlanketN (Kinds.fill wBlanketN itemsBlanket) = []
      ∧ kindProblems wBlanketL (Kinds.fill wBlanketL itemsBlanket) = []
      ∧ kindProblems wStrict (Kinds.fill wStrict itemsStrictGSm) = []
      ∧ kindProblems wBlanket (Kinds.fill wBlanket itemsBlanketNR) = [] := by decide +kernel

#guard (checks wCycle (Kinds.fill wCycle itemsStrict)).isEmpty
#guard (checks wDouble (Kinds.fill wDouble itemsStrict)).isEmpty

/-- What the kind checker has to say. STRICT: the phosphohistidine attacker hits two reports and
counts once. ALL and BLANKET: the same for the Pinchot attacker. No rival counts twice. -/
theorem notes :
    kindNotes wStrict ksStrict =
        ["phosphohistidine belongs to succinate thiokinase counts against chemical intermediate through ph>boyer62, ph>peter63: once under S2, at its strongest"]
      ∧ kindNotes wAll ksAll =
        ["phosphohistidine belongs to succinate thiokinase counts against chemical intermediate through ph>boyer62, ph>peter63: once under S2, at its strongest",
         "Pinchot's reaction is an ADP-Pi exchange counts against chemical intermediate through ex>pinchot60, ex>pinchot62: once under S2, at its strongest"]
      ∧ kindNotes wBlanket ksBlanket = kindNotes wAll ksAll := by decide +kernel

/-! ## 2. Reading helpers -/

/-- The six settings the task asks for, in this order. -/
def six : List Rules := [.baseline, .s1, .s2, .s3, .s4, .all]

/-- One value per setting: baseline, S1, S2, S3, S4, all on. -/
def by6 {α : Type} (f : Rules → α) : List α := six.map f

/-- Belief and disbelief of the two rivals in `y`, chemiosmosis first: attacks, then the rivalry
read once. Program 11's `rivalNums` with the rules. -/
def rNums (r : Rules) (w : World) (ks : Kinds) (rv : Rivalry) (y : Nat) : List (ℚ × ℚ) :=
  (r.rivalOpinionsAt w ks y rv).map fun p => (p.2.belief, p.2.disbelief)

/-- The verdicts of the two rivals in `y`, chemiosmosis first. -/
def rVerdicts (r : Rules) (w : World) (ks : Kinds) (rv : Rivalry) (y : Nat) : List Verdict :=
  (r.rivalOpinionsAt w ks y rv).map (·.2.verdict)

/-- PMID and effective weight of each published item of `s` in `y`. -/
def weights (r : Rules) (w : World) (ks : Kinds) (y : Nat) (s : Statement) : List (Nat × ℚ) :=
  (r.itemTable w ks y s).map fun x => (x.1, x.2.2.1)

/-- The attacks which, left out alone, change a rival's verdict in `y`. Program 11's `flips`. -/
def flipsR (r : Rules) (w : World) (ks : Kinds) (rv : Rivalry) (y : Nat) : List String :=
  (w.attacks.filter fun a => rVerdicts r (without w a.id) ks rv y != rVerdicts r w ks rv y).map (·.id)

def cellR (r : Rules) (w : World) (ks : Kinds) (rv : Rivalry) (y : Nat) : List String :=
  (r.rivalOpinionsAt w ks y rv).map (cellOf ·.2)

/-- One line per year: each rival on its own evidence, then under the rivalry. -/
def tableR (r : Rules) (w : World) (ks : Kinds) (rv : Rivalry) (ys : List Nat) : String :=
  "\n".intercalate (ys.map fun y =>
    s!"{y}  own: {rv.rivals.map fun s => cellOf (r.opinionAt w ks y s)}  under the rivalry: {cellR r w ks rv y}")

/-! ## 3. The baseline is program 11, for every world, year and statement

`opinionAt_baseline` is general. So are the three readings the cases use. Each of program 11's
`observed_attack` numbers therefore holds for `Rules.baseline` as it stands; section 4 restates
one per case. -/

theorem rNums_baseline (w : World) (ks : Kinds) (rv : Rivalry) :
    rNums .baseline w ks rv = rivalNums w rv := by
  funext y
  simp only [rNums, rivalNums, Rules.rivalOpinionsAt, World.rivalOpinionsAt, opinionAt_baseline]

theorem rVerdicts_baseline (w : World) (ks : Kinds) (rv : Rivalry) :
    rVerdicts .baseline w ks rv = rivalVerdicts w rv := by
  funext y
  simp only [rVerdicts, rivalVerdicts, Rules.rivalOpinionsAt, World.rivalOpinionsAt, opinionAt_baseline]

theorem itemTable_baseline (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.itemTable w ks y s = w.itemTable y s := by
  simp only [Rules.itemTable, World.itemTable, state_baseline]

theorem strengths_baseline (w : World) (ks : Kinds) (y : Nat) :
    Rules.baseline.strengths w ks y = w.strengths y := by
  simp only [Rules.strengths, World.strengths, state_baseline]

theorem numsAt_baseline (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.numsAt w ks y s = w.numsAt y s := by
  simp only [Rules.numsAt, World.numsAt, opinionAt_baseline]

theorem verdictAt_baseline (w : World) (ks : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.verdictAt w ks y s = w.verdictAt y s := by
  simp only [Rules.verdictAt, World.verdictAt, opinionAt_baseline]

theorem flipsR_baseline (w : World) (ks : Kinds) (rv : Rivalry) (y : Nat) :
    flipsR .baseline w ks rv y = flips w rv y := by
  simp only [flipsR, flips, rVerdicts_baseline]

/-! ## 4. The baseline reproduces program 11's `observed_attack`, case by case

Each line is program 11's own theorem, read through section 3. Nothing is recomputed. -/

/-- C9-01. With no attacks every setting is program 09: the rivalry over `Statement.opinionAt`. -/
theorem C9_01 (r : Rules) (ks : Kinds) : rNums r w0 ks rivalry0 = rivalNums w0 rivalry0 := by
  funext y
  simp only [rNums, rivalNums, Rules.rivalOpinionsAt, World.rivalOpinionsAt,
    r.opinionAt_of_no_attacks w0 ks y _ rfl, World.opinionAt_of_no_attacks w0 y _ rfl]

/-- C9-02, C9-03, C9-04, C9-06: the rivalry in 1965, 1974 and 1978. -/
theorem baseline_C9_02_03_04_06 :
    [1965, 1974, 1978].map (rNums .baseline wStrict ksStrict rivalry) =
      [[(30 / 89, 49 / 89), (49 / 89, 30 / 89)], [(910 / 1473, 493 / 1473), (1059 / 2179, 910 / 2179)],
       [(1225 / 1893, 598 / 1893), (1552 / 3057, 1225 / 3057)]] := by
  rw [rNums_baseline]; exact key_numbers.2

/-- C9-03, C9-04: the verdicts by year, and the two wider worlds in 1978. -/
theorem baseline_C9_03_04 :
    changes (years.map fun y => (y, rVerdicts .baseline wStrict ksStrict rivalry y)) =
        [(1961, [.unsupported, .unsupported]), (1962, [.refuted, .established]),
         (1964, [.unsupported, .unsupported]), (1965, [.contested, .contested]),
         (1966, [.contested, .unsupported]), (1967, [.contested, .contested])]
      ∧ rNums .baseline wAll ksAll rivalry 1978 = [(1225 / 1788, 493 / 1788), (1132 / 2637, 1225 / 2637)]
      ∧ rNums .baseline wBlanket ksBlanket rivalry 1978 =
        [(2256345 / 3012364, 627085 / 3012364), (961132 / 3733213, 2256345 / 3733213)] := by
  simp only [rVerdicts_baseline, rNums_baseline]
  exact ⟨timeline_strict, key_numbers_1978⟩

/-- C9-05, C9-08, C9-09, C9-10, C9-11: the weight of each report, and the strengths. -/
theorem baseline_C9_05_08_09_10_11 :
    Rules.baseline.itemTable wStrict ksStrict 1978 S =
        [(13111237, 0, 0, []), (16590695, 1 / 2, 1 / 2, []), (13943645, 1 / 2, 1 / 2, []),
         (13901866, 1 / 2, 1 / 2, []), (14014715, 1 / 2, 1 / 6, ["ph>boyer62"]), (14463786, 3 / 5, 3 / 5, []),
         (13942705, 1 / 2, 1 / 6, ["ph>peter63"]), (5507209, 1 / 2, 1 / 8, ["gs>painter70", "ak>painter70"]),
         (138419, 1 / 2, 1 / 3, ["la>griffiths76"])]
      ∧ Rules.baseline.strengths wStrict ksStrict 1977 =
        [("ph>boyer62", 2 / 3), ("ph>peter63", 2 / 3), ("gs>painter70", 1 / 2), ("ak>painter70", 1 / 2),
         ("la>griffiths76", 0), ("vb>hitchens82", 0)] := by
  rw [itemTable_baseline, strengths_baseline]
  exact ⟨S_items_strict_1978, strengths_by_year.1⟩

/-- C9-07: Slater on his own evidence in 1974. -/
theorem baseline_C9_07 :
    (Rules.baseline.numsAt wStrict ksStrict 1974 S, Rules.baseline.verdictAt wStrict ksStrict 1974 S)
        = ((353 / 423, 0), .established)
      ∧ (Rules.baseline.numsAt wAll ksAll 1974 S, Rules.baseline.verdictAt wAll ksAll 1974 S)
        = ((779 / 989, 0), .unsupported) := by
  simp only [numsAt_baseline, verdictAt_baseline]
  exact S_own_1974.2

/-- C9-12, C9-13: 1977, and chemiosmosis's own evidence in 1990 with the borderline attack. -/
theorem baseline_C9_12_13 :
    rNums .baseline wStrict ksStrict rivalry 1977 = [(1225 / 1858, 563 / 1858), (1269 / 2704, 1225 / 2704)]
      ∧ rNums .baseline wAll ksAll rivalry 1977 = [(3675 / 5189, 1304 / 5189), (884 / 2319, 1225 / 2319)]
      ∧ Rules.baseline.numsAt wAll ksAll 1990 C = (21 / 25, 14 / 125) := by
  simp only [rNums_baseline, numsAt_baseline]
  exact ⟨key_numbers_1977.2.2.1, key_numbers_1977.2.2.2, C_above_own_1990.1⟩

/-- C9-14: van der Bend 1985 as an undercut. -/
theorem baseline_C9_14 :
    ((Rules.baseline.itemTable wStrict ksStrict 1985 W).filter fun r => r.1 == 6293600 || r.1 == 6870853) =
        [(6293600, 1 / 2, 1 / 4, ["vb>hitchens82"]), (6870853, 1 / 2, 1 / 2, [])]
      ∧ Rules.baseline.numsAt wStrict ksStrict 1985 W = (8 / 23, 9 / 23) := by
  rw [itemTable_baseline, numsAt_baseline]
  exact ⟨vdb_items, vdb_W_1985.2.1⟩

/-- C9-15: the cycle at rounds 8 and 9. -/
theorem baseline_C9_15 (ks : Kinds) :
    [1974, 1977, 1978].map (fun y => [8, 9].map fun n =>
        ((Rules.baseline.opinionAtN wCycle ks n y C).verdict, (Rules.baseline.opinionAtN wCycle ks n y S).verdict)) =
      [[(.unsupported, .contested), (.unsupported, .contested)],
       [(.established, .contested), (.established, .contested)],
       [(.unsupported, .contested), (.unsupported, .contested)]] := by
  simp only [opinionAtN_baseline]
  exact cycle_changes_verdict.2

/-- C9-16: the double entry. C9-17: no single attack decides in 1978. -/
theorem baseline_C9_16_17 (ks : Kinds) :
    rNums .baseline wDouble ks rivalry0 1978 = [(3675 / 4903, 1018 / 4903), (1552 / 3617, 1785 / 3617)]
      ∧ flipsR .baseline wStrict ks rivalry 1978 = [] := by
  rw [rNums_baseline, flipsR_baseline]
  exact ⟨double_count_unreported.2.2, no_attack_decides⟩

/-- C9-18: without the memory items. C9-19: the review carries Slater. -/
theorem baseline_C9_18_19 (ks : Kinds) :
    [1977, 1978].map (rVerdicts .baseline wStrictN ks rivalryN) =
        [[.unsupported, .unsupported], [.unsupported, .contested]]
      ∧ rVerdicts .baseline wBlanketN ks rivalryN 1978 = [.established, .refuted]
      ∧ Rules.baseline.numsAt wBlanket ks 1978 S = (240283 / 369217, 0)
      ∧ rVerdicts .baseline wBlanketL ks rivalryL 1978 = [.established, .unsupported] := by
  simp only [rVerdicts_baseline, numsAt_baseline]
  exact ⟨without_memory_items.2.2.2.1, without_memory_items.2.2.2.2.2, review_carries_S.1, review_carries_S.2.2.2⟩

/-! ## 5. S1 and S3 do nothing in this study

Not a sample: for every setting of the other switches, every year, depth and statement. -/

/-- Is the aim at an attack? -/
def isReply : Aim → Bool
  | .attack _ => true
  | _ => false

/-- No attack of the world is aimed at an attack. -/
def noReplies (w : World) : Bool := w.attacks.all fun a => !isReply a.target

/-- S1 IS INERT in a world with no reply: same opinions, every statement, year and depth, whatever
the other three switches say. (`AttackRules.lean` has this for S2 and S3, not for S1.) -/
theorem s1_inert (r : Rules) (w : World) (ks : Kinds) (h : noReplies w = true) (n y : Nat) (s : Statement) :
    ({ r with replyAdds := true } : Rules).opinionAtN w ks n y s
      = ({ r with replyAdds := false } : Rules).opinionAtN w ks n y s := by
  have hl : ∀ (st : State), (∀ p ∈ st, p.1 ∈ w.attacks) → ∀ a, linkAttackers st a = [] := by
    intro st hst a
    unfold linkAttackers
    rw [List.filter_eq_nil_iff]
    intro p hp
    have h1 := List.all_eq_true.1 h p.1 (hst p hp)
    cases ht : p.1.target <;> simp_all [Aim.hitsId, isReply]
  have hst : ∀ n, ({ r with replyAdds := true } : Rules).state w ks y n
      = ({ r with replyAdds := false } : Rules).state w ks y n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      show w.attacks.map (fun a => (a, ({ r with replyAdds := true } : Rules).attackOpinion ks
          (({ r with replyAdds := true } : Rules).state w ks y n) y a))
        = w.attacks.map (fun a => (a, ({ r with replyAdds := false } : Rules).attackOpinion ks
          (({ r with replyAdds := false } : Rules).state w ks y n) y a))
      rw [ih]
      apply List.map_congr_left
      intro a _
      have e := hl (({ r with replyAdds := false } : Rules).state w ks y n)
        (fun p hp => (Rules.mem_state _ hp).1) a
      simp only [Rules.attackOpinion, e, List.foldl_nil, List.map_nil, weaken_nil]
      rfl
  unfold Rules.opinionAtN
  rw [hst]
  rfl

/-- Every world of the study, with its kind table. -/
def worlds : List (World × Kinds) :=
  [(w0, []), (wStrict, ksStrict), (wAll, ksAll), (wBlanket, ksBlanket),
   (wCycle, Kinds.fill wCycle itemsStrict), (wDouble, Kinds.fill wDouble itemsStrict),
   (withC wStrict, Kinds.fill (withC wStrict) itemsStrict), (withS wStrict, Kinds.fill (withS wStrict) itemsStrict),
   (wStrictN, Kinds.fill wStrictN itemsStrict), (wAllN, Kinds.fill wAllN itemsAll),
   (wBlanketN, Kinds.fill wBlanketN itemsBlanket), (wBlanketL, Kinds.fill wBlanketL itemsBlanket),
   (wNobelContra, Kinds.fill wNobelContra itemsStrict), (wPH1, Kinds.fill wPH1 itemsStrict),
   (wVB2, Kinds.fill wVB2 (itemsStrict ++ [("vb>hitchens83", .method)])),
   (wStrict, Kinds.fill wStrict itemsStrictGSm), (wBlanket, Kinds.fill wBlanket itemsBlanketNR),
   (wStrict, Kinds.fill wStrict itemsStrictLAnr), (wAll, Kinds.fill wAll itemsAllLAnr),
   (wBlanket, Kinds.fill wBlanket (itemsAllLAnr ++ nobelAs .method))]

/-- No world of the study holds a reply, and none holds a retraction. -/
theorem no_reply_no_retraction :
    (worlds.all fun p => noReplies p.1) = true
      ∧ (worlds.all fun p => p.1.attacks.all fun a => !isRetractionAttack p.2 a) = true := by
  decide +kernel

/-- S1 CHANGES NOTHING HERE: in every world of the study, for every setting of the other switches,
every year, depth and statement. So "S1 only" is the baseline and "all on" is S2 with S4. -/
theorem s1_changes_nothing (r : Rules) (n y : Nat) (s : Statement) :
    ∀ p ∈ worlds, ({ r with replyAdds := true } : Rules).opinionAtN p.1 p.2 n y s
      = ({ r with replyAdds := false } : Rules).opinionAtN p.1 p.2 n y s := fun p hp =>
  s1_inert r p.1 p.2 (List.all_eq_true.1 no_reply_no_retraction.1 p hp) n y s

/-- S3 CHANGES NOTHING HERE, likewise (`Rules.s3_inert`). -/
theorem s3_changes_nothing (r : Rules) (n y : Nat) (s : Statement) :
    ∀ p ∈ worlds, ({ r with noticeDefinitional := true } : Rules).opinionAtN p.1 p.2 n y s
      = ({ r with noticeDefinitional := false } : Rules).opinionAtN p.1 p.2 n y s := fun p hp =>
  r.s3_inert p.1 p.2 (fun a ha => by
    have h := List.all_eq_true.1 (List.all_eq_true.1 no_reply_no_retraction.2 p hp) a ha
    simpa using h) n y s

/-! ## 6. The grid: every case under the six settings

Each list is in the order baseline, S1, S2, S3, S4, all on. The world is STRICT (the six verified
attacks) unless a line says otherwise: program 11's marks follow the strictest world. -/

/-- C9-02, 1965. Chemiosmosis is `contested` under every setting. With S2 its belief is 0.532, up
from 0.337: the phosphohistidine attacker now counts against Slater, as the two papers did as
refuting items. -/
theorem C9_02 :
    by6 (fun r => rNums r wStrict ksStrict rivalry 1965) =
        [[(30 / 89, 49 / 89), (49 / 89, 30 / 89)], [(30 / 89, 49 / 89), (49 / 89, 30 / 89)],
         [(90 / 169, 49 / 169), (49 / 109, 50 / 109)], [(30 / 89, 49 / 89), (49 / 89, 30 / 89)],
         [(30 / 89, 49 / 89), (49 / 89, 30 / 89)], [(90 / 169, 49 / 169), (49 / 109, 50 / 109)]]
      ∧ by6 (fun r => rVerdicts r wStrict ksStrict rivalry 1965) =
        List.replicate 6 [.contested, .contested] := by decide +kernel

/-- C9-03 and C9-04, 1978. Baseline: chemiosmosis 0.647 / 0.315 and Slater 0.507 / 0.400, both
`contested`. S2: chemiosmosis 0.774 / 0.181, `unsupported`, and Slater 0.371 / 0.561, `contested`.
S4: 0.635 / 0.328 and 0.529 / 0.383, both `contested`. All on: 0.770 / 0.185 `unsupported` and
0.391 / 0.543 `contested`. Chemiosmosis is not `established` and Slater is not `refuted` under any
setting. -/
theorem C9_03_04 :
    by6 (fun r => rNums r wStrict ksStrict rivalry 1978) =
        [[(1225 / 1893, 598 / 1893), (1552 / 3057, 1225 / 3057)],
         [(1225 / 1893, 598 / 1893), (1552 / 3057, 1225 / 3057)],
         [(6125 / 7913, 1438 / 7913), (1552 / 4177, 2345 / 4177)],
         [(1225 / 1893, 598 / 1893), (1552 / 3057, 1225 / 3057)],
         [(1225 / 1928, 633 / 1928), (1692 / 3197, 1225 / 3197)],
         [(6125 / 7948, 1473 / 7948), (564 / 1439, 2345 / 4317)]]
      ∧ by6 (fun r => rVerdicts r wStrict ksStrict rivalry 1978) =
        [[.contested, .contested], [.contested, .contested], [.unsupported, .contested],
         [.contested, .contested], [.contested, .contested], [.unsupported, .contested]] := by
  decide +kernel

/-- C9-05, C9-08, C9-09, C9-10, C9-11: the effective weight of each report of an intermediate in
1978. No switch changes an undercut by an undisputed attacker: the phosphohistidine pair 1/6,
Painter and Hunter 1/8, the three un-attacked reports 1/2. S4 (and all on) puts Griffiths 1976
back to 1/2: its attacker has one paper each way, and 1/3 minus 1/3 is 0. -/
theorem C9_05_08_09_10_11 :
    by6 (fun r => weights r wStrict ksStrict 1978 S) =
      (let base : List (Nat × ℚ) :=
          [(13111237, 0), (16590695, 1 / 2), (13943645, 1 / 2), (13901866, 1 / 2), (14014715, 1 / 6),
           (14463786, 3 / 5), (13942705, 1 / 6), (5507209, 1 / 8), (138419, 1 / 3)]
       let s4 : List (Nat × ℚ) :=
          [(13111237, 0), (16590695, 1 / 2), (13943645, 1 / 2), (13901866, 1 / 2), (14014715, 1 / 6),
           (14463786, 3 / 5), (13942705, 1 / 6), (5507209, 1 / 8), (138419, 1 / 2)]
       [base, base, base, base, s4, s4]) := by decide +kernel

/-- C9-05 and C9-08, timing: Boyer 1962 in 1963 and 1964, Painter and Hunter 1970 in 1970, 1971 and
1972. The same under every setting. C9-09: the strength of the lipoic acid attack in 1977, 1978. -/
theorem C9_05_08_09_timing :
    by6 (fun r => [1963, 1964].map fun y => ((weights r wStrict ksStrict y S).filter (·.1 == 14014715)).map (·.2)) =
        List.replicate 6 [[1 / 2], [1 / 6]]
      ∧ by6 (fun r => [1970, 1971, 1972].map fun y =>
          ((weights r wStrict ksStrict y S).filter (·.1 == 5507209)).map (·.2)) =
        List.replicate 6 [[1 / 2], [1 / 4], [1 / 8]]
      ∧ by6 (fun r => [1977, 1978].map fun y => (r.strengths wStrict ksStrict y).lookup "la>griffiths76") =
        [[some 0, some (1 / 3)], [some 0, some (1 / 3)], [some 0, some (1 / 3)], [some 0, some (1 / 3)],
         [some 0, some 0], [some 0, some 0]] := by decide +kernel

/-- C9-06 and C9-07: Slater on his own evidence, attacks counted, in 1964 and 1974. Baseline, S1,
S3, S4: no disbelief in either year, and `established` in 1974 (0.834). S2 and all on: the
re-identifications count against him, 0.620 / 0.253 in 1964 and 0.502 / 0.398 in 1974,
`contested`. That is C9-07 put right and C9-06 put wrong by the same step. -/
theorem C9_06_07 :
    by6 (fun r => r.numsAt wStrict ksStrict 1964 S) =
        [(49 / 59, 0), (49 / 59, 0), (49 / 79, 20 / 79), (49 / 59, 0), (49 / 59, 0), (49 / 79, 20 / 79)]
      ∧ by6 (fun r => (r.numsAt wStrict ksStrict 1974 S, r.verdictAt wStrict ksStrict 1974 S)) =
        [((353 / 423, 0), .established), ((353 / 423, 0), .established), ((353 / 703, 280 / 703), .contested),
         ((353 / 423, 0), .established), ((353 / 423, 0), .established),
         ((353 / 703, 280 / 703), .contested)] := by decide +kernel

/-- The two wider worlds, which hold unverified material and carry no mark (added 2026-11-19). ALL
in 1978: chemiosmosis `unsupported` with S2, as in STRICT. BLANKET in 1978: chemiosmosis
`established` and Slater `unsupported` with S2 and with all on; `unsupported` and `contested`
without. ALL in 1977: chemiosmosis `established` with S2, as in STRICT. -/
theorem wider_worlds :
    by6 (fun r => rVerdicts r wAll ksAll rivalry 1978) =
        [[.contested, .contested], [.contested, .contested], [.unsupported, .contested],
         [.contested, .contested], [.contested, .contested], [.unsupported, .contested]]
      ∧ by6 (fun r => rVerdicts r wBlanket ksBlanket rivalry 1978) =
        [[.unsupported, .contested], [.unsupported, .contested], [.established, .unsupported],
         [.unsupported, .contested], [.unsupported, .contested], [.established, .unsupported]]
      ∧ by6 (fun r => rVerdicts r wAll ksAll rivalry 1977) =
        [[.contested, .contested], [.contested, .contested], [.established, .contested],
         [.contested, .contested], [.contested, .contested], [.established, .contested]] := by decide +kernel

-- The decimals `grid.tsv` quotes for the wider worlds (baseline, S2, S4, all on), by the interpreter.
#guard [Rules.baseline, .s2, .s4, .all].map (fun r => cellR r wAll ksAll rivalry 1978) =
  [["0.685/0.275 contested", "0.429/0.464 contested"], ["0.789/0.165 unsupported", "0.280/0.650 contested"],
   ["0.678/0.283 contested", "0.444/0.451 contested"], ["0.787/0.167 unsupported", "0.293/0.638 contested"]]
#guard [Rules.baseline, .s2, .s4, .all].map (fun r => cellR r wBlanket ksBlanket rivalry 1978) =
  [["0.749/0.208 unsupported", "0.257/0.604 contested"], ["0.802/0.151 established", "0.152/0.766 unsupported"],
   ["0.748/0.209 unsupported", "0.260/0.602 contested"], ["0.802/0.151 established", "0.154/0.764 unsupported"]]
#guard [Rules.baseline, .s2, .s4, .all].map (fun r => (cellR r wAll ksAll rivalry 1977)[0]?) =
  [some "0.708/0.251 contested", some "0.825/0.127 established", some "0.694/0.266 contested",
   some "0.822/0.130 established"]
#guard [Rules.baseline, .s2, .s4, .all].map (fun r => (cellR r wAll ksAll rivalry 1990)[0]?) =
  [some "0.705/0.253 contested", some "0.814/0.139 established", some "0.700/0.259 contested",
   some "0.813/0.140 established"]
-- BLANKET, Slater in 1990 with S2: not refuted. (It was "0.126/0.804 refuted" while the lipoic acid
-- attack was read as `nonreplication`: section 8.)
#guard (cellR .s2 wBlanket ksBlanket rivalry 1990)[1]? = some "0.141/0.782 unsupported"
-- C9-07 in ALL: Slater's own evidence in 1974 with S2. C9-09 in ALL with S4: the strength of the
-- lipoic acid attack in 1977 to 1979, and Griffiths 1976 in 1978.
#guard cellOf (Rules.s2.opinionAt wAll ksAll 1974 S) = "0.382/0.514 contested"
#guard [1977, 1978, 1979].map (fun y => (Rules.s4.strengths wAll ksAll y).lookup "la>griffiths76") =
  [some 0, some (1 / 4), some (2 / 5)]
#guard (weights .s4 wAll ksAll 1978 S).filter (·.1 == 138419) = [(138419, 3 / 8)]
-- C9-17: chemiosmosis in 1969 with S2, and in 1977 without either attack on Painter and Hunter.
#guard (cellR .s2 wStrict ksStrict rivalry 1969)[0]? = some "0.683/0.248 unsupported"
#guard (cellR .s2 (without wStrict "gs>painter70") ksStrict rivalry 1977)[0]? = some "0.793/0.161 unsupported"

/-- What counts against Slater as a whole under S2 in 1978: three attacking statements, each once.
The phosphohistidine statement counts at 2/3, which is two evidence counts: exactly what its two
papers gave as refuting items in program 09. The lipoic acid statement is kind `method` and is not
among them (second reader, 2026-11-19). -/
theorem S_counters_s2 :
    Rules.s2.countersAt wStrict ksStrict 1978 S =
        [("phosphohistidine belongs to succinate thiokinase", ["ph>boyer62", "ph>peter63"], 2 / 3),
         ("GSSG catalysis is a sulfane impurity", ["gs>painter70"], 1 / 2),
         ("Hunter's ATP is adenylate kinase", ["ak>painter70"], 1 / 2)]
      ∧ countAgainst (2 / 3) = 2 := by
  refine ⟨by decide +kernel, by norm_num [countAgainst]⟩

/-- S2 IN EVIDENCE COUNTS (added 2026-11-19). A paper of weight 1/2 is one count. The three
re-identified reports (Boyer 1962, Peter 1963, Painter and Hunter 1970) gave Slater three counts
for. With S2 the three attacking statements give 2 + 1 + 1 = 4 counts against him, on top of the
undercuts. Painter and Hunter 1970 is one report (one count for) and has two attackers, so it draws
two counts against: S2 counts once per attacking STATEMENT, not once per re-identified report. The
same with all on. (With the lipoic acid attack read as `nonreplication`, the variant, that
statement adds 1/3, half a count, under S2 alone: 4.5. With all on its strength is 0.) -/
theorem s2_counts :
    countAgainst (1 / 2) = 1
      ∧ countAgainst (2 / 3) + countAgainst (1 / 2) + countAgainst (1 / 2) = 4
      ∧ countAgainst (1 / 3) = 1 / 2
      ∧ countAgainst 0 = 0 := by
  norm_num [countAgainst]

theorem S_counters_all :
    (Rules.all.countersAt wStrict ksStrict 1978 S).map (fun c => (c.2.1, c.2.2)) =
      [(["ph>boyer62", "ph>peter63"], 2 / 3), (["gs>painter70"], 1 / 2), (["ak>painter70"], 1 / 2)] := by
  decide +kernel

/-- NO PAPER IS COUNTED TWICE BY S2 IN THE WORLDS THAT CARRY THE MARKS (second reader, 2026-11-19).
No paper of any attacking statement, in the widest world, is an item of Slater's statement or of
chemiosmosis. So every S2 gain (C9-07, C9-12, and the two FAIL-to-SILENT moves) counts each
attacking paper once. The two 1964 papers ARE refuting items of Slater in program 09's statement
`S0`; that is the double-entry world of C9-16, where the guard fires and S2 adds nothing. -/
theorem s2_no_double_count :
    (wBlanket.attacks.all fun (a : Attack) =>
        a.stmt.pmids.all fun p => !S.pmids.contains p && !C.pmids.contains p) = true
      ∧ (wStrict.attacks.all fun (a : Attack) => a.stmt.pmids.all fun p => !S.pmids.contains p) = true
      ∧ (wStrict.attacks.map fun (a : Attack) => recordedAgainst S a) = List.replicate 6 []
      ∧ PH.pmids.all S0.pmids.contains = true := by decide +kernel

/-- C9-06 in the rivalry, 1974: chemiosmosis and Slater. Baseline 0.617 / 0.334 and 0.486 / 0.417.
S2 0.764 / 0.176 `unsupported` and 0.350 / 0.579 `contested`. -/
theorem C9_06_rivalry :
    by6 (fun r => rNums r wStrict ksStrict rivalry 1974) =
        [[(910 / 1473, 493 / 1473), (1059 / 2179, 910 / 2179)], [(910 / 1473, 493 / 1473), (1059 / 2179, 910 / 2179)],
         [(4550 / 5953, 1053 / 5953), (1059 / 3019, 1750 / 3019)],
         [(910 / 1473, 493 / 1473), (1059 / 2179, 910 / 2179)], [(910 / 1473, 493 / 1473), (1059 / 2179, 910 / 2179)],
         [(4550 / 5953, 1053 / 5953), (1059 / 3019, 1750 / 3019)]]
      ∧ by6 (fun r => rVerdicts r wStrict ksStrict rivalry 1974) =
        [[.contested, .contested], [.contested, .contested], [.unsupported, .contested],
         [.contested, .contested], [.contested, .contested], [.unsupported, .contested]] := by
  decide +kernel

/-- C9-12, 1977. Baseline, S1, S3, S4: chemiosmosis 0.659 / 0.303, `contested`. S2 and all on:
0.806 / 0.147, `ESTABLISHED`; Slater 0.358 / 0.582, `contested`. -/
theorem C9_12 :
    by6 (fun r => rNums r wStrict ksStrict rivalry 1977) =
        [[(1225 / 1858, 563 / 1858), (1269 / 2704, 1225 / 2704)], [(1225 / 1858, 563 / 1858), (1269 / 2704, 1225 / 2704)],
         [(6125 / 7598, 1123 / 7598), (1269 / 3544, 2065 / 3544)],
         [(1225 / 1858, 563 / 1858), (1269 / 2704, 1225 / 2704)], [(1225 / 1858, 563 / 1858), (1269 / 2704, 1225 / 2704)],
         [(6125 / 7598, 1123 / 7598), (1269 / 3544, 2065 / 3544)]]
      ∧ by6 (fun r => rVerdicts r wStrict ksStrict rivalry 1977) =
        [[.contested, .contested], [.contested, .contested], [.established, .contested],
         [.contested, .contested], [.contested, .contested], [.established, .contested]] := by
  decide +kernel

/-- ... by a margin of 0.006. -/
theorem knife_edge_1977_s2 : (6125 : ℚ) / 7598 - 4 / 5 = 233 / 37990 := by norm_num

/-- C9-13, 1990 (no verified paper attacks Maloff 1978, so STRICT in 1990 is STRICT in 1978).
Baseline `contested`; S2 and all on `unsupported`: no verdict where "accepted" is due. -/
theorem C9_13 :
    by6 (fun r => rVerdicts r wStrict ksStrict rivalry 1990) =
        [[.contested, .contested], [.contested, .contested], [.unsupported, .contested],
         [.contested, .contested], [.contested, .contested], [.unsupported, .contested]]
      ∧ by6 (fun r => rNums r wStrict ksStrict rivalry 1990) = by6 (fun r => rNums r wStrict ksStrict rivalry 1978) := by
  decide +kernel

/-- C9-14. Van der Bend 1985 is a `method` attack by an undisputed statement, with no reply: the
two Hitchens and Kell papers at 1/4 and 1/2 and localised coupling at 8/23 with disbelief 9/23,
`contested`, under every setting. -/
theorem C9_14 :
    by6 (fun r => ((weights r wStrict ksStrict 1985 W).filter fun x => x.1 == 6293600 || x.1 == 6870853)) =
        List.replicate 6 [(6293600, 1 / 4), (6870853, 1 / 2)]
      ∧ by6 (fun r => (r.numsAt wStrict ksStrict 1985 W, r.verdictAt wStrict ksStrict 1985 W)) =
        List.replicate 6 ((8 / 23, 9 / 23), .contested) := by decide +kernel

/-! ### C9-15: the rivalry read as two contradictions (a cycle) -/

def ksCycle : Kinds := Kinds.fill wCycle itemsStrict

/-- The verdicts on chemiosmosis and Slater in the cycle world, at the default depth. -/
def cycleVerdicts (r : Rules) (y : Nat) : List Verdict :=
  [r.verdictAt wCycle ksCycle y C, r.verdictAt wCycle ksCycle y S]

/-- C9-15 under S2. In the three years the case asks about, the cycle and the one-step reading now
give the same verdicts: chemiosmosis `unsupported`, `established`, `unsupported`; Slater
`contested`. No verdict changes with one more round. (In 1965, 1968, 1970 and 1976 the two readings
still differ: `#guard` below. So the verdict still depends on how the exclusion is written.) -/
theorem cycle_s2 :
    [1974, 1977, 1978].map (cycleVerdicts .s2) =
        [[.unsupported, .contested], [.established, .contested], [.unsupported, .contested]]
      ∧ [1974, 1977, 1978].map (cycleVerdicts .s2) = [1974, 1977, 1978].map (rVerdicts .s2 wStrict ksStrict rivalry)
      ∧ [1974, 1977, 1978].map (fun y => Rules.s2.flipsAt wCycle ksCycle y) = [[], [], []] := by
  decide +kernel

/-- C9-15, all on. The cycle settles exactly (round 10 is round 9), and it gives chemiosmosis
`established` in all three years, where the one-step reading gives `unsupported`, `established`,
`unsupported`. Reason: under S4 Slater's strength against chemiosmosis is his belief minus his
disbelief, and once chemiosmosis contradicts him that is 0 (1978: 0.460 against 0.462). So in the
cycle the weaker rival stops counting altogether, and chemiosmosis is left at its own evidence. -/
theorem cycle_all :
    [1974, 1977, 1978].map (cycleVerdicts .all) =
        [[.established, .contested], [.established, .contested], [.established, .contested]]
      ∧ [1974, 1977, 1978].map (rVerdicts .all wStrict ksStrict rivalry) =
        [[.unsupported, .contested], [.established, .contested], [.unsupported, .contested]]
      ∧ [1974, 1977, 1978].map (fun y => Rules.all.settledAt wCycle ksCycle y) = [true, true, true]
      ∧ Rules.all.numsAt wCycle ksCycle 1978 C = (35 / 43, 6 / 43)
      ∧ Rules.all.numsAt wCycle ksCycle 1978 S = (47 / 102, 25 / 54) := by decide +kernel

/-- C9-15, S4 alone. The cycle gives chemiosmosis `unsupported`, `established`, `unsupported`
against `contested` three times for the one-step reading, as in the baseline. And in 1977 the
verdict on Slater now changes with one more round: `contested` at the default depth, `unsupported`
one round deeper. A verdict set by whether the number of attacks is odd or even is not a result. -/
theorem cycle_s4_flip :
    [1974, 1977, 1978].map (cycleVerdicts .s4) =
        [[.unsupported, .unsupported], [.established, .contested], [.unsupported, .unsupported]]
      ∧ Rules.s4.flipsAt wCycle ksCycle 1977 = [("chemical intermediate", .contested, .unsupported)] := by
  decide +kernel

-- Every year 1961 to 1978: the years in which the cycle and the one-step reading disagree on a
-- rival, per setting. Baseline (and S1, S3) 14 of 18; S2 4; S4 15; all on 10.
#guard by6 (fun r => years.filter fun y => cycleVerdicts r y != rVerdicts r wStrict ksStrict rivalry y) =
  [[1964, 1965, 1967, 1968, 1969, 1970, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978],
   [1964, 1965, 1967, 1968, 1969, 1970, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978],
   [1965, 1968, 1970, 1976],
   [1964, 1965, 1967, 1968, 1969, 1970, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978],
   [1964, 1965, 1966, 1967, 1968, 1969, 1970, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978],
   [1964, 1965, 1967, 1968, 1970, 1973, 1974, 1975, 1976, 1978]]
-- The years in which a verdict in the cycle world changes with one more round: S4 only.
#guard by6 (fun r => years.filter fun y => !(r.flipsAt wCycle ksCycle y).isEmpty) =
  [[], [], [], [], [1968, 1969, 1970, 1977], []]

/-! ### C9-16: one paper as refuting item and as attacker (does S2 double count?) -/

def ksDouble : Kinds := Kinds.fill wDouble itemsStrict

/-- C9-16. THE S2 GUARD FIRES. In the double-entry world the 1964 papers are refuting items of
Slater and also the attacker's evidence. `kindNotes` reports it, and S2 adds nothing for that
attacker: what counts against Slater as a whole is the other two re-identifying statements. In 1964,
when only the phosphohistidine attacker is published, S2 changes nothing at all (49/79, 20/79). -/
theorem C9_16 :
    kindNotes wDouble ksDouble =
        ["attack ph>boyer62: pmid 5871845 of phosphohistidine belongs to succinate thiokinase is already a refuting item of chemical intermediate, so S2 adds nothing for it",
         "attack ph>peter63: pmid 5871845 of phosphohistidine belongs to succinate thiokinase is already a refuting item of chemical intermediate, so S2 adds nothing for it"]
      ∧ (Rules.s2.countersAt wDouble ksDouble 1978 S0).map (·.1) =
        ["GSSG catalysis is a sulfane impurity", "Hunter's ATP is adenylate kinase"]
      ∧ by6 (fun r => r.numsAt wDouble ksDouble 1964 S0) = List.replicate 6 (49 / 79, 20 / 79) := by
  decide +kernel

/-- The double-entry world in 1978 under the six settings. -/
theorem C9_16_numbers :
    by6 (fun r => rNums r wDouble ksDouble rivalry0 1978) =
        [[(3675 / 4903, 1018 / 4903), (1552 / 3617, 1785 / 3617)], [(3675 / 4903, 1018 / 4903), (1552 / 3617, 1785 / 3617)],
         [(6125 / 7913, 1438 / 7913), (1552 / 4177, 2345 / 4177)],
         [(3675 / 4903, 1018 / 4903), (1552 / 3617, 1785 / 3617)],
         [(1225 / 1646, 351 / 1646), (1692 / 3757, 105 / 221)],
         [(6125 / 7948, 1473 / 7948), (564 / 1439, 2345 / 4317)]]
      ∧ by6 (fun r => rVerdicts r wDouble ksDouble rivalry0 1978) = List.replicate 6 [.unsupported, .contested] := by
  decide +kernel

/-- WHERE THE PAPER IS FILED NO LONGER MATTERS, for this pair, under S2. Entered once (on the
attacker: STRICT) or twice (also as refuting items of Slater: the double-entry world), the 1964
papers give the same numbers in 1965, 1974, 1977 and 1978, to the fraction. In the baseline the two
entries differ (1978: Slater 0.507 / 0.400 against 0.429 / 0.493). -/
theorem s2_single_is_double :
    [1965, 1974, 1977, 1978].map (rNums .s2 wDouble ksDouble rivalry0)
        = [1965, 1974, 1977, 1978].map (rNums .s2 wStrict ksStrict rivalry)
      ∧ [1965, 1974, 1977, 1978].map (rNums .all wDouble ksDouble rivalry0)
        = [1965, 1974, 1977, 1978].map (rNums .all wStrict ksStrict rivalry) := by decide +kernel

#guard wStrict.years.all fun y => rNums .s2 wDouble ksDouble rivalry0 y == rNums .s2 wStrict ksStrict rivalry y

/-! ### C9-17: leave one attack out -/

/-- C9-17 under S2 and all on: two verdicts now hang on single attacks. In 1977 chemiosmosis is
`established` only while both attacks on Painter and Hunter 1970 are in (without either: 0.793,
`unsupported`). In 1969 it is `unsupported` only while both phosphohistidine attacks are in. In 1978
no single attack decides. In the baseline no single attack decides anything (program 11). -/
theorem loo_s2 :
    [1969, 1977, 1978].map (flipsR .s2 wStrict ksStrict rivalry) =
        [["ph>boyer62", "ph>peter63"], ["gs>painter70", "ak>painter70"], []]
      ∧ [1969, 1977, 1978].map (flipsR .all wStrict ksStrict rivalry) =
        [["ph>boyer62", "ph>peter63"], ["gs>painter70", "ak>painter70"], []]
      ∧ rVerdicts .s2 (without wStrict "gs>painter70") ksStrict rivalry 1977 = [.unsupported, .contested]
      ∧ rVerdicts .s2 (without wStrict "ak>painter70") ksStrict rivalry 1977 = [.unsupported, .contested] := by
  decide +kernel

-- Every year 1961 to 1978, the three worlds, the six settings: the years with a deciding attack.
#guard by6 (fun r => (years.map fun y => (y, flipsR r wStrict ksStrict rivalry y)).filter fun p => !p.2.isEmpty) =
  [[], [], [(1969, ["ph>boyer62", "ph>peter63"]), (1977, ["gs>painter70", "ak>painter70"])], [], [],
   [(1969, ["ph>boyer62", "ph>peter63"]), (1977, ["gs>painter70", "ak>painter70"])]]
#guard by6 (fun r => (years.map fun y => (y, flipsR r wAll ksAll rivalry y)).filter fun p => !p.2.isEmpty) =
  [[], [], [(1969, ["ph>boyer62", "ph>peter63"])], [], [], [(1969, ["ph>boyer62", "ph>peter63"])]]
#guard by6 (fun r => (years.map fun y => (y, flipsR r wBlanket ksBlanket rivalry y)).filter fun p => !p.2.isEmpty) =
  [[], [], [(1969, ["ph>boyer62", "ph>peter63"]), (1978, ["gs>painter70", "ak>painter70", "nobel>13901866"])], [], [],
   [(1969, ["ph>boyer62", "ph>peter63"]), (1978, ["gs>painter70", "ak>painter70", "nobel>13901866", "nobel>138419"])]]

/-! ### C9-18: the exit at 1978, and C9-19: the review -/

def ksStrictN : Kinds := Kinds.fill wStrictN itemsStrict
def ksBlanketN : Kinds := Kinds.fill wBlanketN itemsBlanket
def ksBlanketL : Kinds := Kinds.fill wBlanketL itemsBlanket

/-- C9-18. The record as it is fails the exit under every setting (`C9_03_04`: Slater `contested`).
With the six memory items dropped and the six verified attacks: under S2 chemiosmosis IS
`established` in 1977 and 1978 (0.887, 0.842), which the baseline never gives, and Slater is
`unsupported` (1978: 0.244 / 0.695), still not `refuted`. -/
theorem C9_18 :
    by6 (fun r => [1965, 1977, 1978].map (rVerdicts r wStrictN ksStrictN rivalryN)) =
        [[[.contested, .contested], [.unsupported, .unsupported], [.unsupported, .contested]],
         [[.contested, .contested], [.unsupported, .unsupported], [.unsupported, .contested]],
         [[.contested, .contested], [.established, .unsupported], [.established, .unsupported]],
         [[.contested, .contested], [.unsupported, .unsupported], [.unsupported, .contested]],
         [[.contested, .contested], [.unsupported, .unsupported], [.contested, .contested]],
         [[.contested, .contested], [.established, .unsupported], [.established, .contested]]]
      ∧ rNums .s2 wStrictN ksStrictN rivalryN 1978 = [(5250 / 6233, 633 / 6233), (283 / 1158, 805 / 1158)] := by
  decide +kernel

/-- C9-19. Nothing attacks the 1962 review, under any setting. In the widest world in 1978 the
seven reports are at 1/40 to 1/10 and the review at 3/5, under every setting but for Griffiths 1976
under S4 (3/40). Slater's own belief there: baseline 0.650; S2 0.236 with disbelief 0.635. -/
theorem C9_19 :
    by6 (fun r => ((weights r wBlanket ksBlanket 1978 S).filter (·.1 == 14463786))) = List.replicate 6 [(14463786, 3 / 5)]
      ∧ by6 (fun r => r.numsAt wBlanket ksBlanket 1978 S) =
        [(240283 / 369217, 0), (240283 / 369217, 0), (240283 / 1013887, 644670 / 1013887),
         (240283 / 369217, 0), (9026191 / 13796749, 0), (9026191 / 37649539, 23852790 / 37649539)] := by
  decide +kernel

/-! ## 7. All years -/

def ksWithC : Kinds := Kinds.fill (withC wStrict) itemsStrict
def ksWithS : Kinds := Kinds.fill (withS wStrict) itemsStrict

/-- Under S2 (strength read as belief) the rivalry's effect on Slater is still exactly one
contradiction by chemiosmosis, and its effect on chemiosmosis one contradiction by Slater: pinned
in 1965 and 1978, checked on every year in which anything changes by the `#guard` below. Under S4
this fails: an attacker is read through belief minus disbelief, a rival through belief. -/
theorem one_attack_is_the_rivalry_s2 :
    ∀ y ∈ [1965, 1978],
      (rNums .s2 wStrict ksStrict rivalry y)[1]? = some (Rules.s2.numsAt (withC wStrict) ksWithC y S)
        ∧ (rNums .s2 wStrict ksStrict rivalry y)[0]? = some (Rules.s2.numsAt (withS wStrict) ksWithS y C) := by
  decide +kernel

#guard (withC wStrict).years.all fun y =>
  (rNums .s2 wStrict ksStrict rivalry y)[1]? == some (Rules.s2.numsAt (withC wStrict) ksWithC y S) &&
  (rNums .s2 wStrict ksStrict rivalry y)[0]? == some (Rules.s2.numsAt (withS wStrict) ksWithS y C)
-- With S4 the one-attack form is a different reading: Slater in 1978 is 0.663 / 0.227, not 0.529 / 0.383.
#guard (rNums .s4 wStrict ksStrict rivalry 1978)[1]? != some (Rules.s4.numsAt (withC wStrict) ksWithC 1978 S)

/-- SLATER IS STILL NEVER REFUTED under S2, in any year, with the six verified attacks
(`Rules.forall_opinionAt` on the one-attack form of the rivalry). -/
theorem S_never_refuted_s2 (year : Nat) :
    (Rules.s2.opinionAt (withC wStrict) ksWithC year S).verdict ≠ .refuted :=
  Rules.forall_opinionAt .s2 (withC wStrict) ksWithC (P := (·.verdict ≠ .refuted)) (by decide +kernel) year

/-- Under S2 the attacks still never lift Slater above his un-attacked evidence, in any year, under
any setting, in the widest world (`Rules.opinionAt_belief_le`). -/
theorem S_never_above (r : Rules) (y : Nat) : (r.opinionAt wBlanket ksBlanket y S).belief ≤ (S.opinionAt y).belief :=
  r.opinionAt_belief_le wBlanket ksBlanket y S (by decide +kernel)

/-- No world but the cycle world has a cycle, so no verdict depends on the number of rounds
(`Rules.flipsAt_of_layered`), under any setting, in any year. -/
theorem no_flip (r : Rules) (y : Nat) :
    r.flipsAt wStrict ksStrict y = [] ∧ r.flipsAt wAll ksAll y = [] ∧ r.flipsAt wBlanket ksBlanket y = [] :=
  have h := BioLean.Stress.Attack.Chemiosmosis09.clean
  ⟨r.flipsAt_of_layered wStrict ksStrict h.2.2.2.2.2.2.2.1 y _ _ _ (by decide),
   r.flipsAt_of_layered wAll ksAll h.2.2.2.2.2.2.2.2.1 y _ _ _ (by decide),
   r.flipsAt_of_layered wBlanket ksBlanket h.2.2.2.2.2.2.2.2.2 y _ _ _ (by decide)⟩

-- Every year in which anything changes (the interpreter), per setting, STRICT: the years in which
-- chemiosmosis is established, and the years in which Slater is refuted.
#guard by6 (fun r => wStrict.years.filter fun y => (rVerdicts r wStrict ksStrict rivalry y)[0]? == some .established) =
  [[], [], [1977], [], [], [1977]]
#guard by6 (fun r => wStrict.years.filter fun y => (rVerdicts r wStrict ksStrict rivalry y)[1]? == some .refuted) =
  [[], [], [], [], [], []]
-- ALL (unverified directions): Slater never refuted; chemiosmosis established in 1977 and from 1990.
#guard by6 (fun r => wAll.years.filter fun y => (rVerdicts r wAll ksAll rivalry y)[1]? == some .refuted) =
  [[], [], [], [], [], []]
#guard by6 (fun r => wAll.years.filter fun y => (rVerdicts r wAll ksAll rivalry y)[0]? == some .established) =
  [[], [], [1977, 1990, 1991, 1994, 2014, 2017, 2020, 2021, 2024], [], [],
   [1977, 1990, 1991, 1994, 2014, 2017, 2020, 2021, 2024]]
-- BLANKET (the Nobel sentence as seven `method` attacks): Slater is not refuted in any year under
-- any setting (S2 from 1990: disbelief 0.782; 2020: 0.789). Second reader, 2026-11-19: with the
-- lipoic acid attack read as `nonreplication` he was refuted from 1990 under S2 (0.804). That
-- reading is now the variant: `#guard` in section 8.
#guard by6 (fun r => wBlanket.years.filter fun y => (rVerdicts r wBlanket ksBlanket rivalry y)[1]? == some .refuted) =
  [[], [], [], [], [], []]
-- No memory items, STRICT: with S2 chemiosmosis is established in 1969 and from 1971; Slater never refuted.
#guard by6 (fun r => wStrictN.years.filter fun y => (rVerdicts r wStrictN ksStrictN rivalryN y)[0]? == some .established) =
  [[], [], [1969, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978, 1979, 1982, 1983, 1984, 1985, 1989, 1991, 1994,
            2014, 2017, 2020, 2021, 2024], [], [],
   [1969, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978, 1979, 1982, 1983, 1984, 1985, 1989, 1991, 1994,
    2014, 2017, 2020, 2021, 2024]]
#guard by6 (fun r => wStrictN.years.filter fun y => (rVerdicts r wStrictN ksStrictN rivalryN y)[1]? == some .refuted) =
  [[], [], [], [], [], []]

-- S4 alone moves no verdict on either rival, in any year in which anything changes, in the three
-- main worlds. What it changes is the weight of Griffiths 1976 (`C9_05_08_09_10_11`).
#guard [(wStrict, ksStrict), (wAll, ksAll), (wBlanket, ksBlanket)].all fun p =>
  p.1.years.all fun y => rVerdicts .s4 p.1 p.2 rivalry y == rVerdicts .baseline p.1 p.2 rivalry y
-- Program 09's dual entry (seven papers counted twice) with S2. The six verified attacks, 1978:
-- Slater 0.252 / 0.701, still not refuted, and in no year. With every attack and the Nobel sentence
-- he is refuted in 1978 (0.851), where the baseline gives 0.798.
#guard (Rules.s2.rivalOpinionsAt wStrict ksStrict 1978 ⟨[C, Sdual], by simp⟩).map (cellOf ·.2) =
  ["0.796/0.157 unsupported", "0.252/0.701 contested"]
#guard (Rules.s2.rivalOpinionsAt wBlanket ksBlanket 1978 ⟨[C, Sdual], by simp⟩).map (cellOf ·.2) =
  ["0.808/0.145 established", "0.096/0.851 refuted"]
#guard (wStrict.years.filter fun y =>
  ((Rules.s2.rivalOpinionsAt wStrict ksStrict y ⟨[C, Sdual], by simp⟩).map (·.2.verdict))[1]? == some .refuted) = []

/-- The verdicts by year under S2, 1961 to 1978, chemiosmosis first. Against the baseline
(`baseline_C9_03_04`): `contested` already in 1964, `unsupported` in 1969 and from 1971,
`established` in 1977 only. -/
theorem timeline_s2 :
    changes (years.map fun y => (y, rVerdicts .s2 wStrict ksStrict rivalry y)) =
      [(1961, [.unsupported, .unsupported]), (1962, [.refuted, .established]),
       (1964, [.contested, .contested]), (1969, [.unsupported, .contested]),
       (1970, [.contested, .contested]), (1971, [.unsupported, .contested]),
       (1977, [.established, .contested]), (1978, [.unsupported, .contested])] := by decide +kernel

#eval IO.println ("STRICT, S2\n" ++ tableR .s2 wStrict ksStrict rivalry years)
#eval IO.println ("STRICT, all on\n" ++ tableR .all wStrict ksStrict rivalry years)
#eval IO.println (Rules.s2.report wStrict ksStrict 1978 S)

/-! ## 8. The kinds that were hard to call -/

/-- THE GLUTATHIONE ATTACK AS `method`. Then under S2 chemiosmosis in 1977 is 0.795, `unsupported`,
not `established`: C9-12 turns on this one kind. 1978 is `unsupported` either way, and Slater on
his own evidence in 1974 is `contested` either way (0.557 / 0.331). -/
theorem gs_as_method :
    rVerdicts .s2 wStrict (Kinds.fill wStrict itemsStrictGSm) rivalry 1977 = [.unsupported, .contested]
      ∧ rNums .s2 wStrict (Kinds.fill wStrict itemsStrictGSm) rivalry 1977 =
        [(4900 / 6163, 983 / 6163), (1269 / 3334, 1855 / 3334)]
      ∧ rVerdicts .s2 wStrict (Kinds.fill wStrict itemsStrictGSm) rivalry 1978 = [.unsupported, .contested]
      ∧ Rules.s2.verdictAt wStrict (Kinds.fill wStrict itemsStrictGSm) 1974 S = .contested := by
  decide +kernel

#guard (wStrict.years.filter fun y =>
  (rVerdicts .s2 wStrict (Kinds.fill wStrict itemsStrictGSm) rivalry y)[0]? == some .established) = []

/-- SINGH AND BRAGG 1978 AS `nonreplication`, the kind first entered (variant; second reader,
2026-11-19). In the verified world no verdict on either rival differs from the `method` reading, in
1977 or 1978, under any of the six settings; every year in which anything changes: `#guard` below.
The numbers move a little under S2 alone (1978: chemiosmosis 0.777 / 0.178 against 0.774 / 0.181,
Slater 0.359 / 0.575 against 0.371 / 0.561). With all on the two readings are the same fractions:
S4 has already put that attacker's strength at 0. So no mark turns on this kind. -/
theorem la_as_nonreplication :
    kindProblems wStrict (Kinds.fill wStrict itemsStrictLAnr) = []
      ∧ [1977, 1978].map (fun y => by6 (fun r => rVerdicts r wStrict (Kinds.fill wStrict itemsStrictLAnr) rivalry y))
        = [1977, 1978].map (fun y => by6 (fun r => rVerdicts r wStrict ksStrict rivalry y))
      ∧ rNums .s2 wStrict (Kinds.fill wStrict itemsStrictLAnr) rivalry 1978 =
        [(13475 / 17331, 3086 / 17331), (1552 / 4317, 2485 / 4317)]
      ∧ rNums .all wStrict (Kinds.fill wStrict itemsStrictLAnr) rivalry 1978 = rNums .all wStrict ksStrict rivalry 1978
      ∧ Rules.s2.verdictAt wStrict (Kinds.fill wStrict itemsStrictLAnr) 1974 S = .contested := by
  decide +kernel

#guard wStrict.years.all fun y =>
  by6 (fun r => rVerdicts r wStrict (Kinds.fill wStrict itemsStrictLAnr) rivalry y) ==
    by6 (fun r => rVerdicts r wStrict ksStrict rivalry y)

-- In the two wider worlds (unverified material, no mark) this kind does move verdicts on Slater,
-- under S2 alone, from 1990 (eight of the 35 years each). ALL: `unsupported` (0.236 / 0.703) as
-- `nonreplication`, `contested` (0.260 / 0.673) as `method`. BLANKET: `refuted` (0.126 / 0.804) as
-- `nonreplication`, `unsupported` (0.141 / 0.782) as `method`. So the one "Slater refuted" that the
-- entered kinds gave anywhere rested on this kind.
#guard (wBlanket.years.filter fun y =>
    (rVerdicts .s2 wBlanket (Kinds.fill wBlanket (itemsAllLAnr ++ nobelAs .method)) rivalry y)[1]? == some .refuted) =
  [1990, 1991, 1994, 2014, 2017, 2020, 2021, 2024]
#guard (wAll.years.filter fun y =>
    rVerdicts .s2 wAll (Kinds.fill wAll itemsAllLAnr) rivalry y != rVerdicts .s2 wAll ksAll rivalry y) =
  [1990, 1991, 1994, 2014, 2017, 2020, 2021, 2024]
#guard cellR .s2 wAll (Kinds.fill wAll itemsAllLAnr) rivalry 1990 = ["0.819/0.133 established", "0.236/0.703 unsupported"]
#guard cellR .s2 wAll ksAll rivalry 1990 = ["0.814/0.139 established", "0.260/0.673 contested"]

/-- THE PHOSPHOHISTIDINE ATTACKER CUT TO ITS ONE MITOCHONDRIAL PAPER (second reader, 2026-11-19).
Not a kind, but the same question: what should count against Slater. The attacking statement holds
two papers. Mitchell, Butler and Boyer 1964 is on the mitochondrial material the two reports
described. Kreil and Boyer 1964 is on the E. coli enzyme and cites neither report (program 11).
Under S2 the statement counts at its strength, so both papers count against Slater: 2/3, two
evidence counts. With the E. coli paper left out (program 11's `wPH1`: strength 1/2, one count)
chemiosmosis in 1977 is 0.792, `unsupported`, not `established`, under S2 and with all on: C9-12
needs that paper too. Slater on his own evidence in 1974 is still `contested` (0.570 / 0.322), so
C9-07 does not. In the baseline this cut moves no verdict in any year (program 11, `ph_one_paper`);
under S2 it moves 1964, 1969 and 1977 (`#guard`). -/
theorem ph_one_paper_s2 :
    kindProblems wPH1 (Kinds.fill wPH1 itemsStrict) = []
      ∧ rVerdicts .s2 wPH1 (Kinds.fill wPH1 itemsStrict) rivalry 1977 = [.unsupported, .contested]
      ∧ rNums .s2 wPH1 (Kinds.fill wPH1 itemsStrict) rivalry 1977 = [(2940 / 3709, 601 / 3709), (265 / 678, 371 / 678)]
      ∧ rVerdicts .all wPH1 (Kinds.fill wPH1 itemsStrict) rivalry 1977 = [.unsupported, .contested]
      ∧ (Rules.s2.numsAt wPH1 (Kinds.fill wPH1 itemsStrict) 1974 S,
          Rules.s2.verdictAt wPH1 (Kinds.fill wPH1 itemsStrict) 1974 S) = ((223 / 391, 126 / 391), .contested) := by
  decide +kernel

#guard (wStrict.years.filter fun y =>
    rVerdicts .s2 wPH1 (Kinds.fill wPH1 itemsStrict) rivalry y != rVerdicts .s2 wStrict ksStrict rivalry y) =
  [1964, 1969, 1977]
#guard (wPH1.years.filter fun y =>
    (rVerdicts .s2 wPH1 (Kinds.fill wPH1 itemsStrict) rivalry y)[0]? == some .established) = []

/-- THE NOBEL SENTENCE AS A FAILED REPLICATION. Then under S2 the widest world passes the 1978
exit on the record as it is: chemiosmosis `established` (0.806), Slater `refuted` (0.823). It rests
on a speech read as an attack, on unverified directions, and on a kind that does not fit. Entered
as `method` (the kind used here) 1978 reads `established` and `unsupported` (0.152 / 0.766). -/
theorem nobel_as_nonreplication :
    rVerdicts .s2 wBlanket (Kinds.fill wBlanket itemsBlanketNR) rivalry 1978 = [.established, .refuted]
      ∧ rVerdicts .s2 wBlanket ksBlanket rivalry 1978 = [.established, .unsupported]
      ∧ rVerdicts .all wBlanket ksBlanket rivalry 1978 = [.established, .unsupported] := by
  decide +kernel

#guard cellR .s2 wBlanket (Kinds.fill wBlanket itemsBlanketNR) rivalry 1978 =
  ["0.806/0.146 established", "0.114/0.823 refuted"]
#guard cellR .s2 wBlanket ksBlanket rivalry 1978 = ["0.802/0.151 established", "0.152/0.766 unsupported"]

/-! ## 9. The end year, on the same record

Program 11's end-year marks for this study were run in Lean on program 09's statements (`C` and
`S0`: the same papers as here, with the two 1964 papers as refuting items of Slater), not copied.
They are pinned again here beside the attack numbers. The dates are program 09's `ernsterDates`:
the phosphohistidine pair retired from 1964, the other five reports from 1978. -/

/-- The end-year record is this record: Slater's papers there are his papers here plus the two
1964 papers, which here sit on the attacker. -/
theorem end_year_same_papers :
    S0.pmids.filter (fun p => !S.pmids.contains p) = [5871845, 5332854] ∧ S.pmids.all S0.pmids.contains = true
      ∧ PH.pmids = [5871845, 5332854] := by decide +kernel

/-- THE END YEAR, re-run: chemiosmosis and Slater in 1965, 1974, 1977 and 1978. 1978: chemiosmosis
0.795 / 0.159, `unsupported`; Slater 0.169 / 0.718, `unsupported`. -/
theorem end_year_rerun :
    [1965, 1974, 1977, 1978].map (fun y => (supRiv ernsterDates Enc.single.two y).opinions.map
        fun (p : Statement × Opinion) => (p.2.belief, p.2.disbelief)) =
      [[(6 / 11, 3 / 11), (3 / 7, 10 / 21)], [(78 / 107, 23 / 107), (3 / 7, 38 / 77)],
       [(105 / 136, 25 / 136), (39 / 92, 47 / 92)], [(35 / 44, 7 / 44), (12 / 71, 51 / 71)]]
      ∧ [1965, 1974, 1977, 1978].map (fun y => vs (supRiv ernsterDates Enc.single.two y)) =
        [[.contested, .contested], [.unsupported, .contested], [.unsupported, .contested],
         [.unsupported, .unsupported]] := by decide +kernel

/-- What the end year leaves of Slater's evidence: all seven reports gone by 1978; the survey, the
hypothesis paper and the two 1964 refutations left. The 1964 papers go on counting against him
after the reports they re-identified are gone. -/
theorem end_year_items :
    [1963, 1964, 1977, 1978].map (fun y => (supersede ernsterDates y (S0.asOf y)).evidence.map (·.pmid)) =
      [[13111237, 16590695, 13943645, 13901866, 14014715, 14463786, 13942705],
       [13111237, 16590695, 13943645, 13901866, 14463786, 5871845, 5332854],
       [13111237, 16590695, 13943645, 13901866, 14463786, 5871845, 5332854, 5507209, 138419],
       [13111237, 14463786, 5871845, 5332854]] := by decide +kernel

/-- THE OTHER END-YEAR ROWS, re-run here (added 2026-11-19). Program 11 held the first as a
`#guard` and quoted the second from program 09. C9-06: the second typed retirement (`phosphoBoth`:
the pair and the two 1964 papers all retired from 1964) in 1974, chemiosmosis 0.604 / 0.348 and
Slater 0.507 / 0.400, both `contested`. C9-18: the end year with the six memory items dropped
passes the exit, 1965 both `contested`, 1978 chemiosmosis `established` (0.882) and Slater
`refuted` (0.904, belief 0). C9-07: Slater's own evidence in 1974 with the pair retired, 11/17. -/
theorem end_year_other_rows :
    (supRiv phosphoBoth Enc.single.two 1974).opinions.map
        (fun (p : Statement × Opinion) => (p.2.belief, p.2.disbelief)) = [(26 / 43, 15 / 43), (33 / 65, 2 / 5)]
      ∧ vs (supRiv phosphoBoth Enc.single.two 1974) = [.contested, .contested]
      ∧ [1965, 1978].map (fun y => (supRiv ernsterDates noMem.two y).opinions.map
          fun (p : Statement × Opinion) => (p.2.belief, p.2.disbelief)) =
        [[(1 / 2, 1 / 4), (3 / 8, 1 / 2)], [(15 / 17, 1 / 17), (0, 19 / 21)]]
      ∧ [1965, 1978].map (fun y => vs (supRiv ernsterDates noMem.two y)) =
        [[.contested, .contested], [.established, .refuted]]
      ∧ (let o := (supersede BioLean.Proto.ChemiosmosisReal.phosphoHis 1974 (S0.asOf 1974)).opinion
         (o.belief, o.disbelief, o.verdict)) = (11 / 17, 4 / 17, .unsupported) := by decide +kernel

/-- Side by side in 1978, chemiosmosis then Slater: the end year 0.795 / 0.159 and 0.169 / 0.718;
attacks with S2 0.774 / 0.181 and 0.371 / 0.561. S2 brings chemiosmosis to within 0.022 of the
end year. It does not bring Slater near (0.202 apart): three reports and the review still count
for him. -/
theorem end_year_against_s2_1978 :
    (35 : ℚ) / 44 - 6125 / 7913 = 7455 / 348172 ∧ (1552 : ℚ) / 4177 - 12 / 71 = 60068 / 296567 := by
  norm_num

/-! ## 10. Dropped, not refuted -/

/-- Slater's statement cut down to the given papers. -/
def only (ps : List Nat) : Statement := { S with evidence := S.evidence.filter fun e => ps.contains e.pmid }

/-- THE ITEMS NOBODY ATTACKED. Griffiths and Chaplain 1962 on its own: 1/2, `unsupported`. The two
Pinchot reports on their own: 2/3, `unsupported`. Those three with the 1962 review, the four items
no verified paper attacks: 9/11 = 0.818, `ESTABLISHED`, on their own. In the ALL world, where the
Pinchot reports have an (unverified) attacker, the two items left alone give 5/7. No switch reaches
any of them: there is no attack for a rule to act on. -/
theorem residue_alone :
    (((only [13901866]).opinionAt 1978).belief, ((only [13901866]).opinionAt 1978).verdict) = (1 / 2, .unsupported)
      ∧ (((only [16590695, 13943645]).opinionAt 1978).belief, ((only [16590695, 13943645]).opinionAt 1978).verdict)
        = (2 / 3, .unsupported)
      ∧ (((only [16590695, 13943645, 13901866, 14463786]).opinionAt 1978).belief,
          ((only [16590695, 13943645, 13901866, 14463786]).opinionAt 1978).verdict) = (9 / 11, .established)
      ∧ ((only [13901866, 14463786]).opinionAt 1978).belief = 5 / 7 := by decide +kernel

/-- The un-attacked items keep their weight under every setting, in every world they are
un-attacked in: Griffiths and Chaplain 1962 and the review in STRICT and ALL. -/
theorem dropped_untouched :
    by6 (fun r => (weights r wAll ksAll 1978 S).filter fun x => x.1 == 13901866 || x.1 == 14463786) =
      List.replicate 6 [(13901866, 1 / 2), (14463786, 3 / 5)] := by decide +kernel

/-- Chemiosmosis without Maloff 1978, the one late dissent, which no verified paper attacks. -/
def Cm : Statement := { Enc.single with drop := [670292] }.stmt .C

/-- A DROPPED REFUTATION DECIDES 1978. With S2 (and with all on) chemiosmosis is `established` in
1978 if Maloff 1978 is left out (0.809; all on 0.806), and `unsupported` with it (0.774). History
passed that paper over; nothing in print answers it, so it keeps voting. In the baseline it makes
no difference to the verdict (`contested` either way). -/
theorem maloff_decides_1978 :
    rVerdicts .s2 wStrict ksStrict ⟨[Cm, S], by decide⟩ 1978 = [.established, .contested]
      ∧ rVerdicts .all wStrict ksStrict ⟨[Cm, S], by decide⟩ 1978 = [.established, .contested]
      ∧ rVerdicts .baseline wStrict ksStrict ⟨[Cm, S], by decide⟩ 1978 = [.contested, .contested]
      ∧ rVerdicts .s2 wStrict ksStrict rivalry 1978 = [.unsupported, .contested] := by decide +kernel

#guard cellR .s2 wStrict ksStrict ⟨[Cm, S], by decide⟩ 1978 = ["0.809/0.143 established", "0.338/0.600 contested"]

end BioLean.Stress.Attack2.Chemiosmosis09
