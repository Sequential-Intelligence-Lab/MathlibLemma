import Mathlib

lemma LinearMap.trace_mulBlockDiagonal_comm
    {R : Type*} [CommRing R]
    {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m m R)
    (C : Matrix n n R) (D : Matrix n n R) :
    (Matrix.blockDiagonal ![A, C] * Matrix.blockDiagonal ![B, D]).trace =
      (Matrix.blockDiagonal ![B, D] * Matrix.blockDiagonal ![A, C]).trace := by
  sorry
