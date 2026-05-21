import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 43. Determinant of Gram matrix as squared volume
lemma Matrix.det_gram_eq_sq_volume
    {R} [RealInnerProductSpace R] {n : Type*} [Fintype n] [DecidableEq n]
    (v : n → R) :
    (Matrix.gram v).det = Real.inner (∑ i, v i) (∑ i, v i) := by
  sorry
