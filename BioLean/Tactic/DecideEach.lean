import Mathlib.Tactic.CasesM

/-!
# `decide_each`: one kernel check per entry

A proof by `decide +kernel` of an equation between two long lists of computed values holds the
whole computation in memory at once. `decide_each` splits it first, so each entry is its own
kernel check (C16, C16-a in `CHANGELOG.md`).
-/

/-- `decide_each [defs]` proves an equation between lists of computed values, or a conjunction of
such equations, one entry at a time: `simp only` unfolds `defs` and splits the goal into one
equation per entry, and each is then its own `decide +kernel`, so its own kernel check with its own
heartbeat budget. One `decide +kernel` on the whole list holds the whole computation in memory at
once: 18 GiB for `one_out_S2` in `Attack2.Neurogenesis` alone, which no other process on a 30 GB
machine can stand beside (C16). Split, the same theorems take a few GiB each. The price is the
shared work each entry repeats, so use it on the heavy theorems only. -/
syntax (name := decideEach) "decide_each" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

open Lean Elab Tactic in
@[tactic decideEach] def evalDecideEach : Tactic := fun stx => do
  let defs : Array (TSyntax ``Lean.Parser.Tactic.simpLemma) :=
    if stx[1].isNone then #[] else stx[1][1].getSepArgs.map (⟨·⟩)
  evalTactic (← `(tactic| try simp only [List.map_cons, List.map_nil, List.cons.injEq, Prod.mk.injEq,
    List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true, and_true, $defs,*]))
  evalTactic (← `(tactic| try constructorm* _ ∧ _))
  for g in ← getGoals do
    setGoals [g]
    withCurrHeartbeats <| evalTactic (← `(tactic| decide +kernel))
  setGoals []
