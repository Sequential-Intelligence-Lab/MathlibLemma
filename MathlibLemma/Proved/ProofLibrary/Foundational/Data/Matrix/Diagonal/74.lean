import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_submatrix [Zero α] [DecidableEq m] (d : m → α) (e : n → m) :
    Matrix.diag ((Matrix.diagonal d).submatrix e e) = d ∘ e := by
  have h_main : ∀ (i : n), Matrix.diag ((Matrix.diagonal d).submatrix e e) i = (d ∘ e) i := by
    intro i
    simp [Matrix.diag, Matrix.submatrix, Matrix.diagonal]
    <;>
    aesop
  
  have h_final : Matrix.diag ((Matrix.diagonal d).submatrix e e) = d ∘ e := by
    funext i
    apply h_main
  
  apply h_final
