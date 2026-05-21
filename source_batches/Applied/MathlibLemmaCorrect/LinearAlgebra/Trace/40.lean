import Mathlib

lemma LinearMap.trace_blockMat_eq_sum
    {R : Type*} [CommRing R]
    {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix n n R) :
    (Matrix.blockDiagonal ![A, B]).trace = A.trace + B.trace := by
  sorry
