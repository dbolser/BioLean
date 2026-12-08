import BioLean.Proto.Attack
import BioLean.Stress.Rivals

/-!
# Program 11 case study "hpylori": bacteria in the stomach, a reinstatement

Written by hand. Tables: `data/stress/11/hpylori/` (`record.tsv`, `attacks.tsv`, `cases.tsv`), written
by `scripts/stress/attack_hpylori.py`. Check with `lake env lean BioLean/Stress/Attack/Hpylori.lean`.
Nothing here is imported by `BioLean.lean`. It reuses the entities of program 03's case R05
(`hpylori`, `pepticUlcer`, `stressAcid` in `BioLean/Stress/Rivals.lean`).

**The story.** Doenges 1938 and Freedberg and Barron 1940 saw "spirochaetes" in human stomachs.
Palmer 1954 looked at over 1,000 suction biopsies, saw none, and concluded the earlier ones were
oral contaminants that multiply post mortem or close to ulcers. Warren and Marshall 1983 answered:
he used no silver stain, "so, not surprisingly", he found none. Then the bacteria were cultured (1984),
swallowed (1985, 1987), and eradicating them cured ulcers (1988 to 1993).

**How it is entered.** Each paper once.

* `bacteria`, "spiral bacteria live in the human stomach": the two early reports, a 1975 sighting,
  and the 1984 to 1987 papers.
* `palmer`: Palmer's statement, one paper. Two attacks, an UNDERCUT of each early report.
* `stain`: "without a silver stain they are not seen". One attack, an undercut of Palmer's paper
  (inadequate method). This is the attack on the attack.
* `ulcer` and `acid`: program 03's rivals. `ulcer` holds the eradication trials; `acid` holds
  vagotomy and one cimetidine trial. One attack: `ulcer` undercuts the cimetidine trial as evidence
  of cause (it heals, it does not cure).

**What the theorems below pin** (years 1940, 1954, 1970, 1984, 1990, 1994, 2005):

* each early report weighs 1/2, 1/4, 1/4, 3/8, 3/8, 3/8, 3/8: it falls after Palmer, comes back
  after Warren and Marshall, and is never above 1/2 in any year (`early_weight`, `early_never_above`);
* belief in `bacteria`: 2/3, 2/5, 2/5, 16/21, 133/148 from 1990. Verdict unsupported until 1984,
  established from 1985 (`bacteria_nums`, `bacteria_timeline`);
* nothing moves between 1954 and 1974 (`no_decay`); nothing moves before 1954 (`before_palmer`);
* the answer to Palmer never lowers `bacteria`, at any depth, in any year (`reinstated`).

**What goes wrong** (each pinned):

* THE REINSTATEMENT IS HALF, NOT FULL. One letter of kind `observational` has strength 1/2, so it
  halves Palmer's attack and gives back half the lost weight: 3/8 of 1/2 (`half_restored`).
* ONLY ONE VERDICT MOVES. Un-attacked, `bacteria` is established in 1984 at exactly 4/5; with the
  half-answered attack it is 16/21 and unsupported. In every other asked year the attacks change
  numbers, not verdicts, and leaving out any single attack changes no verdict (`flip_1984`,
  `leave_one_out_verdicts`). REVIEW: that one flip is an accident of which 1984 papers are entered.
  With a second 1984 confirmation (Rollason et al.) the attacked statement is established in 1984,
  and it is the ANSWER to Palmer that makes it so; with a third (Jones et al.) nothing moves at all
  (`second_confirmation_1984`).
* THE ANSWER TO PALMER IS ITSELF DISPUTED. Two 1997 studies found haematoxylin and eosin about 92%
  sensitive for H. pylori. Entered against `stain`, they make Palmer's attack stronger again and
  the 1938 and 1940 reports LOSE weight in 1997, 3/8 to 5/16 (`stain_disputed`). Nobody concluded
  that. The fix is to let the direct findings contradict Palmer's statement (`cycle_*`), which makes
  a cycle; its bracket is narrow.
* THE STAINING WARNING IS OLDER THAN PALMER. Freedberg and Barron 1940 already said the stain
  matters. Entered with its real year, Palmer's attack has half strength from its first day
  (`warned_from_the_start`). The prototype cannot say "a valid answer that nobody heeded".
* Palmer's paper used as undercut AND as contradiction counts twice, and no check reports it
  (`palmer_twice`).
* TODAY'S RIVALRY, with honest support entered for the acid view, leaves "H. pylori causes ulcer"
  unsupported in 1994: the 1976 cimetidine trial keeps voting through the exclusion. With the one
  undercut it is established (`rivalry_today`, `rivalry_attack`). REVIEW: today's silence in 1994
  does not survive one step of that trial's weight (17/20 to 4/5: established at 145/181), so it
  rests on grading a healing trial as a randomised trial of CAUSE (`rivalry_one_step`). The attack
  result does survive when the undercut is carried by its own statement and its own paper, so that
  no trial is used twice against the acid view (`once_only`).

**Review, 2026-11-14** (section 8). Every PMID was looked up again in Europe PMC and the 1983 letter
was read in full. Added: two 1984 confirmations and a 1984 null result on ulcer (Rollason et al.,
Jones et al.), the 1967 sighting the letter itself cites (Ito), one-step changes of evidence kind,
and the once-only encoding of the cimetidine undercut. No number pinned by the author changed.

Sources and what is unverified: `data/stress/11/hpylori/record.tsv`.
-/

namespace BioLean.Stress.Attack.Hpylori
open BioLean BioLean.Proto.Attack
open BioLean.Stress.Rivals (hpylori pepticUlcer stressAcid)

/-! ## 1. Statements -/

def stomach : Entity .anatomy := ⟨"UBERON:0000945", "stomach"⟩

def doengesNote : String :=
  "Doenges 1938, Proc Soc Exp Biol Med 38:536-538: 'spirochaetes' in 43% of 242 necropsy stomachs"

def freedbergNote : String :=
  "Freedberg and Barron 1940, Am J Dig Dis 7:443-445: 'spirochaetes' in 37% of 35 partial gastrectomy specimens"

/-- The target. The claim uses program 03's `hpylori`; the early reports called them spirochaetes. -/
def bacteria : Statement where
  id := "bacteria"
  text := "spiral bacteria live in the human stomach"
  claim := .rel Rel.locatedIn hpylori stomach
  evidence := [{ pmid := 0, year := 1938, kind := .observational, note := doengesNote },
    { pmid := 0, year := 1940, kind := .observational, note := freedbergNote },
    { pmid := 1184762, year := 1975, kind := .observational, note := "Steer, J Clin Pathol: bacteria on the gastric epithelium, argued not to be contaminants; the abstract does not give their shape, and Steer and Colin-Jones 1975 (PMID 810394) name Pseudomonas aeruginosa" },
    { pmid := 6145023, year := 1984, kind := .observational, note := "Marshall and Warren, Lancet: bacilli in 58 of 100 patients, cultured from 11" },
    { pmid := 3982345, year := 1985, kind := .mechanistic, note := "Marshall et al., Med J Aust: a volunteer with normal mucosa swallowed the organism; gastritis by day 10" },
    { pmid := 3982346, year := 1985, kind := .observational, note := "Marshall et al., Med J Aust: isolated from 114 of 267 antral biopsies" },
    { pmid := 3826027, year := 1987, kind := .mechanistic, note := "Morris and Nicholson, Am J Gastroenterol: second volunteer; cultured from antral biopsies on day 5" }]

/-- One early report alone, under the same id, so the same attacks find it. Its belief is that
report's weight. -/
def doengesOnly : Statement := { bacteria with evidence := bacteria.evidence.take 1 }
def freedbergOnly : Statement := { bacteria with evidence := (bacteria.evidence.drop 1).take 1 }

def palmerItem : Evidence :=
  { pmid := 13183283, year := 1954, kind := .observational, note := "Palmer, Gastroenterology 27:218-220: no spirochaetes in over 1,000 suction biopsies" }

/-- Palmer's statement. Its claim is the negation of `bacteria`'s; `Claim` cannot say "those were
contaminants". -/
def palmer : Statement where
  id := "palmer"
  text := "gastric 'spirochaetes' are oral contaminants that multiply only post mortem or close to ulcers; the living stomach has none"
  claim := .notRel Rel.locatedIn hpylori stomach
  evidence := [palmerItem]

/-- The answer to Palmer. `Claim` cannot say "that stain cannot show them", so it carries the claim
its papers do establish. The text follows the letter: Warren says "difficult to see with
haematoxylin and eosin", not invisible, and in the same letter that they are present "in numbers
large enough to see on routine histology". -/
def stain : Statement where
  id := "stain"
  text := "the gastric spiral bacteria are hard to see with haematoxylin and eosin and stain well with silver, so a search without a silver stain misses them"
  claim := .rel Rel.locatedIn hpylori stomach
  evidence := [{ pmid := 6134060, year := 1983, kind := .observational, note := "Warren and Marshall, Lancet letters: 'he did not use silver stains, so, not surprisingly, he found no structure'" },
    { pmid := 24986431, year := 2014, kind := .review, note := "Seselja and Strasser, Acta Biotheor: Palmer's 'refutatory impact was disproportionate to its methodological rigor'" }]

/-- Program 03's "H. pylori" rival, with the trials entered. Program 03 had PMID 6145023 here; it is
on `bacteria` in this file, once. -/
def ulcer : Statement where
  id := "H. pylori"
  text := "H. pylori causes peptic ulcer"
  claim := .effect hpylori .pos (.phenotype pepticUlcer)
  evidence := [{ pmid := 2904568, year := 1988, kind := .rct, note := "Marshall et al., Lancet: relapse 84% where the organism persisted, 21% where cleared" },
    { pmid := 1971318, year := 1990, kind := .rct, note := "Rauws and Tytgat, Lancet: no relapse in 12 months after eradication, 89% without" },
    { pmid := 1558340, year := 1992, kind := .rct, note := "Graham et al., Ann Intern Med: recurrence 12% with triple therapy, 95% with ranitidine alone" },
    { pmid := 8419816, year := 1993, kind := .rct, note := "Hentschel et al., N Engl J Med: antibiotics with no action on the mucosa cut recurrence" },
    { pmid := 8007082, year := 1994, kind := .review, note := "NIH consensus: ulcer patients with H. pylori need eradication" },
    { pmid := 11809181, year := 2002, kind := .metaAnalysis, note := "Huang et al., Lancet: H. pylori and NSAIDs independent and synergistic" }]

/-- Program 03's "acid/stress" rival. Program 03 entered no support for it; here it has two papers
that were read as support, and the hypothesis for provenance. -/
def acid : Statement where
  id := "acid/stress"
  text := "stress-driven acid hypersecretion is the primary cause of peptic ulcer"
  claim := .effect stressAcid .pos (.phenotype pepticUlcer)
  evidence := [{ pmid := 0, year := 1934, kind := .hypothesis, note := "Alexander 1934, Psychoanal Q 3:501-539: psychogenic hypothesis of ulcer" },
    { pmid := 21005197, year := 1945, kind := .observational, note := "Dragstedt, Ann Surg: vagotomy, which cuts acid secretion, for gastroduodenal ulcer" },
    { pmid := 73797, year := 1976, kind := .rct, note := "Blackwood et al., Lancet: cimetidine healed 9 of 11 duodenal ulcers, placebo 3 of 12" }]

def rivalry : Rivalry := ⟨[ulcer, acid], by decide⟩

/-! ## 2. Attacks and worlds -/

/-- Palmer on Doenges: necropsy material, so post-mortem contaminants. -/
def aDoenges : Attack := .undercut "palmer>doenges" palmer "bacteria" 0 doengesNote
/-- Palmer on Freedberg and Barron: resected ulcers and cancers, so contaminants close to ulcers. -/
def aFreedberg : Attack := .undercut "palmer>freedberg" palmer "bacteria" 0 freedbergNote
/-- Warren and Marshall on Palmer's paper: no silver stain. The attack on the attack. -/
def aStain : Attack := .undercut "stain>palmer" stain "palmer" 13183283
/-- The eradication trials on the cimetidine trial as evidence of cause: it heals, it does not cure. -/
def aHeal : Attack := .undercut "H. pylori>cimetidine" ulcer "acid/stress" 73797

/-- Everything except the answer to Palmer. -/
def wUnanswered : World where
  statements := [bacteria, ulcer, acid]
  attacks := [aDoenges, aFreedberg, aHeal]
  rivalries := [rivalry]

/-- THE MAIN WORLD. -/
def w : World := wUnanswered.add aStain

/-- The years asked. -/
def ys : List Nat := [1940, 1954, 1970, 1984, 1990, 1994, 2005]

theorem clean :
    w.problems = [] ∧ w.notes = [] ∧ w.cycles = [] ∧ w.layered = true ∧ wUnanswered.problems = [] := by
  decide +kernel

/-! ## 3. By year -/

/-- H01 to H06. The verdict on `bacteria`. -/
theorem bacteria_timeline :
    w.timeline bacteria ys = [(1940, .unsupported), (1954, .unsupported), (1970, .unsupported),
      (1984, .unsupported), (1990, .established), (1994, .established), (2005, .established)] := by
  decide +kernel

/-- Belief and disbelief in `bacteria`, attacks counted. Disbelief is 0 throughout. -/
theorem bacteria_nums :
    ys.map (w.numsAt · bacteria) = [(2 / 3, 0), (2 / 5, 0), (2 / 5, 0), (16 / 21, 0), (133 / 148, 0),
      (133 / 148, 0), (133 / 148, 0)] := by
  decide +kernel

/-- The same statement with no attacks: what its own papers give. -/
theorem bacteria_unattacked :
    ys.map (fun y => (bacteria.opinionAt y).belief) = [2 / 3, 2 / 3, 2 / 3, 4 / 5, 29 / 32, 29 / 32, 29 / 32] := by
  decide +kernel

/-- THE CURVE. The weight of each early report: 1/2, down to 1/4 after Palmer, back to 3/8 after
Warren and Marshall. -/
theorem early_weight :
    ys.map (fun y => (w.opinionAt y doengesOnly).belief) = [1 / 2, 1 / 4, 1 / 4, 3 / 8, 3 / 8, 3 / 8, 3 / 8]
      ∧ ys.map (fun y => (w.opinionAt y freedbergOnly).belief) = [1 / 2, 1 / 4, 1 / 4, 3 / 8, 3 / 8, 3 / 8, 3 / 8] := by
  decide +kernel

/-- Per item, original against effective weight, with the attack that undercuts it. -/
theorem items_1940 :
    w.itemTable 1940 bacteria = [(0, 1 / 2, 1 / 2, ["palmer>doenges"]), (0, 1 / 2, 1 / 2, ["palmer>freedberg"])] := by
  decide +kernel

theorem items_1954 :
    w.itemTable 1954 bacteria = [(0, 1 / 2, 1 / 4, ["palmer>doenges"]), (0, 1 / 2, 1 / 4, ["palmer>freedberg"])] := by
  decide +kernel

theorem items_1984 :
    w.itemTable 1984 bacteria = [(0, 1 / 2, 3 / 8, ["palmer>doenges"]), (0, 1 / 2, 3 / 8, ["palmer>freedberg"]),
      (1184762, 1 / 2, 1 / 2, []), (6145023, 1 / 2, 1 / 2, [])] := by
  decide +kernel

theorem items_2005 :
    w.itemTable 2005 bacteria = [(0, 1 / 2, 3 / 8, ["palmer>doenges"]), (0, 1 / 2, 3 / 8, ["palmer>freedberg"]),
      (1184762, 1 / 2, 1 / 2, []), (6145023, 1 / 2, 1 / 2, []), (3982345, 7 / 10, 7 / 10, []),
      (3982346, 1 / 2, 1 / 2, []), (3826027, 7 / 10, 7 / 10, [])] := by
  decide +kernel

/-- H09. The strength of each attack by year. Palmer's: 0 before 1954, 1/2 until 1982, 1/4 from
1983, 1/7 from 2014. No year is written on any attack. -/
theorem strengths_by_year :
    [1953, 1954, 1982, 1983, 2005, 2014].map w.strengths =
      [[("palmer>doenges", 0), ("palmer>freedberg", 0), ("H. pylori>cimetidine", 0), ("stain>palmer", 0)],
       [("palmer>doenges", 1 / 2), ("palmer>freedberg", 1 / 2), ("H. pylori>cimetidine", 0), ("stain>palmer", 0)],
       [("palmer>doenges", 1 / 2), ("palmer>freedberg", 1 / 2), ("H. pylori>cimetidine", 0), ("stain>palmer", 0)],
       [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine", 0), ("stain>palmer", 1 / 2)],
       [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 1 / 2)],
       [("palmer>doenges", 1 / 7), ("palmer>freedberg", 1 / 7), ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 5 / 7)]] := by
  decide +kernel

/-- H04 and the years in between. 1975: Steer's sighting counts in full while the early reports are
still at 1/4. 1983: the answer to Palmer alone lifts belief. 1985: established. -/
theorem between_years :
    [1975, 1982, 1983, 1985, 2014].map (fun y => (w.numsAt y bacteria, w.verdictAt y bacteria)) =
      [((5 / 8, 0), .unsupported), ((5 / 8, 0), .unsupported), ((11 / 16, 0), .unsupported),
       ((98 / 113, 0), .established), ((55 / 61, 0), .established)]
      ∧ [1975, 1982, 1983].map (fun y => (w.opinionAt y doengesOnly).belief) = [1 / 4, 1 / 4, 3 / 8] := by
  decide +kernel

/-- H03. NO DECAY. From 1954 to 1974 nothing is published in this world and nothing moves. -/
theorem no_decay : ∀ y ∈ List.range' 1954 21, w.numsAt y bacteria = (2 / 5, 0) := by decide +kernel

/-- H08. HALF, NOT FULL. Of the 1/4 each early report lost to Palmer, 1/8 is back in 2005 and 5/28
in 2014. The answer is one letter of kind `observational`, strength 1/2, so it halves the attack. -/
theorem half_restored :
    (w.opinionAt 2005 doengesOnly).belief = 3 / 8 ∧ (w.opinionAt 2014 doengesOnly).belief = 3 / 7
      ∧ w.numsAt 2005 stain = (1 / 2, 0) ∧ w.verdictAt 2005 stain = .unsupported
      ∧ w.numsAt 2005 palmer = (1 / 4, 0) ∧ w.verdictAt 2005 palmer = .unsupported := by
  decide +kernel

/-- THE ONE VERDICT THAT MOVES. In 1984 the statement's own papers give exactly 4/5, established;
with Palmer's half-answered attack it is 16/21, unsupported; one year later it is established.
This sits on the line and depends on the record: see `second_confirmation_1984`. -/
theorem flip_1984 :
    (bacteria.opinionAt 1984).verdict = .established ∧ w.verdictAt 1984 bacteria = .unsupported
      ∧ w.verdictAt 1985 bacteria = .established := by
  decide +kernel

/-! ## 4. The general theorems, used on this case (every year, every depth) -/

/-- H07. Never above: in no year does `bacteria` exceed what its own papers give. -/
theorem never_above (y : Nat) : (w.opinionAt y bacteria).belief ≤ (bacteria.opinionAt y).belief :=
  World.opinionAt_belief_le w y bacteria (by decide +kernel)

/-- H07. In no year does an early report weigh more than its original 1/2. -/
theorem early_never_above (year : Nat) :
    (w.opinionAt year doengesOnly).belief ≤ 1 / 2 ∧ (w.opinionAt year freedbergOnly).belief ≤ 1 / 2 :=
  ⟨World.forall_opinionAt w (P := (·.belief ≤ 1 / 2)) (by decide +kernel) year,
    World.forall_opinionAt w (P := (·.belief ≤ 1 / 2)) (by decide +kernel) year⟩

/-- Reinstatement: the answer to Palmer never lowers `bacteria` or either early report, in any year,
at any depth. -/
theorem reinstated (n y : Nat) :
    (wUnanswered.opinionAtN n y bacteria).belief ≤ (w.opinionAtN n y bacteria).belief
      ∧ (wUnanswered.opinionAtN n y doengesOnly).belief ≤ (w.opinionAtN n y doengesOnly).belief
      ∧ (wUnanswered.opinionAtN n y freedbergOnly).belief ≤ (w.opinionAtN n y freedbergOnly).belief :=
  ⟨World.reinstate_of_defends wUnanswered aStain bacteria (by decide +kernel) n y,
    World.reinstate_of_defends wUnanswered aStain doengesOnly (by decide +kernel) n y,
    World.reinstate_of_defends wUnanswered aStain freedbergOnly (by decide +kernel) n y⟩

/-- What the world gives without the answer: the early reports stay at 1/4 for ever. -/
theorem unanswered :
    ys.map (wUnanswered.numsAt · bacteria) = [(2 / 3, 0), (2 / 5, 0), (2 / 5, 0), (8 / 11, 0), (25 / 28, 0),
      (25 / 28, 0), (25 / 28, 0)]
      ∧ (wUnanswered.opinionAt 2005 doengesOnly).belief = 1 / 4 := by
  decide +kernel

/-- H09. Timing: before 1954, the year of Palmer's paper, `bacteria` is untouched. -/
theorem before_palmer (y : Nat) (h : y < 1954) : w.opinionAt y bacteria = bacteria.opinionAt y :=
  World.opinionAt_before w y bacteria fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ w.attacks, a.aimsAt bacteria = true → ∀ e ∈ a.stmt.evidence, 1954 ≤ e.year)
        a ha hs e he)

/-- Undercuts never add disbelief, in any year: Palmer never "refutes" the bacteria here. -/
theorem never_disbelieved (year : Nat) : (w.opinionAt year bacteria).disbelief = 0 :=
  World.forall_opinionAt w (P := (·.disbelief = 0)) (by decide +kernel) year

/-- The world has no cycle, so four rounds are exact and more change nothing. -/
theorem depth_free (n : Nat) (hn : 4 ≤ n) (y : Nat) : w.opinionAtN n y bacteria = w.opinionAt y bacteria :=
  World.opinionAtN_of_layered w (by decide +kernel) y n hn bacteria

/-! ## 5. Today's core: no attacks -/

/-- Today's best curation: Palmer's series is a refuting item on the statement. -/
def bacteriaToday : Statement :=
  { bacteria with evidence := bacteria.evidence ++ [{ palmerItem with polarity := .refutes }] }

/-- TODAY. Palmer's item votes against for ever: disbelief 1/4 in 1954, still 3/35 in 2005. In 1984,
the year of the culture, belief is back at its 1940 value and no higher. No item weight can move. -/
theorem today_bacteria :
    ys.map (fun y => ((bacteriaToday.opinionAt y).belief, (bacteriaToday.opinionAt y).disbelief,
        (bacteriaToday.opinionAt y).verdict)) =
      [(2 / 3, 0, .unsupported), (1 / 2, 1 / 4, .contested), (1 / 2, 1 / 4, .contested),
       (2 / 3, 1 / 6, .unsupported), (29 / 35, 3 / 35, .established), (29 / 35, 3 / 35, .established),
       (29 / 35, 3 / 35, .established)] := by
  decide +kernel

theorem today_between :
    [1975, 1983, 1985].map (fun y => ((bacteriaToday.opinionAt y).belief, (bacteriaToday.opinionAt y).disbelief,
        (bacteriaToday.opinionAt y).verdict)) =
      [(3 / 5, 1 / 5, .unsupported), (3 / 5, 1 / 5, .unsupported), (11 / 14, 3 / 28, .unsupported)] := by
  decide +kernel

/-! ## 6. Variants: what goes wrong -/

/-- H11. Palmer as a refuting item of the statement, undercut by `stain`. -/
def wItem : World where
  statements := [bacteriaToday]
  attacks := [.undercut "stain>palmer-item" stain "bacteria" 13183283]

/-- H11. Same story by the other route. A refuting item is undercut, so `spares` is false and
`never_above` is not available; `notes` says so. -/
theorem palmer_as_item :
    wItem.problems = []
      ∧ wItem.notes = ["bacteria: a refuting item is undercut, so belief can rise above its own evidence"]
      ∧ wItem.spares bacteriaToday = false
      ∧ [1954, 1983, 1984, 1985, 2005].map (fun y => (wItem.numsAt y bacteriaToday, wItem.verdictAt y bacteriaToday)) =
        [((1 / 2, 1 / 4), .contested), ((9 / 13, 1 / 13), .unsupported), ((3 / 4, 1 / 16), .unsupported),
         ((11 / 13, 1 / 26), .established), ((29 / 33, 1 / 33), .established)]
      ∧ wItem.itemTable 1984 bacteriaToday = [(0, 1 / 2, 1 / 2, []), (0, 1 / 2, 1 / 2, []),
          (1184762, 1 / 2, 1 / 2, []), (6145023, 1 / 2, 1 / 2, []), (13183283, 1 / 2, 1 / 4, ["stain>palmer-item"])] := by
  decide +kernel

/-- H11. The bound that needs no hypothesis: never above what the supporting papers give alone. -/
theorem palmer_as_item_bound (n y : Nat) :
    (wItem.opinionAtN n y bacteriaToday).belief ≤ unopposed (bacteriaToday.opinionAt y) :=
  World.opinionAtN_belief_le_unopposed wItem n y bacteriaToday

theorem palmer_as_item_ceiling : unopposed (bacteriaToday.opinionAt 2005) = 29 / 32 := by decide +kernel

/-- H10. The staining warning with its real year: Freedberg and Barron 1940 already said that
haematoxylin and eosin does not show the bacteria. The same paper is an item of `bacteria`. -/
def stainWarned : Statement :=
  { stain with evidence := { pmid := 0, year := 1940, kind := .observational, note := "Freedberg and Barron 1940, Am J Dig Dis 7:443-445: haematoxylin and eosin did not show the bacteria, silver did" } :: stain.evidence }

def wWarned : World := wUnanswered.add (.undercut "stain>palmer" stainWarned "palmer" 13183283)

/-- H10. The answer is older than the attack, so Palmer's attack has strength 1/4 from its first
day, not 1/2, and `bacteria` falls to 6/11, not 2/5. -/
theorem warned_from_the_start :
    wWarned.problems = [] ∧ wWarned.notes = []
      ∧ wWarned.strengths 1954 = [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4),
          ("H. pylori>cimetidine", 0), ("stain>palmer", 1 / 2)]
      ∧ [1954, 1984, 1985, 2005].map (fun y => (wWarned.numsAt y bacteria, wWarned.verdictAt y bacteria)) =
        [((6 / 11, 0), .unsupported), ((24 / 31, 0), .unsupported), ((142 / 163, 0), .established),
         ((191 / 212, 0), .established)]
      ∧ [1954, 1984, 2005].map (fun y => (wWarned.opinionAt y doengesOnly).belief) = [3 / 8, 5 / 12, 5 / 12] := by
  decide +kernel

/-- H12. Palmer's paper used a second time, to contradict the statement as a whole. -/
def aContra : Attack := .contradict "palmer>bacteria" palmer "bacteria"
def wBoth : World := w.add aContra

/-- H12. One paper, two uses: in 1954 belief falls to 1/4 with disbelief 3/8, further than either use
alone (2/5 with 0; 1/2 with 1/4). `problems` and `notes` report nothing. By 2005 the excess is small,
because the one undercut of Palmer's paper weakens both uses. -/
theorem palmer_twice :
    wBoth.problems = [] ∧ wBoth.notes = [] ∧ wBoth.layered = true
      ∧ [1954, 1984, 1985, 2005].map (fun y => (wBoth.numsAt y bacteria, wBoth.verdictAt y bacteria)) =
        [((1 / 4, 3 / 8), .contested), ((12 / 17, 5 / 68), .unsupported), ((49 / 59, 5 / 118), .established),
         ((133 / 153, 5 / 153), .established)] := by
  decide +kernel

/-- H13. The statement the early reports support contradicts Palmer's statement. -/
def aBack : Attack := .contradict "bacteria>palmer" bacteria "palmer"
def wCycle : World := w.add aBack

/-- H13. That is a cycle: Palmer undercuts the reports, the reports' statement contradicts Palmer. -/
theorem cycle_found :
    wCycle.problems = []
      ∧ wCycle.cycles = [["palmer>doenges", "palmer>freedberg", "bacteria>palmer"]]
      ∧ wCycle.layered = false ∧ wCycle.sparesAttackers = true ∧ wCycle.depth = 6 := by
  decide +kernel

/-- H13. The bracket (rounds 7 and 6) on belief in `bacteria`: 0.499 to 0.503 in 1954, and narrower
than 0.00001 from 1984. The verdicts do not depend on which end is taken. -/
theorem cycle_bracket :
    [1954, 1984, 2005].map (wCycle.bracketAt · bacteria) =
      [(170 / 341, 86 / 171), (12752 / 16149, 16912 / 21417), (1499 / 1656, 137803 / 152236)]
      ∧ [1954, 1984, 1985, 2005].map (wCycle.verdictAt · bacteria) =
        [.unsupported, .unsupported, .established, .established] := by
  decide +kernel

/-- H13. Every round from the sixth on stays inside the 1954 bracket, however deep. -/
theorem cycle_between (m : Nat) (hm : 6 ≤ m) :
    170 / 341 ≤ (wCycle.opinionAtN m 1954 bacteria).belief
      ∧ (wCycle.opinionAtN m 1954 bacteria).belief ≤ 86 / 171 := by
  have e1 : (wCycle.opinionAtN 7 1954 bacteria).belief = 170 / 341 := by decide +kernel
  have e2 : (wCycle.opinionAtN 6 1954 bacteria).belief = 86 / 171 := by decide +kernel
  have h := World.opinionAtN_between wCycle (by decide +kernel) 1954 (s := bacteria) (by decide +kernel) 3 m hm
  exact ⟨e1.symm.le.trans h.1, h.2.trans e2.le⟩

/-- H13. With the cycle, Palmer's statement ends refuted and the early reports are back to 0.485 of
0.5 (bracket 443/914 to 4525/9336). In 1954 Palmer is only contested, because the reports he
undercuts also count against him. -/
theorem cycle_restores :
    [1954, 1984, 2005].map (wCycle.verdictAt · palmer) = [.contested, .unsupported, .refuted]
      ∧ wCycle.numsAt 2005 palmer = (14 / 457, 401 / 457)
      ∧ [1954, 2005].map (wCycle.bracketAt · doengesOnly) = [(85 / 256, 43 / 128), (443 / 914, 4525 / 9336)] := by
  decide +kernel

/-- H18. The answer to Palmer is itself disputed: two 1997 studies found haematoxylin and eosin about
92% sensitive for H. pylori. Entered once each, against `stain`. -/
def stainDisputed : Statement :=
  { stain with evidence := stain.evidence ++ [
      { pmid := 9199901, year := 1997, kind := .observational, polarity := .refutes, note := "Laine et al., Gastrointest Endosc: H and E sensitivity 92%, comparable to Giemsa and Genta" },
      { pmid := 9432319, year := 1997, kind := .observational, polarity := .refutes, note := "Fallone et al., Helicobacter: H and E sensitivity 93% against culture" }] }

def aStainDisputed : Attack := .undercut "stain>palmer" stainDisputed "palmer" 13183283
def wDisputed : World := wUnanswered.add aStainDisputed
def wCycleDisputed : World := wDisputed.add aBack

/-- H18. THE SIGN LAYER CARRIES A QUARREL ABOUT STAINS DOWN TO THE 1938 REPORT. In 1997 `stain` falls
from 1/2 to 1/4, Palmer's attack rises from 1/4 to 3/8, and each early report loses weight, 3/8 to
5/16. The check `defends` is still true and `reinstated` still holds for this answer: it never
leaves the reports below 1/4, what they have with no answer at all. The guarantee is about adding
the answer, not about how well the answer lasts. With the cycle the loss is small: 0.485 to 0.473. -/
theorem stain_disputed :
    wDisputed.problems = [] ∧ wDisputed.notes = [] ∧ wUnanswered.defends aStainDisputed bacteria = true
      ∧ [1996, 1997, 2005].map (fun y => (wDisputed.numsAt y stainDisputed, wDisputed.strengths y)) =
        [((1 / 2, 0), [("palmer>doenges", 1 / 4), ("palmer>freedberg", 1 / 4), ("H. pylori>cimetidine", 145 / 151), ("stain>palmer", 1 / 2)]),
         ((1 / 4, 1 / 2), [("palmer>doenges", 3 / 8), ("palmer>freedberg", 3 / 8), ("H. pylori>cimetidine", 145 / 151), ("stain>palmer", 1 / 4)]),
         ((1 / 4, 1 / 2), [("palmer>doenges", 3 / 8), ("palmer>freedberg", 3 / 8), ("H. pylori>cimetidine", 199 / 205), ("stain>palmer", 1 / 4)])]
      ∧ [1996, 1997, 2005].map (fun y => (wDisputed.opinionAt y doengesOnly).belief) = [3 / 8, 5 / 16, 5 / 16]
      ∧ [1996, 1997].map (wDisputed.numsAt · bacteria) = [(133 / 148, 0), (283 / 316, 0)]
      ∧ [1996, 1997].map (wCycleDisputed.bracketAt · doengesOnly) =
        [(443 / 914, 4525 / 9336), (541015 / 1144094, 610865 / 1291804)] := by
  decide +kernel

/-! ### H17. Leave each attack out in turn -/

/-- The main world without the attack with this id. -/
def without (id : String) : World := { w with attacks := w.attacks.filter (·.id != id) }

/-- Belief in `bacteria` in 1954, 1984, 1985 and 2005 with one attack left out. With all four:
2/5, 16/21, 98/113, 133/148. -/
theorem leave_one_out :
    w.attacks.map (fun a => (a.id, [1954, 1984, 1985, 2005].map fun y => ((without a.id).numsAt y bacteria).1)) =
      [("palmer>doenges", [4 / 7, 18 / 23, 104 / 119, 139 / 154]),
       ("palmer>freedberg", [4 / 7, 18 / 23, 104 / 119, 139 / 154]),
       ("H. pylori>cimetidine", [2 / 5, 16 / 21, 98 / 113, 133 / 148]),
       ("stain>palmer", [2 / 5, 8 / 11, 6 / 7, 25 / 28])] := by
  decide +kernel

/-- No single attack changes any verdict on `bacteria` in any asked year. -/
theorem leave_one_out_verdicts :
    ∀ a ∈ w.attacks, ∀ y ∈ ys, (without a.id).verdictAt y bacteria = w.verdictAt y bacteria := by
  decide +kernel

/-- Only with both of Palmer's attacks out is `bacteria` established in 1984. -/
theorem both_palmer_attacks_out :
    ({ w with attacks := [aHeal, aStain] } : World).verdictAt 1984 bacteria = .established := by
  decide +kernel

/-- `bacteria` with one paper left out, by PMID. -/
def lacking (pmid : Nat) : Statement := { bacteria with evidence := bacteria.evidence.filter (·.pmid != pmid) }

/-- One paper out: the 1985 verdict holds in every case; the lowest is 21/26 without the first
volunteer. -/
theorem leave_one_paper_out :
    [1184762, 6145023, 3982345, 3982346, 3826027].map (fun p => ((w.numsAt 1985 (lacking p)).1, w.verdictAt 1985 (lacking p))) =
      [(83 / 98, .established), (83 / 98, .established), (21 / 26, .established), (83 / 98, .established),
       (98 / 113, .established)] := by
  decide +kernel

/-! ## 7. The rival: stress and acid as the primary cause -/

def ry : List Nat := [1984, 1990, 1994, 2005]

/-- H14. "H. pylori causes peptic ulcer" on its own papers. Nothing attacks it. -/
theorem ulcer_own :
    w.timeline ulcer ys = [(1940, .unsupported), (1954, .unsupported), (1970, .unsupported), (1984, .unsupported),
      (1990, .established), (1994, .established), (2005, .established)]
      ∧ ry.map (w.numsAt · ulcer) = [(0, 0), (34 / 37, 0), (145 / 151, 0), (199 / 205, 0)]
      ∧ ∀ y ∈ ys, w.numsAt y ulcer = ((ulcer.opinionAt y).belief, (ulcer.opinionAt y).disbelief) := by
  decide +kernel

/-- H15 and H16, TODAY: the core `Rivalry`, no attacks. 1984: H. pylori refuted with no paper of its
own against it. 1990: both contested. 1994: both unsupported. 2005: established and refuted. -/
theorem rivalry_today :
    ry.map (fun y => (rivalry.asOf y).verdicts) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .contested), ("acid/stress", .contested)],
       [("H. pylori", .unsupported), ("acid/stress", .unsupported)],
       [("H. pylori", .established), ("acid/stress", .refuted)]]
      ∧ ry.map (fun y => (rivalry.opinionsAt y).map fun p => (p.2.belief, p.2.disbelief)) =
        [[(0, 20 / 23), (20 / 23, 0)], [(34 / 57, 20 / 57), (20 / 57, 34 / 57)],
         [(145 / 191, 40 / 191), (40 / 191, 145 / 191)], [(199 / 245, 8 / 49), (8 / 49, 199 / 245)]] := by
  decide +kernel

/-- H15 and H16, WITH THE ATTACK: the same rivalry read over effective opinions. From 1990 the
cimetidine trial is undercut and H. pylori is established, acid as primary cause refuted. -/
theorem rivalry_attack :
    ry.map (w.rivalVerdictsAt · rivalry) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)]]
      ∧ ry.map (fun y => (w.rivalOpinionsAt y rivalry).map fun p => (p.2.belief, p.2.disbelief)) =
        [[(0, 20 / 23), (20 / 23, 0)], [(23426 / 27713, 60 / 749), (60 / 749, 23426 / 27713)],
         [(211555 / 229369, 60 / 1519), (60 / 1519, 211555 / 229369)],
         [(397801 / 422095, 60 / 2059), (60 / 2059, 397801 / 422095)]] := by
  decide +kernel

/-- The cimetidine trial in 1994: weight 17/20 down to 51/1510. Vagotomy is not attacked (no paper
found that attacks it) and keeps 1/2. -/
theorem acid_items_1994 :
    w.itemTable 1994 acid = [(0, 0, 0, []), (21005197, 1 / 2, 1 / 2, []),
      (73797, 17 / 20, 51 / 1510, ["H. pylori>cimetidine"])] := by
  decide +kernel

/-- H17. Without that one attack the world's reading is today's: the attack is what flips 1990 and
1994. Leaving out any of the other three changes nothing here. -/
theorem rivalry_leave_one_out :
    ry.map ((without "H. pylori>cimetidine").rivalVerdictsAt · rivalry) = ry.map (fun y => (rivalry.asOf y).verdicts)
      ∧ ∀ id ∈ ["palmer>doenges", "palmer>freedberg", "stain>palmer"], ∀ y ∈ ry,
          (without id).rivalVerdictsAt y rivalry = w.rivalVerdictsAt y rivalry := by
  decide +kernel

/-- The exclusion written as one attack instead: `ulcer` contradicts `acid`, no rivalry, no undercut. -/
def wOneWay : World where
  statements := [bacteria, ulcer, acid]
  attacks := [aDoenges, aFreedberg, aStain, .contradict "H. pylori>acid" ulcer "acid/stress"]

/-- A contradiction alone is slower: acid is contested in 1990, unsupported in 1994, and refuted only
in 2005. Its own papers keep their weight, so belief 8/49 stands against disbelief 199/245. -/
theorem one_way_contradiction :
    wOneWay.problems = [] ∧ wOneWay.layered = true
      ∧ ry.map (fun y => (wOneWay.numsAt y acid, wOneWay.verdictAt y acid)) =
        [((20 / 23, 0), .established), ((20 / 57, 34 / 57), .contested), ((40 / 191, 145 / 191), .unsupported),
         ((8 / 49, 199 / 245), .refuted)] := by
  decide +kernel

/-- The rivalry written as mutual contradiction, with the undercut. A cycle; `notes` says so. -/
def wRivalAttacks : World where
  statements := [bacteria, ulcer, acid]
  attacks := [aDoenges, aFreedberg, aStain, aHeal] ++ Attack.rivals rivalry

/-- Same verdicts as the stored rivalry in every year asked. -/
theorem rivalry_as_attacks :
    wRivalAttacks.problems = []
      ∧ wRivalAttacks.cycles = [["H. pylori>cimetidine", "acid/stress>H. pylori", "H. pylori>acid/stress"]]
      ∧ ry.map (fun y => (wRivalAttacks.verdictAt y ulcer, wRivalAttacks.verdictAt y acid)) =
        [(.refuted, .established), (.established, .refuted), (.established, .refuted), (.established, .refuted)] := by
  decide +kernel

/-! ## 8. Review: papers the record left out, and one-step changes of kind -/

/-- The verdicts on `bacteria` in the main world in the years asked (`bacteria_timeline`). -/
def mainVerdicts : List Derivation.Verdict :=
  [.unsupported, .unsupported, .unsupported, .unsupported, .established, .established, .established]

/-- Two 1984 confirmations from outside Perth. Each abstract was read. -/
def rollason : Evidence :=
  { pmid := 6707219, year := 1984, kind := .observational, note := "Rollason et al., J Clin Pathol: spiral bacteria in 42% of 310 consecutive endoscopic gastric biopsies, by light microscopy" }
def jones : Evidence :=
  { pmid := 6470176, year := 1984, kind := .observational, note := "Jones et al., J Clin Pathol: a campylobacter-like organism grown from 31 of 50 patients and seen in sections from 27" }

def bacteriaR : Statement := { bacteria with evidence := bacteria.evidence ++ [rollason] }
def bacteriaRJ : Statement := { bacteriaR with evidence := bacteriaR.evidence ++ [jones] }
def bacteriaTodayR : Statement := { bacteriaToday with evidence := bacteriaToday.evidence ++ [rollason] }
def bacteriaTodayRJ : Statement := { bacteriaTodayR with evidence := bacteriaTodayR.evidence ++ [jones] }

/-- R1. THE 1984 FLIP IS AN ACCIDENT OF THE RECORD. With Rollason et al. entered, 1984 reads:
un-attacked 5/6 established; attacked with no answer 11/14 unsupported; attacked and answered 21/26
ESTABLISHED; today's core (5/7, 1/7) unsupported. So here the answer to Palmer is what carries the
verdict, and today's core misses it. With Jones et al. as well, the attacked statement is
established with or without the answer (14/17), and today's core still is not (3/4, 1/8). No other
asked year changes. -/
theorem second_confirmation_1984 :
    (bacteriaR.opinionAt 1984).belief = 5 / 6
      ∧ (wUnanswered.numsAt 1984 bacteriaR, wUnanswered.verdictAt 1984 bacteriaR) = ((11 / 14, 0), .unsupported)
      ∧ (w.numsAt 1984 bacteriaR, w.verdictAt 1984 bacteriaR) = ((21 / 26, 0), .established)
      ∧ ((bacteriaTodayR.opinionAt 1984).belief, (bacteriaTodayR.opinionAt 1984).disbelief,
          (bacteriaTodayR.opinionAt 1984).verdict) = (5 / 7, 1 / 7, .unsupported)
      ∧ (wUnanswered.numsAt 1984 bacteriaRJ, wUnanswered.verdictAt 1984 bacteriaRJ) = ((14 / 17, 0), .established)
      ∧ (w.numsAt 1984 bacteriaRJ, w.verdictAt 1984 bacteriaRJ) = ((26 / 31, 0), .established)
      ∧ ((bacteriaTodayRJ.opinionAt 1984).belief, (bacteriaTodayRJ.opinionAt 1984).disbelief,
          (bacteriaTodayRJ.opinionAt 1984).verdict) = (3 / 4, 1 / 8, .unsupported)
      ∧ ys.map (w.verdictAt · bacteriaR) = mainVerdicts.set 3 .established
      ∧ ys.map (w.verdictAt · bacteriaRJ) = mainVerdicts.set 3 .established := by
  decide +kernel

/-- The 1967 sighting. The 1983 letter says the bacteria were "rarely mentioned, except as
curiosities" and cites this chapter for it. Second hand: the chapter was not read. -/
def ito : Evidence :=
  { pmid := 0, year := 1967, kind := .observational, note := "Ito 1967, in Handbook of Physiology, section 6, vol. II: 705-741: spiral bacteria of the gastric mucosa mentioned as a curiosity (as cited in PMID 6134060)" }
def bacteriaIto : Statement := { bacteria with evidence := bacteria.evidence ++ [ito] }

/-- R2. "Nothing happens from 1954 to 1974" (`no_decay`) is a property of the record entered. With
the 1967 sighting, belief goes from 2/5 to 5/8 in 1967 while both early reports stay at 1/4. Still
no decay: nothing moves in a year without a paper. -/
theorem ito_1967 :
    [1954, 1966, 1967, 1970, 1974].map (w.numsAt · bacteriaIto) = [(2 / 5, 0), (2 / 5, 0), (5 / 8, 0), (5 / 8, 0), (5 / 8, 0)]
      ∧ [1966, 1967, 1970].map (fun y => (w.opinionAt y doengesOnly).belief) = [1 / 4, 1 / 4, 1 / 4]
      ∧ w.verdictAt 1970 bacteriaIto = .unsupported := by
  decide +kernel

/-- The answer to Palmer with the 1983 letter entered as another kind. -/
def stainAs (k : EvidenceKind) : Statement :=
  { stain with evidence := stain.evidence.map fun e => if e.pmid == 6134060 then { e with kind := k } else e }
def wAnswerAs (k : EvidenceKind) : World :=
  wUnanswered.add (.undercut "stain>palmer" (stainAs k) "palmer" 13183283)

/-- R3. "HALF" IS THE WEIGHT OF ONE KIND. The share of the lost 1/4 that comes back is the weight of
the letter's kind: 3/10, 1/2, 3/5, 7/10 for text-mined, observational, review, mechanistic. The
early report in 2005 weighs 13/40, 3/8, 2/5, 17/40. No verdict on `bacteria` changes in any asked
year. -/
theorem half_is_the_kind :
    [EvidenceKind.textMined, .observational, .review, .mechanistic].map
        (fun k => ((wAnswerAs k).opinionAt 2005 doengesOnly).belief) = [13 / 40, 3 / 8, 2 / 5, 17 / 40]
      ∧ ∀ k ∈ [EvidenceKind.textMined, .review, .mechanistic],
          ys.map ((wAnswerAs k).verdictAt · bacteria) = mainVerdicts := by
  decide +kernel

/-- One paper of `bacteria` entered as another kind. -/
def bacteriaAs (pmid : Nat) (k : EvidenceKind) : Statement :=
  { bacteria with evidence := bacteria.evidence.map fun e => if e.pmid == pmid then { e with kind := k } else e }

/-- Palmer's paper entered as another kind. -/
def wPalmerAs (k : EvidenceKind) : World :=
  let p : Statement := { palmer with evidence := [{ palmerItem with kind := k }] }
  { w with attacks := [.undercut "palmer>doenges" p "bacteria" 0 doengesNote,
      .undercut "palmer>freedberg" p "bacteria" 0 freedbergNote, aHeal, aStain] }

/-- R3b. ONE STEP OF KIND, ELSEWHERE. Palmer's paper one step up (review) or down (text-mined); the
two early reports one step up (review; PMID 0 picks out both); the first volunteer paper one step
down (review); Marshall and Warren 1984 one step up (review). No verdict on `bacteria` changes in
any asked year. The curve scales: with Palmer as review each early report goes 1/2, 1/5, 7/20. -/
theorem one_step_kinds :
    (∀ k ∈ [EvidenceKind.textMined, .review], ys.map ((wPalmerAs k).verdictAt · bacteria) = mainVerdicts)
      ∧ (∀ p ∈ [0, 3982345, 6145023], ys.map (w.verdictAt · (bacteriaAs p .review)) = mainVerdicts)
      ∧ [1940, 1954, 2005].map (fun y => ((wPalmerAs .review).opinionAt y doengesOnly).belief) = [1 / 2, 1 / 5, 7 / 20] := by
  decide +kernel

/-- The acid view with the 1976 cimetidine trial entered as another kind. -/
def acidAs (k : EvidenceKind) : Statement :=
  { acid with evidence := acid.evidence.map fun e => if e.pmid == 73797 then { e with kind := k } else e }
def rivalryAs (k : EvidenceKind) : Rivalry := ⟨[ulcer, acidAs k], Nat.le_refl 2⟩

/-- R4. TODAY'S SILENCE IN 1994 DOES NOT SURVIVE ONE STEP. The trial is a randomised trial of
HEALING. Entered one step lighter (4/5, the weight of `textbook` and `curatedDb`), today's core
already reads H. pylori established in 1994, at 145/181 (0.801). Entered as `mechanistic` (7/10) it
is 145/171, and in 1984 nothing is established or refuted. -/
theorem rivalry_one_step :
    ry.map (fun y => ((rivalryAs .textbook).asOf y).verdicts) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .contested), ("acid/stress", .contested)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)]]
      ∧ ry.map (fun y => ((rivalryAs .mechanistic).asOf y).verdicts) =
      [[("H. pylori", .unsupported), ("acid/stress", .unsupported)],
       [("H. pylori", .unsupported), ("acid/stress", .unsupported)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)]]
      ∧ ((rivalryAs .textbook).opinionsAt 1994).map (fun p => (p.2.belief, p.2.disbelief)) =
        [(145 / 181, 30 / 181), (30 / 181, 145 / 181)]
      ∧ ((rivalryAs .mechanistic).opinionsAt 1994).map (fun p => (p.2.belief, p.2.disbelief)) =
        [(145 / 171, 20 / 171), (20 / 171, 145 / 171)] := by
  decide +kernel

/-- An attacking statement of its own for the cimetidine undercut, holding the one trial that had
cimetidine arms (Marshall et al. 1988: the organism persisted in every cimetidine-treated patient,
and where it persisted 84% relapsed). -/
def relapse : Statement where
  id := "relapse"
  text := "duodenal ulcers healed by acid suppression relapse while the infection persists"
  claim := .effect hpylori .pos (.phenotype pepticUlcer)
  evidence := [{ pmid := 2904568, year := 1988, kind := .rct, note := "Marshall et al., Lancet: C. pylori persisted in all cimetidine-treated patients; where it persisted 84% relapsed" }]

/-- "H. pylori causes peptic ulcer" without that trial: each paper once. -/
def ulcerLess : Statement := { ulcer with evidence := ulcer.evidence.filter (·.pmid != 2904568) }
def rivalryOnce : Rivalry := ⟨[ulcerLess, acid], by decide⟩

/-- Each paper once AND each use once. In the main world the four trials of `ulcer` act on the acid
view twice: through the stored exclusion and through the undercut. Here they do not. -/
def wOnce : World where
  statements := [bacteria, ulcerLess, acid]
  attacks := [aDoenges, aFreedberg, .undercut "relapse>cimetidine" relapse "acid/stress" 73797, aStain]
  rivalries := [rivalryOnce]

/-- R5. The rivalry result survives the once-only encoding in 1994 and 2005, and comes two years
later: 1990 is unsupported for both (main world: established and refuted). The cimetidine trial
keeps 51/400 (main world: 51/1510). Without the attack this record is contested in 1994 and still
unsupported in 2005. -/
theorem once_only :
    wOnce.problems = [] ∧ wOnce.notes = [] ∧ wOnce.layered = true
      ∧ [1984, 1990, 1992, 1994, 2005].map (wOnce.rivalVerdictsAt · rivalryOnce) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .unsupported), ("acid/stress", .unsupported)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)]]
      ∧ [1984, 1990, 1992, 1994, 2005].map (fun y => (rivalryOnce.asOf y).verdicts) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .contested), ("acid/stress", .contested)],
       [("H. pylori", .contested), ("acid/stress", .contested)],
       [("H. pylori", .contested), ("acid/stress", .contested)],
       [("H. pylori", .unsupported), ("acid/stress", .unsupported)]]
      ∧ (wOnce.rivalOpinionsAt 1994 rivalryOnce).map (fun p => (p.2.belief, p.2.disbelief)) =
        [(12913 / 14411, 800 / 14411), (800 / 14411, 12913 / 14411)]
      ∧ wOnce.itemTable 1994 acid = [(0, 0, 0, []), (21005197, 1 / 2, 1 / 2, []),
          (73797, 17 / 20, 51 / 400, ["relapse>cimetidine"])] := by
  decide +kernel

/-- Rollason et al. 1984 also found NO association of the spiral bacteria with peptic ulceration.
That finding, entered against the causal claim. (Another finding of the same paper supports the
existence claim in `bacteriaR`; the two statements are not rivals.) -/
def ulcerR : Statement :=
  { ulcer with evidence := { pmid := 6707219, year := 1984, kind := .observational, polarity := .refutes, note := "Rollason et al., J Clin Pathol: association with gastritis, none with peptic ulceration" } :: ulcer.evidence }
def rivalryR : Rivalry := ⟨[ulcerR, acid], by decide⟩
def wR : World where
  statements := [bacteria, ulcerR, acid]
  attacks := [aDoenges, aFreedberg, .undercut "H. pylori>cimetidine" ulcerR "acid/stress" 73797, aStain]
  rivalries := [rivalryR]

/-- R6. With that null result entered, today's core never reads H. pylori established, not even in
2005. With the undercut it is established from 1994. -/
theorem rollason_against_cause :
    wR.problems = [] ∧ wR.notes = []
      ∧ ry.map (fun y => (rivalryR.asOf y).verdicts) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .contested), ("acid/stress", .contested)],
       [("H. pylori", .unsupported), ("acid/stress", .contested)],
       [("H. pylori", .unsupported), ("acid/stress", .contested)]]
      ∧ ry.map (wR.rivalVerdictsAt · rivalryR) =
      [[("H. pylori", .refuted), ("acid/stress", .established)],
       [("H. pylori", .unsupported), ("acid/stress", .unsupported)],
       [("H. pylori", .established), ("acid/stress", .refuted)],
       [("H. pylori", .established), ("acid/stress", .refuted)]] := by
  decide +kernel

/-! ## 9. Tables -/

/-- One line per year: the weight of each early report, the strength of Palmer's attack and of the
answer to it, and belief in `bacteria` attacked and un-attacked. -/
def weightTable (w : World) (years : List Nat) : String :=
  "year  Doenges  Freedberg  Palmer  answer  belief  un-attacked  verdict\n" ++
  "\n".intercalate (years.map fun y =>
    let st := w.strengths y
    let s (id : String) : String := ((st.lookup id).getD 0).toDecimal
    s!"{y}  {(w.opinionAt y doengesOnly).belief.toDecimal}    {(w.opinionAt y freedbergOnly).belief.toDecimal}      " ++
      s!"{s "palmer>doenges"}   {s "stain>palmer"}   {(w.opinionAt y bacteria).belief.toDecimal}   " ++
      s!"{(bacteria.opinionAt y).belief.toDecimal}        {reprStr (w.verdictAt y bacteria)}")

#eval IO.println (weightTable w [1940, 1953, 1954, 1970, 1975, 1983, 1984, 1985, 1990, 1994, 2005, 2014])
#eval IO.println (w.report 1940 bacteria)
#eval IO.println (w.report 1954 bacteria)
#eval IO.println (w.report 1970 bacteria)
#eval IO.println (w.report 1984 bacteria)
#eval IO.println (w.report 1990 bacteria)
#eval IO.println (w.report 2005 bacteria)
#eval IO.println (w.report 1984 acid)
#eval IO.println (w.report 1994 acid)
#eval IO.println (weightTable wWarned [1940, 1954, 1970, 1984, 2005])
#eval IO.println (weightTable wDisputed [1984, 1996, 1997, 2005, 2014])
#eval IO.println (weightTable wCycle [1940, 1954, 1970, 1984, 1990, 2005])
#eval IO.println (wOnce.report 1994 acid)

end BioLean.Stress.Attack.Hpylori
