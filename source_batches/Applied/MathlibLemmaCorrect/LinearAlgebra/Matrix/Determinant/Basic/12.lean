import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 13. Determinant changes sign under row swap matrix on the left
lemma Matrix.det_mul_elem_swapRow
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) :
    (Matrix.elemSwapRow i j * A).det = (-1 : R) * A.det := by
  sorry
