import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_cos_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.cos (x + Real.pi) = - ∫ x in a..b, Real.cos x := by
  have h_trig : ∀ (x : ℝ), Real.cos (x + Real.pi) = -Real.cos x := by
    intro x
    rw [Real.cos_add]
    simp [Real.cos_pi, Real.sin_pi]
    <;> ring
    <;> simp [Real.cos_pi, Real.sin_pi]
    <;> ring
  
  have h_integral_congr : ∫ x in a..b, Real.cos (x + Real.pi) = ∫ x in a..b, (-Real.cos x) := by
    have h₁ : (∫ x in a..b, Real.cos (x + Real.pi)) = ∫ x in a..b, (-Real.cos x) := by
      -- Use the fact that the integrands are equal everywhere to show the integrals are equal
      have h₂ : ∀ x ∈ Set.Icc a b, Real.cos (x + Real.pi) = -Real.cos x := by
        intro x hx
        exact h_trig x
      -- Apply the integral congruence lemma
      calc
        ∫ x in a..b, Real.cos (x + Real.pi) = ∫ x in a..b, Real.cos (x + Real.pi) := rfl
        _ = ∫ x in a..b, (-Real.cos x) := by
          -- Use the fact that the integrands are equal on [a, b]
          apply intervalIntegral.integral_congr
          <;> intro x hx <;>
          (try simp_all [h_trig]) <;>
          (try simp_all [Set.mem_Icc]) <;>
          (try linarith) <;>
          (try exact h₂ x ⟨by linarith [hx.1], by linarith [hx.2]⟩)
    rw [h₁]
    <;>
    simp_all
  
  have h_smul : ∫ x in a..b, (-Real.cos x) = - ∫ x in a..b, Real.cos x := by
    have h₁ : ∫ x in a..b, (-Real.cos x) = - ∫ x in a..b, Real.cos x := by
      -- Use the linearity property of the integral to factor out the constant -1
      calc
        ∫ x in a..b, (-Real.cos x) = ∫ x in a..b, (-1 : ℝ) • Real.cos x := by
          congr
          ext x
          <;> simp [smul_eq_mul]
          <;> ring
        _ = (-1 : ℝ) • ∫ x in a..b, Real.cos x := by
          -- Apply the scalar multiplication rule for integrals
          rw [intervalIntegral.integral_smul]
          <;> norm_num
        _ = - ∫ x in a..b, Real.cos x := by
          -- Simplify the expression
          simp [smul_eq_mul]
          <;> ring
    rw [h₁]
  
  have h_main : ∫ x in a..b, Real.cos (x + Real.pi) = - ∫ x in a..b, Real.cos x := by
    calc
      ∫ x in a..b, Real.cos (x + Real.pi) = ∫ x in a..b, (-Real.cos x) := by rw [h_integral_congr]
      _ = - ∫ x in a..b, Real.cos x := by rw [h_smul]
  
  rw [h_main]
  <;>
  simp_all