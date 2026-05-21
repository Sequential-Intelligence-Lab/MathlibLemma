import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 48. Determinant of exponential equals exponential of trace over ℂ
lemma Matrix.det_complexMatrixExp
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ) :
    (Matrix.exp A).det = Complex.exp (Matrix.trace A) := by
  sorry
