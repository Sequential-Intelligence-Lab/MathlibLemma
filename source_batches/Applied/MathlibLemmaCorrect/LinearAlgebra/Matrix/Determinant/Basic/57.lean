import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 58. Determinant nonzero implies non-degenerate bilinear form
lemma Matrix.nondegenerate_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (h : A.det ≠ 0) :
    (∀ v, (∀ w, (∑ i, ∑ j, v i * A i j * w j) = 0) → v = 0) := by
  sorry
