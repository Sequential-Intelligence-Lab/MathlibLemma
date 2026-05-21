import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 12. Determinant scales under right multiplication by col-scaling matrix
lemma Matrix.det_elem_mulCol_mul
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i : n) (c : R) :
    (A * Matrix.elemMulCol i c).det = c * A.det := by
  sorry
