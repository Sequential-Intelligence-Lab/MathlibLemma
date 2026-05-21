import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 11. Determinant scales under left multiplication by row-scaling matrix
lemma Matrix.det_mul_elem_mulRow
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i : n) (c : R) :
    (Matrix.elemMulRow i c * A).det = c * A.det := by
  sorry
