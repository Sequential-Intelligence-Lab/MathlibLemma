import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 21. If determinant nonzero, matrix is surjective as a linear map
lemma Matrix.surjective_toLinearMap_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (h : A.det ≠ 0) :
    Function.Surjective A.toLinearMap := by
  sorry
