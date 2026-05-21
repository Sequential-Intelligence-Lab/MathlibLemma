import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 55. Determinant of linear map equals determinant of transpose
lemma LinearMap.det_transpose_matrix
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (LinearMap.det (Matrix.toLinearMap A)) =
      (LinearMap.det (Matrix.toLinearMap Aᵀ)) := by
  sorry
