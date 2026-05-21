import Mathlib

/-- If the integral of a nonnegative function under a probability measure is zero, then the
function is zero almost everywhere. -/
lemma ProbabilityMeasure.ae_eq_zero_of_lintegral_eq_zero
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → ℝ≥0∞}
    (hf : Measurable f)
    (h0 : ∫⁻ x, f x ∂(μ : Measure Ω) = 0) :
    f =ᵐ[(μ : Measure Ω)] 0 := by
  sorry
