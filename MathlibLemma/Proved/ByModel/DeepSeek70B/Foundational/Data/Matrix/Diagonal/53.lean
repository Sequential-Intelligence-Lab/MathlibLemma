import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_trace_eq_sum
    [Fintype n] [DecidableEq n] [CommSemiring α] (d : n → α) :
    Matrix.trace (Matrix.diagonal d : Matrix n n α) = ∑ i, d i := by
  -- Use the definition of trace for a matrix
  rw [Matrix.trace_diagonal]
  -- Simplify the expression using the properties of the sum
  <;> simp [Finset.sum_congr]