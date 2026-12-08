import BioLean.Proto.AttackRules
import BioLean.Stress.Attack.Weights10a

/-!
# Program 11b, case study "weights10a": the four rule switches on retraction and supersession

Program 11 (`BioLean/Stress/Attack/Weights10a.lean`) re-ran program 10a's retraction and
supersession cases with attacks: 19 cases, 7 right, 4 wrong, 8 with no verdict. This file re-runs
the same 19 cases under the four switches of `BioLean/Proto/AttackRules.lean`, one at a time and all
together. Nothing is changed in program 11: the statements, the worlds, the papers, the placement
and the years are imported as they are. The only new input is a kind for every attack.

Tables: `data/stress/11b/weights10a/` (`attack_kinds.tsv` and `predicted.tsv` were written before
anything here was run; `grid.tsv`, `end_year_rows.tsv`, `dropped.tsv` and `kind_sensitivity.tsv`
are written by `scripts/stress/attack2_weights10a.py` from the `GRID`, `ENDYEAR` and `ALT` lines
this file prints).

**The switches.** S1: a reply adds, as evidence against the attacking statement. S2: a
re-identification or a failed replication undercuts its item and also counts once against the
statement. S3: a retraction notice weighs as `definitional`. S4: an attacker's strength is belief
minus disbelief. "all" is all four.

**What happened** (sections 3 to 7).

* Baseline is program 11 on every case (`baseline_is_program_11`, `baseline_reproduces`).
* S1 and S4 change no verdict in the 19 cases. S2 changes three: R01 and O02u become right, R05s
  becomes no verdict. S3 changes one: S01 becomes right. All on: 9 right, 3 wrong, 7 no verdict
  (program 11: 7, 4, 8).
* The three S2 changes rest on kinds of different quality. R01 rests on a title (Konno 2015). O02u
  rests on a reading program 11 marked unverified. R05s is lost only if the fluorophore papers are
  a re-identification and not a critique of method (`hard_kinds_other_way`).
* Harm found outside the 19 marks: under S2 human SCNT reads "contested" in 2013, because a paper
  that says Hwang's 2004 line was parthenogenetic now counts against SCNT itself
  (`scnt_contested_2013`).

Sections: 0 kinds and settings, 1 checks, 2 baseline, 3 the grid, 4 the changed verdicts, 5 the
end year, 6 harm, 7 tables.

**Added at review** (a second reader; end of section 6). Every attacking paper was read again on
Europe PMC and no kind was changed. Five theorems were added.

* `one_kind_at_a_time` (with `flips_clean`): each doubtful kind turned on its own. All three S2
  changes hang on one kind each, R01 included (Konno 2015 has no abstract; its kind is its title).
* `s2_changes_are_not_double_counts`: no S2 change counts a paper twice.
* `chrom_48_what_refutes`: in O02u it is three textbook items of 2013, not the two 1956 papers, that
  refute 48 under S2. S2 counts the whole attacking statement, so they inherit the papers' kind.
* `s2_and_s3_are_enough`: S2 with S3 alone gives the verdicts of all on.
-/

namespace BioLean.Stress.Attack2.Weights10a
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules
open BioLean.Derivation (Verdict)
open BioLean.Stress.Attack.Weights10a
open BioLean.Stress.Weights (chromR)
open BioLean.Proto.Weights (supersededAt)
open BioLean.Examples.Chemiosmosis (coupling oneClaim)

/-! ## 0. Kinds and settings -/

/-- THE KIND OF EVERY ATTACK ON AN ITEM, as `data/stress/11b/weights10a/attack_kinds.tsv` has it.
Judged from each attacking paper's abstract before anything was run. Attacks on a statement
(contradiction) and on an attack (reply) get their kind from the aim (`Kinds.fill`). -/
def itemKinds : Kinds :=
  [("redfield/ws", .method), ("basturea/ws", .reidentify), ("thorp/ws", .retraction),
    ("reaves-erb/ws", .nonreplication), ("histories/painter", .method), ("1956/painter", .nonreplication),
    ("notice/a", .retraction), ("notice/b", .retraction), ("konno/a", .reidentify), ("konno/b", .reidentify),
    ("kennedy/2004", .retraction), ("kennedy/2005", .retraction), ("kim/2004", .reidentify)] ++
  anversaNotices.map (fun r => (r.1, .retraction)) ++
  [("murch/wakefield", .retraction), ("lancet/wakefield", .retraction), ("fluor/howitz", .reidentify),
    ("fluor05/howitz", .reidentify), ("racker74/int65", .method), ("chemiosmotic/int65", .method)] ++
  (List.range 25).map fun i => (s!"notice/{i}", .retraction)

/-- The kind table of a world: the rows of `table` for its own attacks, then the kinds the aim
decides. -/
def kindsFrom (table : Kinds) (w : World) : Kinds :=
  Kinds.fill w (table.filter fun p => w.attacks.any (·.id == p.1))

/-- The kind table used everywhere except section 6. -/
def ks (w : World) : Kinds := kindsFrom itemKinds w

/-- THE KINDS THAT WERE HARD TO CALL, each read the other way (`attack_kinds.tsv` says why each was
hard). Used only in section 6. -/
def hardOtherWay : Kinds :=
  [("basturea/ws", .method), ("histories/painter", .reidentify), ("1956/painter", .method),
    ("fluor/howitz", .method), ("fluor05/howitz", .method), ("racker74/int65", .reidentify),
    ("chemiosmotic/int65", .reidentify)]

def ksHard (w : World) : Kinds :=
  kindsFrom (itemKinds.map fun p => (p.1, (hardOtherWay.lookup p.1).getD p.2)) w

/-- The six settings a case is run under. "all" has S4 as belief minus disbelief. -/
def settings : List (String × Rules) :=
  [("baseline", .baseline), ("S1", .s1), ("S2", .s2), ("S3", .s3), ("S4", .s4), ("all", .all)]

/-- Every world of the program 11 case study. -/
def allWorlds : List World :=
  [wG, wGref, wGund, wGnot, wGalt, wGK 5, wGboth, wC0, wC, wC56, wC56r, wCm, wS, wS10a, wSfull, wSfull10a, wH,
    wA, wAfull, wM, wMplus, wR1, wR, wRc, wRs, wRsplit, wRsplitC, wK, wO, wOonce, wOself, wResidue 25]

/-- The worlds the 19 cases are read from. -/
def mainWorlds : List World := [wG, wSfull, wH, wA, wM, wMplus, wC, wC56, wO, wK, wR, wRsplit, wResidue 25]

/-! ## 1. Checks -/

/-- Every attack of every world has a kind that fits its aim, and every retraction names its
notice (each notice statement here holds one item). Also for the other reading of the hard kinds. -/
theorem kinds_clean : (∀ w ∈ allWorlds, checks w (ks w) = []) ∧ (∀ w ∈ allWorlds, checks w (ksHard w) = []) := by
  decide +kernel

/-- No main world has a cycle, so no verdict here depends on the number of rounds. -/
theorem main_layered : ∀ w ∈ mainWorlds, w.layered = true := by decide +kernel

theorem no_flips (r : Rules) (y : Nat) : ∀ w ∈ mainWorlds, r.flipsAt w (ks w) y = [] := fun w hw =>
  r.flipsAt_of_layered w (ks w) (main_layered w hw) y _ _ _ (Nat.le_succ _)

/-- What the kind checker has to say, world by world. Four worlds get a note; the rest get none.
STAP (`wS`, `wSfull`): Konno 2015 undercuts both papers and counts once. `wGboth` (a variant):
the refutations are a contradiction and an undercut, and count once. `wC56r` (a variant): the 1956
papers count against 48 through S2 and again through the rivalry. -/
theorem kind_notes :
    allWorlds.map (fun w => kindNotes w (ks w)) =
      [[], [], [], [], [], [],
        ["no-arsenate counts against gfaj through reaves-erb/ws, reaves-erb>gfaj: once under S2, at its strongest"],
        [], [], [],
        ["attack 1956/painter: 46 counts against its rival 48 under S2, and the rivalry does the same"],
        [],
        ["stap-are-es counts against stap through konno/a, konno/b: once under S2, at its strongest"],
        [],
        ["stap-are-es counts against stap through konno/a, konno/b: once under S2, at its strongest"],
        [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []] := by
  decide +kernel

/-! ## 2. Baseline: every switch off is program 11 -/

/-- For every world, year and statement: the baseline setting is program 11's evaluator. -/
theorem baseline_is_program_11 (w : World) (y : Nat) (s : Statement) :
    Rules.baseline.opinionAt w (ks w) y s = w.opinionAt y s :=
  opinionAt_baseline w (ks w) y s

/-- The same for a stored rivalry read on top. -/
theorem baseline_rivals_is_program_11 (w : World) (y : Nat) (rv : Rivalry) :
    Rules.baseline.rivalOpinionsAt w (ks w) y rv = w.rivalOpinionsAt y rv := by
  simp only [Rules.rivalOpinionsAt, World.rivalOpinionsAt, opinionAt_baseline]

/-! ## 3. The grid: 19 cases, six settings -/

/-- THE 19 CASES of `data/stress/11/weights10a/cases.tsv`, in its order: the opinions each verdict
is read from (one opinion, or two for a pair of rivals), for any setting and any kind table. The
world, the year and the statement of each row are program 11's `caseRows`. -/
def rows (k : World → Kinds) : List (String × (Rules → List Opinion)) :=
  [("B02", fun r => [r.opinionAt wG (k wG) 2011 gfajS]),
   ("R02a", fun r => [r.opinionAt wG (k wG) 2012 gfajS]),
   ("R02b", fun r => [r.opinionAt wG (k wG) 2026 gfajS]),
   ("R01", fun r => [r.opinionAt wSfull (k wSfull) 2026 stapSfull]),
   ("R03", fun r => [r.opinionAt wH (k wH) 2007 scntS]),
   ("R04", fun r => [r.opinionAt wH (k wH) 2026 scntS]),
   ("D01", fun r => [r.opinionAt wA (k wA) 2026 ckit]),
   ("D06", fun r => [r.opinionAt wM (k wM) 2002 mmrT]),
   ("D06x", fun r => [r.opinionAt wMplus (k wMplus) 2010 mmrPlus]),
   ("D05", fun r => [r.opinionAt wM (k wM) 2026 mmrT]),
   ("O01", fun r => (r.rivalOpinionsAt wC (k wC) 1960 chromR).map (·.2)),
   ("O01u", fun r => [r.opinionAt wC56 (k wC56) 1960 c46, r.opinionAt wC56 (k wC56) 1960 c48]),
   ("O02", fun r => (r.rivalOpinionsAt wC (k wC) 2013 chromR).map (·.2)),
   ("O02u", fun r => [r.opinionAt wC56 (k wC56) 2013 c46, r.opinionAt wC56 (k wC56) 2013 c48]),
   ("O03", fun r => [r.opinionAt wO (k wO) 1974 oneClaim]),
   ("M2", fun r => (r.rivalOpinionsAt wK (k wK) 1965 coupling).map (·.2)),
   ("R05", fun r => [r.opinionAt wR (k wR) 2026 resvH]),
   ("R05s", fun r => [r.opinionAt wRsplit (k wRsplit) 2026 resvHH]),
   ("S01", fun r => [r.opinionAt (wResidue 25) (k (wResidue 25)) 2010 (retractedOnly 25)])]

/-- Program 11's own evaluator on the same 19 rows. -/
def program11 : List (String × List Opinion) :=
  [("B02", [wG.opinionAt 2011 gfajS]),
   ("R02a", [wG.opinionAt 2012 gfajS]),
   ("R02b", [wG.opinionAt 2026 gfajS]),
   ("R01", [wSfull.opinionAt 2026 stapSfull]),
   ("R03", [wH.opinionAt 2007 scntS]),
   ("R04", [wH.opinionAt 2026 scntS]),
   ("D01", [wA.opinionAt 2026 ckit]),
   ("D06", [wM.opinionAt 2002 mmrT]),
   ("D06x", [wMplus.opinionAt 2010 mmrPlus]),
   ("D05", [wM.opinionAt 2026 mmrT]),
   ("O01", (wC.rivalOpinionsAt 1960 chromR).map (·.2)),
   ("O01u", [wC56.opinionAt 1960 c46, wC56.opinionAt 1960 c48]),
   ("O02", (wC.rivalOpinionsAt 2013 chromR).map (·.2)),
   ("O02u", [wC56.opinionAt 2013 c46, wC56.opinionAt 2013 c48]),
   ("O03", [wO.opinionAt 1974 oneClaim]),
   ("M2", (wK.rivalOpinionsAt 1965 coupling).map (·.2)),
   ("R05", [wR.opinionAt 2026 resvH]),
   ("R05s", [wRsplit.opinionAt 2026 resvHH]),
   ("S01", [(wResidue 25).opinionAt 2010 (retractedOnly 25)])]

/-- BASELINE REPRODUCES PROGRAM 11 ON EVERY CASE: the same opinions, not only the same verdicts.
Proved from the general theorem, with no computation. -/
theorem baseline_reproduces : (rows ks).map (fun c => (c.1, c.2 .baseline)) = program11 := by
  simp only [rows, program11, List.map_cons, List.map_nil, baseline_is_program_11, baseline_rivals_is_program_11]

/-- The verdict or verdicts of every case under a setting. -/
def verdictsOf (r : Rules) (k : World → Kinds := ks) : List (String × List Verdict) :=
  (rows k).map fun c => (c.1, (c.2 r).map (·.verdict))

/-- Belief and disbelief of every case under a setting. -/
def numsOf (r : Rules) (k : World → Kinds := ks) : List (String × List (ℚ × ℚ)) :=
  (rows k).map fun c => (c.1, (c.2 r).map nums')

/-- The verdicts program 11 recorded in `observed_attack`, case by case. -/
def program11Verdicts : List (String × List Verdict) :=
  [("B02", [.unsupported]), ("R02a", [.unsupported]), ("R02b", [.unsupported]), ("R01", [.unsupported]),
    ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
    ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.contested, .contested]),
    ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
    ("O02u", [.established, .unsupported]), ("O03", [.unsupported]), ("M2", [.contested, .contested]),
    ("R05", [.unsupported]), ("R05s", [.contested]), ("S01", [.established])]

/-- Baseline: program 11's verdicts on all 19, computed by the kernel through the new evaluator. -/
theorem grid_baseline : verdictsOf .baseline = program11Verdicts := by decide +kernel

/-- S1 (a reply adds): no verdict changes. The one reply in a main world is Hubbard 2013 in R05. -/
theorem grid_S1 : verdictsOf .s1 = program11Verdicts := by decide +kernel

/-- S4 (belief minus disbelief): no verdict changes, and no number either. No attacker in a main
world has anything counted against it unless S1 is on. -/
theorem grid_S4 : verdictsOf .s4 = program11Verdicts ∧ numsOf .s4 = numsOf .baseline := by decide +kernel

/-- S2 (a re-identification or failed replication also counts against): three verdicts change.
R01 STAP: unsupported becomes REFUTED. O02u, 48 chromosomes in 2013: unsupported becomes REFUTED.
R05s resveratrol: contested becomes UNSUPPORTED. -/
theorem grid_S2 : verdictsOf .s2 =
    [("B02", [.unsupported]), ("R02a", [.unsupported]), ("R02b", [.unsupported]), ("R01", [.refuted]),
      ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
      ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.contested, .contested]),
      ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
      ("O02u", [.established, .refuted]), ("O03", [.unsupported]), ("M2", [.contested, .contested]),
      ("R05", [.unsupported]), ("R05s", [.unsupported]), ("S01", [.established])] := by
  decide +kernel

/-- S3 (a notice weighs as `definitional`): one verdict changes. S01, 25 retracted papers and
nothing else: established becomes UNSUPPORTED. -/
theorem grid_S3 : verdictsOf .s3 =
    [("B02", [.unsupported]), ("R02a", [.unsupported]), ("R02b", [.unsupported]), ("R01", [.unsupported]),
      ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
      ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.contested, .contested]),
      ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
      ("O02u", [.established, .unsupported]), ("O03", [.unsupported]), ("M2", [.contested, .contested]),
      ("R05", [.unsupported]), ("R05s", [.contested]), ("S01", [.unsupported])] := by
  decide +kernel

/-- ALL ON: the three changes of S2 and the one of S3, and nothing else. -/
theorem grid_all : verdictsOf .all =
    [("B02", [.unsupported]), ("R02a", [.unsupported]), ("R02b", [.unsupported]), ("R01", [.refuted]),
      ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
      ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.contested, .contested]),
      ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
      ("O02u", [.established, .refuted]), ("O03", [.unsupported]), ("M2", [.contested, .contested]),
      ("R05", [.unsupported]), ("R05s", [.unsupported]), ("S01", [.unsupported])] := by
  decide +kernel

/-! ## 4. The changed verdicts, with their numbers -/

/-- R01, STAP in 2026. Konno 2015 ("STAP cells are derived from ES cells") is a re-identification.
Under S2 it counts once against the claim, at strength 1/2, beside the four failed replications:
465/572 (0.813), REFUTED. S3 alone stops at 79972/99979 (0.79989): four in-vitro refutations give
exactly 4/5 only when nothing at all is left for the claim, and a notice leaves 1/1000. All on:
0.833, the dated end year's 5/6 to three decimals. -/
theorem stap_refuted :
    Rules.s2.numsAt wSfull (ks wSfull) 2026 stapSfull = (7 / 286, 465 / 572)
      ∧ Rules.s3.numsAt wSfull (ks wSfull) 2026 stapSfull = (14 / 99979, 79972 / 99979)
      ∧ Rules.all.numsAt wSfull (ks wSfull) 2026 stapSfull = (7 / 59986, 99965 / 119972)
      ∧ Rules.all.countersAt wSfull (ks wSfull) 2026 stapSfull = [("stap-are-es", ["konno/a", "konno/b"], 1 / 2)]
      ∧ Rules.s3.itemTable wSfull (ks wSfull) 2026 stapSfull =
        [(24476887, 7 / 10, 7 / 20000, ["notice/a", "konno/a"]), (24476891, 7 / 10, 7 / 20000, ["notice/b", "konno/b"]),
          (26399835, 1 / 2, 1 / 2, []), (25075303, 1 / 2, 1 / 2, []), (27292224, 1 / 2, 1 / 2, []),
          (27610221, 1 / 2, 1 / 2, [])] := by
  decide +kernel

/-- STAP by year. Under S2 and with all on it is refuted from 2016, when the last two failed
replications are in. Under S3 alone it is never refuted. -/
theorem stap_timeline :
    [Rules.s2, Rules.s3, Rules.all].map (fun r => r.timeline wSfull (ks wSfull) stapSfull [2013, 2014, 2015, 2016, 2026]) =
      [[(2013, .unsupported), (2014, .unsupported), (2015, .unsupported), (2016, .refuted), (2026, .refuted)],
        [(2013, .unsupported), (2014, .unsupported), (2015, .unsupported), (2016, .unsupported), (2026, .unsupported)],
        [(2013, .unsupported), (2014, .unsupported), (2015, .unsupported), (2016, .refuted), (2026, .refuted)]] := by
  decide +kernel

/-- WHERE KONNO 2015 IS ENTERED STILL DECIDES WHICH SWITCH WORKS. In 10a's layout Konno is a refuting
item of the claim and not an attack (`wSfull10a`). There S2 has nothing to act on and changes
nothing, and S3 alone refutes (49965/59972, 0.833). In program 11's layout (Konno as an undercut,
`wSfull`) it is the other way round. -/
theorem stap_other_layout :
    settings.map (fun c => (c.1, c.2.verdictAt wSfull10a (ks wSfull10a) 2026 stapFull10a)) =
        [("baseline", .unsupported), ("S1", .unsupported), ("S2", .unsupported), ("S3", .refuted),
          ("S4", .unsupported), ("all", .refuted)]
      ∧ Rules.s3.numsAt wSfull10a (ks wSfull10a) 2026 stapFull10a = (7 / 29986, 49965 / 59972)
      ∧ Rules.s2.numsAt wSfull10a (ks wSfull10a) 2026 stapFull10a = (7 / 136, 215 / 272) := by
  decide +kernel

/-- O02u, 48 chromosomes in 2013, the 1956 papers as the undercut (the reading program 11 marked
UNVERIFIED). As a failed replication the "46" statement counts once against 48 under S2: 1/6 for
and nothing against becomes 1/16 for and 5/8 against in 1960 (O01u, still no verdict), and 203/218
(0.931) against in 2013: REFUTED, with no rivalry. 46 is untouched: 2/3 in 1960, 14/15 in 2013. -/
theorem chrom_48_refuted :
    Rules.s2.numsAt wC56 (ks wC56) 1960 c48 = (1 / 16, 5 / 8)
      ∧ Rules.s2.numsAt wC56 (ks wC56) 2013 c48 = (1 / 436, 203 / 218)
      ∧ Rules.s2.timeline wC56 (ks wC56) c48 [1955, 1956, 1960, 2012, 2013] =
        [(1955, .unsupported), (1956, .unsupported), (1960, .unsupported), (2012, .unsupported), (2013, .refuted)]
      ∧ Rules.s2.numsAt wC56 (ks wC56) 1960 c46 = (2 / 3, 0) ∧ Rules.s2.numsAt wC56 (ks wC56) 2013 c46 = (14 / 15, 0) := by
  decide +kernel

/-- R05s, resveratrol in 2026, LOST UNDER S2. Kaeberlein 2005 and Borra 2005, read as a
re-identification, add two counts against the claim: 3/8 for and 5/16 against becomes 3/13 (0.231)
for and 15/26 (0.577) against. Belief is under 1/4, so "contested" becomes "unsupported". Under S2
the claim is unsupported in every year asked. -/
theorem resv_split_lost :
    Rules.baseline.numsAt wRsplit (ks wRsplit) 2026 resvHH = (3 / 8, 5 / 16)
      ∧ Rules.s2.numsAt wRsplit (ks wRsplit) 2026 resvHH = (3 / 13, 15 / 26)
      ∧ Rules.all.numsAt wRsplit (ks wRsplit) 2026 resvHH = (3 / 13, 15 / 26)
      ∧ Rules.s2.timeline wRsplit (ks wRsplit) resvHH [2003, 2005, 2010, 2013, 2026] =
        [(2003, .unsupported), (2005, .unsupported), (2010, .unsupported), (2013, .unsupported), (2026, .unsupported)] := by
  decide +kernel

/-- S01, 25 retracted papers and nothing else (SYNTHETIC). Under S3 each keeps 7/10000 and the
claim reads 175/10168 (0.017): unsupported, which is right. Without S3: 175/218, established. -/
theorem residues_no_longer_establish :
    Rules.s3.numsAt (wResidue 25) (ks (wResidue 25)) 2010 (retractedOnly 25) = (175 / 10168, 0)
      ∧ Rules.all.numsAt (wResidue 25) (ks (wResidue 25)) 2010 (retractedOnly 25) = (175 / 10168, 0)
      ∧ Rules.s2.numsAt (wResidue 25) (ks (wResidue 25)) 2010 (retractedOnly 25) = (175 / 218, 0) := by
  decide +kernel

/-! ### Numbers that move with no change of verdict -/

/-- GFAJ-1 (R02a in 2012, R02b in 2026). S2 adds Basturea 2012 as one count against: 3/5 becomes
9/13 (0.692) in 2012 and 19/29 becomes 57/77 (0.740) in 2026. S3 takes the paper to 1/4000 from
2025: disbelief 3999/5999, the dated end year's 2/3. All on: 11997/15997 (0.74995). Three counts
against where "refuted" needs four. -/
theorem gfaj_numbers :
    Rules.s2.numsAt wG (ks wG) 2012 gfajS = (1 / 13, 9 / 13) ∧ Rules.s2.numsAt wG (ks wG) 2026 gfajS = (1 / 77, 57 / 77)
      ∧ Rules.s3.numsAt wG (ks wG) 2026 gfajS = (1 / 11998, 3999 / 5999)
      ∧ Rules.all.numsAt wG (ks wG) 2026 gfajS = (1 / 15997, 11997 / 15997)
      ∧ [2024, 2025].map (fun y => Rules.s3.itemTable wG (ks wG) y gfajS) =
        [[(21127214, 1 / 2, 1 / 4, ["redfield/ws", "basturea/ws", "thorp/ws"])],
          [(21127214, 1 / 2, 1 / 4000, ["redfield/ws", "basturea/ws", "thorp/ws"])]] := by
  decide +kernel

/-- GFAJ-1 is refuted in no year under S2, under S3 or with all on. -/
theorem gfaj_never_refuted (year : Nat) :
    (Rules.s2.opinionAt wG (ks wG) year gfajS).verdict ≠ .refuted
      ∧ (Rules.s3.opinionAt wG (ks wG) year gfajS).verdict ≠ .refuted
      ∧ (Rules.all.opinionAt wG (ks wG) year gfajS).verdict ≠ .refuted :=
  ⟨Rules.forall_opinionAt .s2 wG (ks wG) (P := (·.verdict ≠ .refuted)) (by decide +kernel) year,
    Rules.forall_opinionAt .s3 wG (ks wG) (P := (·.verdict ≠ .refuted)) (by decide +kernel) year,
    Rules.forall_opinionAt .all wG (ks wG) (P := (·.verdict ≠ .refuted)) (by decide +kernel) year⟩

/-- HOW MANY REFUTATIONS "REFUTED" TAKES for GFAJ-1 in 2026 (SYNTHETIC count of in-vitro
refutations, as program 11's `gfaj_refutations_needed`). Program 11: 5. With S2, and with all on:
4, the dated end year's number. S3 alone leaves it at 5. Two were published. -/
theorem gfaj_refutations_needed :
    settings.map (fun c => (c.1, (List.range 8).filter fun k => c.2.verdictAt (wGK k) (ks (wGK k)) 2026 (gfajK k) = Verdict.refuted)) =
      [("baseline", [5, 6, 7]), ("S1", [5, 6, 7]), ("S2", [4, 5, 6, 7]), ("S3", [5, 6, 7]), ("S4", [5, 6, 7]),
        ("all", [4, 5, 6, 7])] := by
  decide +kernel

/-- c-kit (D01) in 2026. S3 takes it from 0.531 for and 0.328 against to 0.412 and 0.411, the
dated end year's numbers to three decimals: still contested, one unretracted paper against one
refutation. No attack is a re-identification, so S2 does nothing. -/
theorem ckit_numbers :
    Rules.s3.numsAt wA (ks wA) 2026 ckit = (11682486 / 28327493, 116515049 / 283274930)
      ∧ Rules.s2.numsAt wA (ks wA) 2026 ckit = (2141 / 4033, 6622 / 20165) := by
  decide +kernel

/-- Resveratrol with Hubbard 2013 as the reply (R05), by year. S1: the reply gives back less, 1/5
in 2013 where program 11 has 5/16. S2: disbelief appears (5/8 in 2005, 21/29 in 2010) and falls to
33/113 (0.292) when Hubbard answers, but belief is 25/113 (0.221), just under 1/4: unsupported
throughout. All on: 9/44 for, 7/22 against. -/
theorem resv_numbers :
    [Rules.s1, Rules.s2, Rules.all].map (fun r => [2003, 2005, 2010, 2013].map fun y => r.numsAt wR (ks wR) y resvH) =
      [[(1 / 2, 0), (1 / 6, 0), (1 / 8, 0), (1 / 5, 0)], [(1 / 2, 0), (1 / 16, 5 / 8), (1 / 29, 21 / 29), (25 / 113, 33 / 113)],
        [(1 / 2, 0), (1 / 16, 5 / 8), (1 / 29, 21 / 29), (9 / 44, 7 / 22)]] := by
  decide +kernel

/-! ## 5. The end year, on this record

Program 11 ran a dated end year in Lean for 13 of the 19 rows (`endYearAt`: a retracted paper
stops counting from the year of its notice) and COPIED the other six (O01, O01u, O02, O02u, O03,
M2) from program 10a's table. Here all 19 are run. The six copied rows are re-run with 10a's own
dates (`BioLean.Proto.Weights.supersessions`: Painter 1923 stops counting from 1956; the
ILLUSTRATIVE 1965 reports from 1974) on the statements of this record. For those six the
statements are 10a's, imported unchanged, so the re-run is 10a's computation again and gives 10a's
verdicts. An end year has no place for an attacking paper (Basturea 2012, Kim 2007, the
histories), so those are not in it. -/

/-- A statement asked in `y` with 10a's superseded items left out. -/
def supS (y : Nat) (s : Statement) : Statement := { s with evidence := s.evidence.filter fun e => !supersededAt y e }
/-- A rivalry asked in `y` with 10a's superseded items left out. -/
def supR (y : Nat) (r : Rivalry) : Rivalry := ⟨r.rivals.map (supS y), by simpa using r.two_le⟩

/-- The end year on each of the 19 rows, in the order of `rows`. -/
def endYearRows : List (String × List Opinion) :=
  [("B02", [endYearAt Weights.gfaj 2011]),
   ("R02a", [endYearAt Weights.gfaj 2012]),
   ("R02b", [endYearAt Weights.gfaj 2026]),
   ("R01", [endYearAt stapFull10a 2026]),
   ("R03", [endYearAt Weights.scnt 2007]),
   ("R04", [endYearAt Weights.scnt 2026]),
   ("D01", [endYearAt Weights.anversa 2026]),
   ("D06", [endYearAt Weights.mmrS 2002]),
   ("D06x", [endYearAt mmrPlus 2010]),
   ("D05", [endYearAt Weights.mmrS 2026]),
   ("O01", ((supR 1960 chromR).opinionsAt 1960).map (·.2)),
   ("O01u", ((supR 1960 chromR).opinionsAt 1960).map (·.2)),
   ("O02", ((supR 2013 chromR).opinionsAt 2013).map (·.2)),
   ("O02u", ((supR 2013 chromR).opinionsAt 2013).map (·.2)),
   ("O03", [(supS 1974 oneClaim).opinionAt 1974]),
   ("M2", ((supR 1965 coupling).opinionsAt 1965).map (·.2)),
   ("R05", [endYearAt Weights.resv 2026]),
   ("R05s", [endYearAt Weights.resv 2026]),
   ("S01", [endYearAt (retractedOnly 25) 2010])]

/-- THE END YEAR, RUN HERE ON ALL 19 ROWS. Every verdict is the one program 11 marked, the six
copied rows included. -/
theorem end_year_verdicts :
    endYearRows.map (fun c => (c.1, c.2.map (·.verdict))) =
      [("B02", [.unsupported]), ("R02a", [.contested]), ("R02b", [.unsupported]), ("R01", [.refuted]),
        ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
        ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.unsupported, .unsupported]),
        ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
        ("O02u", [.established, .refuted]), ("O03", [.established]), ("M2", [.contested, .contested]),
        ("R05", [.contested]), ("R05s", [.contested]), ("S01", [.unsupported])] := by
  decide +kernel

/-- The six re-run rows, with their numbers: 10a's, exactly. -/
theorem end_year_supersession_numbers :
    ((supR 1960 chromR).opinionsAt 1960).map (fun p => nums' p.2) = [(2 / 3, 0), (0, 2 / 3)]
      ∧ ((supR 2013 chromR).opinionsAt 2013).map (fun p => nums' p.2) = [(14 / 15, 0), (0, 14 / 15)]
      ∧ nums (supS 1974 oneClaim) 1974 = (5 / 6, 0)
      ∧ ((supR 1965 coupling).opinionsAt 1965).map (fun p => nums' p.2) = [(1 / 3, 1 / 3), (1 / 3, 1 / 3)] := by
  decide +kernel

/-! ## 6. Looking for harm -/

/-! ### S2 puts disbelief on a claim that was right -/

/-- HUMAN SCNT READS "CONTESTED" IN 2013 UNDER S2. Kim 2007 says the line of Hwang 2004 was
parthenogenetic: a re-identification of that paper. S2 counts it once against the claim "human
SCNT blastocysts give ES cells". So when Tachibana 2013 shows it can be done, the claim reads
199/541 for and 171/541 against: contested. Program 11 says unsupported there. In 2026 (row R04)
belief falls from 541/712 (0.760) to 541/883 (0.613), with 171/883 (0.194) against. The mark does
not change (no verdict either way), but the paper that exposed a false report now counts against
the true claim. -/
theorem scnt_contested_2013 :
    [Rules.baseline, Rules.s2, Rules.all].map (fun r => r.timeline wH (ks wH) scntS [2005, 2006, 2007, 2013, 2014, 2026]) =
        [[(2005, .unsupported), (2006, .unsupported), (2007, .unsupported), (2013, .unsupported), (2014, .unsupported),
            (2026, .unsupported)],
          [(2005, .unsupported), (2006, .unsupported), (2007, .unsupported), (2013, .contested), (2014, .unsupported),
            (2026, .unsupported)],
          [(2005, .unsupported), (2006, .unsupported), (2007, .unsupported), (2013, .contested), (2014, .unsupported),
            (2026, .unsupported)]]
      ∧ Rules.s2.numsAt wH (ks wH) 2013 scntS = (199 / 541, 171 / 541)
      ∧ Rules.s2.numsAt wH (ks wH) 2007 scntS = (14 / 185, 171 / 370)
      ∧ Rules.s2.numsAt wH (ks wH) 2026 scntS = (541 / 883, 171 / 883)
      ∧ Rules.all.countersAt wH (ks wH) 2026 scntS = [("hwang-line-parthenogenetic", ["kim/2004"], 1 / 2)] := by
  decide +kernel

/-! ### Does S2 count a paper twice? -/

/-- A probe that breaks program 11's once rule on purpose: Konno 2015 as a refuting item of the
STAP claim (10a's layout) AND as the undercut of both papers. -/
def wSdouble : World := { wS with statements := [stapFull10a] }

/-- THE GUARD HOLDS. With Konno entered both ways, S2 adds nothing for it: the numbers under S2 are
the baseline's, and the checker says why. (The baseline itself already counts Konno twice here, as
a refuting item and as an undercut, and reads "refuted". That is program 11's behaviour.) -/
theorem s2_does_not_count_konno_twice :
    checks wSdouble (ks wSdouble) = []
      ∧ kindNotes wSdouble (ks wSdouble) =
        ["attack konno/a: pmid 26399834 of stap-are-es is already a refuting item of stap, so S2 adds nothing for it",
          "attack konno/b: pmid 26399834 of stap-are-es is already a refuting item of stap, so S2 adds nothing for it"]
      ∧ Rules.s2.numsAt wSdouble (ks wSdouble) 2026 stapFull10a = Rules.baseline.numsAt wSdouble (ks wSdouble) 2026 stapFull10a
      ∧ Rules.baseline.numsAt wSdouble (ks wSdouble) 2026 stapFull10a = (7 / 286, 465 / 572) := by
  decide +kernel

/-- One statement, two attacks on one target: counted once. GFAJ-1 with the refutations as a
contradiction and as an undercut (`wGboth`): S2 gives the baseline's numbers. -/
theorem s2_counts_a_statement_once :
    Rules.s2.numsAt wGboth (ks wGboth) 2026 gfajS = Rules.baseline.numsAt wGboth (ks wGboth) 2026 gfajS
      ∧ Rules.s2.numsAt wGund (ks wGund) 2026 gfajS = (1 / 16, 5 / 8)
      ∧ Rules.baseline.numsAt wGund (ks wGund) 2026 gfajS = (1 / 6, 0) := by
  decide +kernel

/-- NOT GUARDED: a rival that also undercuts. In `wC56r` (a variant, not a case row) the 1956 papers
undercut Painter's count and "46" is also a stored rival of "48". Under S2 they count against 48
through S2 and again through the rivalry: 5/8 against becomes 10/13 in 1960. `kind_notes` reports
it. No verdict moves in 1960 or 2013. -/
theorem s2_and_a_rivalry_count_twice :
    Rules.baseline.rivalNumsAt wC56r (ks wC56r) 1960 chromR = [("46", 5 / 8, 1 / 16), ("48", 1 / 16, 5 / 8)]
      ∧ Rules.s2.rivalNumsAt wC56r (ks wC56r) 1960 chromR = [("46", 15 / 23, 1 / 46), ("48", 1 / 26, 10 / 13)]
      ∧ [1960, 2013].map (fun y => Rules.s2.rivalVerdictsAt wC56r (ks wC56r) y chromR) =
        [[("46", .unsupported), ("48", .unsupported)], [("46", .established), ("48", .refuted)]] := by
  decide +kernel

/-! ### Does one reply weigh too much under S1? -/

/-- THE ONE REPLY IN A MAIN WORLD: Hubbard 2013 (one in-vitro paper, one count) answers the
artefact attack of three in-vitro papers (strength 3/4, three counts). What is left of the attack:
program 11, 3/8 (3/5 of a count: four fifths removed); S1, 3/5 (3/2 counts: half removed); all on,
2/5 (2/3 of a count: 78 percent removed). So S1 alone lets one paper take off one and a half
papers. With S4 on top it takes off two and a third, nearly what multiplying did. -/
theorem one_reply_under_s1 :
    Rules.baseline.strengths wR1 (ks wR1) 2026 = [("fluor/howitz", 3 / 4)]
      ∧ settings.map (fun c => (c.1, c.2.strengths wR (ks wR) 2026)) =
        [("baseline", [("fluor/howitz", 3 / 8), ("hubbard/fluor", 1 / 2)]),
          ("S1", [("fluor/howitz", 3 / 5), ("hubbard/fluor", 1 / 2)]),
          ("S2", [("fluor/howitz", 3 / 8), ("hubbard/fluor", 1 / 2)]),
          ("S3", [("fluor/howitz", 3 / 8), ("hubbard/fluor", 1 / 2)]),
          ("S4", [("fluor/howitz", 3 / 8), ("hubbard/fluor", 1 / 2)]),
          ("all", [("fluor/howitz", 2 / 5), ("hubbard/fluor", 1 / 2)])]
      ∧ [countAgainst (3 / 4), countAgainst (3 / 8), countAgainst (3 / 5), countAgainst (2 / 5)] = [3, 3 / 5, 3 / 2, 2 / 3] := by
  decide +kernel

/-- One paper against one paper, with S1 and S4: cancelled outright. In `wRsplitC` (a variant)
Hubbard 2013 answers Pacholec 2010's contradiction. Program 11 leaves the contradiction 1/4, S1
leaves 1/3, all on leaves exactly 0. -/
theorem one_reply_cancels :
    [Rules.baseline, Rules.s1, Rules.all].map (fun r => r.strengths wRsplitC (ks wRsplitC) 2026) =
      [[("fluor05/howitz", 2 / 3), ("pacholec>resv", 1 / 4), ("hubbard/pacholec", 1 / 2)],
        [("fluor05/howitz", 2 / 3), ("pacholec>resv", 1 / 3), ("hubbard/pacholec", 1 / 2)],
        [("fluor05/howitz", 2 / 3), ("pacholec>resv", 0), ("hubbard/pacholec", 1 / 2)]] := by
  decide +kernel

/-- PLACEMENT STILL DECIDES. The same resveratrol papers with the artefact claim as a contradiction
and Hubbard 2013 as the reply to it (`wRc`, a variant): program 11 says unsupported (5/13, 3/13);
S1 says CONTESTED (2/7, 3/7), which is the answer R05 expects; all on says contested at (3/8, 1/4),
on the line. With the artefact claim as an undercut (`wR`, row R05) no setting says contested. -/
theorem resv_as_contradiction :
    settings.map (fun c => (c.1, c.2.numsAt wRc (ks wRc) 2026 resvH, c.2.verdictAt wRc (ks wRc) 2026 resvH)) =
      [("baseline", (5 / 13, 3 / 13), .unsupported), ("S1", (2 / 7, 3 / 7), .contested),
        ("S2", (5 / 13, 3 / 13), .unsupported), ("S3", (5 / 13, 3 / 13), .unsupported),
        ("S4", (5 / 13, 3 / 13), .unsupported), ("all", (3 / 8, 1 / 4), .contested)] := by
  decide +kernel

/-- The reply still never lowers the claim and never raises its disbelief, under every setting, in
every year, at every depth (`Rules.reinstate_of_defends`). -/
theorem resv_reinstated (r : Rules) (n y : Nat) :
    (r.opinionAtN wR1 (ks wR) n y resvH).belief ≤ (r.opinionAtN wR (ks wR) n y resvH).belief
      ∧ (r.opinionAtN wR (ks wR) n y resvH).disbelief ≤ (r.opinionAtN wR1 (ks wR) n y resvH).disbelief :=
  r.reinstate_of_defends wR1 (ks wR) aHubbard resvH (by decide +kernel) n y

/-! ### S3 and a partial retraction -/

/-- Murch 2004 retracted an interpretation, not the paper. As a notice under S3 it leaves Wakefield
1998 with 1/2000 from 2004, six years before the Lancet retracted the paper; the two notices
together leave 1/2000000. No verdict of a case row moves (D06x and D05 are refuted either way). -/
theorem s3_partial_retraction :
    [2003, 2004, 2010].map (fun y => (Rules.s3.itemTable wM (ks wM) y mmrT).head?) =
        [some (9500320, 1 / 2, 1 / 2, ["murch/wakefield", "lancet/wakefield"]),
          some (9500320, 1 / 2, 1 / 2000, ["murch/wakefield", "lancet/wakefield"]),
          some (9500320, 1 / 2, 1 / 2000000, ["murch/wakefield", "lancet/wakefield"])]
      ∧ [Rules.baseline, Rules.s3, Rules.all].map (fun r => r.timeline wM (ks wM) mmrT [2002, 2004, 2010, 2014]) =
        [[(2002, .contested), (2004, .unsupported), (2010, .unsupported), (2014, .refuted)],
          [(2002, .contested), (2004, .unsupported), (2010, .unsupported), (2014, .refuted)],
          [(2002, .contested), (2004, .unsupported), (2010, .unsupported), (2014, .refuted)]] := by
  decide +kernel

/-! ### Never above, under every setting -/

/-- Belief never passes the un-attacked value, for every setting, in every year. (`wO` is left
out: its attack undercuts a refuting item, as in program 11.) -/
theorem never_above (r : Rules) (y : Nat) :
    (r.opinionAt wG (ks wG) y gfajS).belief ≤ (gfajS.opinionAt y).belief
      ∧ (r.opinionAt wSfull (ks wSfull) y stapSfull).belief ≤ (stapSfull.opinionAt y).belief
      ∧ (r.opinionAt wH (ks wH) y scntS).belief ≤ (scntS.opinionAt y).belief
      ∧ (r.opinionAt wA (ks wA) y ckit).belief ≤ (ckit.opinionAt y).belief
      ∧ (r.opinionAt wM (ks wM) y mmrT).belief ≤ (mmrT.opinionAt y).belief
      ∧ (r.opinionAt wC56 (ks wC56) y c48).belief ≤ (c48.opinionAt y).belief
      ∧ (r.opinionAt wR (ks wR) y resvH).belief ≤ (resvH.opinionAt y).belief
      ∧ (r.opinionAt wRsplit (ks wRsplit) y resvHH).belief ≤ (resvHH.opinionAt y).belief :=
  ⟨r.opinionAt_belief_le wG _ y gfajS (by decide +kernel), r.opinionAt_belief_le wSfull _ y stapSfull (by decide +kernel),
    r.opinionAt_belief_le wH _ y scntS (by decide +kernel), r.opinionAt_belief_le wA _ y ckit (by decide +kernel),
    r.opinionAt_belief_le wM _ y mmrT (by decide +kernel), r.opinionAt_belief_le wC56 _ y c48 (by decide +kernel),
    r.opinionAt_belief_le wR _ y resvH (by decide +kernel), r.opinionAt_belief_le wRsplit _ y resvHH (by decide +kernel)⟩

/-! ### The kinds that were hard to call, read the other way

Seven attack edges were hard to call (`attack_kinds.tsv`). Read each the other way: Basturea 2012,
the fluorophore papers and the 1956 counts as method; the chromosome histories and Racker 1974 as
re-identification. -/

/-- With the hard kinds the other way, S2 changes ONE verdict, not three: R01 (Konno 2015 was not
hard to call). O02u is not recovered and R05s is not lost. -/
theorem hard_kinds_other_way :
    verdictsOf .s2 ksHard =
        [("B02", [.unsupported]), ("R02a", [.unsupported]), ("R02b", [.unsupported]), ("R01", [.refuted]),
          ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
          ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.contested, .contested]),
          ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
          ("O02u", [.established, .unsupported]), ("O03", [.unsupported]), ("M2", [.contested, .contested]),
          ("R05", [.unsupported]), ("R05s", [.contested]), ("S01", [.established])]
      ∧ verdictsOf .all ksHard =
        [("B02", [.unsupported]), ("R02a", [.unsupported]), ("R02b", [.unsupported]), ("R01", [.refuted]),
          ("R03", [.unsupported]), ("R04", [.unsupported]), ("D01", [.contested]), ("D06", [.contested]),
          ("D06x", [.refuted]), ("D05", [.refuted]), ("O01", [.contested, .contested]),
          ("O01u", [.unsupported, .unsupported]), ("O02", [.established, .refuted]),
          ("O02u", [.established, .unsupported]), ("O03", [.unsupported]), ("M2", [.contested, .contested]),
          ("R05", [.unsupported]), ("R05s", [.contested]), ("S01", [.unsupported])] := by
  decide +kernel

/-- Racker 1974 read as a re-identification changes nothing: in `wK` its paper is already a
refuting item of the chemical-intermediate statement (the guard), and in `wO` the item it hits is a
refuting item, not a supporting one. -/
theorem racker_kind_does_not_matter :
    kindNotes wK (ksHard wK) =
        ["attack racker74/int65: pmid 4272126 of racker74 is already a refuting item of chemical intermediate, so S2 adds nothing for it"]
      ∧ kindNotes wO (ksHard wO) =
        ["attack racker74/int65: kind reidentify, but it hits no supporting item of chemiosmotic, one claim, so S2 adds nothing"]
      ∧ Rules.s2.rivalNumsAt wK (ksHard wK) 1974 coupling = Rules.baseline.rivalNumsAt wK (ks wK) 1974 coupling
      ∧ Rules.s2.numsAt wO (ksHard wO) 1974 oneClaim = Rules.baseline.numsAt wO (ks wO) 1974 oneClaim := by
  decide +kernel

/-- The chromosome histories read as a re-identification: 48 is refuted from 2006, seven years
before the textbook items, and 46 is still not established until 2013. In 1960 (O01) nothing
changes: the first history is from 1974. -/
theorem histories_as_reidentification :
    [1956, 1960, 1973, 1974, 2005, 2006, 2012, 2013, 2015].map (fun y => Rules.s2.rivalVerdictsAt wC (ksHard wC) y chromR) =
      [[("46", .contested), ("48", .contested)], [("46", .contested), ("48", .contested)],
        [("46", .contested), ("48", .contested)], [("46", .unsupported), ("48", .unsupported)],
        [("46", .unsupported), ("48", .unsupported)], [("46", .unsupported), ("48", .refuted)],
        [("46", .unsupported), ("48", .refuted)], [("46", .established), ("48", .refuted)],
        [("46", .established), ("48", .refuted)]] := by
  decide +kernel

/-! ### One kind at a time (ADDED AT REVIEW)

`hard_kinds_other_way` turns seven kinds at once and leaves Konno 2015 alone. The reviewer re-read
every attacking paper on Europe PMC and agrees with every kind in `attack_kinds.tsv`, but Konno 2015
has no abstract either: its kind is read from its title. So each doubtful kind is turned here on its
own, Konno's included, and Murch 2004 (a partial retraction) read as no retraction at all. -/

/-- The kind table with some rows replaced. -/
def ksWith (alt : Kinds) (w : World) : Kinds :=
  kindsFrom (itemKinds.map fun p => (p.1, (alt.lookup p.1).getD p.2)) w

/-- Nine doubtful kinds, each read the other way on its own. -/
def oneFlips : List (String × Kinds) :=
  [("basturea/ws as method", [("basturea/ws", .method)]),
   ("histories/painter as reidentify", [("histories/painter", .reidentify)]),
   ("1956/painter as method", [("1956/painter", .method)]),
   ("konno/a and konno/b as method", [("konno/a", .method), ("konno/b", .method)]),
   ("kim/2004 as method", [("kim/2004", .method)]),
   ("fluor/howitz as method", [("fluor/howitz", .method)]),
   ("fluor05/howitz as method", [("fluor05/howitz", .method)]),
   ("racker74/int65 as reidentify", [("racker74/int65", .reidentify)]),
   ("murch/wakefield as method", [("murch/wakefield", .method)])]

/-- The cases whose verdict differs from the table as classified, with the verdict they get. -/
def flipDiff (alt : Kinds) (r : Rules) : List (String × List Verdict) :=
  ((verdictsOf r).zip (verdictsOf r (ksWith alt))).filterMap fun p => if p.1.2 = p.2.2 then none else some p.2

theorem flips_clean : ∀ f ∈ oneFlips, ∀ w ∈ allWorlds, checks w (ksWith f.2 w) = [] := by decide +kernel

/-- ONE DOUBTFUL KIND AT A TIME, under S2 and with all on. Six of the nine change no verdict. Three
change exactly one each, and they are the three verdicts S2 changed: without the 1956 kind O02u is
not recovered; without Konno's kind R01 is not recovered; without the 2005 fluorophore kind R05s is
not lost. So every S2 change in this study, gain or loss, hangs on one kind that one reader chose. -/
theorem one_kind_at_a_time :
    oneFlips.map (fun f => (f.1, flipDiff f.2 .s2)) =
        [("basturea/ws as method", []), ("histories/painter as reidentify", []),
          ("1956/painter as method", [("O02u", [.established, .unsupported])]),
          ("konno/a and konno/b as method", [("R01", [.unsupported])]), ("kim/2004 as method", []),
          ("fluor/howitz as method", []), ("fluor05/howitz as method", [("R05s", [.contested])]),
          ("racker74/int65 as reidentify", []), ("murch/wakefield as method", [])]
      ∧ oneFlips.map (fun f => (f.1, flipDiff f.2 .all)) =
        [("basturea/ws as method", []), ("histories/painter as reidentify", []),
          ("1956/painter as method", [("O02u", [.established, .unsupported])]),
          ("konno/a and konno/b as method", [("R01", [.unsupported])]), ("kim/2004 as method", []),
          ("fluor/howitz as method", []), ("fluor05/howitz as method", [("R05s", [.contested])]),
          ("racker74/int65 as reidentify", []), ("murch/wakefield as method", [])] := by
  decide +kernel

/-! ### The S2 changes: no double count, and what carries O02u (ADDED AT REVIEW) -/

/-- NO S2 CHANGE IS A DOUBLE COUNT. In the three worlds where S2 changes a verdict, no paper of an
attacking statement is also a refuting item of the claim (`recordedAgainst` is empty for every
attack), and each attacking statement counts once: Konno 2015 at 1/2 (one count) against STAP; the
two 2005 papers at 2/3 (two counts) and Pacholec 2010 at 1/2 (one count) against resveratrol. -/
theorem s2_changes_are_not_double_counts :
    wSfull.attacks.map (recordedAgainst stapSfull) = [[], [], [], []]
      ∧ wC56.attacks.map (recordedAgainst c48) = [[]]
      ∧ wRsplit.attacks.map (recordedAgainst resvHH) = [[], []]
      ∧ Rules.s2.countersAt wSfull (ks wSfull) 2026 stapSfull = [("stap-are-es", ["konno/a", "konno/b"], 1 / 2)]
      ∧ Rules.s2.countersAt wRsplit (ks wRsplit) 2026 resvHH =
        [("fluorophore-artefact-2005", ["fluor05/howitz"], 2 / 3), ("not-a-direct-activator", ["pacholec>resv"], 1 / 2)] := by
  decide +kernel

/-- The "46" statement with its two 1956 papers only. -/
def c46in1956 : Statement := { c46 with id := "46 in 1956", evidence := c46.evidence.filter (·.year == 1956) }
/-- A probe: the 1956 papers alone undercut Painter's count. -/
def wC56only : World := { wC56 with attacks := [.undercut "1956/painter" c46in1956 "48" 0 painterNote] }

/-- WHAT REFUTES 48 IN O02u IS NOT THE 1956 PAPERS. S2 counts the attacking STATEMENT once, at its
whole strength. The attacker here is the "46" statement: two papers of 1956 and three textbook items
of 2013. Until 2012 it weighs 2/3 (2 counts) and 48 reads 5/8 against: unsupported. In 2013 it
weighs 14/15 (14 counts, 12 of them the textbook items) and 48 is refuted. With the 1956 papers
alone as the attacker (`wC56only`) 48 is still unsupported in 2013 at 5/8. So the kind "failed
replication", which was judged for the two 1956 papers, is carried over to three textbook sentences,
and those give the verdict. This is the stored rivalry by another road (row O02 already passes
through the rivalry in program 11), not a failed replication counted once. -/
theorem chrom_48_what_refutes :
    [1960, 2012, 2013].map (fun y => Rules.s2.countersAt wC56 (ks wC56) y c48) =
        [[("46", ["1956/painter"], 2 / 3)], [("46", ["1956/painter"], 2 / 3)], [("46", ["1956/painter"], 14 / 15)]]
      ∧ [countAgainst (2 / 3), countAgainst (14 / 15)] = [2, 14]
      ∧ c46.evidence.map (fun e => (e.pmid, e.year)) = [(0, 1956), (13378517, 1956), (0, 2013), (0, 2013), (0, 2013)]
      ∧ checks wC56only (ks wC56only) = []
      ∧ Rules.s2.countersAt wC56only (ks wC56only) 2013 c48 = [("46 in 1956", ["1956/painter"], 2 / 3)]
      ∧ Rules.s2.numsAt wC56only (ks wC56only) 2013 c48 = (1 / 16, 5 / 8)
      ∧ Rules.s2.verdictAt wC56only (ks wC56only) 2013 c48 = .unsupported := by
  decide +kernel

/-! ### S2 and S3 are enough (ADDED AT REVIEW) -/

/-- S2 with S3 and nothing else. The first version did not run it. -/
def s2s3 : Rules := { refuteOnReidentify := true, noticeDefinitional := true }

/-- S2 and S3 alone give the verdicts of all on, on all 19 cases; so does S1+S2+S3 with strength as
belief. S1 and S4 add no verdict here. -/
theorem s2_and_s3_are_enough : verdictsOf s2s3 = verdictsOf .all ∧ verdictsOf .allBelief = verdictsOf .all := by
  rw [grid_all]; decide +kernel

/-! ## 7. Tables -/

/-- An exact number pair, for the table. -/
def exactNums (o : Opinion) : String := s!"{o.belief}, {o.disbelief}"

/-- A list of verdicts, for the table. -/
def showVerdicts (l : List Verdict) : String := " ; ".intercalate (l.map BioLean.Stress.Weights.vn)

/-- `GRID` lines: case, setting, observed (program 11's format), exact belief and disbelief.
`ENDYEAR` lines: case, observed. `ALT` lines: the grid with the hard kinds the other way. `FLIP`
lines (added at review): one doubtful kind turned, setting, case, verdict as classified, verdict
with the kind turned; a flip that changes nothing prints one line with an empty case. Read by
`scripts/stress/attack2_weights10a.py`. -/
def gridLines : List String :=
  ((rows ks).flatMap fun (id, f) => settings.map fun (n, r) =>
    s!"GRID\t{id}\t{n}\t{" ; ".intercalate ((f r).map obs)}\t{" ; ".intercalate ((f r).map exactNums)}") ++
  (endYearRows.map fun (id, os) => s!"ENDYEAR\t{id}\t{" ; ".intercalate (os.map obs)}") ++
  ((rows ksHard).flatMap fun (id, f) => settings.map fun (n, r) =>
    s!"ALT\t{id}\t{n}\t{" ; ".intercalate ((f r).map obs)}\t{" ; ".intercalate ((f r).map exactNums)}") ++
  (oneFlips.flatMap fun (name, alt) => settings.flatMap fun (n, r) =>
    let was := verdictsOf r
    match flipDiff alt r with
    | [] => [s!"FLIP\t{name}\t{n}\t\t\t"]
    | d => d.map fun (id, v) => s!"FLIP\t{name}\t{n}\t{id}\t{showVerdicts ((was.lookup id).getD [])}\t{showVerdicts v}")

#eval show IO Unit from do
  for l in gridLines do IO.println l

end BioLean.Stress.Attack2.Weights10a
