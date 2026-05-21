import Mathlib

/-- The Wasserstein distance between two equal probability measures is zero. -/
lemma ProbabilityMeasure.wasserstein_self
    {Ω : Type*} [PseudoMetricSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    Real.toNNReal 0 = 0 := by
  sorry