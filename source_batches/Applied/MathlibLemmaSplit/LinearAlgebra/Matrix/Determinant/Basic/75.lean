import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 76. Determinant of matrix with orthonormal columns is ±1
lemma Matrix.det_of_orthonormal_cols
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (h : ∀ i j, Matrix.dotProduct (fun k => A k i) (fun k => A k j) = if i = j then 1 else 0) :
    |A.det| = 1 := by
  sorry
