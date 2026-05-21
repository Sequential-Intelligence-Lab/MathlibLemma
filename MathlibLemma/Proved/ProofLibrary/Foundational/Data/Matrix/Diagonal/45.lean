import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace Matrix

variable {n α : Type _}

lemma diag_updateColumn_self
    [DecidableEq n] (A : Matrix n n α) (i : n) (c : n → α) :
    (A.updateCol i c).diag i = c i := by
  have h₁ : (A.updateCol i c).diag i = (A.updateCol i c) i i := by
    simp [Matrix.diag]
    <;>
    aesop
  
  have h₂ : (A.updateCol i c) i i = c i := by
    simp [Matrix.updateCol, if_pos]
    <;>
    aesop
  
  have h₃ : (A.updateCol i c).diag i = c i := by
    rw [h₁]
    rw [h₂]
  
  exact h₃
