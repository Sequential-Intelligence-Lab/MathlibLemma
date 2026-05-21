import Mathlib

/-- The expectation of a bounded continuous complex-valued function is continuous in the measure. -/
lemma ProbabilityMeasure.continuous_integral_boundedContinuousFunction_complex
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (f : Ω →ᵇ ℂ) :
    Continuous (fun μ : MeasureTheory.ProbabilityMeasure Ω =>
      ∫ x, f x ∂(μ : Measure Ω)) := by
  sorry
