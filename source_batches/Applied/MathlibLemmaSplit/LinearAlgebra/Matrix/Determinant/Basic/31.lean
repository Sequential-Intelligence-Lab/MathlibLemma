import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 32. Determinant of a polynomial matrix is a polynomial
lemma Matrix.det_map_polynomial
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R[X]) :
    (A.det).coeff 0 = (Matrix.map A (Polynomial.eval (0 : R))).det := by
  sorry
