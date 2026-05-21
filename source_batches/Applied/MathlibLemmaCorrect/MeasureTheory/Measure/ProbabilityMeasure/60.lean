import Mathlib

/-- A probability measure on a compact metric space is Radon. -/
lemma ProbabilityMeasure.isRadon
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : Measure Ω).IsRadon := by
  sorry
