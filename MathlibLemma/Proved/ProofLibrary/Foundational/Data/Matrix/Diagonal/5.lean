import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_eq_zero_iff [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d = (0 : Matrix n n α) ↔ ∀ i, d i = 0 := by
  have h_imp : Matrix.diagonal d = (0 : Matrix n n α) → ∀ i, d i = 0 := by
    intro h i
    have h₁ := congr_fun (congr_fun h i) i
    simp [Matrix.diagonal, Matrix.zero_apply] at h₁
    <;> aesop
  
  have h_conv : (∀ i, d i = 0) → Matrix.diagonal d = (0 : Matrix n n α) := by
    intro h
    ext i j
    simp [Matrix.diagonal, Matrix.zero_apply]
    <;> by_cases h₁ : i = j <;> simp_all
    <;> aesop
  
  have h_main : Matrix.diagonal d = (0 : Matrix n n α) ↔ ∀ i, d i = 0 := by
    constructor
    · -- Prove the forward direction: if Matrix.diagonal d = 0, then ∀ i, d i = 0
      intro h
      exact h_imp h
    · -- Prove the backward direction: if ∀ i, d i = 0, then Matrix.diagonal d = 0
      intro h
      exact h_conv h
  
  exact h_main
