import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_sin_sq_on_0_pi :
    ∫ x in 0..Real.pi, Real.sin x ^ 2 = Real.pi / 2 := by
  have h1 : ∫ x in 0..Real.pi, Real.sin x ^ 2 = ∫ x in 0..Real.pi, (1 - Real.cos (2 * x)) / 2 := by
    have h₁ : ∀ x : ℝ, Real.sin x ^ 2 = (1 - Real.cos (2 * x)) / 2 := by
      intro x
      have h₂ : Real.cos (2 * x) = 2 * Real.cos x ^ 2 - 1 := by
        rw [Real.cos_two_mul]
        <;> ring_nf
        <;> simp [Real.cos_sq]
        <;> ring_nf
      have h₃ : Real.sin x ^ 2 = 1 - Real.cos x ^ 2 := by
        rw [← Real.cos_sq_add_sin_sq x]
        ring_nf
      rw [h₃]
      have h₄ : Real.cos (2 * x) = 2 * Real.cos x ^ 2 - 1 := by
        rw [Real.cos_two_mul]
        <;> ring_nf
        <;> simp [Real.cos_sq]
        <;> ring_nf
      linarith
    calc
      ∫ x in 0..Real.pi, Real.sin x ^ 2 = ∫ x in 0..Real.pi, ((1 - Real.cos (2 * x)) / 2 : ℝ) := by
        congr
        ext x
        rw [h₁ x]
      _ = ∫ x in 0..Real.pi, (1 - Real.cos (2 * x)) / 2 := by simp [div_eq_mul_inv]
  
  have h2 : ∫ x in 0..Real.pi, (1 - Real.cos (2 * x)) / 2 = (Real.pi / 2 : ℝ) := by
    have h₂ : ∫ x in 0..Real.pi, (1 - Real.cos (2 * x)) / 2 = (∫ x in 0..Real.pi, (1 : ℝ) / 2) - ∫ x in 0..Real.pi, (Real.cos (2 * x)) / 2 := by
      have h₃ : ∫ x in 0..Real.pi, (1 - Real.cos (2 * x)) / 2 = ∫ x in 0..Real.pi, ((1 : ℝ) / 2 - (Real.cos (2 * x)) / 2) := by
        congr
        ext x
        ring_nf
      rw [h₃]
      have h₄ : ∫ x in 0..Real.pi, ((1 : ℝ) / 2 - (Real.cos (2 * x)) / 2) = (∫ x in 0..Real.pi, (1 : ℝ) / 2) - ∫ x in 0..Real.pi, (Real.cos (2 * x)) / 2 := by
        apply intervalIntegral.integral_sub
        · apply Continuous.intervalIntegrable
          continuity
        · apply Continuous.intervalIntegrable
          continuity
      rw [h₄]
    rw [h₂]
    have h₃ : ∫ x in 0..Real.pi, (1 : ℝ) / 2 = (Real.pi / 2 : ℝ) := by
      -- Prove that the integral of 1/2 from 0 to π is π/2
      simp [intervalIntegral.integral_const]
      <;> ring_nf
      <;> field_simp
      <;> ring_nf
    have h₄ : ∫ x in 0..Real.pi, (Real.cos (2 * x)) / 2 = 0 := by
      -- Prove that the integral of cos(2x)/2 from 0 to π is 0
      have h₅ : ∫ x in 0..Real.pi, (Real.cos (2 * x)) / 2 = (1 / 2 : ℝ) * ∫ x in 0..Real.pi, Real.cos (2 * x) := by
        -- Factor out the 1/2 from the integral
        simp [intervalIntegral.integral_comp_mul_left (fun x => Real.cos x)]
        <;> ring_nf
        <;> field_simp
        <;> ring_nf
      rw [h₅]
      have h₆ : ∫ x in 0..Real.pi, Real.cos (2 * x) = 0 := by
        -- Prove that the integral of cos(2x) from 0 to π is 0
        have h₇ : ∫ x in 0..Real.pi, Real.cos (2 * x) = (Real.sin (2 * Real.pi) / 2 - Real.sin (2 * (0 : ℝ)) / 2) := by
          -- Use the fundamental theorem of calculus to evaluate the integral
          rw [intervalIntegral.integral_comp_mul_left (fun x => Real.cos x)]
          <;> simp [Real.sin_zero]
          <;> ring_nf
          <;> field_simp
          <;> ring_nf
          <;> norm_num
          <;> linarith [Real.pi_pos]
        rw [h₇]
        -- Simplify the expression to show that it equals 0
        have h₈ : Real.sin (2 * Real.pi) = 0 := by
          rw [show (2 : ℝ) * Real.pi = Real.pi + Real.pi by ring]
          simp [Real.sin_add]
        have h₉ : Real.sin (2 * (0 : ℝ)) = 0 := by
          norm_num [Real.sin_zero]
        rw [h₈, h₉]
        <;> norm_num
      rw [h₆]
      <;> norm_num
    rw [h₃, h₄]
    <;> ring_nf
    <;> field_simp
    <;> ring_nf
  
  have h3 : ∫ x in 0..Real.pi, Real.sin x ^ 2 = Real.pi / 2 := by
    rw [h1]
    rw [h2]
  
  rw [h3]
