import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 41. Determinant of orthogonal matrix over ℝ has absolute value 1
lemma Matrix.abs_det_orthogonal
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (h : Aᵀ ⬝ A = 1) :
    |A.det| = 1 := by
  sorry
