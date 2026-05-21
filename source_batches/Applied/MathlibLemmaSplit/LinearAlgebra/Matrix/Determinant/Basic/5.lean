import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 6. Determinant of diagonal plus strictly lower triangular is same as diagonal
lemma Matrix.det_diagonal_add_strictLowerTriangular
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (d : n → R) (L : Matrix n n R)
    (hL : ∀ i j, j ≤ i → i ≠ j → L i j = 0) :
    (Matrix.diagonal d + L).det = ∏ i, d i := by
  sorry
