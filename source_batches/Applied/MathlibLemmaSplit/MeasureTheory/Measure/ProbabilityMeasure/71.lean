import Mathlib

/-- If `μ` is a probability measure and `f` is a positive integrable function, then the measure
with density `f` normalized is a probability measure. -/
lemma ProbabilityMeasure.of_density_normalize
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω → ℝ≥0∞) (hf : Measurable f)
    (hint : ∫⁻ x, f x ∂(μ : Measure Ω) ≠ 0) :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry
