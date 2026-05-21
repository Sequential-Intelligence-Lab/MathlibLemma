import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_eq_self_iff (x y : ℝ) (hx : 0 < x) :
    x ^ y = x ↔ y = 1 ∨ x = 1 := by
  have h_imp : x ^ y = x → y = 1 ∨ x = 1 := by
    intro h
    by_cases hx1 : x = 1
    · -- Case: x = 1
      exact Or.inr hx1
    · -- Case: x ≠ 1
      have h₁ : y = 1 := by
        -- Take the logarithm of both sides
        have h₂ : Real.log (x ^ y) = Real.log x := by
          rw [h]
        -- Use the logarithm power rule
        have h₃ : y * Real.log x = Real.log x := by
          have h₄ : Real.log (x ^ y) = y * Real.log x := by
            rw [Real.log_rpow hx]
          rw [h₄] at h₂
          exact h₂
        -- Since x ≠ 1, log x ≠ 0
        have h₅ : Real.log x ≠ 0 := by
          intro h₆
          have h₇ : Real.log x = 0 := h₆
          have h₈ : x = 1 := by
            apply Real.log_injOn_pos (Set.mem_Ioi.mpr hx) (Set.mem_Ioi.mpr (by norm_num : (0 : ℝ) < 1))
            rw [h₇]
            norm_num
          contradiction
        -- Solve for y
        apply mul_left_cancel₀ h₅
        linarith
      exact Or.inl h₁
  
  have h_converse : (y = 1 ∨ x = 1) → x ^ y = x := by
    intro h
    cases h with
    | inl h =>
      -- Case: y = 1
      have h₁ : y = 1 := h
      rw [h₁]
      -- x ^ 1 = x
      simp [hx.ne']
    | inr h =>
      -- Case: x = 1
      have h₁ : x = 1 := h
      rw [h₁]
      -- 1 ^ y = 1
      simp [Real.one_rpow]
  
  have h_main : x ^ y = x ↔ y = 1 ∨ x = 1 := by
    constructor
    · -- Prove the forward direction: if x ^ y = x, then y = 1 ∨ x = 1
      intro h
      exact h_imp h
    · -- Prove the backward direction: if y = 1 ∨ x = 1, then x ^ y = x
      intro h
      exact h_converse h
  
  exact h_main
