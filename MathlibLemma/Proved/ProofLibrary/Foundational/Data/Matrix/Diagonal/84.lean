import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_smul_eq [SMul R α] (r : R) (A : Matrix n n α) (i : n) :
    Matrix.diag (r • A) i = r • A i i := by
  have h1 : Matrix.diag (r • A) i = (r • A) i i := by
    simp [Matrix.diag_apply]
    <;>
    rfl
  
  have h2 : (r • A) i i = r • A i i := by
    simp [Matrix.smul_apply]
    <;>
    rfl
  
  have h3 : Matrix.diag (r • A) i = r • A i i := by
    rw [h1, h2]
  
  exact h3
