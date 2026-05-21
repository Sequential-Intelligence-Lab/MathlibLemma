import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_add_eq [Add α] [Zero α]
    (A B : Matrix n n α) (i : n) :
    Matrix.diag (A + B) i = A i i + B i i := by
  have h_main : Matrix.diag (A + B) i = (A + B) i i := by
    simp [Matrix.diag]
    <;>
    rfl
  
  have h_final : (A + B) i i = A i i + B i i := by
    rw [Matrix.add_apply]
    <;>
    simp_all
    <;>
    aesop
  
  have h_result : Matrix.diag (A + B) i = A i i + B i i := by
    rw [h_main]
    rw [h_final]
  
  exact h_result
