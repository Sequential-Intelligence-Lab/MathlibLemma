import Mathlib

/-- The expectation of a nonnegative function is nonnegative. -/
lemma ProbabilityMeasure.integral_nonneg
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f : Ω → ℝ} (hf : 0 ≤ f)
    (hint : Integrable f (μ : Measure Ω)) :
    0 ≤ ∫ x, f x ∂(μ : Measure Ω) := by
  sorry
