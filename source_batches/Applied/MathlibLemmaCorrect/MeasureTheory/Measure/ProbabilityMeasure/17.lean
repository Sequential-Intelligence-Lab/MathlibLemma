import Mathlib

/-- The product of two probability measures is a probability measure on the product space. -/
lemma ProbabilityMeasure.prod
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω') :
    MeasureTheory.ProbabilityMeasure (Ω × Ω') := by
  sorry
