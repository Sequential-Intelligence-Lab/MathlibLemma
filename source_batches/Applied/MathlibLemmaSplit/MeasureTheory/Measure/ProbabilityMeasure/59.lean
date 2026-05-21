import Mathlib

/-- If a probability measure assigns zero mass to every singleton in a separable metric space,
it has no atoms. -/
lemma ProbabilityMeasure.isAtomless_of_singleton_zero
    {Ω : Type*} [MeasurableSpace Ω] [TopologicalSpace Ω]
    [OpensMeasurableSpace Ω] [SeparableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (h : ∀ x : Ω, (μ : Measure Ω) {x} = 0) :
    (μ : Measure Ω).IsAtomless := by
  sorry
