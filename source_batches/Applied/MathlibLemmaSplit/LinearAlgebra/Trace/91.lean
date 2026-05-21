import Mathlib

lemma LinearMap.trace_involutive_matrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : A ⬝ A = 1) :
    A.trace = (Fintype.card n : R) - Matrix.rank (1 - A) := by
  sorry
