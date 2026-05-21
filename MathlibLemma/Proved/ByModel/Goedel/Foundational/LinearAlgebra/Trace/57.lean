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
  have h_trace_N_zero : N.trace = 0 := by
    calc
      N.trace = ∑ i : n, N i i := by rfl
      _ = ∑ i : n, 0 := by
        apply Finset.sum_congr rfl
        intro i _
        rw [hN.2 i]
      _ = 0 := by simp [Finset.sum_const]
  
  have h_main : (U + N).trace = U.trace := by
    calc
      (U + N).trace = U.trace + N.trace := by
        rw [Matrix.trace_add]
      _ = U.trace + 0 := by rw [h_trace_N_zero]
      _ = U.trace := by simp
  
  exact h_main