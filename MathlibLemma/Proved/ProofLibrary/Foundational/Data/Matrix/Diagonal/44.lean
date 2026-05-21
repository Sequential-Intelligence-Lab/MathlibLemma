import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_updateRow_ne [Zero α] [DecidableEq n]
    (A : Matrix n n α) {i j : n} (h : j ≠ i) (r : n → α) :
    Matrix.diag (A.updateRow i r) j = A j j := by
  have h₁ : (A.updateRow i r) j j = A j j := by
    simp [Matrix.updateRow, h]
    <;>
    aesop
  
  have h₂ : Matrix.diag (A.updateRow i r) j = (A.updateRow i r) j j := by
    simp [Matrix.diag]
    <;>
    aesop
  
  have h₃ : Matrix.diag (A.updateRow i r) j = A j j := by
    rw [h₂]
    rw [h₁]
  
  apply h₃
