import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem diag_eq_iff [Zero α] [DecidableEq n] (A B : Matrix n n α) :
    Matrix.diag A = Matrix.diag B ↔ ∀ i, A i i = B i i := by
  constructor
  · -- Assume Matrix.diag A = Matrix.diag B, prove ∀ i, A i i = B i i
    intro h
    intro i
    have h1 : (Matrix.diag A) i = (Matrix.diag B) i := by
      rw [h]
    simp [Matrix.diag] at h1 ⊢
    all_goals try tauto
  · -- Assume ∀ i, A i i = B i i, prove Matrix.diag A = Matrix.diag B
    intro h
    funext i
    simp [Matrix.diag]
    all_goals try { 
      have h1 : A i i = B i i := h i
      all_goals try simp_all
      all_goals try tauto
    }