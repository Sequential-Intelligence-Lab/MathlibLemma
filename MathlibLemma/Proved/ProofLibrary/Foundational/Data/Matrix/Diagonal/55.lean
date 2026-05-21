import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma trace_eq_sum_diag'
  [Semiring α] [Fintype n] (A : Matrix n n α) :
  Matrix.trace A = ∑ i, Matrix.diag A i := by
  have h_main : ∑ i : n, Matrix.diag A i = ∑ i : n, A i i := by
    apply Finset.sum_congr rfl
    intro i _
    simp [Matrix.diag]
    <;>
    rfl
  
  have h_final : Matrix.trace A = ∑ i, Matrix.diag A i := by
    calc
      Matrix.trace A = ∑ i : n, A i i := by
        rfl
      _ = ∑ i : n, Matrix.diag A i := by
        rw [h_main]
      _ = ∑ i, Matrix.diag A i := by
        simp [Finset.sum_const]
        <;>
        rfl
  
  exact h_final

lemma trace_eq_sum_diag''
  [Semiring α] [Fintype n] (A : Matrix n n α) :
  Matrix.trace A = ∑ i, A i i := by
  have h_main : Matrix.trace A = ∑ i : n, A i i := by
    rfl
  
  have h_final : Matrix.trace A = ∑ i, A i i := by
    calc
      Matrix.trace A = ∑ i : n, A i i := h_main
      _ = ∑ i, A i i := by
        simp [Finset.sum_const]
        <;>
        rfl
  
  exact h_final
