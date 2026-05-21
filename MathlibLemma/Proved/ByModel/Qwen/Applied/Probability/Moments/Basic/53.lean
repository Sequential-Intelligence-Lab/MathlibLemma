import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_mono_t_nonneg
    {Ω : Type*} [m : MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) {X : Ω → ℝ}
    {s t : ℝ} (hst : s ≤ t) (hX : 0 ≤ᵐ[μ] X)
    (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h_int_s : MeasureTheory.Integrable (fun ω ↦ Real.exp (s * X ω)) μ)
    (h_int_t : MeasureTheory.Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.mgf X μ s ≤ ProbabilityTheory.mgf X μ t := by
  have h_ineq : ∀ᵐ ω ∂μ, s * X ω ≤ t * X ω := by
    filter_upwards [hX] with ω hXω
    exact mul_le_mul_of_nonneg_right hst hXω
  have h_exp_ineq : ∀ᵐ ω ∂μ, Real.exp (s * X ω) ≤ Real.exp (t * X ω) := by
    filter_upwards [h_ineq] with ω h
    exact Real.exp_monotone h
  exact MeasureTheory.integral_mono_ae h_int_s h_int_t h_exp_ineq