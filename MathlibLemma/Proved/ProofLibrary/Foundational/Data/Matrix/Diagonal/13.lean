import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_comp
    {α n : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.diag (Matrix.diagonal (Matrix.diag (Matrix.diagonal d))) = d := by
  have h_general : ∀ (x : n → α), Matrix.diag (Matrix.diagonal x) = x := by
    intro x
    funext i
    simp [Matrix.diag, Matrix.diagonal]
    <;> split_ifs <;> simp_all
    <;> aesop
  
  have h1 : Matrix.diag (Matrix.diagonal (Matrix.diag (Matrix.diagonal d))) = Matrix.diag (Matrix.diagonal d) := by
    have h1 : Matrix.diag (Matrix.diagonal (Matrix.diag (Matrix.diagonal d))) = Matrix.diag (Matrix.diagonal d) := by
      apply h_general
    rw [h1]
  
  have h2 : Matrix.diag (Matrix.diagonal d) = d := by
    apply h_general
  
  have h_main : Matrix.diag (Matrix.diagonal (Matrix.diag (Matrix.diagonal d))) = d := by
    rw [h1]
    rw [h2]
  
  exact h_main
