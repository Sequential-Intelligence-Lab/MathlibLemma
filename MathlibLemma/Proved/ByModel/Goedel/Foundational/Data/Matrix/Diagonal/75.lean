import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_update [DecidableEq n] [Zero α]
    (d : n → α) (i : n) (a : α) :
    Matrix.diag (Matrix.diagonal (Function.update d i a)) =
      Function.update d i a := by
  have h_main : ∀ (d : n → α), Matrix.diag (Matrix.diagonal d) = d := by
    intro d
    funext i
    simp [Matrix.diag_apply, Matrix.diagonal_apply]
    <;>
    aesop
  
  have h_final : Matrix.diag (Matrix.diagonal (Function.update d i a)) = Function.update d i a := by
    have h1 : Matrix.diag (Matrix.diagonal (Function.update d i a)) = Function.update d i a := by
      apply h_main
    exact h1
  
  apply h_final