/-
Program 11b: the switch mixes that were not run.

Six settings were run on every case (the baseline, each switch alone, all four on), and S1+S2+S3 in
two studies. This script evaluates what the other mixes give, in the five studies where a theorem
does not already settle it (weights10a, amyloid, sirtuins, junkdna, neurogenesis). In the other four
a switch that cannot act is proved inert, so every mix reduces to a setting that was run.

It is a script, not a module: nothing here is a theorem, nothing is pinned, and nothing was
predicted beforehand. It prints one line per case and mix:

  MIX <tab> study <tab> case <tab> mix <tab> what was observed

`scripts/stress/attack2_score.py --mixes <this output>` turns those lines into marks
(`data/stress/11b/mixes_evaluated.tsv`): the mark of a run setting when the observation is the same
as under that setting, otherwise the case's registered rule.

Run, from the repository root, after `scripts/dev/lake.sh build Attack2` (not a default target):

  lake env lean scripts/stress/attack2_mixes.lean > /tmp/mixes.txt
  uv run python scripts/stress/attack2_score.py --mixes /tmp/mixes.txt
-/
import BioLean.Stress.Attack2.Weights10a
import BioLean.Stress.Attack2.Amyloid
import BioLean.Stress.Attack2.Sirtuins
import BioLean.Stress.Attack2.Junkdna
import BioLean.Stress.Attack2.Neurogenesis

namespace Mixes
open BioLean BioLean.Proto.Attack BioLean.Proto.AttackRules

/-- The name `attack2_score.py` uses for a setting. -/
def mixName (r : Rules) : String :=
  let l := (if r.replyAdds then ["S1"] else []) ++ (if r.refuteOnReidentify then ["S2"] else [])
    ++ (if r.noticeDefinitional then ["S3"] else [])
    ++ (if decide (r.strength = .beliefMinusDisbelief) then ["S4"] else [])
  if l.isEmpty then "baseline" else if l.length == 4 then "all" else "+".intercalate l

def s1s2 : Rules := { replyAdds := true, refuteOnReidentify := true }
def s1s3 : Rules := { replyAdds := true, noticeDefinitional := true }
def s1s4 : Rules := { replyAdds := true, strength := .beliefMinusDisbelief }
def s2s4 : Rules := { refuteOnReidentify := true, strength := .beliefMinusDisbelief }
def s3s4 : Rules := { noticeDefinitional := true, strength := .beliefMinusDisbelief }

def sv (v : Derivation.Verdict) : String := (reprStr v).replace "BioLean.Derivation.Verdict." ""
def svs (l : List Derivation.Verdict) : String := " ".intercalate (l.map sv)
def qs (l : List ℚ) : String := " ".intercalate (l.map fun q => s!"{q}")
def ps (l : List (ℚ × ℚ)) : String := " ".intercalate (l.map fun p => s!"({p.1}, {p.2})")
def line (study cid : String) (r : Rules) (observed : String) : String :=
  s!"MIX\t{study}\t{cid}\t{mixName r}\t{observed}"

/-! ## weights10a: the verdicts of all 19 cases under all sixteen mixes -/
section Weights
open BioLean.Stress.Attack2.Weights10a

#eval IO.println ("\n".intercalate (Rules.combos.flatMap fun r =>
  (verdictsOf r).map fun c => line "weights10a" c.1 r (svs c.2)))
end Weights

/-! ## amyloid: every case under the three mixes of S1, S3 and S4 that were not run

S2 is proved inert there (`s2_inert_W`, `s2_inert_sub`, `s2_inert_variants`). `observed` is the
function that wrote the grid, so each line can be compared with `grid.tsv` word for word. -/
section Amyloid
open BioLean.Stress.Attack2.Amyloid

#eval IO.println ("\n".intercalate ([s1s3, s1s4, s3s4].flatMap fun r =>
  (observed r).map fun o => line "amyloid" o.1 r o.2))
end Amyloid

/-! ## sirtuins: the three cases a run setting moves, and the five none gets right, under S1+S4 and S2+S4

S3 is proved inert (`s3_changes_nothing`). The seven run settings are printed too, as the
reference. Then one check over the whole main world. -/
section Sirtuins
open BioLean.Stress.Attack.Sirtuins BioLean.Stress.Attack2.Sirtuins

#eval IO.println ("\n".intercalate
  ([Rules.baseline, Rules.s1, Rules.s2, Rules.s3, Rules.s4, Rules.allBelief, Rules.all, s1s4, s2s4].flatMap fun r =>
  [line "sirtuins" "S13" r (s!"the reply paper in 2013, 2019: {qs ([2013, 2019].map fun y => weight r y resid 21938026)}; "
      ++ s!"Burnett's attack on the 2001 paper: {qs ([2013, 2019].map fun y => strengthOf r w ks y "bg>tissenbaum")}; "
      ++ s!"Tissenbaum 2001: {qs ([2013, 2019].map fun y => weight r y sirW 11242085)}; "
      ++ s!"Viswanathan 2005: {qs ([2013, 2019].map fun y => weight r y sirW 16256736)}"),
    line "sirtuins" "S15" r s!"2026 {sv (r.verdictAt w ks 2026 sirF)} {ps [r.numsAt w ks 2026 sirF]}",
    line "sirtuins" "S16" r
      s!"Rogina 2004 in 2004, 2011, 2012, 2013, 2026: {qs ([2004, 2011, 2012, 2013, 2026].map fun y => weight r y sirF 15520384)}",
    -- The five cases no run setting moves and none gets right, so that a mix cannot be credited with them unseen.
    line "sirtuins" "S04" r s!"2005 {sv (r.verdictAt w ks 2005 actH)} {ps [r.numsAt w ks 2005 actH]}",
    line "sirtuins" "S05" r s!"2026 {sv (r.verdictAt w ks 2026 actH)} {ps [r.numsAt w ks 2026 actH]}",
    line "sirtuins" "S06" r s!"2026 {sv (r.verdictAt w ks 2026 actSRT)} {ps [r.numsAt w ks 2026 actSRT]}",
    line "sirtuins" "S12" r (s!"Tissenbaum 2001 in 2011: {qs [weight r 2011 sirW 11242085]}; "
      ++ s!"Burnett's attack on it: {qs [strengthOf r w ks 2011 "bg>tissenbaum"]}"),
    line "sirtuins" "S14" r s!"2026 {sv (r.verdictAt w ks 2026 sirW)} {ps [r.numsAt w ks 2026 sirW]}"]))

/-- Every attack strength and every statement's numbers, in every year in which anything changes. -/
def sameSirtuins (a b : Rules) : Bool :=
  (0 :: w.years).all fun y => decide (a.strengths w ks y = b.strengths w ks y) &&
    w.statements.all fun T => decide (a.numsAt w ks y T = b.numsAt w ks y T)

#eval IO.println (s!"CHECK\tsirtuins\tmain world, every statement and year: S2+S4 is S2: {sameSirtuins s2s4 .s2}; "
  ++ s!"S1+S2 is S1+S2+S3: {sameSirtuins s1s2 .allBelief}; S1+S4 is all on: {sameSirtuins s1s4 .all}")
end Sirtuins

/-! ## junkdna: the registered PASS condition of 20 cases under S1+S2, S1+S4 and S2+S4

S3 is proved inert in the main world (`S3_inert_main`). `passes` and `passesMany` are the mark rules
of `predicted.tsv` as the case file states them (`marks_from_rules`). -/
section Junkdna
open BioLean.Stress.Attack.Junkdna BioLean.Stress.Attack2.Junkdna

def jdIds : List String := ["JD-01", "JD-02", "JD-03", "JD-04a", "JD-04b", "JD-05", "JD-06", "JD-07", "JD-09",
  "JD-10", "JD-11", "JD-13", "JD-14", "JD-15", "JD-18", "JD-19", "JD-20", "JD-21"]
def jdSettings : List Rules := [Rules.baseline, Rules.s1, Rules.s2, Rules.s3, Rules.s4, Rules.all, s1s2, s1s4, s2s4]

/-- What the two cases whose miss is not a FAIL by default read: the words behind JD-03 and JD-04b
in the main world, and behind JD-13 in the world with the cycle. -/
def jdWords (r : Rules) (cid : String) : String :=
  if cid == "JD-03" then s!"; the 80 percent claim in 2023: {sv (r.verdictAt wA ksA 2023 F80)}"
  else if cid == "JD-04b" then
    s!"; 5 to 15 percent in 2014, 2023: {svs ([2014, 2023].map fun y => r.verdictAt wA ksA y C15)}"
  else if cid == "JD-13" then
    s!"; in the cycle, 2023: 5 to 15 percent {sv (r.verdictAt wMutual (ksFor wMutual) 2023 C15)}, "
      ++ s!"the 80 percent claim {sv (r.verdictAt wMutual (ksFor wMutual) 2023 F80)}, "
      ++ s!"verdicts that change with one more round {(r.flipsAt wMutual (ksFor wMutual) 2023).length}"
  else ""

#eval IO.println ("\n".intercalate (jdSettings.flatMap fun r =>
  ((jdIds.zip (passes r [])).map fun p => line "junkdna" p.1 r s!"PASS condition {p.2}{jdWords r p.1}")
    ++ ((["JD-12", "JD-22"].zip (passesMany r [])).map fun p => line "junkdna" p.1 r s!"PASS condition {p.2}")))
end Junkdna

/-! ## neurogenesis: the five cases a run setting moves, under S1+S4 and S2+S4

S3 is proved inert (`S3_inert`). The run settings are printed too, as the reference. -/
section Neurogenesis
open BioLean.Stress.Attack.Neurogenesis BioLean.Stress.Attack2.Neurogenesis

def ngSettings : List Rules := [Rules.baseline, Rules.s1, Rules.s2, Rules.s4, Rules.allBelief, Rules.all, s1s4, s2s4]

def leftOut {α : Type} [ToString α] (l : List (α × Derivation.Verdict)) : String :=
  if l.isEmpty then "none" else ", ".intercalate (l.map fun p => s!"{p.1} gives {sv p.2}")

#eval IO.println ("\n".intercalate (ngSettings.flatMap fun r =>
  [line "neurogenesis" "N06" r (s!"2018 {sv (verdictOf r wA 2018 hum1)}; Boldrini 2018 along the thread: "
      ++ " | ".intercalate (thread.map fun ids => qs (weights r (only wA ids) 2018 hum1 [29625071]))),
    line "neurogenesis" "N10" r ("Terreros-Roncal 2021 un-attacked, with the comments, with the responses: "
      ++ " | ".intercalate ([[], ["u6a", "u6b"], ["u6a", "u6b", "k1a", "k1b"]].map fun ids =>
        qs (weights r (only wA ids) 2022 hum1 [34672693]))),
    line "neurogenesis" "N11" r s!"the human claim, 2018 to 2026: {svs (verdictsOf r wA hum1 debate)}"]))

#eval IO.println ("\n".intercalate (ngSettings.map fun r =>
  line "neurogenesis" "N13" r (s!"A, the human claim in 2021, 2025, 2026: {svs (verdictsOf r wA hum1 [2021, 2025, 2026])}; "
    ++ "B, 'human' at the default depth and one round deeper: "
    ++ " | ".intercalate ([2018, 2021, 2025, 2026].map fun y => s!"{y} {sv (pairOf r wB y hum).1} {sv (pairOf r wB y hum).2}")
    ++ "; B, 'none in human': "
    ++ " | ".intercalate ([2021, 2025, 2026].map fun y => s!"{y} {sv (pairOf r wB y noHum).1} {sv (pairOf r wB y noHum).2}"))))

#eval IO.println ("\n".intercalate (ngSettings.map fun r =>
  let base := fun y => verdictOf r wA y hum1
  line "neurogenesis" "N16" r (s!"the human claim in 2022, 2025, 2026: {svs ([2022, 2025, 2026].map base)}; one attack left out: "
    ++ " | ".intercalate ([2022, 2025, 2026].map fun y => s!"{y} {leftOut (movedByAttack r y (base y))}")
    ++ "; one paper left out: "
    ++ " | ".intercalate ([2025, 2026].map fun y => s!"{y} {leftOut (movedByPaper r (fun p => mute [p]) y (base y))}")
    ++ "; one kind a step up: "
    ++ " | ".intercalate ([2025, 2026].map fun y => s!"{y} {leftOut (movedByPaper r (rekind stepUp) y (base y))}")
    ++ "; a step down: "
    ++ " | ".intercalate ([2025, 2026].map fun y => s!"{y} {leftOut (movedByPaper r (rekind stepDown) y (base y))}"))))
end Neurogenesis

end Mixes
