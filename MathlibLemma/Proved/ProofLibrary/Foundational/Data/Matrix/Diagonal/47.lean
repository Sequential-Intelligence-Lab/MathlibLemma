import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_eq_map [DecidableEq n] [Zero α] {d : n → α} :
    Matrix.diag (Matrix.diagonal d) = d := by
  have h_main : ∀ (i : n), Matrix.diag (Matrix.diagonal d) i = d i := by
    intro i
    simp [Matrix.diag, Matrix.diagonal]
    <;>
    simp_all [if_pos]
    <;>
    aesop
  
  have h_final : Matrix.diag (Matrix.diagonal d) = d := by
    funext i
    apply h_main
  
  apply h_final
