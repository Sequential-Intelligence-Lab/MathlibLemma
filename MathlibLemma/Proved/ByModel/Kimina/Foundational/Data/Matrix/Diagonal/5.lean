import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma diagonal_eq_zero_iff [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d = (0 : Matrix n n α) ↔ ∀ i, d i = 0 := by
  constructor
  · -- Forward direction: if diagonal d is zero matrix, then all d i are zero
    intro h_eq
    intro i
    have h1 : (Matrix.diagonal d) i i = (0 : Matrix n n α) i i := by
      rw [h_eq]
    simp [Matrix.diagonal_apply] at h1 ⊢
    all_goals try tauto
  · -- Backward direction: if all d i are zero, then diagonal d is zero matrix
    intro h
    funext i j
    by_cases h2 : i = j
    · -- i = j
      rw [h2]
      simp [Matrix.diagonal_apply, h]
    · -- i ≠ j
      simp [Matrix.diagonal_apply, h2]