import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_pow_comp (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, (x^n)^2 = (b^(2*n + 1) - a^(2*n + 1)) / (2*n + 1) := by
  have h_main : ∫ x in a..b, (x ^ n) ^ 2 = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := by
    have h₁ : ∫ x in a..b, (x ^ n) ^ 2 = ∫ x in a..b, (x : ℝ) ^ (2 * n) := by
      congr
      funext x
      rw [show (x ^ n : ℝ) ^ 2 = (x : ℝ) ^ (2 * n) by
        calc
          (x ^ n : ℝ) ^ 2 = (x : ℝ) ^ (n * 2) := by
            rw [← pow_mul]
            <;> ring_nf
          _ = (x : ℝ) ^ (2 * n) := by ring_nf
      ]
    rw [h₁]
    have h₂ : ∫ x in a..b, (x : ℝ) ^ (2 * n) = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := by
      have h₃ : ∫ x in a..b, (x : ℝ) ^ (2 * n) = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := by
        -- Use the power rule for integration
        have h₄ : ∫ x in a..b, (x : ℝ) ^ (2 * n) = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := by
          -- Apply the fundamental theorem of calculus
          rw [integral_pow]
          <;> norm_cast
          <;> field_simp [Nat.cast_add_one_ne_zero]
          <;> ring_nf
          <;> norm_num
          <;> simp_all [pow_add, pow_mul, mul_assoc]
          <;> field_simp [Nat.cast_add_one_ne_zero]
          <;> ring_nf
          <;> norm_num
          <;> linarith
        exact h₄
      exact h₃
    rw [h₂]
    <;> simp [div_eq_mul_inv]
    <;> ring_nf
    <;> norm_cast
    <;> field_simp [Nat.cast_add_one_ne_zero]
    <;> ring_nf
    <;> norm_num
    <;> linarith
  
  -- We need to ensure that the denominator is correctly cast to ℝ and that the expression matches the goal.
  have h₂ : (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := rfl
  have h₃ : (b^(2*n + 1) - a^(2*n + 1)) / (2*n + 1) = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := by
    norm_cast
    <;> field_simp [Nat.cast_add_one_ne_zero]
    <;> ring_nf
    <;> norm_num
    <;> simp_all [pow_add, pow_mul, mul_assoc]
    <;> field_simp [Nat.cast_add_one_ne_zero]
    <;> ring_nf
    <;> norm_num
    <;> linarith
  
  -- Combine the results to match the goal.
  calc
    ∫ x in a..b, (x ^ n) ^ 2 = (b ^ (2 * n + 1) - a ^ (2 * n + 1)) / (2 * n + 1 : ℝ) := by rw [h_main]
    _ = (b^(2*n + 1) - a^(2*n + 1)) / (2*n + 1) := by
      rw [h₃]
      <;> norm_cast
      <;> field_simp [Nat.cast_add_one_ne_zero]
      <;> ring_nf
      <;> norm_num
      <;> simp_all [pow_add, pow_mul, mul_assoc]
      <;> field_simp [Nat.cast_add_one_ne_zero]
      <;> ring_nf
      <;> norm_num
      <;> linarith
