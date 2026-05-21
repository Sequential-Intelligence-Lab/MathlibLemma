import Mathlib

/-- If a finite measure is equivalent to a probability measure, its normalization is also
equivalent. -/
lemma FiniteMeasure.mutuallyAbsolutelyContinuous_normalize
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.FiniteMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω)
    (h : (μ : Measure Ω) ≪≫ (ν : Measure Ω)) :
    (μ.normalize : Measure Ω) ≪≫ (ν : Measure Ω) := by
  sorry
