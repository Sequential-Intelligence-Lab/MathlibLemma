import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_comp_diag
  [DecidableEq n] [Zero α] (A : Matrix n n α) :
    Matrix.diag (Matrix.diagonal (Matrix.diag A : n → α)) =
      (Matrix.diag A : n → α) := by
  have h_main : Matrix.diag (Matrix.diagonal (Matrix.diag A : n → α)) = Matrix.diag A := by
    rw [Matrix.diag_diagonal]
    <;>
    simp_all
  
  have h_final : Matrix.diag (Matrix.diagonal (Matrix.diag A : n → α)) = (Matrix.diag A : n → α) := by
    rw [h_main]
    <;>
    simp_all
  
  exact h_final