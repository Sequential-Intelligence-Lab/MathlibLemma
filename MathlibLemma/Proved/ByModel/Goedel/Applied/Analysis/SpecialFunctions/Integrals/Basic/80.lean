import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_pow_on_unit_interval (n : ℕ) :
    ∫ x in (0 : ℝ)..1, x^n = 1 / (n + 1) := by
  have h_main : ∫ x in (0 : ℝ)..1, x ^ n = (1 : ℝ) / (n + 1 : ℝ) := by
    have h₁ : ∫ x in (0 : ℝ)..1, x ^ n = (1 ^ (n + 1 : ℕ) - (0 : ℝ) ^ (n + 1 : ℕ)) / (n + 1 : ℝ) := by
      -- Use the integral_pow lemma to compute the integral of x^n
      have h₂ : ∫ x in (0 : ℝ)..1, x ^ n = (1 ^ (n + 1 : ℕ) - (0 : ℝ) ^ (n + 1 : ℕ)) / (n + 1 : ℝ) := by
        -- Apply the integral_pow lemma
        rw [integral_pow]
        <;> norm_num
        <;> field_simp
        <;> ring_nf
        <;> norm_cast
      -- Use the result from the lemma
      exact h₂
    -- Simplify the expression using the fact that 1^(n+1) = 1 and 0^(n+1) = 0
    have h₂ : (1 : ℝ) ^ (n + 1 : ℕ) = 1 := by
      norm_num
    have h₃ : (0 : ℝ) ^ (n + 1 : ℕ) = 0 := by
      -- Since n + 1 ≥ 1, 0^(n+1) = 0
      have h₄ : n + 1 ≠ 0 := by
        omega
      have h₅ : (n + 1 : ℕ) > 0 := by
        omega
      have h₆ : (0 : ℝ) ^ (n + 1 : ℕ) = 0 := by
        norm_cast
        <;> simp [h₅]
      exact h₆
    -- Substitute the simplified forms back into the integral expression
    rw [h₁]
    rw [h₂, h₃]
    <;> norm_num
    <;> field_simp
    <;> ring_nf
    <;> norm_cast
  
  -- Convert the result to match the expected form
  have h₂ : (1 : ℝ) / (n + 1 : ℝ) = 1 / (n + 1 : ℝ) := by rfl
  have h₃ : ∫ x in (0 : ℝ)..1, x ^ n = 1 / (n + 1 : ℝ) := by
    rw [h_main]
    <;> simp [h₂]
  -- Convert the denominator to natural number if necessary (though not needed here)
  have h₄ : (n : ℝ) + 1 = (n + 1 : ℝ) := by
    norm_cast
    <;> ring_nf
  -- Finalize the proof by showing the equality
  have h₅ : (1 : ℝ) / (n + 1 : ℝ) = 1 / (n + 1) := by
    norm_num
    <;> field_simp
    <;> ring_nf
    <;> norm_cast
  rw [h₃]
  <;> simp_all [h₅]
  <;> norm_num
  <;> field_simp
  <;> ring_nf
  <;> norm_cast