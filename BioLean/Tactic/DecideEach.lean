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
of `l` (`DecideEach.filterEach`), and `l.filterMap f = r` into one check of `f a` per entry
(`DecideEach.filterMapEach`); `l` and `r` must be list literals once `defs` are unfolded, or
computable with a `ToExpr` instance. One `decide +kernel` on the whole list holds the whole computation in memory at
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

theorem filterMap_cons_none {α : Type _} {β : Type _} {f : α → Option β} {a : α} {l : List α}
    {r : List β} (h : f a = none) (t : l.filterMap f = r) : (a :: l).filterMap f = r := by
  simp [h, t]

theorem filterMap_cons_some {α : Type _} {β : Type _} {f : α → Option β} {a : α} {b : β}
    {l : List α} {r : List β} (h : f a = some b) (t : l.filterMap f = r) :
    (a :: l).filterMap f = b :: r := by
  simp [h, t]

theorem filterMap_of {α : Type _} {β : Type _} {f : α → Option β} {l L : List α} {R r : List β}
    (hl : l = L) (h : L.filterMap f = R) (hr : R = r) : l.filterMap f = r := hl ▸ hr ▸ h

open Lean Meta Elab Tactic

/-- The value of `e : List α` as a list literal, computed by the compiler through `ToExpr α`. -/
unsafe def evalListImpl (e : Expr) : MetaM (List Expr) := do
  let v ← evalExpr Expr (mkConst ``Expr) (← mkAppM ``ToExpr.toExpr #[e]) (checkMeta := false)
  let some (_, xs) := v.listLit? | throwError "decide_each: {e} did not evaluate to a list literal"
  return xs

@[implemented_by evalListImpl] opaque evalList (e : Expr) : MetaM (List Expr)

/-- The value of `e : Bool`, computed by the compiler. -/
unsafe def evalBoolImpl (e : Expr) : MetaM Bool :=
  evalExpr Bool (mkConst ``Bool) e (checkMeta := false)

@[implemented_by evalBoolImpl] opaque evalBool (e : Expr) : MetaM Bool

/-- Runs `decide +kernel` on `g` alone. -/
def decideOne (g : MVarId) : TacticM Unit := do
  setGoals [g]
  evalTactic (← `(tactic| decide +kernel))

/-- The entries of `l : List α` as a list literal `L`, with a proof of `l = L`: read off `l` if it
is already a list literal (say after `simp` unfolded it), by `rfl`, so `α` needs no `DecidableEq`;
else computed by the compiler through `ToExpr α` and checked by `decide +kernel`. -/
def literal (α l : Expr) : TacticM (List Expr × Expr) := do
  if let some (_, xs) := l.listLit? then return (xs, ← mkEqRefl l)
  let xs ← evalList l
  let h ← mkFreshExprMVar (← mkEq l (← mkListLit α xs))
  decideOne h.mvarId!
  return (xs, h)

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

/-- If `g` is `l.filterMap f = r`, proves it one entry of `l` at a time and returns true, as
`filterEach` does for `filter`: each entry `a` gets its own `decide +kernel` of `f a = none` or of
`f a = some b`, with `b` the next entry of `r`. Which of the two is asked is found by the compiler
(`(f a).isSome`); a wrong guess only fails the proof. `l` and `r` must be list literals or computable
with a `ToExpr` instance. -/
def filterMapEach (g : MVarId) : TacticM Bool := withCurrHeartbeats do
  let some (_, lhs, r) := (← instantiateMVars (← g.getType)).eq? | return false
  unless lhs.isAppOfArity ``List.filterMap 4 do return false
  let #[α, β, f, l] := lhs.getAppArgs | return false
  let u ← getDecLevel α
  let v ← getDecLevel β
  let (L, hl) ← literal α l
  let (keep, hr) ← literal β r
  -- Fold from the right, taking kept values from the end of `r`.
  let mut (xs, R, t) := (([] : List Expr), ([] : List Expr),
    mkApp3 (mkConst ``List.filterMap_nil [u, v]) α β f)
  let mut rest := keep.reverse
  for a in L.reverse do
    (xs, R, t, rest) ← withCurrHeartbeats do
      let fa := f.beta #[a]
      let xsL ← mkListLit α xs
      let RL ← mkListLit β R
      if ← evalBool (← mkAppM ``Option.isSome #[fa]) then
        let b :: bs := rest | throwError "decide_each: {lhs} keeps more entries than {r} has"
        let h ← mkFreshExprMVar (← mkEq fa (mkApp2 (mkConst ``Option.some [v]) β b))
        decideOne h.mvarId!
        let t := mkAppN (mkConst ``filterMap_cons_some [u, v]) #[α, β, f, a, b, xsL, RL, h, t]
        return (a :: xs, b :: R, t, bs)
      else
        let h ← mkFreshExprMVar (← mkEq fa (mkApp (mkConst ``Option.none [v]) β))
        decideOne h.mvarId!
        let t := mkAppN (mkConst ``filterMap_cons_none [u, v]) #[α, β, f, a, xsL, RL, h, t]
        return (a :: xs, R, t, rest)
  unless rest.isEmpty do throwError "decide_each: {lhs} keeps fewer entries than {r} has"
  -- `R` is `keep`, entry for entry, so `R = r` is `hr` turned round.
  withCurrHeartbeats do
    let hr ← mkEqSymm hr
    g.assign (mkAppN (mkConst ``filterMap_of [u, v])
      #[α, β, f, l, ← mkListLit α L, ← mkListLit β R, r, hl, t, hr])
  return true

@[tactic decideEach] def evalDecideEach : Tactic := fun stx => do
  let defs : Array (TSyntax ``Lean.Parser.Tactic.simpLemma) :=
    if stx[1].isNone then #[] else stx[1][1].getSepArgs.map (⟨·⟩)
  evalTactic (← `(tactic| try simp only [List.map_cons, List.map_nil, List.cons.injEq, Prod.mk.injEq,
    List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true, and_true, $defs,*]))
  evalTactic (← `(tactic| try constructorm* _ ∧ _))
  for g in ← getGoals do
    unless (← filterEach g) || (← filterMapEach g) do withCurrHeartbeats (decideOne g)
  setGoals []

end DecideEach
