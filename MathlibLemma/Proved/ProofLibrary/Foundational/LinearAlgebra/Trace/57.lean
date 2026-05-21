import Mathlib

lemma LinearMap.trace_blockMatrix_upperTriangular
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] [LT n]
    (U N : Matrix n n R)
    (hN : (∀ i j, i < j → N i j = 0) ∧ (∀ i, N i i = 0)) :
    (U + N).trace = U.trace := by
  classical
  -- Use only the diagonal-zero part of `hN`
  have hDiag : ∀ i, N i i = 0 := hN.2
  -- Unfold trace and compute
  simp [Matrix.trace, Finset.sum_add_distrib, hDiag]
