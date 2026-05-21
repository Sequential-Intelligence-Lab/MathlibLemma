import Mathlib

/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_mono_t_nonneg
    {Ω : Type*} [m : MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) {X : Ω → ℝ}
    {s t : ℝ} (hst : s ≤ t) (hX : 0 ≤ᵐ[μ] X)
    (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h_int_s : MeasureTheory.Integrable (fun ω ↦ Real.exp (s * X ω)) μ)
    (h_int_t : MeasureTheory.Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.mgf X μ s ≤ ProbabilityTheory.mgf X μ t := by
  classical
  -- Step 1: pointwise a.e. inequality between the exponentials
  have h_ae :
      (fun ω ↦ Real.exp (s * X ω)) ≤ᵐ[μ] (fun ω ↦ Real.exp (t * X ω)) := by
    refine hX.mono ?_
    intro ω hXω
    have h_mul : s * X ω ≤ t * X ω :=
      mul_le_mul_of_nonneg_right hst hXω
    exact Real.exp_le_exp.mpr h_mul

  -- Step 2: monotonicity of the integral
  have h_integral_mono :
      (∫ ω, Real.exp (s * X ω) ∂μ) ≤ (∫ ω, Real.exp (t * X ω) ∂μ) :=
    MeasureTheory.integral_mono_ae h_int_s h_int_t h_ae

  -- Step 3: rewrite the integral inequality in terms of `mgf`
  simpa [ProbabilityTheory.mgf] using h_integral_mono