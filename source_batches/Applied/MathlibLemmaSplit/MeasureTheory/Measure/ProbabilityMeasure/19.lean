import Mathlib

/-- The marginal of a product probability measure on the second coordinate is the original
measure. -/
lemma ProbabilityMeasure.snd_marginal_prod
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω') :
    ((μ.prod ν : MeasureTheory.ProbabilityMeasure (Ω × Ω')) :
      Measure (Ω × Ω')).map Prod.snd
      = (ν : Measure Ω') := by
  sorry
