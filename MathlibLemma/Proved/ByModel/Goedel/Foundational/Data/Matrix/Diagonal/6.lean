import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_ne_zero_iff
    {α n : Type _} [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d ≠ (0 : Matrix n n α) ↔ ∃ i, d i ≠ 0 := by
  have h_imp : Matrix.diagonal d ≠ (0 : Matrix n n α) → ∃ i, d i ≠ 0 := by
    intro h
    by_contra! h₁
    -- Assume for contradiction that all d i = 0
    have h₂ : Matrix.diagonal d = 0 := by
      ext i j
      simp [Matrix.diagonal, h₁]
      <;> split_ifs <;> simp_all
    -- Contradiction arises as Matrix.diagonal d ≠ 0
    exact h h₂
  
  have h_conv : (∃ i, d i ≠ 0) → Matrix.diagonal d ≠ (0 : Matrix n n α) := by
    intro h
    rcases h with ⟨i, hi⟩
    intro h₁
    have h₂ : (Matrix.diagonal d) i i = (0 : Matrix n n α) i i := by rw [h₁]
    have h₃ : (Matrix.diagonal d) i i = d i := by
      simp [Matrix.diagonal]
      <;> aesop
    have h₄ : (0 : Matrix n n α) i i = 0 := by simp [Matrix.zero_apply]
    rw [h₃] at h₂
    rw [h₄] at h₂
    exact hi h₂
  
  have h_main : Matrix.diagonal d ≠ (0 : Matrix n n α) ↔ ∃ i, d i ≠ 0 := by
    constructor
    · -- Prove the forward direction: if Matrix.diagonal d ≠ 0, then ∃ i, d i ≠ 0
      intro h
      exact h_imp h
    · -- Prove the backward direction: if ∃ i, d i ≠ 0, then Matrix.diagonal d ≠ 0
      intro h
      exact h_conv h
  
  exact h_main