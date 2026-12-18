import Mathlib.Tactic.CasesM

/-!
# `decide_each`: one kernel check per entry

A proof by `decide +kernel` of an equation between two long lists of computed values holds the
whole computation in memory at once. `decide_each` splits it first, so each entry is its own
kernel check (C16, C16-a, C16-b in `changelog.d/`). Measure a theorem alone with
`scripts/dev/theorem_peaks.py`.
-/

/-- `decide_each [defs]` proves an equation between lists of computed values, or a conjunction of
such equations, one entry at a time: `simp only` unfolds `defs` and splits the goal into one
equation per entry, and each is then its own `decide +kernel`, so its own kernel check with its own
heartbeat budget. An equation `l.filter p = r` is split too, into one check of `p a` per entry `a`
of `l` (`DecideEach.filterEach`); `l` and `r` must be computable, with a `ToExpr` instance. One `decide +kernel` on the whole list holds the whole computation in memory at
once: 18 GiB for `one_out_S2` in `Attack2.Neurogenesis` alone, which no other process on a 30 GB
machine can stand beside (C16). Split, the same theorems take a few GiB each. The price is the
shared work each entry repeats, so use it on the heavy theorems only. -/
syntax (name := decideEach) "decide_each" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

namespace DecideEach

theorem filter_cons_true {α : Type _} {p : α → Bool} {a : α} {l r : List α} (h : p a = true)
    (t : l.filter p = r) : (a :: l).filter p = a :: r := by
  simp [h, t]

theorem filter_cons_false {α : Type _} {p : α → Bool} {a : α} {l r : List α} (h : p a = false)
    (t : l.filter p = r) : (a :: l).filter p = r := by
  simp [h, t]

theorem filter_of {α : Type _} {p : α → Bool} {l L R r : List α} (hl : l = L) (h : L.filter p = R)
    (hr : R = r) : l.filter p = r := hl ▸ hr ▸ h

open Lean Meta Elab Tactic

/-- The value of `e : List α` as a list literal, computed by the compiler through `ToExpr α`. -/
unsafe def evalListImpl (e : Expr) : MetaM (List Expr) := do
  let v ← evalExpr Expr (mkConst ``Expr) (← mkAppM ``ToExpr.toExpr #[e]) (checkMeta := false)
  let some (_, xs) := v.listLit? | throwError "decide_each: {e} did not evaluate to a list literal"
  return xs

@[implemented_by evalListImpl] opaque evalList (e : Expr) : MetaM (List Expr)

/-- Runs `decide +kernel` on `g` alone. -/
def decideOne (g : MVarId) : TacticM Unit := do
  setGoals [g]
  evalTactic (← `(tactic| decide +kernel))

/-- If `g` is `l.filter p = r`, proves it one entry of `l` at a time and returns true. The compiler
evaluates `l` and `r` to literals `L` and `r'` (through `ToExpr`), each entry `a` of `L` gets its own
`decide +kernel` of `p a = (a ∈ r')`, and two cheap checks tie `l` to `L` and the kept entries to `r`.
Each step runs with a fresh heartbeat budget: the heartbeats the kernel spends on one entry would
otherwise count against everything after it. -/
def filterEach (g : MVarId) : TacticM Bool := withCurrHeartbeats do
  let some (_, lhs, r) := (← instantiateMVars (← g.getType)).eq? | return false
  unless lhs.isAppOfArity ``List.filter 3 do return false
  let #[α, p, l] := lhs.getAppArgs | return false
  let u ← getDecLevel α
  let L ← evalList l
  let keep ← evalList r
  let hl ← mkFreshExprMVar (← mkEq l (← mkListLit α L))
  decideOne hl.mvarId!
  -- Fold from the right: `t` proves `xs.filter p = R` for the tail `xs` seen so far.
  let mut (xs, R, t) := (([] : List Expr), ([] : List Expr), mkApp2 (mkConst ``List.filter_nil [u]) α p)
  for a in L.reverse do
    (xs, R, t) ← withCurrHeartbeats do
      let b := keep.contains a
      let h ← mkFreshExprMVar (← mkEq (p.beta #[a]) (toExpr b))
      decideOne h.mvarId!
      let lem := if b then ``filter_cons_true else ``filter_cons_false
      let t := mkAppN (mkConst lem [u]) #[α, p, a, ← mkListLit α xs, ← mkListLit α R, h, t]
      return (a :: xs, if b then a :: R else R, t)
  withCurrHeartbeats do
    let hr ← mkFreshExprMVar (← mkEq (← mkListLit α R) r)
    decideOne hr.mvarId!
    g.assign (mkAppN (mkConst ``filter_of [u]) #[α, p, l, ← mkListLit α L, ← mkListLit α R, r, hl, t, hr])
  return true

@[tactic decideEach] def evalDecideEach : Tactic := fun stx => do
  let defs : Array (TSyntax ``Lean.Parser.Tactic.simpLemma) :=
    if stx[1].isNone then #[] else stx[1][1].getSepArgs.map (⟨·⟩)
  evalTactic (← `(tactic| try simp only [List.map_cons, List.map_nil, List.cons.injEq, Prod.mk.injEq,
    List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true, and_true, $defs,*]))
  evalTactic (← `(tactic| try constructorm* _ ∧ _))
  for g in ← getGoals do
    unless ← filterEach g do withCurrHeartbeats (decideOne g)
  setGoals []

end DecideEach
