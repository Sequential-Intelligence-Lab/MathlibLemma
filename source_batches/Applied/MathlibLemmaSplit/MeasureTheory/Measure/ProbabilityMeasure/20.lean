import Mathlib

/-- A probability measure induced by pushing forward along a measurable embedding has full
support. -/
lemma ProbabilityMeasure.pushforward_measurableEmbedding_support
    {Ω Ω' : Type*} [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (e : Ω ↪ Ω') (he : MeasurableEmbedding e) :
    IsClosed (Measure.support ((μ : Measure Ω).map e)) := by
  sorry
