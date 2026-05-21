import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 84. Determinant of reflection matrix over ℝ equals -1
lemma Matrix.det_reflection
    {n : Type*} [Fintype n] [DecidableEq n]
    (v : n → ℝ) (hv : v ≠ 0) :
    (Matrix.reflection v).det = -1 := by
  sorry
