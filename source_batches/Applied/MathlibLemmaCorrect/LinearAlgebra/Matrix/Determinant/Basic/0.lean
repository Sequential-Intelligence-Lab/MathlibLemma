import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 1. Determinant of a block diagonal matrix with 2 blocks agrees with more general lemma
lemma Matrix.det_blockDiagonal_fin_two {R} [CommRing R]
    {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
    (A : Matrix n n R) (B : Matrix m m R) :
    (Matrix.blockDiagonal (fun b : Fin 2 =>
      match b with
      | 0 => A
      | 1 => B)).det = A.det * B.det := by
  sorry
