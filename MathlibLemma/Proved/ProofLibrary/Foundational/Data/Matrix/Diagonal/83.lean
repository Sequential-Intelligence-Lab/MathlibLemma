import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_sub_eq [Sub α] (A B : Matrix n n α) (i : n) :
    Matrix.diag (A - B) i = A i i - B i i := by
  have h₁ : Matrix.diag (A - B) i = (A - B) i i := by
    simp [Matrix.diag]
    <;>
    rfl
  
  have h₂ : (A - B) i i = A i i - B i i := by
    simp [Matrix.sub_apply]
    <;>
    rfl
  
  have h₃ : Matrix.diag (A - B) i = A i i - B i i := by
    rw [h₁]
    rw [h₂]
  
  exact h₃
