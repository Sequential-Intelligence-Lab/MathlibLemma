import Mathlib

/-- Two probability measures on a Polish space that agree on all bounded continuous functions
are equal. -/
lemma ProbabilityMeasure.eq_of_forall_integral_eq
    {Ω : Type*} [TopologicalSpace Ω] [PolishSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : ∀ f : Ω →ᵇ ℝ,
      ∫ x, f x ∂(μ : Measure Ω) = ∫ x, f x ∂(ν : Measure Ω)) :
    μ = ν := by
  sorry
