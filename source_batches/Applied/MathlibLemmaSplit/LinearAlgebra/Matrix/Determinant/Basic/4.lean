import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 5. Determinant of diagonal plus strictly upper triangular is same as diagonal
lemma Matrix.det_diagonal_add_strictUpperTriangular
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (d : n → R) (U : Matrix n n R)
    (hU : ∀ i j, i ≤ j → i ≠ j → U i j = 0) :
    (Matrix.diagonal d + U).det = ∏ i, d i := by
  sorry
