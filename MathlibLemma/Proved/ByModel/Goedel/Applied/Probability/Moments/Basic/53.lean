import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma mgf_mono_t_nonneg
    {Ω : Type*} [m : MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) {X : Ω → ℝ}
    {s t : ℝ} (hst : s ≤ t) (hX : 0 ≤ᵐ[μ] X)
    (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h_int_s : MeasureTheory.Integrable (fun ω ↦ Real.exp (s * X ω)) μ)
    (h_int_t : MeasureTheory.Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.mgf X μ s ≤ ProbabilityTheory.mgf X μ t := by
  have h_pointwise_ineq : ∀ᵐ (ω : Ω) ∂μ, s * X ω ≤ t * X ω := by
    have h₁ : ∀ᵐ (ω : Ω) ∂μ, 0 ≤ X ω := hX
    have h₂ : ∀ᵐ (ω : Ω) ∂μ, s * X ω ≤ t * X ω := by
      filter_upwards [h₁] with ω hXω
      have h₃ : s ≤ t := hst
      have h₄ : 0 ≤ X ω := hXω
      have h₅ : s * X ω ≤ t * X ω := by
        nlinarith [h₃, h₄]
      exact h₅
    exact h₂
  
  have h_exp_ineq : ∀ᵐ (ω : Ω) ∂μ, Real.exp (s * X ω) ≤ Real.exp (t * X ω) := by
    have h₁ : ∀ᵐ (ω : Ω) ∂μ, s * X ω ≤ t * X ω := h_pointwise_ineq
    filter_upwards [h₁] with ω hω
    have h₂ : Real.exp (s * X ω) ≤ Real.exp (t * X ω) := by
      apply Real.exp_le_exp.mpr
      exact hω
    exact h₂
  
  have h_main : (∫ ω : Ω, Real.exp (s * X ω) ∂μ) ≤ (∫ ω : Ω, Real.exp (t * X ω) ∂μ) := by
    have h₁ : ∀ᵐ (ω : Ω) ∂μ, Real.exp (s * X ω) ≤ Real.exp (t * X ω) := h_exp_ineq
    -- Use the fact that the integral of a function less than or equal to another function is also less than or equal.
    have h₂ : (∫ ω : Ω, Real.exp (s * X ω) ∂μ) ≤ (∫ ω : Ω, Real.exp (t * X ω) ∂μ) := by
      apply MeasureTheory.integral_mono_ae
      · -- Show that the first function is integrable.
        exact h_int_s
      · -- Show that the second function is integrable.
        exact h_int_t
      · -- Show that the first function is less than or equal to the second function almost everywhere.
        exact h₁
    -- The result follows directly from the above steps.
    exact h₂
  
  have h_final : ProbabilityTheory.mgf X μ s ≤ ProbabilityTheory.mgf X μ t := by
    have h₁ : ProbabilityTheory.mgf X μ s = (∫ ω : Ω, Real.exp (s * X ω) ∂μ) := by
      simp [ProbabilityTheory.mgf]
      <;>
      simp_all [MeasureTheory.integral_mul_left]
      <;>
      ring_nf
      <;>
      simp_all [Real.exp_mul]
    have h₂ : ProbabilityTheory.mgf X μ t = (∫ ω : Ω, Real.exp (t * X ω) ∂μ) := by
      simp [ProbabilityTheory.mgf]
      <;>
      simp_all [MeasureTheory.integral_mul_left]
      <;>
      ring_nf
      <;>
      simp_all [Real.exp_mul]
    rw [h₁, h₂]
    exact h_main
  
  exact h_final