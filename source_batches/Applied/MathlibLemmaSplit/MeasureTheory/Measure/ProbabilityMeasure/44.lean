import Mathlib

/-- The pushforward of a probability measure along a closed embedding has support equal to the
image of the original support. -/
lemma ProbabilityMeasure.support_map_closedEmbedding
    {Ω Ω' : Type*}
    [TopologicalSpace Ω] [TopologicalSpace Ω']
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [OpensMeasurableSpace Ω] [OpensMeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (e : Ω ↪ Ω') (he : ClosedEmbedding e)
    (hmeas : MeasurableEmbedding e) :
    Measure.support ((μ : Measure Ω).map e) =
      closure (e '' Measure.support (μ : Measure Ω)) := by
  sorry
