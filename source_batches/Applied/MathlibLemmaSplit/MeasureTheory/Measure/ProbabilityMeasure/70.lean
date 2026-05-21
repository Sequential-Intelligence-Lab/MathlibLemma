import Mathlib

/-- If a probability measure is invariant under a measurable transformation, then the pushforward
measure is equal to the original one. -/
lemma ProbabilityMeasure.invariant_of_measurePreserving
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {T : Ω → Ω}
    (hT : MeasurePreserving T (μ : Measure Ω) (μ : Measure Ω)) :
    (μ : Measure Ω).map T = (μ : Measure Ω) := by
  sorry
