import Mathlib

/-- If a sequence of probability measures converges weakly to `μ`, then the integrals of a bounded
continuous nonnegative function converge. (A rephrasing of an existing theorem.) -/
lemma ProbabilityMeasure.tendsto_integral_boundedContinuousFunction
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (hμs : Tendsto μs F (𝓝 μ))
    (f : Ω →ᵇ ℝ≥0) :
    Tendsto (fun i => ∫⁻ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫⁻ x, f x ∂(μ : Measure Ω))) := by
  sorry
