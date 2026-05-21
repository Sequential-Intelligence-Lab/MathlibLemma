import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.mul_add_one_le_pow_two {a : ℝ} (ha : 0 ≤ a) :
    (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
  have h_main : (a + 1 : ℝ) ^ 2 - (a * 2 + 1 : ℝ) = a ^ 2 := by
    ring_nf
    <;>
    (try norm_num) <;>
    (try linarith) <;>
    (try ring_nf at *) <;>
    (try nlinarith)
    <;>
    simp_all [sq]
    <;>
    ring_nf
    <;>
    linarith
  
  have h_nonneg : 0 ≤ (a : ℝ) ^ 2 := by
    -- Use the fact that the square of any real number is non-negative.
    nlinarith [sq_nonneg a]
  
  have h_final : (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
    have h₁ : (a + 1 : ℝ) ^ 2 - (a * 2 + 1 : ℝ) = a ^ 2 := h_main
    have h₂ : 0 ≤ (a : ℝ) ^ 2 := h_nonneg
    -- Use the fact that the difference is non-negative to establish the inequality.
    have h₃ : (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
      linarith
    exact h₃
  
  exact h_final