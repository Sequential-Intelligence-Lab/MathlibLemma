import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_trace_eq_sum
    [Fintype n] [DecidableEq n] [CommSemiring α] (d : n → α) :
    Matrix.trace (Matrix.diagonal d : Matrix n n α) = ∑ i, d i := by
  have h_main : Matrix.trace (Matrix.diagonal d : Matrix n n α) = ∑ i : n, d i := by
    calc
      Matrix.trace (Matrix.diagonal d : Matrix n n α) = ∑ i : n, (Matrix.diagonal d : Matrix n n α) i i := by
        rfl
      _ = ∑ i : n, d i := by
        apply Finset.sum_congr rfl
        intro i _
        simp [Matrix.diagonal]
        <;>
        simp_all [Finset.mem_univ]
        <;>
        aesop
  
  -- The final result follows directly from the main calculation.
  simpa using h_main