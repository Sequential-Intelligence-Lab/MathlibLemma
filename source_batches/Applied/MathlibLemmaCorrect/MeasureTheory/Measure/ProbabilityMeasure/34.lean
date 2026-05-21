import Mathlib

/-- If a sequence of probability measures converges weakly and their supports are uniformly
bounded, then expectations of Lipschitz functions converge. -/
lemma ProbabilityMeasure.tendsto_integral_lipschitz
    {Ω : Type*} [PseudoMetricSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (hμs : Tendsto μs F (𝓝 μ))
    (L : ℝ≥0)
    (f : Ω →ᵇ ℝ)
    (hfL : LipschitzWith L f) :
    Tendsto (fun i => ∫ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫ x, f x ∂(μ : Measure Ω))) := by
  sorry
