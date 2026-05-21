import Mathlib

lemma LinearMap.trace_blockMatrix_upperTriangular
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (U : Matrix n n R) (N : Matrix n n R)
    (hN : N.IsUpperTriangular ∧ (∀ i, N i i = 0)) :
    (U + N).trace = U.trace := by
  sorry
