import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_strict_mono_t
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [NeZero μ]
    {X : Ω → ℝ}
    {s t : ℝ} (hst : s < t)
    (hpos : 0 <ᵐ[μ] X)
    (h_int_s : Integrable (fun ω ↦ Real.exp (s * X ω)) μ)
    (h_int_t : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.mgf X μ s < ProbabilityTheory.mgf X μ t := by
  sorry
