import BioLean.Proto.Attack
import BioLean.Stress.Weights

/-!
# Program 11, case study "weights10a": regression, retraction and better method

Program 10a (`docs/programs/10a-evidence-weights.md`) found that retracted and superseded papers
keep voting, and proposed an end year on `Evidence` (options H2 and N1, experiment E5). This file
re-runs those cases on the attack prototype (`BioLean/Proto/Attack.lean`): a paper stops counting
because another statement attacks it, never because of a date.

Case table: `data/stress/11/weights10a/cases.tsv`. Papers: `record.tsv`. Attack edges:
`attacks.tsv`. Written by `scripts/stress/attack_weights10a.py`, which reads the `CASE` lines this
file prints. Nothing here changes the core or the prototype.

"Today" is today's core on 10a's own statements, imported unchanged from `BioLean.Stress.Weights`.
"Attack" is a `World` in which each paper is entered once (program 03's rule): a paper is either an
evidence item of the claim, or evidence of a statement that attacks it. (One exception, flagged
where it occurs: Racker & Stoeckenius 1974 in section 4.) "End year" is a dated end year, emulated
in section 0 for the retraction rows; for the supersession rows it is 10a's dated N1.

**Reviewed 2026-11-14** by a second agent that did not write the case. What changed, each marked
"added at review" where it stands: (1) Basturea 2012 is a verified undercut of the GFAJ-1 paper that
the first version missed; with it the claim reads unsupported from 2012, not contested. (2) Kottler
1974 is a history the first version missed; the chromosome attack dates from 1974, not 2006.
(3) Kim 2007 is a verified misidentification of Hwang's 2004 cell line. (4) Rows R01 and D06x use
a fuller record (three more failed STAP replications; the Cochrane MMR review of 2005). (5) A dated
end year is emulated, so the comparison column is real. (6) Row R05s: the resveratrol papers with
Hubbard 2013 as a supporting item. (7) One step of evidence kind, for every paper of every row.
(8) E5 is checked clause by clause: two of its four clauses are met.

**How a retraction is entered.** A retraction notice is a paper with its own PMID. It is the one
evidence item of a statement "paper X is retracted", and that statement undercuts item X.
`EvidenceKind` has no kind for a notice. It is entered as `curatedDb` (4/5), because the fact used is
MEDLINE's curated link "Retraction of X". `Claim` cannot say "paper X is retracted" and `Kind` has no
publication, so the claim field of a notice is a PLACEHOLDER (two `Entity .chemical` values, as 10a
types a vaccine). The evaluator never reads it.

Sections: 0 helpers (with the end-year emulation and the kind-step sweep), 1 GFAJ-1 (E5),
2 chromosomes (better method), 3 the other retracted papers of 10a, 4 regression (resveratrol, the
M2 theorems, chemiosmosis as one claim), 5 what goes wrong (with the end year against attacks, the
kind-step results and E5 clause by clause), 6 tables.

All PMIDs were checked on Europe PMC on 2026-11-14, by the author and again at review (`record.tsv`
says how). PMIDs 90000000 and up are SYNTHETIC. Three chemiosmosis items are ILLUSTRATIVE, as in
`Examples/Chemiosmosis.lean`.
-/

namespace BioLean.Stress.Attack.Weights10a
open BioLean BioLean.Proto.Attack
open BioLean.Derivation (Verdict)
open BioLean.Stress.Weights (ev vn)
open BioLean.Examples.Chemiosmosis (coupling chemiosmotic chemicalIntermediate oneClaim racker74
  intermediate65)

/-! ## 0. Helpers -/

/-- PLACEHOLDER. A publication, typed as a chemical for want of a kind. -/
def paper (pmid : Nat) : Entity .chemical := ⟨s!"PMID:{pmid}", s!"publication PMID:{pmid}"⟩
/-- PLACEHOLDER. No ontology term was looked up for "retracted publication". -/
def withdrawn : Entity .chemical := ⟨"BLN:retracted_publication", "retracted publication (placeholder)"⟩

/-- A retraction notice as a statement: "paper `target` is retracted", with the notice as its one
evidence item. The kind is a parameter so that section 5 can vary it. -/
def notice (id text : String) (target pmid year : Nat) (note : String) (k : EvidenceKind := .curatedDb) :
    Statement where
  id := id
  text := text
  claim := .rel Rel.isA (paper target) withdrawn
  evidence := [ev pmid year k .supports note]

/-- Today's core: the verdict on `s` in each year, no attacks. -/
def today (s : Statement) (ys : List Nat) : List (Nat × Verdict) := ys.map fun y => (y, (s.opinionAt y).verdict)
/-- Today's core: belief and disbelief in `s` in `y`. -/
def nums (s : Statement) (y : Nat) : ℚ × ℚ := ((s.opinionAt y).belief, (s.opinionAt y).disbelief)
/-- Belief and disbelief of an opinion. -/
def nums' (o : Opinion) : ℚ × ℚ := (o.belief, o.disbelief)

/-- The world with one attack left out. A counter-attack aimed at it is then ignored. -/
def without (w : World) (id : String) : World := { w with attacks := w.attacks.filter (·.id != id) }
/-- Leave each attack out in turn: its id and the verdict on `s` in `y` without it. -/
def leaveOneOut (w : World) (y : Nat) (s : Statement) : List (String × Verdict) :=
  w.attacks.map fun a => (a.id, (without w a.id).verdictAt y s)

/-- Belief and disbelief of each rival under a stored rivalry, attacks counted. -/
def rivalNums (w : World) (y : Nat) (r : Rivalry) : List (ℚ × ℚ) :=
  (w.rivalOpinionsAt y r).map fun p => (p.2.belief, p.2.disbelief)

/-! ### A dated end year, for comparison (added at review)

Programs 03, 09 and 10a proposed an end year on `Evidence`. The owner rejected it. 10a never ran it
for retractions: its option H1 drops a retracted paper in every year, also before the retraction.
So that the comparison column is a real one, the dated version is emulated here: a paper stops
counting from the year its retraction notice was published. Supersession (10a's N1) is not
re-emulated; those rows are copied from `data/stress/10a/schemes.tsv`. -/

/-- A retracted paper and the year of its notice. Every pair is a "Retraction of" link on Europe PMC.
Wakefield 1998 gets 2010, the full retraction, not the partial one of 2004: one date per paper. -/
def retractedIn : List (Nat × Nat) :=
  [(21127214, 2025), (24476887, 2014), (24476891, 2014), (14963337, 2006), (15905366, 2006), (22955965, 2014),
   (23281411, 2018), (18202313, 2019), (20522802, 2019), (21088285, 2019), (21403094, 2019), (21546606, 2019),
   (22275487, 2019), (22851539, 2019), (9500320, 2010)]

/-- The end year of a paper, if it has one. The SYNTHETIC papers 90000000 and up end in 2010. -/
def endYear? (pmid : Nat) : Option Nat :=
  if 90000000 ≤ pmid ∧ pmid < 91000000 then some 2010 else (retractedIn.find? (·.1 == pmid)).map (·.2)

/-- The end-year emulation: `s` asked in `y`, every item whose end year has come left out. -/
def endYearAt (s : Statement) (y : Nat) : Opinion :=
  ({ s with evidence := s.evidence.filter fun e => !((endYear? e.pmid).any (· ≤ y)) }).opinionAt y

/-! ### One step of evidence kind (added at review) -/

/-- The kinds in order of weight, one name for each distinct weight:
0, 3/10, 1/2, 3/5, 7/10, 4/5, 17/20, 9/10, 999/1000. -/
def ladder : List EvidenceKind :=
  [.hypothesis, .textMined, .inVitro, .review, .mechanistic, .curatedDb, .rct, .metaAnalysis, .definitional]

def rung : EvidenceKind → Nat
  | .hypothesis => 0 | .textMined | .crossSpecies => 1 | .inVitro | .observational | .other => 2 | .review => 3
  | .mechanistic => 4 | .curatedDb | .textbook => 5 | .rct => 6 | .metaAnalysis | .ontologyAxiom => 7
  | .definitional => 8

/-- The kind one step of weight up or down, if there is one. -/
def stepKind (up : Bool) (k : EvidenceKind) : Option EvidenceKind :=
  if up then ladder[rung k + 1]? else if rung k = 0 then none else ladder[rung k - 1]?

/-- The same paper. Items with PMID 0 are told apart by their note. -/
def sameItem (a b : Evidence) : Bool := a.pmid == b.pmid && a.year == b.year && (a.pmid != 0 || a.note == b.note)

def rekindS (e : Evidence) (k : EvidenceKind) (s : Statement) : Statement :=
  { s with evidence := s.evidence.map fun x => if sameItem x e then { x with kind := k } else x }

/-- The world with paper `e` entered as kind `k` wherever it appears. -/
def rekind (w : World) (e : Evidence) (k : EvidenceKind) : World :=
  { w with statements := w.statements.map (rekindS e k)
           attacks := w.attacks.map fun a => { a with stmt := rekindS e k a.stmt } }

/-- A name for a paper in a table: its PMID, or the start of its note when it has none. -/
def label (e : Evidence) : String := if e.pmid = 0 then (e.note.take 28).toString else toString e.pmid

def dedup (es : List Evidence) : List Evidence :=
  es.foldl (fun acc e => if acc.any (sameItem e) then acc else acc ++ [e]) []

/-- Change one paper's kind by one step of weight, up or down, for every paper of `s` and of every
attacking statement: the changes that move the verdict on `s` in `y` (PMID, new kind, new verdict). -/
def kindFlips (w : World) (y : Nat) (s : Statement) : List (String × String × Verdict) :=
  (dedup (s.evidence ++ w.attacks.flatMap (·.stmt.evidence))).flatMap fun e =>
    [true, false].filterMap fun up =>
      (stepKind up e.kind).bind fun k =>
        let v := (rekind w e k).verdictAt y (rekindS e k s)
        if v = w.verdictAt y s then none else some (label e, Weights.kname k, v)

/-- The same for a stored rivalry: the changes that move any rival's verdict. -/
def kindFlipsR (w : World) (y : Nat) (r : Rivalry) : List (String × String × List Verdict) :=
  (dedup (r.rivals.flatMap (·.evidence) ++ w.attacks.flatMap (·.stmt.evidence))).flatMap fun e =>
    [true, false].filterMap fun up =>
      (stepKind up e.kind).bind fun k =>
        let r' : Rivalry := ⟨r.rivals.map (rekindS e k), by simpa using r.two_le⟩
        let v := ((rekind w e k).rivalVerdictsAt y r').map (·.2)
        if v = (w.rivalVerdictsAt y r).map (·.2) then none else some (label e, Weights.kname k, v)

/-! ## 1. GFAJ-1, arsenate in DNA (10a: B02, R02; experiment E5)

Wolfe-Simon et al., Science, online 2010-12-02, in print 2011-06-03 (PMID 21127214; Europe PMC year
2011). Redfield's technical comment, 2011 (PMID 21622706): no new data. Reaves 2012 (PMID 22773140)
and Erb 2012 (PMID 22773139): the refutations. Basturea 2012 (PMID 22798070): another explanation of
the growth Wolfe-Simon reported (added at review; the first version left it out). Science retracted
the paper on 2025-07-24 (Thorp, PMID 40705905; Europe PMC links it as "Retraction of 21127214"). -/

/-- The claim with its one paper. -/
def gfajS : Statement :=
  { Weights.gfaj with id := "gfaj", evidence := [ev 21127214 2011 .inVitro .supports "Wolfe-Simon 2011"] }

/-- The refutations, as a statement in their own right. -/
def noArsenate : Statement where
  id := "no-arsenate"
  text := "DNA of arsenate-grown GFAJ-1 has no covalently bound arsenate; the strain needs phosphate"
  claim := .notRel Rel.hasPart (Weights.dna.inCtx { taxon := Weights.gfaj1 }) Weights.arsenate
  evidence := [ev 22773140 2012 .inVitro .supports "Reaves 2012", ev 22773139 2012 .inVitro .supports "Erb 2012"]

/-- Redfield's comment: a critique of the method with no new data, so kind `hypothesis` (weight 0),
as the repo enters a paper that argues and does not measure. -/
def redfield : Statement where
  id := "redfield"
  text := "contaminating phosphate and omitted DNA purification steps cast doubt on the conclusion"
  claim := noArsenate.claim
  evidence := [ev 21622706 2011 .hypothesis .supports "Redfield 2011, technical comment, no new data"]

/-- ADDED AT REVIEW. Basturea, Harris and Deutscher 2012 name Wolfe-Simon's paper and give "an
alternative explanation for these observations": arsenate makes ribosomes break down, which supplies
phosphate, "without invoking replacement of phosphorus by arsenic in biological macromolecules".
That is an undercut of the paper, published in 2012. `Claim` cannot say "that growth has another
cause", so the claim field repeats the refutation's. -/
def basturea : Statement where
  id := "ribosome-breakdown"
  text := "the reported growth in arsenate without phosphate is explained by ribosome breakdown, which supplies phosphate"
  claim := noArsenate.claim
  evidence := [ev 22798070 2012 .inVitro .supports "Basturea 2012"]

/-- The 2025 retraction notice. -/
def thorp (k : EvidenceKind := .curatedDb) : Statement :=
  notice "gfaj-retraction" "PMID:21127214 is retracted" 21127214 40705905 2025 "Thorp 2025, Science 389:357, retraction" k

/-- ATTACK BY REFUTATION, as a contradiction of the whole claim. -/
def wGref : World where
  statements := [gfajS, noArsenate]
  attacks := [.contradict "reaves-erb>gfaj" noArsenate "gfaj"]

/-- ATTACK BY REFUTATION, read instead as an undercut of the paper ("the signal was free arsenate"). -/
def wGund : World where
  statements := [gfajS, noArsenate]
  attacks := [.undercut "reaves-erb/ws" noArsenate "gfaj" 21127214]

/-- ATTACK BY RETRACTION NOTICE alone. -/
def wGnot (k : EvidenceKind := .curatedDb) : World where
  statements := [gfajS]
  attacks := [.undercut "thorp/ws" (thorp k) "gfaj" 21127214]

/-- ATTACK BY ANOTHER EXPLANATION alone (added at review). -/
def wGalt : World where
  statements := [gfajS]
  attacks := [.undercut "basturea/ws" basturea "gfaj" 21127214]

/-- The record, each paper once: Redfield's critique (undercut, weight 0), Basturea's other
explanation (undercut), the refutations (contradiction), the retraction notice (undercut). -/
def wG (k : EvidenceKind := .curatedDb) : World where
  statements := [gfajS, noArsenate]
  attacks := [.undercut "redfield/ws" redfield "gfaj" 21127214, .undercut "basturea/ws" basturea "gfaj" 21127214,
    .contradict "reaves-erb>gfaj" noArsenate "gfaj", .undercut "thorp/ws" (thorp k) "gfaj" 21127214]

/-- SYNTHETIC COUNT (added at review). The claim with its paper and `k` in-vitro refutations, to ask
how many refutations "refuted" takes. A contradiction by an undisputed statement weighs exactly what
its papers weigh as refuting items (`gfaj_refutation_is_today`), so they are entered as items. -/
def gfajK (k : Nat) : Statement :=
  { gfajS with evidence := gfajS.evidence ++ (List.range k).map fun i => ev (92000000 + i) 2012 .inVitro .refutes "SYNTHETIC" }
/-- The two real undercuts of the paper (Basturea 2012, the 2025 notice) on that statement. -/
def wGK (k : Nat) : World where
  statements := [gfajK k]
  attacks := [.undercut "basturea/ws" basturea "gfaj" 21127214, .undercut "thorp/ws" thorp "gfaj" 21127214]

/-- The refutations used twice, as contradiction and as undercut. Breaks the once rule; run to see
whether even that refutes. -/
def wGboth : World where
  statements := [gfajS, noArsenate]
  attacks := [.undercut "reaves-erb/ws" noArsenate "gfaj" 21127214, .contradict "reaves-erb>gfaj" noArsenate "gfaj",
    .undercut "thorp/ws" thorp "gfaj" 21127214]

theorem gfaj_clean : wG.problems = [] ∧ wG.notes = [] ∧ wG.layered = true ∧ wGref.problems = []
    ∧ wGund.problems = [] ∧ wGnot.problems = [] ∧ wGalt.problems = [] ∧ wGboth.problems = [] ∧ wGboth.notes = []
    ∧ (wGK 5).problems = [] := by
  decide +kernel

/-- Today (10a's statement): unsupported with the paper alone, contested from the refutations on.
The retraction changes nothing. -/
theorem gfaj_today : today Weights.gfaj [2010, 2011, 2012, 2024, 2025, 2026] =
    [(2010, .unsupported), (2011, .unsupported), (2012, .contested), (2024, .contested), (2025, .contested),
      (2026, .contested)] := by
  decide +kernel

/-- With attacks: unsupported in every year asked. (Before Basturea 2012 was added at review this read
contested from 2012 to 2024; see `gfaj_leave_one_out`.) -/
theorem gfaj_timeline : wG.timeline gfajS [2010, 2011, 2012, 2024, 2025, 2026] =
    [(2010, .unsupported), (2011, .unsupported), (2012, .unsupported), (2024, .unsupported), (2025, .unsupported),
      (2026, .unsupported)] := by
  decide +kernel

theorem gfaj_nums : wG.numsAt 2011 gfajS = (1 / 2, 0) ∧ wG.numsAt 2012 gfajS = (1 / 10, 3 / 5)
    ∧ wG.numsAt 2026 gfajS = (1 / 58, 19 / 29) := by
  decide +kernel

/-- E5, the first two clauses. Asked in 2011 the paper keeps its weight of 1/2. Asked in 2012 it
weighs 1/4 (Basturea's other explanation, strength 1/2). Asked in 2026 it weighs 1/20 (the notice,
strength 4/5, as well). It is weakened to a twentieth, not removed. -/
theorem gfaj_items :
    wG.itemTable 2011 gfajS = [(21127214, 1 / 2, 1 / 2, ["redfield/ws", "basturea/ws", "thorp/ws"])]
      ∧ wG.itemTable 2012 gfajS = [(21127214, 1 / 2, 1 / 4, ["redfield/ws", "basturea/ws", "thorp/ws"])]
      ∧ wG.itemTable 2026 gfajS = [(21127214, 1 / 2, 1 / 20, ["redfield/ws", "basturea/ws", "thorp/ws"])] := by
  decide +kernel

theorem gfaj_strengths :
    wG.strengths 2011 = [("redfield/ws", 0), ("basturea/ws", 0), ("reaves-erb>gfaj", 0), ("thorp/ws", 0)]
      ∧ wG.strengths 2012 = [("redfield/ws", 0), ("basturea/ws", 1 / 2), ("reaves-erb>gfaj", 2 / 3), ("thorp/ws", 0)]
      ∧ wG.strengths 2026 =
        [("redfield/ws", 0), ("basturea/ws", 1 / 2), ("reaves-erb>gfaj", 2 / 3), ("thorp/ws", 4 / 5)] := by
  decide +kernel

/-- Attack by refutation, as a contradiction, IS today's core: the same numbers as 10a's statement
with the refutations entered as refuting items (`neg_against_of_supports`). -/
theorem gfaj_refutation_is_today :
    [2011, 2012, 2026].map (fun y => wGref.numsAt y gfajS) = [2011, 2012, 2026].map (nums Weights.gfaj)
      ∧ wGref.numsAt 2012 gfajS = (1 / 4, 1 / 2) := by
  decide +kernel

/-- The single attacks compared, asked in 2026. Refutation as contradiction: 1/4 against 1/2,
contested. Refutation as undercut: 1/6, no disbelief. Retraction notice: 1/10, no disbelief. Another
explanation (Basturea): 1/4, no disbelief. -/
theorem gfaj_three_attacks :
    wGref.numsAt 2026 gfajS = (1 / 4, 1 / 2) ∧ wGund.numsAt 2026 gfajS = (1 / 6, 0)
      ∧ wGnot.numsAt 2026 gfajS = (1 / 10, 0) ∧ wGalt.numsAt 2026 gfajS = (1 / 4, 0)
      ∧ [wGref, wGund, wGnot, wGalt].map (fun w => w.verdictAt 2026 gfajS) =
        [.contested, .unsupported, .unsupported, .unsupported] := by
  decide +kernel

/-- NEVER REFUTED, in any year, under any of the readings, even with the refutations counted twice.
Two in-vitro refutations weigh 4 pseudo-counts and "refuted" needs 8 (10a, `not_refuted_of_lt_eight`).
The attack layer does not move that bar. -/
theorem gfaj_never_refuted (year : Nat) :
    (wG.opinionAt year gfajS).verdict ≠ .refuted ∧ (wGund.opinionAt year gfajS).verdict ≠ .refuted
      ∧ (wGboth.opinionAt year gfajS).verdict ≠ .refuted :=
  ⟨World.forall_opinionAt wG (P := (·.verdict ≠ .refuted)) (by decide +kernel) year,
    World.forall_opinionAt wGund (P := (·.verdict ≠ .refuted)) (by decide +kernel) year,
    World.forall_opinionAt wGboth (P := (·.verdict ≠ .refuted)) (by decide +kernel) year⟩

theorem gfaj_both_2026 : wGboth.numsAt 2026 gfajS = (1 / 88, 29 / 44) := by decide +kernel

/-- Never above the paper's own 1/2, in any year. -/
theorem gfaj_never_above (y : Nat) : (wG.opinionAt y gfajS).belief ≤ (gfajS.opinionAt y).belief :=
  World.opinionAt_belief_le wG y gfajS (by decide)

/-- Leave each attack out in turn. Asked in 2026 no single attack changes the verdict. Asked in 2012
one does: without Basturea's paper the claim is contested (1/4 against 1/2), which is what the first
version of this file reported for 2012 to 2024. Redfield's comment never matters: it weighs 0. -/
theorem gfaj_leave_one_out :
    leaveOneOut wG 2026 gfajS =
        [("redfield/ws", .unsupported), ("basturea/ws", .unsupported), ("reaves-erb>gfaj", .unsupported),
          ("thorp/ws", .unsupported)]
      ∧ leaveOneOut wG 2012 gfajS =
        [("redfield/ws", .unsupported), ("basturea/ws", .contested), ("reaves-erb>gfaj", .unsupported),
          ("thorp/ws", .unsupported)]
      ∧ (without wG "basturea/ws").numsAt 2012 gfajS = (1 / 4, 1 / 2) := by
  decide +kernel

/-- HOW MANY REFUTATIONS "REFUTED" TAKES (SYNTHETIC count of in-vitro refutations, asked in 2026).
Today's core: 8. A dated end year, which removes the paper: 4. Attacks (Basturea and the notice
leave the paper a twentieth of its weight): 5. Two were published. So attacks lower the bar from 8
to 5 and an end year lowers it to 4; neither reaches "refuted" on the record as it stands. -/
theorem gfaj_refutations_needed :
    (List.range 10).filter (fun k => ((gfajK k).opinionAt 2026).verdict = .refuted) = [8, 9]
      ∧ (List.range 10).filter (fun k => (endYearAt (gfajK k) 2026).verdict = .refuted) = [4, 5, 6, 7, 8, 9]
      ∧ (List.range 10).filter (fun k => (wGK k).verdictAt 2026 (gfajK k) = .refuted) = [5, 6, 7, 8, 9]
      ∧ nums (gfajK 8) 2026 = (1 / 10, 4 / 5) ∧ nums' (endYearAt (gfajK 4) 2026) = (0, 4 / 5)
      ∧ (wGK 4).numsAt 2026 (gfajK 4) = (1 / 96, 19 / 24) ∧ (wGK 5).numsAt 2026 (gfajK 5) = (1 / 115, 19 / 23) := by
  decide +kernel

/-! ## 2. 46 against 48 human chromosomes (10a: O01, O02; option N1)

Painter 1923 (no PMID) counted 48. Tjio & Levan 1956 (no PMID) and Ford & Hamerton 1956
(PMID 13378517) counted 46. Neither 1956 paper has an abstract on Europe PMC, Crossref or OpenAlex,
and the Hereditas PDF was not reachable. Their direction is taken from two histories that were read:
Harper 2006 (PMID 16463025, abstract) and Ferguson-Smith 2015 (PMID 25810762, open full text).

Two readings, kept apart:

* `wC`, the reading that follows the rules. 46 and 48 are rivals (the stored `Rivalry`, as 10a). The
  only papers found to say "the earlier counts were a misidentification that better technique
  corrected" are three histories, so they are the attack. The earliest is Kottler 1974
  (PMID 4618149, title only), so the attack dates from 1974. (The first version of this file missed
  Kottler and dated it from 2006.)
* `wC56`, the reading the task names: the 1956 papers themselves undercut Painter's count. Whether
  their text criticises the earlier method is UNVERIFIED. No rivalry here, or the 1956 papers would
  count against 48 twice. -/

def c46 : Statement := Weights.chrom46
def c48 : Statement := Weights.chrom48
def painterNote : String := "Painter 1923, doi:10.1002/jez.1400370303"

/-- "The old counts were a miscount": three histories. Kottler 1974 was ADDED AT REVIEW (the first
version had only the two later ones, and so dated the attack from 2006). It has no abstract; its
direction is its title, "From 48 to 46: cytological technique, preconception, and the counting of
human chromosomes". -/
def method : Statement where
  id := "old-counts-miscounted"
  text := "counts before 1956 misidentified the number; cell culture, colchicine, hypotonic treatment and squashes corrected it"
  claim := c46.claim
  evidence := [ev 4618149 1974 .review .supports "Kottler 1974", ev 16463025 2006 .review .supports "Harper 2006",
    ev 25810762 2015 .review .supports "Ferguson-Smith 2015"]

/-- Today, as a world: the stored rivalry, no attack. -/
def wC0 : World where
  statements := [c46, c48]
  rivalries := [Weights.chromR]

/-- The rule-following reading: the rivalry, and the histories undercut Painter's count. -/
def wC : World where
  statements := [c46, c48]
  attacks := [.undercut "histories/painter" method "48" 0 painterNote]
  rivalries := [Weights.chromR]

/-- The 1956 papers (the "46" statement) undercut Painter's count. No rivalry. -/
def wC56 : World where
  statements := [c46, c48]
  attacks := [.undercut "1956/painter" c46 "48" 0 painterNote]

/-- The same with the rivalry: the 1956 papers then count against 48 twice. -/
def wC56r : World where
  statements := [c46, c48]
  attacks := [.undercut "1956/painter" c46 "48" 0 painterNote]
  rivalries := [Weights.chromR]

/-- The rivalry written as two attacks, each rival contradicting the other. This is a cycle. -/
def wCm : World where
  statements := [c46, c48]
  attacks := Attack.rivals Weights.chromR

theorem chrom_clean : wC.problems = [] ∧ wC.notes = [] ∧ wC.layered = true ∧ wC56.problems = []
    ∧ wC56.notes = [] ∧ wC56r.problems = [] ∧ wC56r.notes = [] ∧ wCm.problems = [] := by
  decide +kernel

/-- Today (10a, O01 and O02): both contested from 1956 until the textbook items of 2013. -/
theorem chrom_today :
    [1955, 1956, 1960, 2012, 2013].map (fun y => (Weights.chromR.asOf y).verdicts) =
      [[("46", .unsupported), ("48", .unsupported)], [("46", .contested), ("48", .contested)],
        [("46", .contested), ("48", .contested)], [("46", .contested), ("48", .contested)],
        [("46", .established), ("48", .refuted)]] := by
  decide +kernel

/-- A world with the stored rivalry and no attack is today's core. -/
theorem chrom_no_attack_is_today :
    [1960, 2013].map (fun y => wC0.rivalVerdictsAt y Weights.chromR) =
      [1960, 2013].map (fun y => (Weights.chromR.asOf y).verdicts) := by
  decide +kernel

/-- The rule-following reading. Nothing changes until the first history is published in 1974: both
stay contested for eighteen years (1956 to 1973). From 1974 both are unsupported. From 2013, with the
textbook items, the verdicts are right. -/
theorem chrom_timeline :
    [1956, 1960, 1973, 1974, 2005, 2006, 2012, 2013, 2015].map (fun y => wC.rivalVerdictsAt y Weights.chromR) =
      [[("46", .contested), ("48", .contested)], [("46", .contested), ("48", .contested)],
        [("46", .contested), ("48", .contested)], [("46", .unsupported), ("48", .unsupported)],
        [("46", .unsupported), ("48", .unsupported)], [("46", .unsupported), ("48", .unsupported)],
        [("46", .unsupported), ("48", .unsupported)], [("46", .established), ("48", .refuted)],
        [("46", .established), ("48", .refuted)]] := by
  decide +kernel

theorem chrom_nums :
    rivalNums wC 1960 Weights.chromR = [(1 / 2, 1 / 4), (1 / 4, 1 / 2)]
      ∧ rivalNums wC 1974 Weights.chromR = [(8 / 13, 1 / 13), (1 / 13, 8 / 13)]
      ∧ rivalNums wC 2006 Weights.chromR = [(7 / 11, 1 / 22), (1 / 22, 7 / 11)]
      ∧ rivalNums wC 2013 Weights.chromR = [(49 / 53, 1 / 106), (1 / 106, 49 / 53)] := by
  decide +kernel

/-- Painter's count, original against effective weight: 1/2 until 1973, 1/5 from 1974 (one history,
strength 3/5), 1/8 from 2006 (two histories, 3/4), 1/11 from 2015 (three histories, 9/11). -/
theorem chrom_items :
    [1960, 1974, 2006, 2015].map (fun y => wC.itemTable y c48) =
      [[(0, 1 / 2, 1 / 2, ["histories/painter"])], [(0, 1 / 2, 1 / 5, ["histories/painter"])],
        [(0, 1 / 2, 1 / 8, ["histories/painter"])], [(0, 1 / 2, 1 / 11, ["histories/painter"])]] := by
  decide +kernel

/-- The 1956 papers as the undercut (UNVERIFIED reading). In 1960: 46 at 2/3 and 48 at 1/6, both
unsupported. In 2013: 46 established, 48 unsupported at 1/30. -/
theorem chrom_1956_undercut :
    wC56.timeline c46 [1955, 1956, 1960, 2013] =
        [(1955, .unsupported), (1956, .unsupported), (1960, .unsupported), (2013, .established)]
      ∧ wC56.timeline c48 [1955, 1956, 1960, 2013] =
        [(1955, .unsupported), (1956, .unsupported), (1960, .unsupported), (2013, .unsupported)]
      ∧ wC56.numsAt 1960 c46 = (2 / 3, 0) ∧ wC56.numsAt 1955 c48 = (1 / 2, 0)
      ∧ wC56.numsAt 1960 c48 = (1 / 6, 0) ∧ wC56.numsAt 2013 c48 = (1 / 30, 0) := by
  decide +kernel

/-- AN UNDERCUT NEVER REFUTES. Under that reading 48 has disbelief 0 in every year: it ends
"unsupported", where 10a's fair case O02 has it "refuted". -/
theorem chrom_48_never_disbelieved (year : Nat) : (wC56.opinionAt year c48).disbelief = 0 :=
  World.forall_opinionAt wC56 (P := (·.disbelief = 0)) (by decide +kernel) year

/-- The 1956 undercut together with the rivalry: 48 is refuted in 2013, but the 1956 papers are then
used against 48 twice, and 46 is still not established in 1960. -/
theorem chrom_1956_undercut_and_rivalry :
    [1960, 2013].map (fun y => wC56r.rivalVerdictsAt y Weights.chromR) =
        [[("46", .unsupported), ("48", .unsupported)], [("46", .established), ("48", .refuted)]]
      ∧ rivalNums wC56r 1960 Weights.chromR = [(5 / 8, 1 / 16), (1 / 16, 5 / 8)] := by
  decide +kernel

/-- NO READING ESTABLISHES 46 IN 1960. Two observational counts give 2/3, and an attack on a rival
never raises a statement above its own evidence. This is the weights (10a), not the attack layer. -/
theorem chrom_46_never_above (y : Nat) :
    (wC.opinionAt y c46).belief ≤ (c46.opinionAt y).belief
      ∧ (wC56.opinionAt y c46).belief ≤ (c46.opinionAt y).belief
      ∧ (wCm.opinionAt y c46).belief ≤ (c46.opinionAt y).belief :=
  ⟨World.opinionAt_belief_le wC y c46 (by decide), World.opinionAt_belief_le wC56 y c46 (by decide),
    World.opinionAt_belief_le wCm y c46 (by decide)⟩

theorem chrom_46_own_1960 : nums c46 1960 = (2 / 3, 0) := by decide +kernel

/-- The rivalry as two attacks is a cycle. In 1960 the default depth gives 46 at 4/7 and 48 at 2/7. -/
theorem chrom_mutual :
    wCm.cycles = [["48>46", "46>48"]] ∧ wCm.layered = false
      ∧ wCm.numsAt 1960 c46 = (4 / 7, 1 / 7) ∧ wCm.numsAt 1960 c48 = (2 / 7, 3 / 7)
      ∧ wCm.bracketAt 1960 c46 = (4 / 7, 3 / 5) ∧ wCm.bracketAt 1960 c48 = (2 / 7, 1 / 3) := by
  decide +kernel

/-- Every depth from 2 on lies inside that bracket (`World.opinionAtN_between`). -/
theorem chrom_mutual_between (m : Nat) (hm : 2 ≤ m) :
    (4 / 7 : ℚ) ≤ (wCm.opinionAtN m 1960 c46).belief ∧ (wCm.opinionAtN m 1960 c46).belief ≤ 3 / 5
      ∧ (2 / 7 : ℚ) ≤ (wCm.opinionAtN m 1960 c48).belief ∧ (wCm.opinionAtN m 1960 c48).belief ≤ 1 / 3 := by
  have h46 := World.opinionAtN_between wCm (by decide +kernel) 1960 (s := c46) (by decide) 1 m (by omega)
  have h48 := World.opinionAtN_between wCm (by decide +kernel) 1960 (s := c48) (by decide) 1 m (by omega)
  have e : wCm.bracketAt 1960 c46 1 = (4 / 7, 3 / 5) ∧ wCm.bracketAt 1960 c48 1 = (2 / 7, 1 / 3) := by
    decide +kernel
  simp only [World.bracketAt, Prod.mk.injEq] at e
  obtain ⟨⟨a1, a2⟩, b1, b2⟩ := e
  exact ⟨a1 ▸ h46.1, a2 ▸ h46.2, b1 ▸ h48.1, b2 ▸ h48.2⟩

/-- The verdicts do not depend on the depth here (46 unsupported, 48 contested, at depths 2 to 9),
and the bracket closes: after 20 rounds its two ends differ by less than one in a million. -/
theorem chrom_mutual_verdicts :
    (∀ n ∈ [2, 3, 4, 5, 6, 7, 8, 9],
        (wCm.opinionAtN n 1960 c46).verdict = .unsupported ∧ (wCm.opinionAtN n 1960 c48).verdict = .contested)
      ∧ (wCm.bracketAt 1960 c46 10).2 - (wCm.bracketAt 1960 c46 10).1 < 1 / 1000000 := by
  decide +kernel

/-! ## 3. The other retracted papers of 10a -/

/-! ### STAP cells (10a: R01)

Obokata 2014a, 2014b (PMID 24476887, 24476891), both retracted in July 2014 (PMID 24990753,
24990752). De Los Angeles 2015 (PMID 26399835): failure to replicate, a refuting item. Konno 2015
(PMID 26399834), "STAP cells are derived from ES cells": a misidentification, so an undercut of
both papers. -/

def stapS : Statement :=
  { Weights.stap with id := "stap", evidence :=
      [ev 24476887 2014 .mechanistic .supports "Obokata 2014a", ev 24476891 2014 .mechanistic .supports "Obokata 2014b",
        ev 26399835 2015 .inVitro .refutes "De Los Angeles 2015"] }

def konno : Statement where
  id := "stap-are-es"
  text := "STAP cells are derived from ES cells"
  claim := .noEffect Weights.hydron
    (.process (Weights.dediff.inCtx { cellType := Weights.lymphocyte, taxon := Taxa.mouse }))
  evidence := [ev 26399834 2015 .inVitro .supports "Konno 2015"]

def stapNoticeA : Statement :=
  notice "stap-retraction-a" "PMID:24476887 is retracted" 24476887 24990753 2014 "Nature 511:112, retraction"
def stapNoticeB : Statement :=
  notice "stap-retraction-b" "PMID:24476891 is retracted" 24476891 24990752 2014 "Nature 511:112, retraction"

def wS : World where
  statements := [stapS]
  attacks := [.undercut "notice/a" stapNoticeA "stap" 24476887, .undercut "notice/b" stapNoticeB "stap" 24476891,
    .undercut "konno/a" konno "stap" 24476887, .undercut "konno/b" konno "stap" 24476891]

/-- 10a's layout (Konno as a refuting item) with the two notices added. -/
def stapS10a : Statement := { Weights.stap with id := "stap" }
def wS10a : World where
  statements := [stapS10a]
  attacks := [.undercut "notice/a" stapNoticeA "stap" 24476887, .undercut "notice/b" stapNoticeB "stap" 24476891]

/-- ADDED AT REVIEW. Three more failed replications, each verified from its abstract: Tang 2014
(PMID 25075303), Niwa 2016 (PMID 27292224), Aizawa 2016 (PMID 27610221). -/
def stapMore : List Evidence :=
  [ev 25075303 2014 .inVitro .refutes "Tang 2014", ev 27292224 2016 .inVitro .refutes "Niwa 2016",
    ev 27610221 2016 .inVitro .refutes "Aizawa 2016"]
/-- The fuller record, Konno as an undercut. -/
def stapSfull : Statement := { stapS with evidence := stapS.evidence ++ stapMore }
def wSfull : World := { wS with statements := [stapSfull] }
/-- The fuller record in 10a's layout (Konno as a refuting item): today's core and the end year. -/
def stapFull10a : Statement := { Weights.stap with id := "stap", evidence := Weights.stap.evidence ++ stapMore }
def wSfull10a : World := { wS10a with statements := [stapFull10a] }

theorem stap_clean : wS.problems = [] ∧ wS.notes = [] ∧ wS.layered = true ∧ wS10a.problems = []
    ∧ wS10a.notes = [] ∧ wSfull.problems = [] ∧ wSfull.notes = [] ∧ wSfull10a.problems = []
    ∧ wSfull10a.notes = [] := by
  decide +kernel

/-- Today: established in 2014, contested from 2015. -/
theorem stap_today : today Weights.stap [2013, 2014, 2015, 2026] =
    [(2013, .unsupported), (2014, .established), (2015, .contested), (2026, .contested)]
      ∧ nums Weights.stap 2014 = (14 / 17, 0) := by
  decide +kernel

/-- With attacks: never established, never refuted. Unsupported in every year asked. -/
theorem stap_timeline : wS.timeline stapS [2013, 2014, 2015, 2026] =
    [(2013, .unsupported), (2014, .unsupported), (2015, .unsupported), (2026, .unsupported)]
      ∧ wS.numsAt 2014 stapS = (14 / 57, 0) ∧ wS.numsAt 2026 stapS = (7 / 100, 93 / 200)
      ∧ wS10a.numsAt 2026 stapS10a = (14 / 143, 86 / 143) := by
  decide +kernel

theorem stap_items : wS.itemTable 2026 stapS =
    [(24476887, 7 / 10, 7 / 100, ["notice/a", "konno/a"]), (24476891, 7 / 10, 7 / 100, ["notice/b", "konno/b"]),
      (26399835, 1 / 2, 1 / 2, [])] := by
  decide +kernel

/-- THE YEAR IS TOO COARSE. The papers appeared in January 2014 and were retracted in July 2014. By
year, they arrive already retracted: in no year does the claim show its un-attacked 14/17, or even
reach 1/4. Today's core says "established" for 2014. -/
theorem stap_never_seen_unattacked (year : Nat) :
    (wS.opinionAt year stapS).belief < 1 / 4 ∧ (wS.opinionAt year stapS).verdict = .unsupported :=
  World.forall_opinionAt wS (P := fun o => o.belief < 1 / 4 ∧ o.verdict = .unsupported) (by decide +kernel) year

/-- THE FULLER RECORD (added at review; row R01 uses it). Four failed replications are verified, not
one. Asked in 2026: today's core is contested (7/16 against 15/32). A dated end year, which removes
the two papers, is REFUTED (5/6). With attacks the claim is unsupported: disbelief 372/479 (0.777)
with Konno as an undercut, 215/272 (0.790) with Konno as a refuting item. The residue of the two
retracted papers, a tenth or a fifth of their weight, is what keeps it under 4/5. -/
theorem stap_fuller_record :
    nums stapFull10a 2026 = (7 / 16, 15 / 32) ∧ (stapFull10a.opinionAt 2026).verdict = .contested
      ∧ nums' (endYearAt stapFull10a 2026) = (0, 5 / 6) ∧ (endYearAt stapFull10a 2026).verdict = .refuted
      ∧ wSfull.numsAt 2026 stapSfull = (14 / 479, 372 / 479) ∧ wSfull.verdictAt 2026 stapSfull = .unsupported
      ∧ wSfull10a.numsAt 2026 stapFull10a = (7 / 136, 215 / 272)
      ∧ wSfull10a.verdictAt 2026 stapFull10a = .unsupported := by
  decide +kernel

theorem stap_never_refuted_fuller (year : Nat) : (wSfull.opinionAt year stapSfull).verdict = .unsupported :=
  World.forall_opinionAt wSfull (P := (·.verdict = .unsupported)) (by decide +kernel) year

theorem stap_leave_one_out : leaveOneOut wS 2026 stapS =
    [("notice/a", .unsupported), ("notice/b", .unsupported), ("konno/a", .unsupported), ("konno/b", .unsupported)] := by
  decide +kernel

/-! ### Human SCNT (10a: R03, R04)

Hwang 2004, 2005 (PMID 14963337, 15905366), both retracted by one notice, Kennedy 2006
(PMID 16410485). Tachibana 2013, Yamada 2014, Chung 2014: three independent labs. One notice
statement, two aims. Kim 2007 (PMID 18371368; added at review): the 2004 line was parthenogenetic. -/

def scntS : Statement := { Weights.scnt with id := "scnt" }

def kennedy : Statement :=
  notice "hwang-retraction" "PMID:14963337 and PMID:15905366 are retracted" 14963337 16410485 2006
    "Kennedy 2006, Science 311:335, editorial retraction of both papers"

/-- PLACEHOLDER. No ontology term was looked up for "the material was not what the paper said". -/
def misidentified : Entity .chemical := ⟨"BLN:misidentified_material", "misidentified material (placeholder)"⟩

/-- ADDED AT REVIEW. Kim et al. 2007 (PMID 18371368): the line of Hwang 2004, "SCNT-hES-1,
previously claimed to have been derived by SCNT ... represents a human parthenogenetic ES cell
line". A misidentification, so an undercut of the 2004 paper. The claim field is a PLACEHOLDER. -/
def kim : Statement where
  id := "hwang-line-parthenogenetic"
  text := "the cell line SCNT-hES-1 of PMID:14963337 is parthenogenetic, not derived by SCNT"
  claim := .rel Rel.isA (paper 14963337) misidentified
  evidence := [ev 18371368 2007 .inVitro .supports "Kim 2007"]

def wH : World where
  statements := [scntS]
  attacks := [.undercut "kennedy/2004" kennedy "scnt" 14963337, .undercut "kennedy/2005" kennedy "scnt" 15905366,
    .undercut "kim/2004" kim "scnt" 14963337]

theorem scnt_clean : wH.problems = [] ∧ wH.notes = [] ∧ wH.layered = true := by decide +kernel

/-- Today, with the retracted papers left in: "established" in 2014, with two fifths of the support
(4 of 10 pseudo-counts) coming from the two retracted papers. 10a's R04 gets 3/4 only because the
curator leaves them out. -/
theorem scnt_today :
    today Weights.scnt [2005, 2007, 2013, 2014] =
        [(2005, .unsupported), (2007, .unsupported), (2013, .unsupported), (2014, .established)]
      ∧ nums Weights.scnt 2007 = (2 / 3, 0) ∧ nums Weights.scnt 2014 = (5 / 6, 0)
      ∧ nums Weights.scntValid 2014 = (3 / 4, 0) := by
  decide +kernel

/-- With attacks: 2/3 in 2005 (the papers count), 2/11 in 2006 (the notice), 28/199 in 2007 (R03:
Kim's paper as well; not vacuous, a residue is left), 541/712 in 2014 (R04: the three valid papers
plus the residue; still short of 4/5). -/
theorem scnt_timeline :
    wH.timeline scntS [2005, 2006, 2007, 2013, 2014, 2026] =
        [(2005, .unsupported), (2006, .unsupported), (2007, .unsupported), (2013, .unsupported),
          (2014, .unsupported), (2026, .unsupported)]
      ∧ wH.numsAt 2005 scntS = (2 / 3, 0) ∧ wH.numsAt 2006 scntS = (2 / 11, 0)
      ∧ wH.numsAt 2007 scntS = (28 / 199, 0) ∧ wH.numsAt 2014 scntS = (541 / 712, 0) := by
  decide +kernel

theorem scnt_items : wH.itemTable 2007 scntS =
    [(14963337, 1 / 2, 1 / 20, ["kennedy/2004", "kim/2004"]), (15905366, 1 / 2, 1 / 10, ["kennedy/2005"])] := by
  decide +kernel

/-- THE VERDICT TURNS ON ONE ATTACK EDGE. The notice retracts two papers, so it is two attacks. Leave
out the one on the 2005 paper and the claim is "established" in 2026, at 77/96 (0.802): three valid
papers and one retracted paper at full weight are exactly 4/5, and the other paper's residue tips it
over. The 2004 paper has a second attacker (Kim 2007), so leaving out its notice does not flip. -/
theorem scnt_leave_one_out :
    leaveOneOut wH 2026 scntS =
        [("kennedy/2004", .unsupported), ("kennedy/2005", .established), ("kim/2004", .unsupported)]
      ∧ (without wH "kennedy/2005").numsAt 2026 scntS = (77 / 96, 0)
      ∧ (without wH "kennedy/2004").numsAt 2026 scntS = (31 / 40, 0)
      ∧ leaveOneOut wH 2007 scntS =
        [("kennedy/2004", .unsupported), ("kennedy/2005", .unsupported), ("kim/2004", .unsupported)] := by
  decide +kernel

/-! ### c-kit+ cardiac stem cells (10a: D01)

Ten papers of one lab. Nine are flagged "Retracted Publication" on Europe PMC, each with its own
notice (one in 2014, one in 2018, seven in 2019); Beltrami 2003 (PMID 14505575) is not. van Berlo
2014 refutes. One notice statement per retracted paper. -/

def ckit : Statement := { Weights.anversa with id := "ckit" }

/-- (attack id, retracted paper, notice PMID, notice year, notice citation). -/
def anversaNotices : List (String × Nat × Nat × Nat × String) :=
  [("notice/22955965", 22955965, 24714642, 2014, "Circulation 129:e466"),
   ("notice/23281411", 23281411, 30507606, 2018, "J Clin Invest 128:5676"),
   ("notice/18202313", 18202313, 30582469, 2019, "Circ Res 124:e20"),
   ("notice/20522802", 20522802, 30582463, 2019, "Circ Res 124:e22"),
   ("notice/21088285", 21088285, 30582470, 2019, "Circ Res 124:e23"),
   ("notice/21403094", 21403094, 30586777, 2019, "Circulation 139:e38"),
   ("notice/21546606", 21546606, 30582465, 2019, "Circ Res 124:e26"),
   ("notice/22275487", 22275487, 30582467, 2019, "Circ Res 124:e28"),
   ("notice/22851539", 22851539, 30582468, 2019, "Circ Res 124:e29")]

def wA (k : EvidenceKind := .curatedDb) : World where
  statements := [ckit]
  attacks := anversaNotices.map fun (id, t, n, y, cite) =>
    .undercut id (notice ("retraction of " ++ id) "one c-kit paper is retracted" t n y (cite ++ ", retraction") k)
      "ckit" t

/-- ADDED AT REVIEW. The fuller record: Sultana 2015 (PMID 26515110, a second lab's lineage tracing:
"c-kit(+) cells in the murine heart are endothelial cells and not CSCs") refutes; Vicinanza 2017
(PMID 28800128, not the retracted lab, though its senior authors were on Beltrami 2003) supports. -/
def ckitFull : Statement :=
  { ckit with evidence := ckit.evidence ++
      [ev 26515110 2015 .mechanistic .refutes "Sultana 2015", ev 28800128 2017 .mechanistic .supports "Vicinanza 2017"] }
def wAfull : World := { wA with statements := [ckitFull] }

theorem ckit_clean : wA.problems = [] ∧ wA.notes = [] ∧ wA.layered = true ∧ wAfull.problems = []
    ∧ wAfull.notes = [] := by
  decide +kernel

/-- THE FULLER RECORD does not change the verdicts, asked in 2026: today's core established
(149/183), a dated end year contested (14/31 each way), attacks contested. -/
theorem ckit_fuller_record :
    nums ckitFull 2026 = (149 / 183, 28 / 183) ∧ (ckitFull.opinionAt 2026).verdict = .established
      ∧ nums' (endYearAt ckitFull 2026) = (14 / 31, 14 / 31) ∧ (endYearAt ckitFull 2026).verdict = .contested
      ∧ wAfull.numsAt 2026 ckitFull = (17327 / 33409, 13244 / 33409)
      ∧ wAfull.verdictAt 2026 ckitFull = .contested := by
  decide +kernel

/-- Today: established from 2008 on, and still established today (10a's FAIL). -/
theorem ckit_today : today Weights.anversa [2003, 2013, 2014, 2018, 2019, 2026] =
    [(2003, .unsupported), (2013, .established), (2014, .established), (2018, .established),
      (2019, .established), (2026, .established)] := by
  decide +kernel

/-- With attacks: still established after the first two retractions and van Berlo's refutation
(2014 to 2018). Contested once the seven notices of 2019 are in. Never refuted, never unsupported. -/
theorem ckit_timeline : wA.timeline ckit [2003, 2013, 2014, 2018, 2019, 2026] =
    [(2003, .unsupported), (2013, .established), (2014, .established), (2018, .established),
      (2019, .contested), (2026, .contested)]
      ∧ wA.numsAt 2018 ckit = (10765 / 12657, 6622 / 63285)
      ∧ wA.numsAt 2026 ckit = (2141 / 4033, 6622 / 20165) := by
  decide +kernel

/-- Leave any one notice out: still contested. -/
theorem ckit_leave_one_out :
    (leaveOneOut wA 2026 ckit).map (·.2) = List.replicate 9 Verdict.contested := by
  decide +kernel

/-- It is contested by a hair. Without one of the 2019 notices disbelief is 6622/26325 (0.2515),
against the threshold of 1/4. -/
theorem ckit_margin : (without wA "notice/18202313").numsAt 2026 ckit = (3373 / 5265, 6622 / 26325) := by
  decide +kernel

/-! ### MMR and autism (10a: D05, D06)

Wakefield 1998 (PMID 9500320). Murch 2004, "Retraction of an interpretation" (PMID 15016483), and
the Lancet's retraction of 2010 (PMID 20137807); Europe PMC links both as "Retraction of 9500320".
Two notices, one aim: they multiply. -/

def mmrT : Statement := { Weights.mmrS with id := "mmr" }

def murch : Statement :=
  notice "wakefield-interpretation-retracted" "the interpretation in PMID:9500320 is retracted" 9500320 15016483 2004
    "Murch 2004, Lancet 363:750, retraction of an interpretation"
def lancet10 : Statement :=
  notice "wakefield-retraction" "PMID:9500320 is retracted" 9500320 20137807 2010 "Lancet 375:445, retraction"

def wM : World where
  statements := [mmrT]
  attacks := [.undercut "murch/wakefield" murch "mmr" 9500320, .undercut "lancet/wakefield" lancet10 "mmr" 9500320]

/-- ADDED AT REVIEW. The Cochrane review of 2005 (Demicheli, PMID 16235361; Europe PMC types it
Meta-Analysis and Systematic Review): "Exposure to MMR was unlikely to be associated with ...
autism". 10a's record lacks it, so 10a's record has no pooled evidence before 2014. Row D06x (asked
in 2010) uses this record; D06 and D05 stay on 10a's. -/
def mmrPlus (k : EvidenceKind := .metaAnalysis) : Statement :=
  { mmrT with evidence := mmrT.evidence ++ [ev 16235361 2005 k .refutes "Demicheli 2005, Cochrane review"] }
def wMplus (k : EvidenceKind := .metaAnalysis) : World := { wM with statements := [mmrPlus k] }

theorem mmr_clean : wM.problems = [] ∧ wM.notes = [] ∧ wM.layered = true ∧ wMplus.problems = []
    ∧ wMplus.notes = [] := by
  decide +kernel

/-- WITH THE COCHRANE REVIEW OF 2005 (row D06x). Asked in 2010 the claim is refuted three ways:
today's core (11/13), a dated end year (11/12), attacks (539/589). The notices matter only between
2004 and 2005. Today's core has no room: enter the review one step of weight lower (as an RCT,
17/20) and it says unsupported at 23/29 (0.793); the other two still say refuted. -/
theorem mmr_with_cochrane_2005 :
    wMplus.timeline mmrPlus [2002, 2004, 2005, 2010, 2026] =
        [(2002, .contested), (2004, .unsupported), (2005, .refuted), (2010, .refuted), (2026, .refuted)]
      ∧ today mmrPlus [2002, 2004, 2005, 2010, 2026] =
        [(2002, .contested), (2004, .contested), (2005, .refuted), (2010, .refuted), (2026, .refuted)]
      ∧ nums mmrPlus 2010 = (1 / 13, 11 / 13) ∧ nums' (endYearAt mmrPlus 2010) = (0, 11 / 12)
      ∧ wMplus.numsAt 2010 mmrPlus = (1 / 589, 539 / 589)
      ∧ nums (mmrPlus .rct) 2010 = (3 / 29, 23 / 29) ∧ ((mmrPlus .rct).opinionAt 2010).verdict = .unsupported
      ∧ (endYearAt (mmrPlus .rct) 2010).verdict = .refuted
      ∧ (wMplus .rct).verdictAt 2010 (mmrPlus .rct) = .refuted := by
  decide +kernel

/-- Today: contested from 1999 to 2013, refuted from the 2014 meta-analysis on. -/
theorem mmr_today : today Weights.mmrS [1998, 2002, 2004, 2010, 2013, 2014, 2026] =
    [(1998, .unsupported), (2002, .contested), (2004, .contested), (2010, .contested), (2013, .contested),
      (2014, .refuted), (2026, .refuted)] := by
  decide +kernel

/-- With attacks: contested until the first notice (2004), then unsupported, then refuted in 2014 as
today. In 2002 nothing has been published against the paper itself, so D06 is unchanged. -/
theorem mmr_timeline : wM.timeline mmrT [1998, 2002, 2003, 2004, 2010, 2013, 2014, 2026] =
    [(1998, .unsupported), (2002, .contested), (2003, .contested), (2004, .unsupported), (2010, .unsupported),
      (2013, .unsupported), (2014, .refuted), (2026, .refuted)]
      ∧ wM.numsAt 2002 mmrT = (1 / 4, 1 / 2) ∧ wM.numsAt 2004 mmrT = (1 / 28, 9 / 14)
      ∧ wM.numsAt 2010 mmrT = (1 / 148, 49 / 74) ∧ wM.numsAt 2026 mmrT = (1 / 638, 294 / 319) := by
  decide +kernel

/-- Two attackers on one item multiply: 1/2, then 1/10, then 1/50. The 2004 notice withdrew an
interpretation, not the paper, yet it weighs the same as the full retraction of 2010. -/
theorem mmr_items :
    wM.itemTable 2003 mmrT =
        [(9500320, 1 / 2, 1 / 2, ["murch/wakefield", "lancet/wakefield"]), (10376617, 1 / 2, 1 / 2, []),
          (12421889, 1 / 2, 1 / 2, [])]
      ∧ wM.itemTable 2004 mmrT =
        [(9500320, 1 / 2, 1 / 10, ["murch/wakefield", "lancet/wakefield"]), (10376617, 1 / 2, 1 / 2, []),
          (12421889, 1 / 2, 1 / 2, [])]
      ∧ wM.itemTable 2010 mmrT =
        [(9500320, 1 / 2, 1 / 50, ["murch/wakefield", "lancet/wakefield"]), (10376617, 1 / 2, 1 / 2, []),
          (12421889, 1 / 2, 1 / 2, [])] := by
  decide +kernel

/-- Timing with no date field: before 2004, the year of the first notice, the claim is exactly as
today's core has it. -/
theorem mmr_untouched_before_2004 (y : Nat) (h : y < 2004) : wM.opinionAt y mmrT = mmrT.opinionAt y :=
  World.opinionAt_before wM y mmrT fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide : ∀ a ∈ wM.attacks, a.aimsAt mmrT = true → ∀ e ∈ a.stmt.evidence, 2004 ≤ e.year) a ha hs e he)

theorem mmr_leave_one_out :
    leaveOneOut wM 2026 mmrT = [("murch/wakefield", .refuted), ("lancet/wakefield", .refuted)]
      ∧ leaveOneOut wM 2004 mmrT = [("murch/wakefield", .contested), ("lancet/wakefield", .unsupported)] := by
  decide +kernel

/-! ## 4. Regression -/

/-! ### Resveratrol and SIRT1 (10a: R05, a fair case; a live debate)

Howitz 2003 reported activation. Kaeberlein 2005, Borra 2005 and Pacholec 2010 found it only on
substrates carrying a fluorophore: an artefact claim, so an undercut of Howitz's paper. Hubbard 2013
answers that claim: an attack on the attack. This is the one real counter-attack in this file. -/

/-- The claim with the first report only. -/
def resvH : Statement :=
  { Weights.resv with id := "resv", evidence := [ev 12939617 2003 .inVitro .supports "Howitz 2003"] }
/-- The claim with both supporting papers. -/
def resvHH : Statement :=
  { Weights.resv with id := "resv", evidence :=
      [ev 12939617 2003 .inVitro .supports "Howitz 2003", ev 23471411 2013 .inVitro .supports "Hubbard 2013"] }

def fluor : Statement where
  id := "fluorophore-artefact"
  text := "resveratrol activates SIRT1 only on substrates that carry a fluorophore"
  claim := .noEffect Weights.resveratrol (.activity Weights.sirt1)
  evidence := [ev 15684413 2005 .inVitro .supports "Kaeberlein 2005", ev 15749705 2005 .inVitro .supports "Borra 2005",
    ev 20061378 2010 .inVitro .supports "Pacholec 2010"]

def hubbard : Statement where
  id := "native-motifs"
  text := "hydrophobic motifs in native SIRT1 substrates support activation, which is direct and allosteric"
  claim := Weights.resv.claim
  evidence := [ev 23471411 2013 .inVitro .supports "Hubbard 2013"]

/-- The artefact claim as an undercut of Howitz's paper. -/
def wR1 : World where
  statements := [resvH]
  attacks := [.undercut "fluor/howitz" fluor "resv" 12939617]
/-- Hubbard 2013 as an attack on that attack. -/
def aHubbard : Attack := .counter "hubbard/fluor" hubbard "fluor/howitz"
def wR : World := wR1.add aHubbard

/-- The artefact claim as a contradiction, Hubbard 2013 as an attack on it. -/
def wRc : World where
  statements := [resvH]
  attacks := [.contradict "fluor>resv" fluor "resv", .counter "hubbard/fluor" hubbard "fluor>resv"]
/-- The artefact claim as a contradiction, Hubbard 2013 as a supporting item of the claim. -/
def wRs : World where
  statements := [resvHH]
  attacks := [.contradict "fluor>resv" fluor "resv"]

/-- ADDED AT REVIEW. A third reading, each paper by what its own abstract concludes. Kaeberlein 2005
and Borra 2005 show the activation needs the fluorophore: an undercut of Howitz's paper. Pacholec
2010 concludes that resveratrol is "not" a direct activator: a contradiction of the claim. -/
def fluor05 : Statement :=
  { fluor with id := "fluorophore-artefact-2005", evidence := fluor.evidence.filter (·.year == 2005) }
def pacholec : Statement :=
  { fluor with id := "not-a-direct-activator", text := "resveratrol is not a direct activator of SIRT1"
               evidence := fluor.evidence.filter (·.year == 2010) }
/-- The split reading, Hubbard 2013 as a supporting item of the claim. -/
def wRsplit : World where
  statements := [resvHH]
  attacks := [.undercut "fluor05/howitz" fluor05 "resv" 12939617, .contradict "pacholec>resv" pacholec "resv"]
/-- The split reading, Hubbard 2013 as an attack on Pacholec's contradiction. -/
def wRsplitC : World where
  statements := [resvH]
  attacks := [.undercut "fluor05/howitz" fluor05 "resv" 12939617, .contradict "pacholec>resv" pacholec "resv",
    .counter "hubbard/pacholec" hubbard "pacholec>resv"]

theorem resv_clean : wR.problems = [] ∧ wR.notes = [] ∧ wR.layered = true ∧ wRc.problems = []
    ∧ wRc.notes = [] ∧ wRs.problems = [] ∧ wRs.notes = [] ∧ wRsplit.problems = [] ∧ wRsplit.notes = []
    ∧ wRsplitC.problems = [] ∧ wRsplitC.notes = [] := by
  decide +kernel

/-- Today (10a): contested in 2026, at 1/3 against 1/2. -/
theorem resv_today : today Weights.resv [2003, 2005, 2010, 2013, 2026] =
    [(2003, .unsupported), (2005, .contested), (2010, .unsupported), (2013, .contested), (2026, .contested)]
      ∧ nums Weights.resv 2026 = (1 / 3, 1 / 2) := by
  decide +kernel

/-- No attack entered: every year is exactly today's core (the regression, for any statement). -/
theorem no_attack_is_today (s : Statement) (y : Nat) : ({ statements := [s] } : World).opinionAt y s = s.opinionAt y :=
  World.opinionAt_of_no_attacks _ y s rfl

/-- Undercut, then counter-attack. The direction is right: 1/2, down to 1/6 and 1/8 as the artefact
papers come in, back up to 5/16 with Hubbard 2013, never above 1/2. The verdict is "unsupported"
throughout: an undercut adds no disbelief, so a live dispute never reads "contested". -/
theorem resv_timeline :
    wR.timeline resvH [2003, 2005, 2010, 2013, 2026] =
        [(2003, .unsupported), (2005, .unsupported), (2010, .unsupported), (2013, .unsupported), (2026, .unsupported)]
      ∧ [2003, 2005, 2010, 2013].map (fun y => wR.numsAt y resvH) = [(1 / 2, 0), (1 / 6, 0), (1 / 8, 0), (5 / 16, 0)]
      ∧ wR.strengths 2010 = [("fluor/howitz", 3 / 4), ("hubbard/fluor", 0)]
      ∧ wR.strengths 2013 = [("fluor/howitz", 3 / 8), ("hubbard/fluor", 1 / 2)] := by
  decide +kernel

theorem resv_items : wR.itemTable 2010 resvH = [(12939617, 1 / 2, 1 / 8, ["fluor/howitz"])]
    ∧ wR.itemTable 2013 resvH = [(12939617, 1 / 2, 5 / 16, ["fluor/howitz"])] := by
  decide +kernel

/-- THE SIGN LAYER, on real papers. Adding Hubbard 2013 never lowers the claim, in any year at any
depth (`World.reinstate_of_defends`), and never lifts it above its own evidence. -/
theorem resv_reinstated (n y : Nat) : (wR1.opinionAtN n y resvH).belief ≤ (wR.opinionAtN n y resvH).belief :=
  World.reinstate_of_defends wR1 aHubbard resvH (by decide +kernel) n y

/-- Leave either attack out, asked in 2026: unsupported both times. -/
theorem resv_leave_one_out :
    leaveOneOut wR 2026 resvH = [("fluor/howitz", .unsupported), ("hubbard/fluor", .unsupported)] := by
  decide +kernel

theorem resv_never_above (y : Nat) : (wR.opinionAt y resvH).belief ≤ (resvH.opinionAt y).belief :=
  World.opinionAt_belief_le wR y resvH (by decide)

/-- WHERE HUBBARD 2013 IS ENTERED DECIDES THE VERDICT. As an attack on the artefact claim:
unsupported (5/13 against 3/13, disbelief just under 1/4). As a supporting item of the claim:
contested, exactly today's numbers. Each paper is entered once either way. -/
theorem resv_where_hubbard_goes :
    wRc.numsAt 2026 resvH = (5 / 13, 3 / 13) ∧ wRc.verdictAt 2026 resvH = .unsupported
      ∧ wRs.numsAt 2026 resvHH = (1 / 3, 1 / 2) ∧ wRs.verdictAt 2026 resvHH = .contested := by
  decide +kernel

/-- FIVE READINGS, ONE PATTERN (added at review; row R05s is `wRsplit`). Asked in 2026 the claim is
contested whenever Hubbard 2013 is a supporting item of the claim, and unsupported whenever it is an
attack on an attack. Whether the 2005 and 2010 papers are undercuts or contradictions does not
decide it. In the split reading the verdict is contested from 2013 on, at 3/8 against 5/16. -/
theorem resv_five_readings :
    [wR.verdictAt 2026 resvH, wRc.verdictAt 2026 resvH, wRsplitC.verdictAt 2026 resvH] =
        [.unsupported, .unsupported, .unsupported]
      ∧ [wRs.verdictAt 2026 resvHH, wRsplit.verdictAt 2026 resvHH] = [.contested, .contested]
      ∧ wRsplit.numsAt 2026 resvHH = (3 / 8, 5 / 16) ∧ wRsplitC.numsAt 2026 resvH = (3 / 23, 5 / 23)
      ∧ wRsplit.timeline resvHH [2003, 2005, 2010, 2013, 2026] =
        [(2003, .unsupported), (2005, .unsupported), (2010, .unsupported), (2013, .contested), (2026, .contested)] := by
  decide +kernel

/-! ### The M2 theorems, and chemiosmosis as one claim (10a: O03, option N1)

10a's N1 table had a second entry: the ILLUSTRATIVE 1965 reports of an isolated intermediate,
superseded by Racker & Stoeckenius 1974. As an import rule it removed the reports in 1965 too, and
the M2 exit theorem `contested_1965` failed. Here the same link is an attack whose paper is dated
1974. The target is illustrative and the 1974 paper has no abstract on Europe PMC, so that it
attacks those reports is UNVERIFIED; it is 10a's judgement, ported. The 1974 paper is also a
supporting item of the chemiosmotic statement, so it is entered twice. -/

def rackerS (k : EvidenceKind := .inVitro) : Statement where
  id := "racker74"
  text := "bacteriorhodopsin and F1Fo in liposomes make ATP in light with no shared chemical intermediate"
  claim := chemiosmotic.claim
  evidence := [{ racker74 .supports with kind := k }]

def int65Note : String := (intermediate65 .supports).note

/-- The M2 rivalry, with the N1 link as an attack. -/
def wK : World where
  statements := coupling.rivals
  attacks := [.undercut "racker74/int65" rackerS "chemical intermediate" 0 int65Note]
  rivalries := [coupling]

/-- The one-claim encoding (O03): the 1965 reports are a refuting item, and the attack undercuts it. -/
def wO (k : EvidenceKind := .inVitro) : World where
  statements := [oneClaim]
  attacks := [.undercut "racker74/int65" (rackerS k) "chemiosmotic, one claim" 0 int65Note]

/-- ADDED AT REVIEW. The once rule kept: the 1974 paper is the attacker only, and is taken out of the
claim's own supporting items. -/
def oneClaimNoRacker : Statement := { oneClaim with evidence := oneClaim.evidence.filter (·.pmid != 4272126) }
def wOonce : World where
  statements := [oneClaimNoRacker]
  attacks := [.undercut "racker74/int65" rackerS "chemiosmotic, one claim" 0 int65Note]

/-- The whole chemiosmotic statement as the attacker, instead of the 1974 paper alone. -/
def wOself : World where
  statements := [oneClaim, chemiosmotic]
  attacks := [.undercut "chemiosmotic/int65" chemiosmotic "chemiosmotic, one claim" 0 int65Note]

theorem chemi_clean : wK.problems = [] ∧ wK.notes = [] ∧ wK.layered = true ∧ wO.problems = []
    ∧ wO.notes = ["chemiosmotic, one claim: a refuting item is undercut, so belief can rise above its own evidence"] := by
  decide +kernel

/-- THE M2 THEOREM `contested_1965` IS UNTOUCHED. With the attack in the world, the verdicts in 1965
are exactly those of the core theorem. -/
theorem m2_contested_1965 :
    wK.rivalVerdictsAt 1965 coupling = (coupling.asOf 1965).verdicts
      ∧ wK.rivalVerdictsAt 1965 coupling = [("chemiosmotic", .contested), ("chemical intermediate", .contested)] := by
  rw [BioLean.Examples.Chemiosmosis.contested_1965]; decide +kernel

/-- So is every year before 1974: the attack has no strength until its paper is published. -/
theorem m2_untouched_before_1974 (y : Nat) (h : y < 1974) :
    wK.opinionAt y chemiosmotic = chemiosmotic.opinionAt y
      ∧ wK.opinionAt y chemicalIntermediate = chemicalIntermediate.opinionAt y :=
  ⟨World.opinionAt_before wK y chemiosmotic fun a ha hs e he =>
      lt_of_lt_of_le h
        ((by decide : ∀ a ∈ wK.attacks, a.aimsAt chemiosmotic = true → ∀ e ∈ a.stmt.evidence, 1974 ≤ e.year)
          a ha hs e he),
    World.opinionAt_before wK y chemicalIntermediate fun a ha hs e he =>
      lt_of_lt_of_le h
        ((by decide : ∀ a ∈ wK.attacks, a.aimsAt chemicalIntermediate = true → ∀ e ∈ a.stmt.evidence, 1974 ≤ e.year)
          a ha hs e he)⟩

theorem m2_years_before_1974 :
    ∀ y ∈ [1953, 1961, 1963, 1965, 1966, 1967, 1971, 1973],
      wK.rivalVerdictsAt y coupling = (coupling.asOf y).verdicts := by
  decide +kernel

/-- `settled_1974` holds too, with a little more room: chemiosmosis 75/91 (0.824) against the core's
25/31 (0.806). -/
theorem m2_settled_1974 :
    wK.rivalVerdictsAt 1974 coupling = [("chemiosmotic", .established), ("chemical intermediate", .refuted)]
      ∧ rivalNums wK 1974 coupling = [(75 / 91, 1 / 91), (1 / 31, 27 / 31)]
      ∧ (coupling.asOf 1974).opinions.map (fun p => p.2.belief) = [25 / 31, 1 / 11] := by
  decide +kernel

/-- O03, today: 5/7, unsupported in 1974, and never established (the core's own theorem). -/
theorem one_claim_today : nums oneClaim 1974 = (5 / 7, 1 / 7) ∧ (oneClaim.opinionAt 1974).verdict = .unsupported := by
  decide +kernel

/-- O03 with the attack: 15/19 (0.789), still unsupported. One in-vitro paper has strength 1/2, so
the 1965 item keeps half its weight. N1 removed it and reached 5/6. -/
theorem one_claim_attacked :
    wO.numsAt 1974 oneClaim = (15 / 19, 1 / 19) ∧ wO.verdictAt 1974 oneClaim = .unsupported
      ∧ wO.numsAt 1965 oneClaim = (1 / 3, 1 / 3)
      ∧ wO.itemTable 1974 oneClaim =
        [(13771349, 0, 0, []), (0, 1 / 2, 1 / 2, []), (5220864, 1 / 2, 1 / 2, []), (16742541, 1 / 2, 1 / 2, []),
          (4330063, 1 / 2, 1 / 2, []), (4272126, 1 / 2, 1 / 2, []), (0, 0, 0, []),
          (0, 1 / 2, 1 / 4, ["racker74/int65"])] := by
  decide +kernel

/-- The most any attack on the 1965 item can give is the claim with that refutation struck out:
5/6, which is what N1 gave by removing the item (`World.opinionAt_belief_le_unopposed`). -/
theorem one_claim_ceiling (y : Nat) : (wO.opinionAt y oneClaim).belief ≤ unopposed (oneClaim.opinionAt y) :=
  World.opinionAt_belief_le_unopposed wO y oneClaim

/-- THE ONCE RULE KEPT (added at review). With the 1974 paper only as the attacker, the claim is at
3/4, not 15/19: the 0.789 above needs the paper entered twice. Unsupported either way. -/
theorem one_claim_once_rule :
    wOonce.problems = [] ∧ wOonce.numsAt 1974 oneClaimNoRacker = (3 / 4, 1 / 16)
      ∧ wOonce.verdictAt 1974 oneClaimNoRacker = .unsupported ∧ nums oneClaimNoRacker 1974 = (2 / 3, 1 / 6) := by
  decide +kernel

theorem one_claim_ceiling_1974 : unopposed (oneClaim.opinionAt 1974) = 5 / 6 := by decide +kernel

/-- ZERO MARGIN. Were the 1974 paper worth 3/5 (the weight of a review) the claim would sit at
exactly 4/5. The verdict turns on the kind of one paper. -/
theorem one_claim_zero_margin :
    (wO .review).numsAt 1974 oneClaim = (4 / 5, 1 / 25) ∧ (wO .review).verdictAt 1974 oneClaim = .established
      ∧ (wO .mechanistic).numsAt 1974 oneClaim = (17 / 21, 1 / 35) := by
  decide +kernel

/-- An attacker with early evidence acts early. With the whole chemiosmotic statement as the attacker
the claim is established in 1974, but the attack already has strength 1/3 in 1965 and the one-claim
reading of 1965 changes from contested (1/3, 1/3) to unsupported (3/7, 1/7). -/
theorem one_claim_whole_statement_attacks :
    wOself.verdictAt 1974 oneClaim = .established ∧ wOself.numsAt 1965 oneClaim = (3 / 7, 1 / 7)
      ∧ wOself.verdictAt 1965 oneClaim = .unsupported ∧ nums oneClaim 1965 = (1 / 3, 1 / 3) := by
  decide +kernel

/-! ## 5. What goes wrong -/

/-! ### A retraction notice has no kind

The notice is entered as `curatedDb`. The verdict in 2026 does not depend on that choice in any real
case here, but the numbers do, and a notice of kind `hypothesis` does nothing at all. -/

/-- GFAJ-1 in 2026, the notice alone, by the kind it is entered as. -/
theorem notice_kind_gfaj :
    [EvidenceKind.hypothesis, .review, .curatedDb, .definitional].map (fun k => (wGnot k).numsAt 2026 gfajS) =
      [(1 / 2, 0), (1 / 5, 0), (1 / 10, 0), (1 / 2000, 0)] := by
  decide +kernel

/-- The whole GFAJ-1 record in 2026, by the kind of the notice: unsupported whatever it is. (Without
Basturea's paper a notice that weighs nothing left the claim contested.) With the strongest kind the
result is the dated end year's to three decimals. -/
theorem notice_kind_gfaj_record :
    [EvidenceKind.hypothesis, .review, .curatedDb, .definitional].map (fun k => (wG k).verdictAt 2026 gfajS) =
        [.unsupported, .unsupported, .unsupported, .unsupported]
      ∧ (wG .definitional).numsAt 2026 gfajS = (1 / 11998, 3999 / 5999)
      ∧ [EvidenceKind.hypothesis, .review, .curatedDb, .definitional].map
          (fun k => (without (wG k) "basturea/ws").verdictAt 2026 gfajS) =
        [.contested, .unsupported, .unsupported, .unsupported] := by
  decide +kernel

/-- c-kit in 2026, by the kind of the nine notices: contested every time. -/
theorem notice_kind_ckit :
    [EvidenceKind.review, .curatedDb, .definitional].map (fun k => (wA k).verdictAt 2026 ckit) =
      [.contested, .contested, .contested] := by
  decide +kernel

/-! ### Residues add up (SYNTHETIC)

A retracted paper keeps a fifth of its weight (`keep_pos`: nothing reaches 1). Enough retracted
papers therefore establish a claim on their residues alone. -/

/-- SYNTHETIC. `k` mechanistic papers, every one of them retracted by its own notice. -/
def retractedOnly (k : Nat) : Statement :=
  { Weights.stap with
    id := "retracted-only"
    text := "SYNTHETIC: a claim whose papers are all retracted"
    evidence := (List.range k).map fun i => ev (90000000 + i) 2000 .mechanistic .supports "SYNTHETIC" }

def wResidue (k : Nat) : World where
  statements := [retractedOnly k]
  attacks := (List.range k).map fun i =>
    .undercut s!"notice/{i}"
      (notice s!"retraction-{i}" "SYNTHETIC notice" (90000000 + i) (91000000 + i) 2010 "SYNTHETIC notice")
      "retracted-only" (90000000 + i)

/-- 24 retracted papers: unsupported. 25 retracted papers and nothing else: ESTABLISHED, at
175/218 (0.8028). -/
theorem residues_establish :
    (wResidue 24).problems = [] ∧ (wResidue 24).verdictAt 2010 (retractedOnly 24) = .unsupported
      ∧ (wResidue 25).problems = [] ∧ (wResidue 25).verdictAt 2010 (retractedOnly 25) = .established
      ∧ (wResidue 25).numsAt 2010 (retractedOnly 25) = (175 / 218, 0) := by
  decide +kernel

/-! ### A dated end year against attacks (added at review)

The comparison the programme is about. `endYearAt` drops a retracted paper from the year of its
notice. Rows in the order B02, R02a, R02b, R01 (fuller record), R03, R04, D01, D06, D06x (with the
Cochrane review), D05, S01. -/

/-- The verdicts differ in three of the eleven rows. R02a: the end year says contested, attacks say
unsupported, because Basturea's other explanation is an undercut and an end year has no place for
it. R01: the end year says refuted, attacks say unsupported, because a retracted paper keeps a
residue. S01 (synthetic): the end year says unsupported, attacks say established, the same residue. -/
theorem end_year_against_attacks :
    [endYearAt Weights.gfaj 2011, endYearAt Weights.gfaj 2012, endYearAt Weights.gfaj 2026, endYearAt stapFull10a 2026,
        endYearAt Weights.scnt 2007, endYearAt Weights.scnt 2026, endYearAt Weights.anversa 2026,
        endYearAt Weights.mmrS 2002, endYearAt mmrPlus 2010, endYearAt Weights.mmrS 2026,
        endYearAt (retractedOnly 25) 2010].map (·.verdict) =
      [.unsupported, .contested, .unsupported, .refuted, .unsupported, .unsupported, .contested, .contested, .refuted,
        .refuted, .unsupported]
      ∧ [wG.verdictAt 2011 gfajS, wG.verdictAt 2012 gfajS, wG.verdictAt 2026 gfajS, wSfull.verdictAt 2026 stapSfull,
          wH.verdictAt 2007 scntS, wH.verdictAt 2026 scntS, wA.verdictAt 2026 ckit, wM.verdictAt 2002 mmrT,
          wMplus.verdictAt 2010 mmrPlus, wM.verdictAt 2026 mmrT, (wResidue 25).verdictAt 2010 (retractedOnly 25)] =
        [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .unsupported, .contested, .contested,
          .refuted, .refuted, .established] := by
  decide +kernel

/-- Before the notice a dated end year is today's core, exactly as an attack is (`World.opinionAt_before`). -/
theorem end_year_is_today_before_the_notice :
    (∀ y ∈ [2011, 2012, 2020, 2024], nums' (endYearAt Weights.gfaj y) = nums Weights.gfaj y)
      ∧ (∀ y ∈ [1998, 2002, 2004, 2009], nums' (endYearAt Weights.mmrS y) = nums Weights.mmrS y) := by
  decide +kernel

/-! ### Leave one attack out, for the worlds added at review

The other worlds have their own `_leave_one_out` theorems. Across all rows, leaving out one attack
changes a verdict in three: R02a (without Basturea 2012: contested), R04 (without the notice's aim
at the 2005 paper: established), R05s (without Pacholec's contradiction: unsupported). -/

theorem leave_one_out_review :
    (leaveOneOut wSfull 2026 stapSfull).map (·.2) = List.replicate 4 Verdict.unsupported
      ∧ (leaveOneOut wMplus 2010 mmrPlus).map (·.2) = [.refuted, .refuted]
      ∧ leaveOneOut wRsplit 2026 resvHH = [("fluor05/howitz", .contested), ("pacholec>resv", .unsupported)] := by
  decide +kernel

/-! ### One step of evidence kind, results (added at review)

Each paper of a case, the claim's and the attackers', is moved one step of weight up and one step
down (`kindFlips`). The verdict at the year asked survives every such change in 13 of the 19 rows.
It moves in six: D01, D06, O01, O03, M2 and R05s. -/

/-- The rows whose verdict no single step moves: B02, R02a, R02b, R01, R03, R04, D06x, D05, O02,
O01u and O02u (both statements), R05. (S01 is in the `#guard` below.) -/
theorem kind_step_robust :
    [kindFlips wG 2011 gfajS, kindFlips wG 2012 gfajS, kindFlips wG 2026 gfajS, kindFlips wSfull 2026 stapSfull,
        kindFlips wH 2007 scntS, kindFlips wH 2026 scntS, kindFlips wMplus 2010 mmrPlus, kindFlips wM 2026 mmrT,
        kindFlips wC56 1960 c46, kindFlips wC56 1960 c48, kindFlips wC56 2013 c46, kindFlips wC56 2013 c48,
        kindFlips wR 2026 resvH].map (·.length) =
      List.replicate 13 0
      ∧ (kindFlipsR wC 2013 Weights.chromR).length = 0 := by
  decide +kernel

/-- The rows it does move.
D06 and O01 (attack not yet published, so this is today's core): contested becomes unsupported.
O03: seven of the eight items, any one of them one step up, and the claim is ESTABLISHED.
M2 in 1965: either ILLUSTRATIVE 1965 item one step down and both rivals are unsupported.
R05s: Hubbard 2013 or Pacholec 2010 one step down and the claim is unsupported. -/
theorem kind_step_flips :
    (kindFlips wM 2002 mmrT).map (·.2.2) = [.unsupported, .unsupported, .unsupported]
      ∧ (kindFlipsR wC 1960 Weights.chromR).map (·.2.2) =
        [[.unsupported, .unsupported], [.unsupported, .unsupported], [.unsupported, .unsupported]]
      ∧ (kindFlips wO 1974 oneClaim).map (·.2.2) = List.replicate 7 Verdict.established
      ∧ (kindFlipsR wK 1965 coupling).map (·.2.2) = [[.unsupported, .unsupported], [.unsupported, .unsupported]]
      ∧ kindFlips wRsplit 2026 resvHH =
        [("23471411", "textMined", .unsupported), ("20061378", "textMined", .unsupported)] := by
  decide +kernel

/-- D01: van Berlo 2014 one step down (a review's weight) and the claim is unsupported, not
contested. -/
theorem kind_step_ckit :
    (rekind wA (ev 24805242 2014 .mechanistic .refutes "van Berlo 2014") .review).verdictAt 2026
        (rekindS (ev 24805242 2014 .mechanistic .refutes "van Berlo 2014") .review ckit) = .unsupported := by
  decide +kernel

-- The full sweeps for the two large worlds (20 papers and 9 attacks; 50 papers and 25 attacks) are
-- checked by the evaluator, not the kernel: as kernel theorems they need more than 10 GB.
-- D01: that one change is the only one that moves the verdict. S01: no single change does.
#guard kindFlips wA 2026 ckit == [("24805242", "review", .unsupported)]
#guard (kindFlips (wResidue 25) 2010 (retractedOnly 25)).isEmpty

/-- EXPERIMENT E5 OF 10a, clause by clause. Its exit test: "GFAJ-1 asked in 2011 keeps its paper,
asked in 2026 it does not; `contested_1965` holds; O03 passes". Two clauses of four are met.
(1) MET: in 2011 the paper has its full weight. (2) NOT MET as written: in 2026 the paper still has
a twentieth of its weight. (3) MET: `m2_contested_1965`. (4) NOT MET: O03 is unsupported. -/
theorem e5_clause_by_clause :
    (wG.itemTable 2011 gfajS).map (fun r => (r.2.1, r.2.2.1)) = [(1 / 2, 1 / 2)]
      ∧ (wG.itemTable 2026 gfajS).map (fun r => (r.2.1, r.2.2.1)) = [(1 / 2, 1 / 20)]
      ∧ wK.rivalVerdictsAt 1965 coupling = [("chemiosmotic", .contested), ("chemical intermediate", .contested)]
      ∧ wO.verdictAt 1974 oneClaim = .unsupported := by
  decide +kernel

/-! ## 6. Tables -/

/-- 10a's format for an observed opinion. -/
def obs (o : Opinion) : String := s!"b={o.belief.toDecimal} d={o.disbelief.toDecimal} {vn o.verdict}"
def obsRivals (l : List (Statement × Opinion)) : String := " ; ".intercalate (l.map fun p => obs p.2)

/-- (case id, observed today, observed under a dated end year, observed with attacks). An empty end
year means the row is a supersession row: the script copies 10a's N1 value. Read by
`scripts/stress/attack_weights10a.py`. -/
def caseRows : List (String × String × String × String) :=
  [("B02", obs (Weights.gfaj.opinionAt 2011), obs (endYearAt Weights.gfaj 2011), obs (wG.opinionAt 2011 gfajS)),
   ("R02a", obs (Weights.gfaj.opinionAt 2012), obs (endYearAt Weights.gfaj 2012), obs (wG.opinionAt 2012 gfajS)),
   ("R02b", obs (Weights.gfaj.opinionAt 2026), obs (endYearAt Weights.gfaj 2026), obs (wG.opinionAt 2026 gfajS)),
   ("R01", obs (stapFull10a.opinionAt 2026), obs (endYearAt stapFull10a 2026), obs (wSfull.opinionAt 2026 stapSfull)),
   ("R03", "cannot be stated", obs (endYearAt Weights.scnt 2007), obs (wH.opinionAt 2007 scntS)),
   ("R04", obs (Weights.scntValid.opinionAt 2026), obs (endYearAt Weights.scnt 2026), obs (wH.opinionAt 2026 scntS)),
   ("D01", obs (Weights.anversa.opinionAt 2026), obs (endYearAt Weights.anversa 2026), obs (wA.opinionAt 2026 ckit)),
   ("D06", obs (Weights.mmrS.opinionAt 2002), obs (endYearAt Weights.mmrS 2002), obs (wM.opinionAt 2002 mmrT)),
   ("D06x", obs (mmrPlus.opinionAt 2010), obs (endYearAt mmrPlus 2010), obs (wMplus.opinionAt 2010 mmrPlus)),
   ("D05", obs (Weights.mmrS.opinionAt 2026), obs (endYearAt Weights.mmrS 2026), obs (wM.opinionAt 2026 mmrT)),
   ("O01", obsRivals (Weights.chromR.opinionsAt 1960), "", obsRivals (wC.rivalOpinionsAt 1960 Weights.chromR)),
   ("O01u", obsRivals (Weights.chromR.opinionsAt 1960), "", obs (wC56.opinionAt 1960 c46) ++ " ; " ++ obs (wC56.opinionAt 1960 c48)),
   ("O02", obsRivals (Weights.chromR.opinionsAt 2013), "", obsRivals (wC.rivalOpinionsAt 2013 Weights.chromR)),
   ("O02u", obsRivals (Weights.chromR.opinionsAt 2013), "", obs (wC56.opinionAt 2013 c46) ++ " ; " ++ obs (wC56.opinionAt 2013 c48)),
   ("O03", obs (oneClaim.opinionAt 1974), "", obs (wO.opinionAt 1974 oneClaim)),
   ("M2", obsRivals (coupling.opinionsAt 1965), "", obsRivals (wK.rivalOpinionsAt 1965 coupling)),
   ("R05", obs (Weights.resv.opinionAt 2026), obs (endYearAt Weights.resv 2026), obs (wR.opinionAt 2026 resvH)),
   ("R05s", obs (Weights.resv.opinionAt 2026), obs (endYearAt Weights.resv 2026), obs (wRsplit.opinionAt 2026 resvHH)),
   ("S01", "cannot be stated (entered anyway: " ++ obs ((retractedOnly 25).opinionAt 2010) ++ ")",
     obs (endYearAt (retractedOnly 25) 2010), obs ((wResidue 25).opinionAt 2010 (retractedOnly 25)))]

#eval show IO Unit from do
  for (id, t, e, a) in caseRows do IO.println s!"CASE\t{id}\t{t}\t{e}\t{a}"

/-! Per-item original against effective weight at the key years. -/
#eval IO.println (wG.report 2011 gfajS)
#eval IO.println (wG.report 2012 gfajS)
#eval IO.println (wG.report 2026 gfajS)
#eval IO.println (wC.report 1960 c48)
#eval IO.println (wC.report 1974 c48)
#eval IO.println (wC.report 2006 c48)
#eval IO.println (wC.report 2015 c48)
#eval IO.println (wC56.report 1960 c48)
#eval IO.println (wS.report 2014 stapS)
#eval IO.println (wS.report 2026 stapS)
#eval IO.println (wSfull.report 2026 stapSfull)
#eval IO.println (wH.report 2005 scntS)
#eval IO.println (wH.report 2007 scntS)
#eval IO.println (wH.report 2026 scntS)
#eval IO.println (wA.report 2018 ckit)
#eval IO.println (wA.report 2026 ckit)
#eval IO.println (wM.report 2002 mmrT)
#eval IO.println (wM.report 2004 mmrT)
#eval IO.println (wM.report 2026 mmrT)
#eval IO.println (wMplus.report 2010 mmrPlus)
#eval IO.println (wR.report 2010 resvH)
#eval IO.println (wR.report 2026 resvH)
#eval IO.println (wRsplit.report 2026 resvHH)
#eval IO.println (wO.report 1974 oneClaim)

end BioLean.Stress.Attack.Weights10a

