import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_scalar [Semiring α] (n : Type*) [Fintype n] [DecidableEq n] (a : α) :
    Matrix.diag (Matrix.scalar n a) = fun _ : n => a := by
  have h_main : ∀ (i : n), Matrix.diag (Matrix.scalar n a) i = a := by
    intro i
    simp [Matrix.diag, Matrix.scalar]
    <;>
    aesop
  
  have h_final : Matrix.diag (Matrix.scalar n a) = fun _ : n => a := by
    funext i
    apply h_main
  
  apply h_final
