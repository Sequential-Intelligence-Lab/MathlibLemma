import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 59. Determinant is multiplicative with respect to direct sum matrices
lemma Matrix.det_directSum
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m]
    [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix n n R) :
    (Matrix.blockDiag A B).det = A.det * B.det := by
  sorry
