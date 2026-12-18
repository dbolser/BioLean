from scripts.dev.theorem_peaks import alone

LEAN = """\
/-- A. -/
theorem a : x = y ∧ z = w := by
  decide_each [f, g]

theorem b (n : Nat) : p n :=
  foo (by decide +kernel) n

#guard true
theorem c : q := by
  decide +kernel
"""


def test_alone_keeps_only_the_named_proof():
    out = alone(LEAN, "b")
    assert "  sorry\n" in out.split("theorem b")[0]
    assert "foo (by decide +kernel) n" in out
    assert out.endswith("theorem c : q := by\n  sorry\n")


def test_alone_dash_strips_every_proof():
    out = alone(LEAN, "-")
    assert "decide" not in out
    assert out.count("sorry") == 3
