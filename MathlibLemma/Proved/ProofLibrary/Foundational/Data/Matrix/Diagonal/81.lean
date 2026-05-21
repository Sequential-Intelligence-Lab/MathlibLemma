import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_zero_eq [Zero α] (i : n) :
    Matrix.diag (0 : Matrix n n α) i = 0 := by
  have h_main : Matrix.diag (0 : Matrix n n α) i = 0 := by
    simp [Matrix.diag, Matrix.zero_apply]
    <;> rfl
  
  exact h_main
