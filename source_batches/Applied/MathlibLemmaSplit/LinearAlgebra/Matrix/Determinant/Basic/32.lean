import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 33. Determinant of transpose polynomial matrix commutes with map
lemma Matrix.det_transpose_map_polynomial
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R[X]) :
    (A.transpose.det) = A.det := by
  sorry
