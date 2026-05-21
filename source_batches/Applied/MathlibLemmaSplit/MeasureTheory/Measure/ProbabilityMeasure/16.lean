import Mathlib

/-- A probability measure composed with a measurable embedding can be interpreted as a
probability measure on the domain. -/
lemma ProbabilityMeasure.comp_measurableEmbedding
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω')
    (e : Ω ↪ Ω') (he : MeasurableEmbedding e) :
    MeasureTheory.ProbabilityMeasure Ω := by
  sorry
