import Mathlib

/-- A probability measure is finite. -/
lemma ProbabilityMeasure.isFiniteMeasure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : Measure Ω).IsFiniteMeasure := by
  sorry
