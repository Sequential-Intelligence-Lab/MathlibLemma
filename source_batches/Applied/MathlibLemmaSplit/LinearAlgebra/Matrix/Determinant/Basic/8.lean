import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 9. Determinant is invariant under left multiplication by elementary row-add matrix
lemma Matrix.det_mul_elem_addRow
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) (c : R) :
    (Matrix.elemAddRow i j c * A).det = A.det := by
  sorry
