import Mathlib

/-- The expectation of the absolute value of a real random variable dominates the absolute value
of its expectation. -/
lemma ProbabilityMeasure.norm_integral_le_integral_norm
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω → ℝ)
    (hint : Integrable f (μ : Measure Ω)) :
    ‖∫ x, f x ∂(μ : Measure Ω)‖ ≤
      ∫ x, ‖f x‖ ∂(μ : Measure Ω) := by
  sorry
