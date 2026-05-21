import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_map_ringHom [Semiring α] [Semiring β]
    (f : α →+* β) (A : Matrix n n α) :
    Matrix.diag (Matrix.map A f) = fun i => f (Matrix.diag A i) := by
  have h_main : ∀ i, Matrix.diag (Matrix.map A f) i = f (Matrix.diag A i) := by
    intro i
    simp [Matrix.diag, Matrix.map_apply]
    <;>
    rfl
  
  have h_final : Matrix.diag (Matrix.map A f) = fun i => f (Matrix.diag A i) := by
    funext i
    apply h_main
  
  exact h_final
