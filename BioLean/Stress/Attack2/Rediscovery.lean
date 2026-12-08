import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Rediscovery
import BioLean.Stress.Rivals

/-!
# Program 11b, case study "rediscovery": the program 11 cases under four rule switches

Written by hand. It reruns `BioLean/Stress/Attack/Rediscovery.lean` (program 11) under the
switches of `BioLean/Proto/AttackRules.lean`, and changes nothing in either, nor in the core. The
statements, worlds, papers, placement and years are program 11's, imported and used as they are.
Check it with `lake env lean BioLean/Stress/Attack2/Rediscovery.lean`. Tables:
`data/stress/11b/rediscovery/`, written by `scripts/stress/attack2_rediscovery.py` from the `OBS`
lines this file prints.

**Order of work.** The kind of every attack (`attack_kinds.tsv`) and the mark expected for every
case under every switch (`predicted.tsv`) were written and saved before anything here was run
under a new rule.

**Kinds.** The main world has four attacks: Weldon 1902 (contradiction), Bateson 1902 (reply),
Fisher 1936 with Edwards 1986 and Pires and Branco 2010 (an attack on the Mendel 1866 item, kind
`method`: the record of counts is biased; nobody says the result was something else and nobody
failed to replicate it), and the replies to Fisher (reply). No attack is a re-identification, a
failed replication or a retraction, in any world of the study.

**Changed at review (2026-11-14).** The first version read the variant edge of Monaghan and Corcos
1987 on Tschermak (`wGloss`) as a re-identification, with low confidence. The review re-read the
abstract and reads it as `method`: the paper says Tschermak did not understand his crosses; it
does not say his 3:1 result was something else. The table kind is now `method` (`ksGloss`), and
the re-identification is kept as a flipped reading (`ksGlossReid`). No mark moves. The review
also flipped the one doubtful kind of the MAIN world, which the first version had not: Fisher as
a re-identification or a failed replication (`fisher_flip`, `kind_flips`).

**What the file shows.** Marks are PASS, FAIL, SILENT, INEXPRESSIBLE over the 22 cases.

1. Baseline: all switches off is program 11, in general (`baseline_is_program_11`) and on the
   text of every case (`text_baseline`, and a `#guard` against program 11's own printed lines).
   16, 2, 3, 1.
2. S2, S3 and S4 alone change no case as marked: 16, 2, 3, 1 each. S2 and S3 are proved inert in
   the main world for every statement, year and depth (`s2_inert_main`, `s3_inert_main`), and S2
   in the gloss world too (`s2_inert_gloss`); S2, S3 and S4 alone change no number any case reads
   (`changed_cells`). The ten cases about statements nothing is
   aimed at are the same under every setting of the switches, not only the six run
   (`unattacked_any_rule`). No decay holds under every setting (`flatR`, `flat_afterR`,
   `mendel_ignored_any_rule`).
3. S1 alone: 15, 3, 3, 1. One PASS is lost (G5): the replies of 2001 and 2007 now bring the Mendel
   1866 item exactly half of the way back (7/30 to 7/15), where program 11 brought it three
   quarters (7/12) and the case expects "most". No verdict on the laws changes in the main world.
   The two FAILs get worse: with Bateson's reply left out the laws read "unsupported" from 1936
   on, not only to 2000 (`G9_bateson_out`), and on the thin record from 1936 on, not only from
   1986 to 2000 (`G10_thin`).
4. All on (S1 with S4): 16, 1, 4, 1. One FAIL becomes a PASS (G10) and one PASS becomes SILENT
   (G11), and they are one effect: Bateson's review outweighs Weldon's paper, belief minus
   disbelief is below 0, and Weldon's contradiction is cancelled outright. From 2007 Fisher's
   attack is cancelled the same way. The laws then read (28/31, 0), exactly as if neither Weldon
   nor Fisher had written (`all_on_erases`).
5. Where a reply is filed stops mattering under S1: as a reply to the attack, as a contradiction
   of the attacking statement, or as refuting items of it, Fisher's strength is the same
   (`placement`). In program 11 the three gave two answers.
6. The kind decides S2, and nothing checks the kind. As classified S2 does nothing here. With one
   kind flipped it gives wrong verdicts:
   * Fisher read as a re-identification or a failed replication (the table says `method`, medium
     confidence): S2 counts his three papers against Mendel's LAWS, which read "unsupported" from
     1936 to 2000 in the main world (0.770, 0.692). 22 of the verdicts the cases read change under
     S2 and 19 with all on; G3 would go from PASS to FAIL, and with all on G10 as well
     (`fisher_flip`, `kind_flips`).
   * Monaghan and Corcos read as a re-identification (the table says `method`, low confidence):
     S2 lands 0.216 of disbelief on the laws, "unsupported" in 1987, 2001 and 2022, "contested" on
     the thin record (`gloss_by_setting`, `gloss_thin_record`). 2 verdicts change; no mark.
   S2 does not double count in either (no attacking paper is on the laws as a refuting item), but
   its guard matches by PMID, and the old papers of this record have none
   (`s2_guard_misses_old_papers`, a probe). S1: one review still takes 60 percent off the paper it
   answers (`one_reply`), and still decides a verdict (G9).
7. The end year (cases G1 and G2): program 03 typed no withdrawal year for Mendel, so its
   emulation run on this record is today's core, and all three columns agree (`end_year_rerun`).
8. Dropped with no attack in print: McClintock's control theory (M5) reads "unsupported" at 0 in
   every year under every setting (`dropped_stay`); entered as data it reads established for ever
   (`dropped_as_data`). No rule about attacks reaches a case with no attack.

No world of this study has a cycle (`cases_clean`, `no_flips`), so the depth warnings of
`AttackRules.lean` about S4 and S2 do not arise here.
-/

namespace BioLean.Stress.Attack2.Rediscovery
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Stress.Attack.Rediscovery

/-! ## 1. Kinds

`data/stress/11b/rediscovery/attack_kinds.tsv` has the sentence each kind rests on. -/

/-- The curator's kind for the one attack on an item in the main world. Fisher 1936, Edwards 1986
and Pires and Branco 2010 say Mendel's counts are too close to expectation: the record is weak.
They do not say the result was something else, and they report no failed replication. -/
def itemKinds : Kinds := [("fisher", .method)]

/-- The kind table of a world: the item kinds, any extra ones for a variant, then the kinds the
aims decide (reply, contradiction). -/
def ksOf (v : World) (extra : Kinds := []) : Kinds := Kinds.fill v (itemKinds ++ extra)

/-- The main world's table: weldon contradiction, bateson reply, fisher method, replies reply. -/
def ks : Kinds := ksOf w

/-- The thin record of case G10: de Vries 1900 left out. -/
def thinP : Statement := without particulate deVriesNote
def thin : World := mk thinP full

/-- Variant: Monaghan and Corcos 1987 as an undercut of the Tschermak item. Kind `method` (low
confidence; the reading in `attack_kinds.tsv` since the review): his analysis was weak. The
abstract disputes his understanding, not his 3:1 result. -/
def ksGloss : Kinds := ksOf wGloss [("monaghan", .method)]
/-- The flipped reading of the same edge, which the first version had as the table kind: the
paper is not what it was taken for, so a re-identification. -/
def ksGlossReid : Kinds := ksOf wGloss [("monaghan", .reidentify)]
/-- Variant C of program 11: the replies undercut the Fisher 1936 paper (kind method, low). -/
def ksC : Kinds := ksOf wC [("replies", .method)]

theorem main_kinds :
    ks = [("fisher", .method), ("weldon", .contradiction), ("bateson", .reply), ("replies", .reply)] := by
  decide +kernel

/-- Every attack of every world has a kind that fits its aim, and nothing else is reported. -/
theorem kinds_clean :
    checks w ks = [] ∧ kindNotes w ks = [] ∧ checks w1 (ksOf w1) = [] ∧ checks thin (ksOf thin) = []
      ∧ checks wGloss ksGloss = [] ∧ kindNotes wGloss ksGloss = [] ∧ checks wGloss ksGlossReid = []
      ∧ checks wB (ksOf wB) = [] ∧ checks wC ksC = [] ∧ checks wD (ksOf wD) = []
      ∧ checks wTwo (ksOf wTwo) = [] ∧ checks wWord (ksOf wWord) = [] := by
  decide +kernel

/-- No cycle in the main world, so no verdict depends on the number of rounds, under any setting. -/
theorem no_flips (r : Rules) (y : Nat) : r.flipsAt w ks y = [] :=
  r.flipsAt_of_layered w ks (by decide +kernel) y _ _ _ (by decide)

/-! ## 2. The six settings -/

def configs : List (String × Rules) :=
  [("baseline", .baseline), ("S1", .s1), ("S2", .s2), ("S3", .s3), ("S4", .s4), ("all", .all)]

/-! ## 3. Baseline is program 11 -/

/-- All switches off: the effective opinion is program 11's, for every world, table, year and
statement. -/
theorem baseline_is_program_11 (v : World) (k : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.opinionAt v k y s = v.opinionAt y s :=
  opinionAt_baseline v k y s

theorem itemTable_baseline (v : World) (k : Kinds) (y : Nat) (s : Statement) :
    Rules.baseline.itemTable v k y s = v.itemTable y s := by
  simp only [Rules.itemTable, World.itemTable, state_baseline]

theorem strengths_baseline (v : World) (k : Kinds) (y : Nat) :
    Rules.baseline.strengths v k y = v.strengths y := by
  simp only [Rules.strengths, World.strengths, state_baseline]

/-! ### The printers of program 11, with the rules -/

def attackAtR (r : Rules) (v : World) (k : Kinds) (s : Statement) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y => cell y (r.opinionAt v k y s))

def itemAtR (r : Rules) (v : World) (k : Kinds) (s : Statement) (i : Nat) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y =>
    match (r.itemTable v k y s)[i]? with
    | some (_, o, e, by_) => s!"{y}: {o} -> {e}" ++ (if by_.isEmpty then "" else s!" (undercut by {", ".intercalate by_})")
    | none => s!"{y}: not published")

def strengthsAtR (r : Rules) (v : World) (k : Kinds) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y =>
    s!"{y}: " ++ ", ".intercalate ((r.strengths v k y).map fun (id, b) => s!"{id} {b}"))

theorem attackAtR_baseline (v : World) (k : Kinds) (s : Statement) (ys : List Nat) :
    attackAtR .baseline v k s ys = attackAt v s ys := by
  simp only [attackAtR, attackAt, opinionAt_baseline]

theorem itemAtR_baseline (v : World) (k : Kinds) (s : Statement) (i : Nat) (ys : List Nat) :
    itemAtR .baseline v k s i ys = itemAt v s i ys := by
  simp only [itemAtR, itemAt, itemTable_baseline]
  rfl

theorem strengthsAtR_baseline (v : World) (k : Kinds) (ys : List Nat) :
    strengthsAtR .baseline v k ys = strengthsAt v ys := by
  simp only [strengthsAtR, strengthsAt, strengths_baseline]

/-! ## 4. The cases

What each case reads, said once and used three ways: as text (the tables), as numbers and as
verdicts (the pins). It is the `attack` column of program 11's `obsLines`, piece by piece. -/

/-- One piece of what a case reads. -/
inductive Seg
  /-- A label. -/
  | txt (t : String)
  /-- Verdict, belief and disbelief of a statement in the given years. -/
  | ops (v : World) (k : Kinds) (s : Statement) (ys : List Nat)
  /-- Original and effective weight of item `i` of a statement in the given years. -/
  | item (v : World) (k : Kinds) (s : Statement) (i : Nat) (ys : List Nat)
  /-- The strength of every attack in the given years. -/
  | strs (v : World) (k : Kinds) (ys : List Nat)

namespace Seg

/-- The text under a setting of the rules. -/
def text (r : Rules) : Seg → String
  | .txt t => t
  | .ops v k s ys => attackAtR r v k s ys
  | .item v k s i ys => itemAtR r v k s i ys
  | .strs v k ys => strengthsAtR r v k ys

/-- The text program 11 prints, with its own printers and its own evaluator. -/
def text11 : Seg → String
  | .txt t => t
  | .ops v _ s ys => attackAt v s ys
  | .item v _ s i ys => itemAt v s i ys
  | .strs v _ ys => strengthsAt v ys

/-- The numbers under a setting: belief and disbelief, effective weight, or strengths. -/
def nums (r : Rules) : Seg → List ℚ
  | .txt _ => []
  | .ops v k s ys => ys.flatMap fun y => [(r.opinionAt v k y s).belief, (r.opinionAt v k y s).disbelief]
  | .item v k s i ys => ys.map fun y => (((r.itemTable v k y s)[i]?).map (·.2.2.1)).getD (-1)
  | .strs v k ys => ys.flatMap fun y => (r.strengths v k y).map (·.2)

/-- The verdicts under a setting. -/
def verdicts (r : Rules) : Seg → List (Nat × Derivation.Verdict)
  | .ops v k s ys => ys.map fun y => (y, r.verdictAt v k y s)
  | _ => []

/-- The world and table are clean and the world has no cycle. -/
def clean : Seg → Bool
  | .txt _ => true
  | .ops v k _ _ | .item v k _ _ _ | .strs v k _ => (checks v k).isEmpty && v.layered

end Seg

theorem text_baseline : Seg.text .baseline = Seg.text11 := by
  funext g
  cases g <;> simp only [Seg.text, Seg.text11, attackAtR_baseline, itemAtR_baseline, strengthsAtR_baseline]

/-- A statement read in a world, with that world's kind table. -/
def on (v : World) (s : Statement) (ys : List Nat) : Seg := .ops v (ksOf v) s ys

def cases : List (String × List Seg) :=
  [("R1", [on w rsv [1910, 1911, 1913]]),
    ("R2", [on w rsv [1914, 1918, 1919, 1925, 1926, 1927]]),
    ("R3", [on w rsv [1927, 1928, 1940, 1960, 1962, 1965, 1966, 1970, 2026]]),
    ("R4", [on w rsv [1911, 1914, 1919, 1926, 1928, 1940, 1960, 1962, 1970]]),
    ("R5", [.txt "fowl: ", on w rsv [1950], .txt "; rabbit: ", on w rabbitVirus [1932, 1935, 1950]]),
    ("R6", [.txt "the 1932 paper as a contradiction of the statement: ", on wWord rsv [1931, 1932, 1939, 1940, 1970],
      .txt "; left out: ", on w rsv [1932]]),
    ("M1", [on w maizeTE [1949, 1950, 1951, 1952, 1953]]),
    ("M2", [on w maizeTE [1953, 1965, 1969, 1970, 1973, 1974, 1982]]),
    ("M3", [on w maizeTE [1982, 1983, 1984, 2026]]),
    ("M4", [.txt "maize: ", on w maizeTE [1968, 1969, 1974, 1975], .txt "; E. coli: ", on w bactTE [1968, 1969, 1974, 1975]]),
    ("M5", [.txt "as hypothesis: ", on w control [1951, 1956, 1965, 2026],
      .txt "; as data: ", on (mk controlAsData []) controlAsData [1951, 1956, 1965, 2026]]),
    ("G1", [on w particulate [1865, 1866, 1880, 1899]]),
    ("G2", [on w particulate [1899, 1900]]),
    ("G3", [on w particulate [1935, 1936, 1990]]),
    ("G4", [.txt "weight of the Mendel 1866 item, ", .item w ks particulate 0 [1935, 1936, 1985, 1986]]),
    ("G5", [.txt "weight of the Mendel 1866 item, ", .item w ks particulate 0 [1986, 2000, 2001, 2007],
      .txt "; strengths, ", .strs (mk particulate [aFisher, aReplies]) (ksOf (mk particulate [aFisher, aReplies])) [1986, 2001, 2007]]),
    ("G6", [.txt "weight of the Mendel 1866 item, ", .item w ks particulate 0 [2007, 2009, 2010, 2022],
      .txt "; laws: ", on w particulate [2009, 2010]]),
    ("G7", [.txt "Fisher's statement: ", on w tooGood [2010, 2022], .txt "; the replies' statement: ", on w noFraud [2010, 2022],
      .txt "; with the replies as a contradiction instead: ", on wB tooGood [2010, 2022]]),
    ("G8", [.txt "aimed at nothing: laws: ", on w particulate [1986, 1987],
      .txt "; weight of the Tschermak 1900 item, ", .item w ks particulate 3 [1986, 1987],
      .txt "; their statement: ", on w notRediscoverer [1986, 1987],
      .txt " | if entered as an undercut of the Tschermak item: weight ", .item wGloss ksGloss particulate 3 [1986, 1987],
      .txt "; laws: ", .ops wGloss ksGloss particulate [1986, 1987, 2022]]),
    ("G9", [.txt "no attack: ", on (mk particulate []) particulate [1936, 1986, 2022],
      .txt "; Fisher out: ", on (mk particulate [aWeldon, aBateson]) particulate [1936, 1986, 2022],
      .txt "; replies to Fisher out: ", on (mk particulate [aWeldon, aBateson, aFisher]) particulate [1936, 1986, 2022],
      .txt "; Weldon out: ", on (mk particulate [aFisher, aReplies]) particulate [1936, 1986, 2022],
      .txt "; Bateson out: ", on (mk particulate [aWeldon, aFisher, aReplies]) particulate [1936, 1986, 2000, 2001, 2022],
      .txt "; all in: ", on w particulate [1936, 1986, 2022]]),
    ("G10", [.txt "de Vries 1900 left out: ", on thin thinP [1900, 1902, 1936, 1986, 1990, 2000, 2001, 2022]]),
    ("G11", [on w particulate [1901, 1902, 1910],
      .txt "; strengths, ", .strs (mk particulate [aWeldon, aBateson]) (ksOf (mk particulate [aWeldon, aBateson])) [1901, 1902],
      .txt "; without Bateson's reply: ", on (mk particulate [aWeldon]) particulate [1902]])]

def caseText (r : Rules) (sg : List Seg) : String := String.join (sg.map (Seg.text r))
def caseText11 (sg : List Seg) : String := String.join (sg.map Seg.text11)
def caseNums (r : Rules) (sg : List Seg) : List ℚ := sg.flatMap (Seg.nums r)
def caseVerdicts (r : Rules) (sg : List Seg) : List (Nat × Derivation.Verdict) := sg.flatMap (Seg.verdicts r)

/-- BASELINE REPRODUCES PROGRAM 11, as text: with all switches off every case prints what program
11's own printers and evaluator print, for any case whatever. No number is computed to prove it. -/
theorem caseText_baseline (sg : List Seg) : caseText .baseline sg = caseText11 sg := by
  simp only [caseText, caseText11, text_baseline]

/-- And that text is, case by case, the `attack` line of program 11's own `obsLines`, which is
what `data/stress/11/rediscovery/cases.tsv` holds as `observed_attack`. A check by evaluation,
not a theorem; the script compares the same lines with the table again. -/
def obsLines11 : List String := cases.map fun (c, sg) => obs c "attack" (caseText11 sg)

#guard obsLines11 == obsLines.filter fun l => (l.splitOn "\t")[2]? == some "attack"
#guard cases.length == 22

/-- Every world and kind table a case reads is clean and has no cycle. -/
theorem cases_clean : (cases.flatMap (·.2)).all Seg.clean = true := by decide +kernel

/-! ## 5. Which cases change, and how -/

/-- The cases in which some number read differs from the baseline. -/
def changed (r : Rules) : List String :=
  cases.filterMap fun (c, sg) => if caseNums r sg = caseNums .baseline sg then none else some c

/-- The cases in which some verdict read differs from the baseline. -/
def verdictChanged (r : Rules) : List String :=
  cases.filterMap fun (c, sg) => if caseVerdicts r sg = caseVerdicts .baseline sg then none else some c

/-- THE GRID IN ONE LINE. S2, S3 and S4 alone change no number in any case. S1 and all-on change
the same seven cases, all of them about Mendel's laws. Fifteen cases read exactly as in program 11
under every setting. (Before the review S2 changed G8 in its variant reading, because the gloss
was read as a re-identification.) -/
theorem changed_cells :
    configs.map (fun (n, r) => (n, changed r)) =
      [("baseline", []), ("S1", ["G3", "G5", "G6", "G8", "G9", "G10", "G11"]), ("S2", []), ("S3", []),
        ("S4", []), ("all", ["G3", "G5", "G6", "G8", "G9", "G10", "G11"])] := by
  decide +kernel

/-- Fewer change a verdict. G8 changes only in its variant reading, and only under S1; G9 and G10
are the two sensitivity cases (one reply left out, one paper left out). -/
theorem verdict_changes :
    configs.map (fun (n, r) => (n, verdictChanged r)) =
      [("baseline", []), ("S1", ["G8", "G9", "G10"]), ("S2", []), ("S3", []), ("S4", []),
        ("all", ["G10"])] := by
  decide +kernel

/-- The baseline verdicts of the three cases whose verdicts change, for comparison. In G8 the
last three are the variant world; in G9 the 13th to 17th are "Bateson out". -/
theorem baseline_verdicts_G8_G9_G10 :
    (cases.filter fun p => ["G8", "G9", "G10"].contains p.1).map (fun (c, sg) => (c, caseVerdicts .baseline sg)) =
      [
        ("G8", [(1986, .established), (1987, .established), (1986, .unsupported), (1987, .unsupported), (1986, .established), (1987, .established), (2022, .established)]),
        ("G9", [(1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .unsupported), (1986, .unsupported), (2000, .unsupported), (2001, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established)]),
        ("G10", [(1900, .established), (1902, .established), (1936, .established), (1986, .unsupported), (1990, .unsupported), (2000, .unsupported), (2001, .established), (2022, .established)])] := by
  decide +kernel

/-- EVERY CHANGED VERDICT UNDER S1. G8, variant world only: the laws read "unsupported" in 1987.
G9, Bateson out: "unsupported" in 2001 and 2022 as well. G10: "unsupported" from 1936 to 2022. -/
theorem s1_changed_verdicts :
    (cases.filter fun p => ["G8", "G9", "G10"].contains p.1).map (fun (c, sg) => (c, caseVerdicts .s1 sg)) =
      [
        ("G8", [(1986, .established), (1987, .established), (1986, .unsupported), (1987, .unsupported), (1986, .established), (1987, .unsupported), (2022, .established)]),
        ("G9", [(1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .unsupported), (1986, .unsupported), (2000, .unsupported), (2001, .unsupported), (2022, .unsupported), (1936, .established), (1986, .established), (2022, .established)]),
        ("G10", [(1900, .established), (1902, .established), (1936, .unsupported), (1986, .unsupported), (1990, .unsupported), (2000, .unsupported), (2001, .unsupported), (2022, .unsupported)])] := by
  decide +kernel

/-- NO VERDICT CHANGES UNDER S2, as classified: G8 reads as in the baseline, variant world
included. With Monaghan and Corcos read as a re-identification instead, the last two verdicts
(the laws in 1987 and 2022, variant world) are "unsupported": `gloss_by_setting`, `kind_flips`. -/
theorem s2_changed_verdicts :
    (cases.filter fun p => p.1 == "G8").map (fun (c, sg) => (c, caseVerdicts .s2 sg)) =
      [
        ("G8", [(1986, .established), (1987, .established), (1986, .unsupported), (1987, .unsupported), (1986, .established), (1987, .established), (2022, .established)])] := by
  decide +kernel

/-- THE ALL-ON VERDICTS, every case, every year a case reads. Against the baseline one case
differs: G10 (established in 1986, 1990 and 2000, where the baseline reads "unsupported"). -/
theorem all_on_verdicts :
    cases.map (fun (c, sg) => (c, caseVerdicts .all sg)) =
      [
        ("R1", [(1910, .unsupported), (1911, .unsupported), (1913, .unsupported)]),
        ("R2", [(1914, .established), (1918, .established), (1919, .established), (1925, .established), (1926, .established), (1927, .established)]),
        ("R3", [(1927, .established), (1928, .established), (1940, .established), (1960, .established), (1962, .established), (1965, .established), (1966, .established), (1970, .established), (2026, .established)]),
        ("R4", [(1911, .unsupported), (1914, .established), (1919, .established), (1926, .established), (1928, .established), (1940, .established), (1960, .established), (1962, .established), (1970, .established)]),
        ("R5", [(1950, .established), (1932, .unsupported), (1935, .established), (1950, .established)]),
        ("R6", [(1931, .established), (1932, .unsupported), (1939, .unsupported), (1940, .established), (1970, .established), (1932, .established)]),
        ("M1", [(1949, .unsupported), (1950, .unsupported), (1951, .unsupported), (1952, .established), (1953, .established)]),
        ("M2", [(1953, .established), (1965, .established), (1969, .established), (1970, .established), (1973, .established), (1974, .established), (1982, .established)]),
        ("M3", [(1982, .established), (1983, .established), (1984, .established), (2026, .established)]),
        ("M4", [(1968, .established), (1969, .established), (1974, .established), (1975, .established), (1968, .unsupported), (1969, .unsupported), (1974, .established), (1975, .established)]),
        ("M5", [(1951, .unsupported), (1956, .unsupported), (1965, .unsupported), (2026, .unsupported), (1951, .unsupported), (1956, .established), (1965, .established), (2026, .established)]),
        ("G1", [(1865, .unsupported), (1866, .unsupported), (1880, .unsupported), (1899, .unsupported)]),
        ("G2", [(1899, .unsupported), (1900, .established)]),
        ("G3", [(1935, .established), (1936, .established), (1990, .established)]),
        ("G4", []),
        ("G5", []),
        ("G6", [(2009, .established), (2010, .established)]),
        ("G7", [(2010, .unsupported), (2022, .unsupported), (2010, .unsupported), (2022, .established), (2010, .contested), (2022, .contested)]),
        ("G8", [(1986, .established), (1987, .established), (1986, .unsupported), (1987, .unsupported), (1986, .established), (1987, .established), (2022, .established)]),
        ("G9", [(1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established), (1936, .unsupported), (1986, .unsupported), (2000, .unsupported), (2001, .established), (2022, .established), (1936, .established), (1986, .established), (2022, .established)]),
        ("G10", [(1900, .established), (1902, .established), (1936, .established), (1986, .established), (1990, .established), (2000, .established), (2001, .established), (2022, .established)]),
        ("G11", [(1901, .established), (1902, .established), (1910, .established), (1902, .established)])] := by
  decide +kernel

/-! ### The numbers behind the seven cases that change -/

def lawYears : List Nat := [1902, 1935, 1936, 1986, 1990, 2000, 2001, 2007, 2009, 2010, 2022]

/-- Verdict, belief and disbelief of the laws in the main world. -/
def lawsAt (r : Rules) : List (Derivation.Verdict × ℚ × ℚ) :=
  lawYears.map fun y => (r.verdictAt w ks y particulate, r.numsAt w ks y particulate)

/-- THE LAWS BY SETTING (cases G3, G6, G11). Established in every year under every setting.
Baseline, S2, S3, S4: program 11's numbers, lowest 672/787 (0.854). S1: lower throughout, lowest
120/143 (0.839) in 1986 to 2000, because Bateson's reply takes less off Weldon (disbelief 6/161
where the baseline has 3/127) and the replies to Fisher give less back. All on: no disbelief in
any year, and from 2007 exactly the un-attacked 28/31. -/
theorem laws_by_setting :
    [Rules.baseline, .s2, .s3, .s4].map lawsAt = List.replicate 4
        [(.established, 112 / 127, 3 / 127), (.established, 112 / 127, 3 / 127), (.established, 392 / 457, 13 / 457), (.established, 672 / 787, 23 / 787), (.established, 672 / 787, 23 / 787), (.established, 672 / 787, 23 / 787), (.established, 2352 / 2717, 73 / 2717), (.established, 168 / 193, 5 / 193), (.established, 168 / 193, 5 / 193), (.established, 2296 / 2641, 69 / 2641), (.established, 2968 / 3403, 87 / 3403)]
      ∧ lawsAt .s1 =
        [(.established, 20 / 23, 6 / 161), (.established, 20 / 23, 6 / 161), (.established, 70 / 83, 26 / 581), (.established, 120 / 143, 46 / 1001), (.established, 120 / 143, 46 / 1001), (.established, 120 / 143, 46 / 1001), (.established, 60 / 71, 22 / 497), (.established, 45 / 53, 16 / 371), (.established, 45 / 53, 16 / 371), (.established, 115 / 136, 3 / 68), (.established, 520 / 613, 186 / 4291)]
      ∧ lawsAt .all =
        [(.established, 28 / 31, 0), (.established, 28 / 31, 0), (.established, 98 / 111, 0), (.established, 168 / 191, 0), (.established, 168 / 191, 0), (.established, 168 / 191, 0), (.established, 147 / 164, 0), (.established, 28 / 31, 0), (.established, 28 / 31, 0), (.established, 28 / 31, 0), (.established, 28 / 31, 0)] := by
  decide +kernel

def itemYears : List Nat := [1935, 1936, 1985, 1986, 2000, 2001, 2007, 2009, 2010, 2022]

/-- The effective weight of the Mendel 1866 item in the main world. -/
def mendelAt (r : Rules) : List (Option ℚ) :=
  itemYears.map fun y => ((r.itemTable w ks y particulate)[0]?).map (·.2.2.1)

/-- THE WEIGHT OF MENDEL'S PAPER BY SETTING (cases G4, G5, G6). The same under every setting up
to 2000: 7/10, 7/20 from Fisher 1936, 7/30 from Edwards 1986. After the replies: baseline 77/150,
7/12, then 91/160 and 133/220. S1: 7/18, 7/15, then 2/5 and 77/170: exactly half of the lost
weight is back in 2007 (the baseline gives back three quarters). All on: 28/45 in 2001 and the
whole 7/10 from 2007; Pires and Branco 2010 then take nothing. -/
theorem mendel_item_by_setting :
    [Rules.baseline, .s2, .s3, .s4].map mendelAt = List.replicate 4
        ([7 / 10, 7 / 20, 7 / 20, 7 / 30, 7 / 30, 77 / 150, 7 / 12, 7 / 12, 91 / 160, 133 / 220].map some)
      ∧ mendelAt .s1 =
        [7 / 10, 7 / 20, 7 / 20, 7 / 30, 7 / 30, 7 / 18, 7 / 15, 7 / 15, 2 / 5, 77 / 170].map some
      ∧ mendelAt .all =
        [7 / 10, 7 / 20, 7 / 20, 7 / 30, 7 / 30, 28 / 45, 7 / 10, 7 / 10, 7 / 10, 7 / 10].map some
      ∧ ((7 : ℚ) / 15 - 7 / 30) / (7 / 10 - 7 / 30) = 1 / 2
      ∧ ((7 : ℚ) / 12 - 7 / 30) / (7 / 10 - 7 / 30) = 3 / 4 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by norm_num, by norm_num⟩

def strYears : List Nat := [1902, 1936, 1986, 2001, 2007, 2010, 2022]

/-- The strength of weldon, bateson, fisher, replies in the main world. -/
def strengthsOf (r : Rules) : List (List ℚ) := strYears.map fun y => (r.strengths w ks y).map (·.2)

/-- THE STRENGTHS BY SETTING. Weldon's attack, answered by Bateson: 1/5 in the baseline, 2/7 under
S1, 0 with all on. Fisher's, answered from 2001: 4/15, 1/6, 3/16, 3/22 in the baseline; 4/9, 1/3,
3/7, 6/17 under S1; 1/9 and then 0 with all on. -/
theorem strengths_by_setting :
    [Rules.baseline, .s2, .s3, .s4].map strengthsOf = List.replicate 4
        [[1 / 5, 3 / 5, 0, 0], [1 / 5, 3 / 5, 1 / 2, 0], [1 / 5, 3 / 5, 2 / 3, 0], [1 / 5, 3 / 5, 4 / 15, 3 / 5], [1 / 5, 3 / 5, 1 / 6, 3 / 4], [1 / 5, 3 / 5, 3 / 16, 3 / 4], [1 / 5, 3 / 5, 3 / 22, 9 / 11]]
      ∧ strengthsOf .s1 =
        [[2 / 7, 3 / 5, 0, 0], [2 / 7, 3 / 5, 1 / 2, 0], [2 / 7, 3 / 5, 2 / 3, 0], [2 / 7, 3 / 5, 4 / 9, 3 / 5], [2 / 7, 3 / 5, 1 / 3, 3 / 4], [2 / 7, 3 / 5, 3 / 7, 3 / 4], [2 / 7, 3 / 5, 6 / 17, 9 / 11]]
      ∧ strengthsOf .all =
        [[0, 3 / 5, 0, 0], [0, 3 / 5, 1 / 2, 0], [0, 3 / 5, 2 / 3, 0], [0, 3 / 5, 1 / 9, 3 / 5], [0, 3 / 5, 0, 3 / 4], [0, 3 / 5, 0, 3 / 4], [0, 3 / 5, 0, 9 / 11]] := by
  decide +kernel

/-- The main world with Bateson's reply left out (case G9). -/
def batesonOut : World := mk particulate [aWeldon, aFisher, aReplies]

def batesonOutAt (r : Rules) : List (Derivation.Verdict × ℚ × ℚ) :=
  [1936, 1986, 2000, 2001, 2007, 2010, 2022].map fun y =>
    (r.verdictAt batesonOut (ksOf batesonOut) y particulate, r.numsAt batesonOut (ksOf batesonOut) y particulate)

/-- G9, ONE REPLY STILL DECIDES THE VERDICT, AND FOR LONGER UNDER S1. With Bateson's reply left
out the laws read "unsupported" in 1936, 1986 and 2000 under every setting. In the baseline the
replies to Fisher bring them back in 2001. Under S1 those replies give less back, and the laws
stay "unsupported" in 2001, 2007, 2010 and 2022 (0.792 to 0.798). With all on they come back in
2001, because the replies cancel Fisher outright. -/
theorem G9_bateson_out :
    [Rules.baseline, .s2, .s3, .s4].map batesonOutAt = List.replicate 4
        [(.unsupported, 49 / 62, 13 / 124), (.unsupported, 84 / 107, 23 / 214), (.unsupported, 84 / 107, 23 / 214), (.established, 294 / 367, 73 / 734), (.established, 21 / 26, 5 / 52), (.established, 287 / 356, 69 / 712), (.established, 371 / 458, 87 / 916)]
      ∧ batesonOutAt .s1 =
        [(.unsupported, 49 / 62, 13 / 124), (.unsupported, 84 / 107, 23 / 214), (.unsupported, 84 / 107, 23 / 214), (.unsupported, 42 / 53, 11 / 106), (.unsupported, 63 / 79, 8 / 79), (.unsupported, 23 / 29, 3 / 29), (.unsupported, 364 / 457, 93 / 914)]
      ∧ batesonOutAt .all =
        [(.unsupported, 49 / 62, 13 / 124), (.unsupported, 84 / 107, 23 / 214), (.unsupported, 84 / 107, 23 / 214), (.established, 147 / 181, 17 / 181), (.established, 14 / 17, 3 / 34), (.established, 14 / 17, 3 / 34), (.established, 14 / 17, 3 / 34)] := by
  decide +kernel

def thinAt (r : Rules) : List (Derivation.Verdict × ℚ × ℚ) :=
  [1900, 1902, 1936, 1986, 1990, 2000, 2001, 2007, 2010, 2022].map fun y =>
    (r.verdictAt thin (ksOf thin) y thinP, r.numsAt thin (ksOf thin) y thinP)

/-- G10, THE THIN RECORD. One paper of 1900 left out. Baseline: "unsupported" from 1986 to 2000
(1372/1717, short by one part in a thousand). S1: "unsupported" in every year from 1936, since
these are all the years in which anything is published (0.780 to 0.798): worse. All on: established in every year, lowest 343/412 (0.833), because
Weldon's contradiction has strength 0. -/
theorem G10_thin :
    [Rules.baseline, .s2, .s3, .s4].map thinAt = List.replicate 4
        [(.established, 7 / 8, 0), (.established, 28 / 33, 1 / 33), (.established, 812 / 1007, 39 / 1007), (.unsupported, 1372 / 1717, 69 / 1717), (.unsupported, 1372 / 1717, 69 / 1717), (.unsupported, 1372 / 1717, 69 / 1717), (.established, 5012 / 6107, 219 / 6107), (.established, 364 / 439, 15 / 439), (.established, 1652 / 1997, 69 / 1997), (.established, 2156 / 2591, 87 / 2591)]
      ∧ thinAt .s1 =
        [(.established, 7 / 8, 0), (.established, 5 / 6, 1 / 21), (.unsupported, 145 / 184, 39 / 644), (.unsupported, 245 / 314, 69 / 1099), (.unsupported, 245 / 314, 69 / 1099), (.unsupported, 245 / 314, 69 / 1099), (.unsupported, 125 / 158, 33 / 553), (.unsupported, 95 / 119, 48 / 833), (.unsupported, 80 / 101, 6 / 101), (.unsupported, 365 / 458, 93 / 1603)]
      ∧ thinAt .all =
        [(.established, 7 / 8, 0), (.established, 7 / 8, 0), (.established, 203 / 242, 0), (.established, 343 / 412, 0), (.established, 343 / 412, 0), (.established, 343 / 412, 0), (.established, 322 / 373, 0), (.established, 7 / 8, 0), (.established, 7 / 8, 0), (.established, 7 / 8, 0)] := by
  decide +kernel

/-! ## 6. What holds under every setting, in every year -/

/-- S2 IS INERT IN THE MAIN WORLD: no attack is a re-identification or a failed replication.
Every statement, year and depth, whatever the other switches. -/
theorem s2_inert_main (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN w ks n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN w ks n y s :=
  r.s2_inert w ks (by decide +kernel) (by decide +kernel) n y s

/-- S2 IS INERT IN THE GLOSS WORLD TOO, as classified since the review (Monaghan and Corcos read
as `method`): every statement, year and depth, whatever the other switches. -/
theorem s2_inert_gloss (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with refuteOnReidentify := true } : Rules).opinionAtN wGloss ksGloss n y s
      = ({ r with refuteOnReidentify := false } : Rules).opinionAtN wGloss ksGloss n y s :=
  r.s2_inert wGloss ksGloss (by decide +kernel) (by decide +kernel) n y s

/-- S3 IS INERT IN THE MAIN WORLD: no attack is a retraction. -/
theorem s3_inert_main (r : Rules) (n y : Nat) (s : Statement) :
    ({ r with noticeDefinitional := true } : Rules).opinionAtN w ks n y s
      = ({ r with noticeDefinitional := false } : Rules).opinionAtN w ks n y s :=
  r.s3_inert w ks (by decide +kernel) n y s

/-- So S1, S2 and S3 together are S1 alone here. -/
theorem s123_is_s1 (n y : Nat) (s : Statement) :
    Rules.allBelief.opinionAtN w ks n y s = Rules.s1.opinionAtN w ks n y s :=
  (Rules.s2_inert .allBelief w ks (by decide +kernel) (by decide +kernel) n y s).trans
    (Rules.s3_inert { Rules.allBelief with refuteOnReidentify := false } w ks (by decide +kernel) n y s)

/-- And "all on" is S1 with S4, in every year, for every statement. -/
theorem all_is_s1_s4 (n y : Nat) (s : Statement) :
    Rules.all.opinionAtN w ks n y s
      = ({ Rules.s1 with strength := .beliefMinusDisbelief } : Rules).opinionAtN w ks n y s :=
  (Rules.s2_inert .all w ks (by decide +kernel) (by decide +kernel) n y s).trans
    (Rules.s3_inert { Rules.all with refuteOnReidentify := false } w ks (by decide +kernel) n y s)

/-- THE TEN CASES ABOUT STATEMENTS NOTHING IS AIMED AT (R1 to R5, M1 to M5): under every setting
of the switches, the sixteen combinations and any other, every year and every depth, the Rous,
rabbit, maize, bacterial and control statements read exactly as in program 11. -/
theorem unattacked_any_rule (r : Rules) (n y : Nat) :
    ∀ s ∈ [rsv, rabbitVirus, maizeTE, bactTE, control], r.opinionAtN w ks n y s = w.opinionAtN n y s := by
  intro s hs
  rw [unattacked_is_core n y s hs]
  exact r.opinionAtN_of_not_aimed w ks n y s (not_aimed s hs)

/-- A gap carries over to the statement an attack's strength is read from (S3 may re-weigh a
notice; it never moves a year). -/
theorem gap_stmtOf (r : Rules) (k : Kinds) (x : Attack) {a b : Nat}
    (h : ∀ e ∈ x.stmt.evidence, e.year ≤ a ∨ b < e.year) :
    ∀ e ∈ (r.stmtOf k x).evidence, e.year ≤ a ∨ b < e.year := by
  intro e he
  have hm : e.year ∈ (r.stmtOf k x).evidence.map (·.year) := List.mem_map_of_mem he
  rw [r.stmtOf_years k x] at hm
  obtain ⟨e', he', hy⟩ := List.mem_map.1 hm
  rw [← hy]
  exact h e' he'

/-- NO DECAY UNDER EVERY SETTING (program 11's `flat`, with the rules). If no item of `s` or of
any attacking statement appears in `(a, b]`, the opinion on `s` is the same in every year from `a`
to `b`, whatever the switches, the world and the kind table. -/
theorem flatR (r : Rules) (v : World) (k : Kinds) (s : Statement) {a b y : Nat}
    (hgap : ∀ t ∈ s :: v.attacks.map (·.stmt), ∀ e ∈ t.evidence, e.year ≤ a ∨ b < e.year)
    (ha : a ≤ y) (hb : y ≤ b) : r.opinionAt v k y s = r.opinionAt v k a s := by
  have hs := asOf_gap s (hgap s (by simp)) ha hb
  have hst := r.state_year_congr v k (y := y) (y' := a) (fun x hx =>
    asOf_gap _ (gap_stmtOf r k x (hgap x.stmt (List.mem_cons_of_mem _ (List.mem_map_of_mem hx)))) ha hb) v.depth
  unfold Rules.opinionAt Rules.opinionAtN
  rw [hst, r.effOn_year_congr k _ hs]

/-- NO DECAY, for ever, under every setting. -/
theorem flat_afterR (r : Rules) (v : World) (k : Kinds) (s : Statement) {a y : Nat}
    (hlast : ∀ t ∈ s :: v.attacks.map (·.stmt), ∀ e ∈ t.evidence, e.year ≤ a) (ha : a ≤ y) :
    r.opinionAt v k y s = r.opinionAt v k a s :=
  flatR r v k s (b := y) (fun t ht e he => Or.inl (hlast t ht e he)) ha le_rfl

/-- Before Weldon 1902 the laws read as today's core, under every setting. -/
theorem laws_before_weldon_any (r : Rules) (y : Nat) (h : y < 1902) :
    r.opinionAt w ks y particulate = particulate.opinionAt y :=
  r.opinionAt_before w ks y particulate fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ w.attacks, a.aimsAt particulate = true → ∀ e ∈ a.stmt.evidence, 1902 ≤ e.year)
        a ha hs e he)

/-- G1 UNDER EVERY SETTING: Mendel's paper reads 7/10 in each of the thirty-four ignored years,
1866 to 1899, whatever the switches. No rule here is a clock. -/
theorem mendel_ignored_any_rule (r : Rules) (y : Nat) (h1 : 1866 ≤ y) (h2 : y ≤ 1899) :
    r.numsAt w ks y particulate = (7 / 10, 0) := by
  unfold Rules.numsAt
  rw [laws_before_weldon_any r y (by omega), ← laws_before_weldon y (by omega)]
  exact laws_flat_1866_1899 y h1 h2

/-- NEVER ABOVE, under every setting: no reply lifts the laws above what their four papers give. -/
theorem laws_never_above_any (r : Rules) (y : Nat) :
    (r.opinionAt w ks y particulate).belief ≤ (particulate.opinionAt y).belief :=
  r.opinionAt_belief_le w ks y particulate (by decide +kernel)

/-- REINSTATEMENT, under every setting: the replies to Fisher never lower the laws and never add
disbelief, any year, any depth. -/
theorem replies_never_lower_any (r : Rules) (n y : Nat) :
    (r.opinionAtN w1 ks n y particulate).belief ≤ (r.opinionAtN w ks n y particulate).belief
      ∧ (r.opinionAtN w ks n y particulate).disbelief ≤ (r.opinionAtN w1 ks n y particulate).disbelief :=
  r.reinstate_of_defends w1 ks aReplies particulate (by decide +kernel) n y

/-- The laws are never contested and never refuted, in any year, under any of the six settings:
disbelief stays below 1/20. -/
theorem laws_disbelief_small (year : Nat) :
    ∀ p ∈ configs, (p.2.opinionAt w ks year particulate).disbelief < 1 / 20 := by
  intro p hp
  exact Rules.forall_opinionAt p.2 w ks (P := (·.disbelief < 1 / 20))
    ((by decide +kernel : ∀ p ∈ configs, ∀ y ∈ 0 :: w.yearsFor particulate,
      (p.2.opinionAt w ks y particulate).disbelief < 1 / 20) p hp) year

theorem laws_1900_2021_s1_all :
    ∀ r ∈ [Rules.s1, Rules.all], ∀ y ∈ List.range' 1900 122, r.verdictAt w ks y particulate = .established := by
  decide +kernel

/-- THE VERDICT ON THE LAWS DOES NOT CHANGE in the main world: established in every year from
1900, under S1 and with all on, as in program 11 (`laws_established`). -/
theorem laws_established_s1_all (y : Nat) (h : 1900 ≤ y) :
    ∀ r ∈ [Rules.s1, Rules.all], r.verdictAt w ks y particulate = .established := by
  intro r hr
  rcases Nat.lt_or_ge y 2022 with h' | h'
  · exact laws_1900_2021_s1_all r hr y (List.mem_range'_1.2 ⟨h, by omega⟩)
  · have h'' := flat_afterR r w ks particulate (a := 2022) (by decide +kernel) h'
    simp only [Rules.verdictAt, h'']
    exact (by decide +kernel : ∀ r ∈ [Rules.s1, Rules.all], (r.opinionAt w ks 2022 particulate).verdict = .established) r hr

/-! ## 7. What S1 and S4 do to a reply -/

/-- The count an attack brings against its target, by setting: Weldon's in 1902 and Fisher's in
2022. -/
def countsOf (r : Rules) : Option ℚ × Option ℚ :=
  ((List.lookup "weldon" (r.strengths w ks 1902)).map countAgainst,
    (List.lookup "fisher" (r.strengths w ks 2022)).map countAgainst)

/-- ONE REPLY, ON THE SCALE WHERE EVIDENCE ADDS. Unanswered, Weldon's paper counts 1 against the
laws and Fisher's three papers count 3 against Mendel's paper. Bateson's one review (count 3/2)
leaves Weldon 1/4 in the baseline (75 percent off), 2/5 under S1 (60 percent off), 0 with all on.
The three replies to Fisher (count 9/2) leave 3/19 (95 percent off), 6/11 (82 percent off), 0.
S1 is the rule "divide by one plus the reply's count": 1 / (1 + 3/2) = 2/5 and 3 / (1 + 9/2) =
6/11. So one review still takes more than half off the paper it answers. -/
theorem one_reply :
    (List.lookup "weldon" ((mk particulate [aWeldon]).strengths 1902)).map countAgainst = some 1
      ∧ (List.lookup "fisher" (w1.strengths 2022)).map countAgainst = some 3
      ∧ configs.map (fun (n, r) => (n, countsOf r)) =
        [("baseline", some (1 / 4), some (3 / 19)), ("S1", some (2 / 5), some (6 / 11)),
          ("S2", some (1 / 4), some (3 / 19)), ("S3", some (1 / 4), some (3 / 19)),
          ("S4", some (1 / 4), some (3 / 19)), ("all", some 0, some 0)]
      ∧ (1 : ℚ) / (1 + 3 / 2) = 2 / 5 ∧ (3 : ℚ) / (1 + 9 / 2) = 6 / 11 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by norm_num, by norm_num⟩

/-- Under S1 the dispute shows on the ATTACK, not on any statement. Fisher's attack in 2022 has
belief 6/17 and disbelief 9/17, which is "contested"; Weldon's in 1902 has 2/7 and 3/7. But a
statement asked about directly is read from its own items, so Fisher's statement still reads
"unsupported" (3/4, 0) under every setting, and case G7 stays SILENT (`all_on_verdicts`). -/
theorem dispute_on_the_attack :
    ((Rules.s1.strengthAt w ks 2022 w.depth aFisher).belief, (Rules.s1.strengthAt w ks 2022 w.depth aFisher).disbelief,
        (Rules.s1.strengthAt w ks 2022 w.depth aFisher).verdict) = (6 / 17, 9 / 17, .contested)
      ∧ ((Rules.s1.strengthAt w ks 1902 w.depth aWeldon).belief, (Rules.s1.strengthAt w ks 1902 w.depth aWeldon).disbelief)
        = (2 / 7, 3 / 7)
      ∧ configs.map (fun (_, r) => (r.verdictAt w ks 2022 tooGood, r.numsAt w ks 2022 tooGood)) =
        List.replicate 6 (.unsupported, 3 / 4, 0) := by
  decide +kernel

/-- WITH ALL ON THE ATTACKS VANISH. A reply that outweighs its attack cancels it outright. Weldon's
contradiction has strength 0 from its first day (one review against one set of observations), so
1902 and 1935 read the un-attacked 28/31 with no disbelief: case G11 expects some. Fisher's
undercut has strength 0 from 2007, so 2007, 2010 and 2022 read 28/31 as well, and Mendel's paper
is back at exactly 7/10: the record reads as if neither Weldon nor Fisher had written. -/
theorem all_on_erases :
    [1902, 1935, 2007, 2010, 2022].map (Rules.all.numsAt w ks · particulate) = List.replicate 5 (28 / 31, 0)
      ∧ ((particulate.opinionAt 2022).belief, (particulate.opinionAt 2022).disbelief) = (28 / 31, 0)
      ∧ [1902, 2007, 2010, 2022].map (Rules.all.strengths w ks ·) =
        [[("weldon", 0), ("bateson", 3 / 5), ("fisher", 0), ("replies", 0)],
          [("weldon", 0), ("bateson", 3 / 5), ("fisher", 0), ("replies", 3 / 4)],
          [("weldon", 0), ("bateson", 3 / 5), ("fisher", 0), ("replies", 3 / 4)],
          [("weldon", 0), ("bateson", 3 / 5), ("fisher", 0), ("replies", 9 / 11)]] := by
  decide +kernel

/-- Fisher's strength in 2001, 2007, 2010 and 2022 in a variant world. -/
def fisherIn (r : Rules) (v : World) (k : Kinds) : List ℚ :=
  [2001, 2007, 2010, 2022].map fun y => (List.lookup "fisher" (r.strengths v k y)).getD (-1)

/-- Program 11's four ways to file the replies to Fisher: A on the attack, B as a contradiction of
his statement, D as refuting items of his statement, C as an undercut of his 1936 paper. -/
def placements (r : Rules) : List (List ℚ) :=
  [fisherIn r wA (ksOf wA), fisherIn r wB (ksOf wB), fisherIn r wD (ksOf wD), fisherIn r wC ksC]

def placementLaws (r : Rules) : List (ℚ × ℚ) :=
  [r.numsAt wA (ksOf wA) 2022 particulate, r.numsAt wB (ksOf wB) 2022 particulate,
    r.numsAt wD (ksOf wD) 2022 particulate, r.numsAt wC ksC 2022 particulate]

/-- WHERE THE REPLY IS FILED. Baseline (program 11's `reply_aimed_four_ways`): A gives 4/15, 1/6,
3/16, 3/22; B and D agree on 4/9, 1/3, 3/7, 6/17; C gives 5/9, 8/15, 15/22, 21/31. Under S1, A, B
and D are the same to the last digit: a reply, a contradiction of the attacking statement and
refuting items on it are one thing. With S4 alone the gap between A and B, D gets wider (B and D
fall to 1/9, 0, 0, 0 and A does not move). With all on A, B and D agree again. C, the undercut of
one paper, is untouched by every switch. -/
theorem placement :
    [Rules.baseline, .s2, .s3].map placements = List.replicate 3
        [[4 / 15, 1 / 6, 3 / 16, 3 / 22], [4 / 9, 1 / 3, 3 / 7, 6 / 17], [4 / 9, 1 / 3, 3 / 7, 6 / 17], [5 / 9, 8 / 15, 15 / 22, 21 / 31]]
      ∧ placements .s1 =
        [[4 / 9, 1 / 3, 3 / 7, 6 / 17], [4 / 9, 1 / 3, 3 / 7, 6 / 17], [4 / 9, 1 / 3, 3 / 7, 6 / 17], [5 / 9, 8 / 15, 15 / 22, 21 / 31]]
      ∧ placements .s4 =
        [[4 / 15, 1 / 6, 3 / 16, 3 / 22], [1 / 9, 0, 0, 0], [1 / 9, 0, 0, 0], [5 / 9, 8 / 15, 15 / 22, 21 / 31]]
      ∧ placements .all =
        [[1 / 9, 0, 0, 0], [1 / 9, 0, 0, 0], [1 / 9, 0, 0, 0], [5 / 9, 8 / 15, 15 / 22, 21 / 31]]
      ∧ configs.map (fun (n, r) => (n, placementLaws r)) =
        [("baseline", [(2968 / 3403, 87 / 3403), (2912 / 3377, 93 / 3377), (2912 / 3377, 93 / 3377), (35 / 41, 6 / 205)]),
          ("S1", [(520 / 613, 186 / 4291), (520 / 613, 186 / 4291), (520 / 613, 186 / 4291), (125 / 149, 48 / 1043)]),
          ("S2", [(2968 / 3403, 87 / 3403), (2912 / 3377, 93 / 3377), (2912 / 3377, 93 / 3377), (35 / 41, 6 / 205)]),
          ("S3", [(2968 / 3403, 87 / 3403), (2912 / 3377, 93 / 3377), (2912 / 3377, 93 / 3377), (35 / 41, 6 / 205)]),
          ("S4", [(2968 / 3403, 87 / 3403), (112 / 127, 3 / 127), (112 / 127, 3 / 127), (35 / 41, 6 / 205)]),
          ("all", [(28 / 31, 0), (28 / 31, 0), (28 / 31, 0), (175 / 199, 0)])] := by
  decide +kernel

/-! ## 8. The kind decides S2: two flips, and what the guard cannot see -/

def glossAt (r : Rules) (k : Kinds) : List (Derivation.Verdict × ℚ × ℚ) :=
  [1986, 1987, 2001, 2022].map fun y => (r.verdictAt wGloss k y particulate, r.numsAt wGloss k y particulate)

/-- The thin record with the gloss entered, read as a re-identification (the flipped reading). -/
def thinGloss : World := mk thinP (full ++ [aMonaghan])
def ksThinGlossReid : Kinds := ksOf thinGloss [("monaghan", .reidentify)]

def thinGlossAt (r : Rules) : List (Derivation.Verdict × ℚ × ℚ) :=
  [1986, 1987, 2001, 2022].map fun y =>
    (r.verdictAt thinGloss ksThinGlossReid y thinP, r.numsAt thinGloss ksThinGlossReid y thinP)

/-- S2 ON A GLOSS. Monaghan and Corcos 1987 say Tschermak did not understand his crosses; they
dispute no count and nothing in Mendel's laws. Program 11 kept the edge out of the main world; it
is still out, and case G8 is marked on that. Entered as an undercut of the Tschermak item:

* read as `method` (the table kind since the review): S2 adds nothing, and the laws read as in
  the baseline (0.811 in 1987). With all on they stay established with no disbelief (0.843);
* read as a re-identification (the flipped reading; "his paper is not what it was taken for"):
  under S2 the review counts once against the LAWS, at 3/5. Disbelief goes from 0.038 to 0.216
  and the laws read "unsupported" in 1987, 2001 and 2022 (0.661, 0.690, 0.705). With all on:
  "unsupported" in 1987, 2001 and 2022, with disbelief 0.191, 0.163, 0.152;
* S1 alone, whatever the kind: "unsupported" in 1987 (0.793), back in 2001;
* baseline, S3, S4, whatever the kind: the laws stay established, as program 11 pinned.

So the kind decides it, the kind is a low confidence call, and nothing checks it. S2 does not
count the paper twice in the flipped reading: it is not on the laws as a refuting item, and the
checker has no note (`gloss_thin_record`). -/
theorem gloss_by_setting :
    [Rules.baseline, .s3, .s4].map (glossAt · ksGlossReid) = List.replicate 3
        [(.established, 672 / 787, 23 / 787), (.established, 4438 / 5473, 207 / 5473), (.established, 16058 / 19343, 657 / 19343), (.established, 6874 / 8179, 261 / 8179)]
      ∧ glossAt .s1 ksGlossReid =
        [(.established, 120 / 143, 46 / 1001), (.unsupported, 1585 / 1999, 828 / 13993), (.established, 805 / 1003, 396 / 7021), (.established, 2345 / 2903, 1116 / 20321)]
      ∧ glossAt .s2 ksGlossReid =
        [(.established, 672 / 787, 23 / 787), (.unsupported, 4438 / 6715, 1449 / 6715), (.unsupported, 16058 / 23285, 4599 / 23285), (.unsupported, 6874 / 9745, 1827 / 9745)]
      ∧ glossAt .all ksGlossReid =
        [(.established, 168 / 191, 0), (.unsupported, 2219 / 3254, 621 / 3254), (.unsupported, 2051 / 2816, 459 / 2816), (.unsupported, 133 / 178, 27 / 178)]
      ∧ glossAt .s2 ksGloss = glossAt .baseline ksGlossReid
      ∧ glossAt .baseline ksGloss = glossAt .baseline ksGlossReid
      ∧ glossAt .s1 ksGloss = glossAt .s1 ksGlossReid
      ∧ glossAt .all ksGloss =
        [(.established, 168 / 191, 0), (.established, 2219 / 2633, 0), (.established, 2051 / 2357, 0), (.established, 133 / 151, 0)]
        := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel⟩

/-- The flipped reading on the thin record, and what the checkers say: nothing. -/
theorem gloss_thin_record :
    thinGlossAt .baseline =
        [(.unsupported, 1372 / 1717, 69 / 1717), (.unsupported, 2506 / 3541, 207 / 3541), (.unsupported, 9926 / 13211, 657 / 13211), (.unsupported, 4438 / 5743, 261 / 5743)]
      ∧ thinGlossAt .s2 =
        [(.unsupported, 1372 / 1717, 69 / 1717), (.contested, 2506 / 4783, 1449 / 4783), (.contested, 9926 / 17153, 4599 / 17153), (.unsupported, 4438 / 7309, 1827 / 7309)]
      ∧ thinGlossAt .all =
        [(.established, 343 / 412, 0), (.contested, 1253 / 2288, 621 / 2288), (.unsupported, 1337 / 2102, 459 / 2102), (.unsupported, 91 / 136, 27 / 136)]
      ∧ recordedAgainst particulate aMonaghan = [] ∧ kindNotes wGloss ksGlossReid = []
      ∧ checks thinGloss ksThinGlossReid = []
      ∧ Rules.s2.countersAt wGloss ksGlossReid 1987 particulate =
        [("mendel-laws-not-general", ["weldon"], 1 / 5), ("tschermak-not-rediscoverer", ["monaghan"], 3 / 5)] := by
  decide +kernel

/-! ### Added at review: the main world's one doubtful kind, flipped

The first version flipped only the variant edge. The main world has one item attack, Fisher's,
kind `method` with medium confidence. Nothing in the prototype checks that call, so it is flipped
here. Not a reading of the papers: Fisher never says the result was something else, and he
repeated no cross. -/

/-- The main world's kind table with Fisher's attack given another kind. -/
def ksFisherAs (k : BioLean.Proto.AttackRules.Kind) : Kinds := Kinds.fill w [("fisher", k)]

/-- Verdict, belief and disbelief of the laws in the main world, under a kind table. -/
def lawsWith (k : Kinds) (r : Rules) : List (Derivation.Verdict × ℚ × ℚ) :=
  lawYears.map fun y => (r.verdictAt w k y particulate, r.numsAt w k y particulate)

/-- FISHER FLIPPED, MAIN WORLD. Read as a re-identification or as a failed replication, Fisher's
attack still halves Mendel's paper and now also counts his three papers against the LAWS. Under
S2 the laws read "unsupported" in 1936, 1986, 1990 and 2000 (392/509 = 0.770, then 672/971 =
0.692, disbelief 0.128 and 0.213) and come back in 2001 when the replies weaken the attack. With
all on the same years read "unsupported" (0.790, then 0.709). History and the correct column of
G3 say the laws were never in doubt. The table is clean, there is no note, no paper is counted
twice, and the two kinds give the same numbers: nothing tells a curator that this call is the
one the verdict rests on. Baseline, S1, S3 and S4 do not read the kind. -/
theorem fisher_flip :
    checks w (ksFisherAs .reidentify) = [] ∧ kindNotes w (ksFisherAs .reidentify) = []
      ∧ recordedAgainst particulate aFisher = []
      ∧ lawsWith (ksFisherAs .reidentify) .s2 =
        [(.established, 112 / 127, 3 / 127), (.established, 112 / 127, 3 / 127), (.unsupported, 392 / 509, 65 / 509), (.unsupported, 672 / 971, 207 / 971), (.unsupported, 672 / 971, 207 / 971), (.unsupported, 672 / 971, 207 / 971), (.established, 25872 / 31055, 1971 / 31055), (.established, 168 / 197, 9 / 197), (.established, 168 / 197, 9 / 197), (.established, 4264 / 5023, 1725 / 35161), (.established, 56392 / 65701, 2697 / 65701)]
      ∧ lawsWith (ksFisherAs .reidentify) .all =
        [(.established, 28 / 31, 0), (.established, 28 / 31, 0), (.unsupported, 49 / 62, 13 / 124), (.unsupported, 56 / 79, 46 / 237), (.unsupported, 56 / 79, 46 / 237), (.unsupported, 56 / 79, 46 / 237), (.established, 392 / 443, 17 / 1329), (.established, 28 / 31, 0), (.established, 28 / 31, 0), (.established, 28 / 31, 0), (.established, 28 / 31, 0)]
      ∧ lawsWith (ksFisherAs .nonreplication) .s2 = lawsWith (ksFisherAs .reidentify) .s2
      ∧ lawsWith (ksFisherAs .nonreplication) .all = lawsWith (ksFisherAs .reidentify) .all
      ∧ [Rules.baseline, .s1, .s3, .s4].map (lawsWith (ksFisherAs .reidentify)) = [Rules.baseline, .s1, .s3, .s4].map lawsAt := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel⟩

/-- No cycle, so the flipped verdicts do not depend on the number of rounds. -/
theorem fisher_flip_no_flips (r : Rules) (y : Nat) : r.flipsAt w (ksFisherAs .reidentify) y = [] :=
  r.flipsAt_of_layered w (ksFisherAs .reidentify) (by decide +kernel) y _ _ _ (by decide)

/-- A case segment with some kinds overridden. The first entry of a kind table wins, so the
override goes in front. (`checks` would then say the table lists the attack twice; that is the
only thing it says.) -/
def flipSeg (extra : Kinds) : Seg → Seg
  | .ops v k s ys => .ops v (extra ++ k) s ys
  | .item v k s i ys => .item v (extra ++ k) s i ys
  | .strs v k ys => .strs v (extra ++ k) ys
  | g => g

/-- For each case, how many of the verdicts it reads change when the kinds in `extra` replace the
table's. Cases with none are left out. -/
def flipCount (r : Rules) (extra : Kinds) : List (String × Nat) :=
  cases.filterMap fun (c, sg) =>
    let n := (((caseVerdicts r sg).zip (caseVerdicts r (sg.map (flipSeg extra)))).filter fun (a, b) => a != b).length
    if n = 0 then none else some (c, n)

/-- The three flips of a doubtful kind that the cases can see. -/
def flips : List (String × Kinds) :=
  [("fisher: method to reidentify", [("fisher", .reidentify)]),
    ("fisher: method to nonreplication", [("fisher", .nonreplication)]),
    ("monaghan: method to reidentify", [("monaghan", .reidentify)])]

/-- HOW MANY VERDICTS A DOUBTFUL KIND DECIDES (the total the cases read is printed with the
`FLIP` lines). Flip Fisher's kind and 22 of them change under S2 (G3 2, G8 4, G9 11, G10 5) and
19 with all on (G3 2, G8 4, G9 9, G10 4). Flip Monaghan and Corcos's kind and 2 change under S2
and 2 with all on, both in the variant world of G8. -/
theorem kind_flips :
    flips.map (fun (n, x) => (n, [Rules.s2, .all].map (flipCount · x))) =
      [("fisher: method to reidentify",
          [[("G3", 2), ("G8", 4), ("G9", 11), ("G10", 5)], [("G3", 2), ("G8", 4), ("G9", 9), ("G10", 4)]]),
        ("fisher: method to nonreplication",
          [[("G3", 2), ("G8", 4), ("G9", 11), ("G10", 5)], [("G3", 2), ("G8", 4), ("G9", 9), ("G10", 4)]]),
        ("monaghan: method to reidentify", [[("G8", 2)], [("G8", 2)]])] := by
  decide +kernel

/-- Under the baseline, S1, S3 and S4 no flip changes any verdict: only S2 reads the kind. -/
theorem kind_flips_only_s2 :
    flips.map (fun (_, x) => [Rules.baseline, .s1, .s3, .s4].map (flipCount · x)) =
      List.replicate 3 (List.replicate 4 []) := by
  decide +kernel

/-- The texts of the two cases whose MARK the Fisher flip would change, for the table. -/
def flipText (r : Rules) (extra : Kinds) (c : String) : String :=
  String.join ((cases.filter (·.1 == c)).map fun (_, sg) => caseText r (sg.map (flipSeg extra)))

/-- The replies to Fisher as an undercut of his 1936 paper (variant C), read as a
re-identification instead of `method`. No case reads this world. -/
def ksCReid : Kinds := ksOf wC [("replies", .reidentify)]

/-- THE THIRD DOUBTFUL KIND (variant C, low confidence). Flipped, S2 counts the three replies
against Fisher's statement: it reads "contested" in 2001 and 2022 where it read "unsupported"
(5/9, 21/31), and "unsupported" at (2/9, 7/12) in 2007. The laws stay established. No case reads
this world, so no case verdict and no mark moves. -/
theorem replies_flip_wC :
    checks wC ksCReid = []
      ∧ [2001, 2007, 2022].map (fun y => (Rules.s2.verdictAt wC ksC y tooGood, Rules.s2.numsAt wC ksC y tooGood)) =
        [(.unsupported, 5 / 9, 0), (.unsupported, 8 / 15, 0), (.unsupported, 21 / 31, 0)]
      ∧ [2001, 2007, 2022].map (fun y => (Rules.s2.verdictAt wC ksCReid y tooGood, Rules.s2.numsAt wC ksCReid y tooGood)) =
        [(.contested, 1 / 3, 2 / 5), (.unsupported, 2 / 9, 7 / 12), (.contested, 21 / 76, 45 / 76)]
      ∧ [2001, 2007, 2022].map (fun y => Rules.s2.verdictAt wC ksCReid y particulate) = List.replicate 3 .established := by
  decide +kernel

/-- PROBE, not a reading of any paper. Today's core holds Weldon 1902 on the laws as a refuting
item (`particulateToday`). Weldon 1902 is also the first paper of the too-good statement in
program 11's `tooGood1902`. If that statement's attack on Mendel's paper were given the kind
`nonreplication` (it is `method` in this study), S2 would count Weldon's paper against the laws a
second time. -/
def probeAttack : Attack := .undercut "fit" tooGood1902 "particulate" 0 mendelNote
def wProbe : World := mk particulateToday [probeAttack]
def ksProbe : Kinds := [("fit", .nonreplication)]
/-- Program 11's own double entry: Weldon 1902 as a refuting item and as a contradiction. -/
def wTwice : World := mk particulateToday [aWeldon]

/-- THE S2 GUARD MATCHES BY PMID, AND THE OLD PAPERS HAVE NONE. Eight of the thirteen papers on
the Mendel side of this record carry `pmid := 0` (1866 to 1936, and 2010). In the probe world the
checks are empty, the notes are empty, the guard finds nothing on record, and S2 moves the laws in
1902 from (49/62, 13/124) to (98/137, 26/137): disbelief 0.105 to 0.190, Weldon's paper counted
twice. The same blind spot hides program 11's frozen double count from the new note: Weldon as a
refuting item and as a contradiction reads (28/37, 6/37) under every setting, and `kindNotes`
says nothing about it. -/
theorem s2_guard_misses_old_papers :
    checks wProbe ksProbe = [] ∧ kindNotes wProbe ksProbe = [] ∧ recordedAgainst particulateToday probeAttack = []
      ∧ Rules.baseline.numsAt wProbe ksProbe 1902 particulateToday = (49 / 62, 13 / 124)
      ∧ Rules.s2.numsAt wProbe ksProbe 1902 particulateToday = (98 / 137, 26 / 137)
      ∧ ((particulate.evidence ++ lawsNotGeneral.evidence ++ defence.evidence ++ tooGood.evidence ++ noFraud.evidence
          ++ notRediscoverer.evidence).map (·.pmid)).count 0 = 8
      ∧ (particulate.evidence ++ lawsNotGeneral.evidence ++ defence.evidence ++ tooGood.evidence ++ noFraud.evidence
          ++ notRediscoverer.evidence).length = 13
      ∧ checks wTwice (ksOf wTwice) = [] ∧ wTwice.notes = []
      ∧ kindNotes wTwice (ksOf wTwice) = ["the kind table names attack fisher, which is not in this world"]
      ∧ configs.map (fun (_, r) => r.numsAt wTwice (ksOf wTwice) 1902 particulateToday) = List.replicate 6 (28 / 37, 6 / 37) := by
  decide +kernel

/-! ## 9. The end year (cases G1 and G2)

Program 11 copied the end-year mark of G1 and G2 from program 03, case R12, column A2H. Program
03 typed no withdrawal year for that case (`Rivals.lean` has no `w_R12`), so its emulation
`withdrawAt` is run here on THIS record with the empty list. -/

/-- Program 03's end-year emulation on this study's laws statement. -/
def endYearAt (y : Nat) : Opinion := (BioLean.Stress.Rivals.withdrawAt [] y particulate).opinionAt y

/-- With no year typed, the end-year reading keeps every item: it is today's core. -/
theorem end_year_keeps_all (y : Nat) :
    (BioLean.Stress.Rivals.withdrawAt [] y particulate).evidence = particulate.evidence := by
  simp [BioLean.Stress.Rivals.withdrawAt]

/-- THE END YEAR RE-RUN ON THIS RECORD: 7/10 and no verdict in 1866, 1880 and 1899, established
at 28/31 in 1900. The same as program 03's own four-item statement, as today's core, and as every
setting of the switches (`mendel_ignored_any_rule`). The three columns agree; nothing in G1 or G2
separates an end year from an attack, because nothing is withdrawn and nothing is attacked. -/
theorem end_year_rerun :
    [1865, 1866, 1880, 1899, 1900].map (fun y => ((endYearAt y).verdict, (endYearAt y).belief, (endYearAt y).disbelief)) =
        [(.unsupported, 0, 0), (.unsupported, 7 / 10, 0), (.unsupported, 7 / 10, 0), (.unsupported, 7 / 10, 0),
          (.established, 28 / 31, 0)]
      ∧ [1865, 1866, 1880, 1899, 1900].map (fun y => ((BioLean.Stress.Rivals.s_R12_data_0.opinionAt y).verdict,
          (BioLean.Stress.Rivals.s_R12_data_0.opinionAt y).belief, (BioLean.Stress.Rivals.s_R12_data_0.opinionAt y).disbelief)) =
        [(.unsupported, 0, 0), (.unsupported, 7 / 10, 0), (.unsupported, 7 / 10, 0), (.unsupported, 7 / 10, 0),
          (.established, 28 / 31, 0)]
      ∧ configs.map (fun (_, r) => [1865, 1866, 1880, 1899, 1900].map fun y =>
          (r.verdictAt w ks y particulate, r.numsAt w ks y particulate)) =
        List.replicate 6 [(.unsupported, 0, 0), (.unsupported, 7 / 10, 0), (.unsupported, 7 / 10, 0),
          (.unsupported, 7 / 10, 0), (.established, 28 / 31, 0)] := by
  decide +kernel

/-- The end-year re-run as text, for the table. -/
def endYearText (ys : List Nat) : String := "; ".intercalate (ys.map fun y => cell y (endYearAt y))

/-! ## 10. Ideas that fell with no attacking paper

One case (M5), and one statement inside another case (R6). No decay, no end year, no "abandoned"
verdict: both stay as they are, under every setting. -/

/-- M5. McClintock's control theory, entered as proposed: belief 0 and no verdict in every year,
under every setting of the switches. "Discarded after 1961" is not said, before or after. -/
theorem dropped_stay (r : Rules) (year : Nat) :
    (r.opinionAt w ks year control).belief = 0 ∧ r.verdictAt w ks year control = .unsupported := by
  have h : r.opinionAt w ks year control = w.opinionAt year control :=
    unattacked_any_rule r w.depth year control (by simp)
  simp only [Rules.verdictAt, h]
  exact control_never_moves year

/-- M5, the other curation choice: the same two papers entered as data read established from 1956
for ever, under all six settings. Nothing is aimed at them, so no switch can act. -/
theorem dropped_as_data :
    configs.map (fun (_, r) => [1951, 1956, 1965, 2026].map fun y =>
        (r.verdictAt (mk controlAsData []) (ksOf (mk controlAsData [])) y controlAsData,
          r.numsAt (mk controlAsData []) (ksOf (mk controlAsData [])) y controlAsData)) =
      List.replicate 6 [(.unsupported, 7 / 10, 0), (.established, 14 / 17, 0), (.established, 14 / 17, 0),
        (.established, 14 / 17, 0)] := by
  decide +kernel

/-- R6, the attacking statement. "The Rous agent is not a virus" (1932) lost, and no paper in the
record is aimed at it. It reads 0 before 1932 and 7/10 from 1932, with no disbelief and no verdict,
in every year under every setting: the same reading as a fresh report awaiting confirmation. -/
theorem not_virus_stays (r : Rules) (year : Nat) :
    ((r.opinionAt wWord (ksOf wWord) year notVirus).belief = 0
        ∨ (r.opinionAt wWord (ksOf wWord) year notVirus).belief = 7 / 10)
      ∧ (r.opinionAt wWord (ksOf wWord) year notVirus).disbelief = 0
      ∧ (r.opinionAt wWord (ksOf wWord) year notVirus).verdict = .unsupported :=
  r.forall_opinionAt wWord (ksOf wWord)
    (P := fun o => (o.belief = 0 ∨ o.belief = 7 / 10) ∧ o.disbelief = 0 ∧ o.verdict = .unsupported)
    (fun y hy => by
      rw [show r.opinionAt wWord (ksOf wWord) y notVirus = notVirus.opinionAt y from
        r.opinionAtN_of_not_aimed wWord (ksOf wWord) _ y notVirus (by decide +kernel)]
      exact (by decide +kernel : ∀ y ∈ 0 :: wWord.yearsFor notVirus,
        ((notVirus.opinionAt y).belief = 0 ∨ (notVirus.opinionAt y).belief = 7 / 10)
          ∧ (notVirus.opinionAt y).disbelief = 0 ∧ (notVirus.opinionAt y).verdict = .unsupported) y hy) year

theorem not_virus_from_1932 :
    configs.map (fun (_, r) => [1931, 1932, 1970, 2026].map (r.numsAt wWord (ksOf wWord) · notVirus)) =
      List.replicate 6 [(0, 0), (7 / 10, 0), (7 / 10, 0), (7 / 10, 0)] := by
  decide +kernel

/-! ## 11. The lines the script reads

`OBS <case> <setting> <text>`: `scripts/stress/attack2_rediscovery.py` joins these with program
11's cases and the predictions. -/

#eval IO.println ("\n".intercalate (configs.flatMap fun (n, r) =>
  cases.map fun (c, sg) => s!"OBS\t{c}\t{n}\t{caseText r sg}"))

#eval IO.println (obs "G1" "endyear" (endYearText [1865, 1866, 1880, 1899]) ++ "\n" ++
  obs "G2" "endyear" (endYearText [1899, 1900]))

#eval IO.println (Rules.s1.report w ks 2022 particulate)
#eval IO.println (Rules.all.report w ks 2022 particulate)
#eval IO.println (Rules.s2.report wGloss ksGlossReid 1987 particulate)
#eval IO.println (Rules.s2.report w (ksFisherAs .reidentify) 1936 particulate)

/-! `FLIP <flip> <setting> <verdicts changed> <by case>` and `FLIPTEXT <flip> <setting> <case>
<text>`: what the cases read when a doubtful kind is flipped (added at review). -/

#eval IO.println ("\n".intercalate (flips.flatMap fun (n, x) =>
  configs.map fun (cn, r) =>
    let d := flipCount r x
    s!"FLIP\t{n}\t{cn}\t{(d.map (·.2)).sum}\t{", ".intercalate (d.map fun (c, k) => s!"{c} {k}")}"))

#eval IO.println s!"VERDICTS_READ\t{((cases.map fun (_, sg) => (caseVerdicts .baseline sg).length)).sum}"

#eval IO.println ("\n".intercalate ([("S2", Rules.s2), ("all", Rules.all)].flatMap fun (cn, r) =>
  ["G3", "G10"].map fun c => s!"FLIPTEXT\tfisher: method to reidentify\t{cn}\t{c}\t{flipText r [("fisher", .reidentify)] c}"))

end BioLean.Stress.Attack2.Rediscovery
