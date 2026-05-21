import Mathlib

/-- Normalize the sum of two finite measures to obtain a probability measure. -/
lemma FiniteMeasure.normalize_add
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ ν : MeasureTheory.FiniteMeasure Ω) :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry
