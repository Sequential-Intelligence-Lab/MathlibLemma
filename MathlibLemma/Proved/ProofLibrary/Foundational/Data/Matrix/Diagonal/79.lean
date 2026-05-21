import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_map_linear [Semiring α] [Semiring β] (f : α →+* β) (A : Matrix n n α) :
    Matrix.diag (A.map f) = fun i => f (A i i) := by
  have h_main : ∀ (i : n), Matrix.diag (A.map f) i = f (A i i) := by
    intro i
    rw [Matrix.diag_apply]
    simp [Matrix.map_apply]
    <;>
    rfl
  
  have h_final : Matrix.diag (A.map f) = fun i => f (A i i) := by
    funext i
    apply h_main
  
  exact h_final
