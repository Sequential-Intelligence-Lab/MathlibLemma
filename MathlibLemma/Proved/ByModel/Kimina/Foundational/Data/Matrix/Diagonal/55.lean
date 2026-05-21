import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma trace_eq_sum_diag'
  [Semiring α] [Fintype n] (A : Matrix n n α) :
  Matrix.trace A = ∑ i, Matrix.diag A i := by
  simp [Matrix.trace, Matrix.diag]
  all_goals try { 
    apply Finset.sum_congr 
    · simp 
    · intro i hi
      simp [Matrix.diag]
  }

lemma trace_eq_sum_diag''
  [Semiring α] [Fintype n] (A : Matrix n n α) :
  Matrix.trace A = ∑ i, A i i := by
  simp [Matrix.trace]