import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_comp_self (x : ℝ) :
    √(x ^ 2) = |x| := by
  have h_sqrt_nonneg : √(x ^ 2) ≥ 0 := by
    apply Real.sqrt_nonneg
  
  have h_abs_nonneg : |x| ≥ 0 := by
    exact abs_nonneg x
  
  have h_sqrt_sq : (√(x ^ 2)) ^ 2 = x ^ 2 := by
    rw [Real.sq_sqrt (by positivity)]
    <;>
    (try positivity)
    <;>
    (try nlinarith)
  
  have h_abs_sq : (|x| : ℝ) ^ 2 = x ^ 2 := by
    have h₁ : (|x| : ℝ) ^ 2 = x ^ 2 := by
      -- Use the property of squares and absolute values
      cases' le_total 0 x with hx hx <;>
      simp [abs_of_nonneg, abs_of_nonpos, hx, pow_two] <;>
      nlinarith
    exact h₁
  
  have h_product_zero : (√(x ^ 2) - |x|) * (√(x ^ 2) + |x|) = 0 := by
    have h₁ : (√(x ^ 2) - |x|) * (√(x ^ 2) + |x|) = (√(x ^ 2)) ^ 2 - (|x| : ℝ) ^ 2 := by
      ring_nf
      <;>
      nlinarith [h_sqrt_nonneg, h_abs_nonneg]
    rw [h₁]
    have h₂ : (√(x ^ 2)) ^ 2 = x ^ 2 := h_sqrt_sq
    have h₃ : (|x| : ℝ) ^ 2 = x ^ 2 := h_abs_sq
    rw [h₂, h₃]
    <;>
    ring_nf
    <;>
    nlinarith [h_sqrt_nonneg, h_abs_nonneg]
  
  have h_sum_nonneg : √(x ^ 2) + |x| ≥ 0 := by
    -- Prove that the sum of non-negative numbers is non-negative.
    have h₁ : √(x ^ 2) ≥ 0 := h_sqrt_nonneg
    have h₂ : |x| ≥ 0 := h_abs_nonneg
    linarith
  
  have h_diff_zero : √(x ^ 2) - |x| = 0 := by
    have h₁ : (√(x ^ 2) - |x|) * (√(x ^ 2) + |x|) = 0 := h_product_zero
    have h₂ : √(x ^ 2) + |x| ≥ 0 := h_sum_nonneg
    have h₃ : √(x ^ 2) - |x| = 0 := by
      by_contra h
      have h₄ : √(x ^ 2) - |x| ≠ 0 := h
      have h₅ : (√(x ^ 2) - |x|) * (√(x ^ 2) + |x|) ≠ 0 := by
        have h₆ : √(x ^ 2) + |x| > 0 := by
          by_contra h₇
          have h₈ : √(x ^ 2) + |x| ≤ 0 := by linarith
          have h₉ : √(x ^ 2) + |x| ≥ 0 := h_sum_nonneg
          have h₁₀ : √(x ^ 2) + |x| = 0 := by linarith
          have h₁₁ : √(x ^ 2) = 0 := by
            nlinarith [h_sqrt_nonneg, h_abs_nonneg]
          have h₁₂ : |x| = 0 := by
            nlinarith [h_sqrt_nonneg, h_abs_nonneg]
          have h₁₃ : x = 0 := by
            simp [abs_eq_zero] at h₁₂ ⊢
            <;> linarith
          simp_all [h₁₃, Real.sqrt_eq_zero_of_nonpos]
          <;> norm_num at *
          <;> linarith
        have h₇ : √(x ^ 2) - |x| ≠ 0 := h₄
        have h₈ : (√(x ^ 2) - |x|) ≠ 0 := h₇
        have h₉ : (√(x ^ 2) + |x|) > 0 := h₆
        have h₁₀ : (√(x ^ 2) - |x|) * (√(x ^ 2) + |x|) ≠ 0 := by
          intro h₁₁
          have h₁₂ : (√(x ^ 2) - |x|) = 0 ∨ (√(x ^ 2) + |x|) = 0 := by
            apply eq_zero_or_eq_zero_of_mul_eq_zero h₁₁
          cases h₁₂ with
          | inl h₁₂ =>
            contradiction
          | inr h₁₂ =>
            linarith
        exact h₁₀
      contradiction
    exact h₃
  
  have h_main : √(x ^ 2) = |x| := by
    have h₁ : √(x ^ 2) - |x| = 0 := h_diff_zero
    have h₂ : √(x ^ 2) = |x| := by linarith
    exact h₂
  
  apply h_main