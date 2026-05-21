import Mathlib

/-- The Wasserstein distance between two equal probability measures is zero. -/
lemma ProbabilityMeasure.wasserstein_self
    {Ω : Type*} [PseudoMetricSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    Real.toNNReal
      (infEdist (μ : Measure Ω) (μ : Measure Ω)) = 0 := by
  sorry
