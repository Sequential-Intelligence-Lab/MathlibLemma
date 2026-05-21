import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_blockMatrix_upperTriangular
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] [LT n]
    (U N : Matrix n n R)
    (hN : (∀ i j, i < j → N i j = 0) ∧ (∀ i, N i i = 0)) :
    (U + N).trace = U.trace := by
  -- Simplify the trace of the sum of U and N using the properties of upper triangular matrices.
  simp [Matrix.trace, Finset.sum_congr, hN, add_zero]
  -- The above line uses the fact that the diagonal entries of N are zero, so the trace of U + N is the same as the trace of U.
  <;> aesop