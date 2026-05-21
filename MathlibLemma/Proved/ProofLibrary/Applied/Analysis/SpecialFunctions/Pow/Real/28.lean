import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_eq_one_iff_of_pos {x y : ℝ} (hx : 0 < x) :
    x ^ y = 1 ↔ y = 0 ∨ x = 1 := by
  have h_forward : x ^ y = 1 → y = 0 ∨ x = 1 := by
    intro h
    have h₁ : Real.log (x ^ y) = Real.log 1 := by rw [h]
    have h₂ : y * Real.log x = 0 := by
      have h₃ : Real.log (x ^ y) = y * Real.log x := by
        rw [Real.log_rpow hx]
      rw [h₃] at h₁
      have h₄ : Real.log 1 = (0 : ℝ) := by norm_num
      rw [h₄] at h₁
      linarith
    have h₃ : y = 0 ∨ Real.log x = 0 := by
      have h₄ : y * Real.log x = 0 := h₂
      have h₅ : y = 0 ∨ Real.log x = 0 := by
        apply eq_zero_or_eq_zero_of_mul_eq_zero h₄
      exact h₅
    cases h₃ with
    | inl h₃ =>
      exact Or.inl h₃
    | inr h₃ =>
      have h₄ : Real.log x = 0 := h₃
      have h₅ : x = 1 := by
        have h₆ : Real.log x = 0 := h₄
        have h₇ : Real.log x = Real.log 1 := by
          rw [h₆]
          <;> norm_num
        have h₈ : x = 1 := by
          apply Real.log_injOn_pos (Set.mem_Ioi.mpr hx) (Set.mem_Ioi.mpr (by norm_num))
          rw [h₇]
          <;> norm_num
        exact h₈
      exact Or.inr h₅
  
  have h_backward : (y = 0 ∨ x = 1) → x ^ y = 1 := by
    intro h
    cases h with
    | inl h =>
      -- Case: y = 0
      have h₁ : y = 0 := h
      rw [h₁]
      -- x^0 = 1 for any positive x
      norm_num [Real.rpow_zero]
    | inr h =>
      -- Case: x = 1
      have h₁ : x = 1 := h
      rw [h₁]
      -- 1^y = 1 for any real y
      norm_num [Real.one_rpow]
  
  have h_main : x ^ y = 1 ↔ y = 0 ∨ x = 1 := by
    constructor
    · -- Prove the forward direction: if x^y = 1, then y = 0 or x = 1
      intro h
      exact h_forward h
    · -- Prove the backward direction: if y = 0 or x = 1, then x^y = 1
      intro h
      exact h_backward h
  
  exact h_main
