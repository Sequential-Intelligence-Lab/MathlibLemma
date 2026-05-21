import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_mem_Icc (x : ℝ) (hx : 0 ≤ x) :
    √x ∈ Set.Icc 0 (max 1 x) := by
  have h₁ : 0 ≤ √x := by
    apply Real.sqrt_nonneg
  
  have h₂ : √x ≤ max 1 x := by
    by_cases h : x ≤ 1
    · -- Case: x ≤ 1
      have h₃ : √x ≤ 1 := by
        apply Real.sqrt_le_iff.mpr
        constructor <;> norm_num at h ⊢ <;> nlinarith
      have h₄ : (max 1 x : ℝ) = 1 := by
        rw [max_eq_left] <;> linarith
      rw [h₄]
      linarith
    · -- Case: x > 1
      have h₃ : 1 ≤ x := by linarith
      have h₄ : (max 1 x : ℝ) = x := by
        rw [max_eq_right] <;> linarith
      rw [h₄]
      have h₅ : √x ≤ x := by
        have h₅₁ : 0 ≤ x := hx
        have h₅₂ : 0 ≤ √x := Real.sqrt_nonneg x
        nlinarith [Real.sq_sqrt hx, sq_nonneg (√x - 1)]
      linarith
  
  exact ⟨h₁, h₂⟩
