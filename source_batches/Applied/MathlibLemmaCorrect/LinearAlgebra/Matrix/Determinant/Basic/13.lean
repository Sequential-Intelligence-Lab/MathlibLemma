import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 14. Determinant changes sign under col swap matrix on the right
lemma Matrix.det_elem_swapCol_mul
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) :
    (A * Matrix.elemSwapCol i j).det = (-1 : R) * A.det := by
  sorry
