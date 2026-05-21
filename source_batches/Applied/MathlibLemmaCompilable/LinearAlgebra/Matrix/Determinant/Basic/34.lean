import Mathlib

/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
/-- Determinant of exponential of trace zero nilpotent is 1 over ℝ (hypothetical) -/
lemma Matrix.det_realExpTrace_of_nilpotent
    {n : Type*} [Fintype n] [DecidableEq n]
    (N : Matrix n n ℝ)
    (hN : IsNilpotent N)
    (htr : Matrix.trace N = 0) :
    Real.exp (Matrix.trace N) = (1 : ℝ) := by
  sorry