import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 31. If determinant nonzero, the associated linear map is an isomorphism
lemma Matrix.linearEquiv_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : A.det ≠ 0) :
    (n → R) ≃ₗ[R] (n → R) := by
  sorry
