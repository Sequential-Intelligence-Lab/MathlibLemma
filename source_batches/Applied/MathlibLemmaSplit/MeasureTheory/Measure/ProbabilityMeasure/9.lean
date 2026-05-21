import Mathlib

/-- A probability measure restricted to any set is a finite measure. -/
lemma ProbabilityMeasure.restrict_isFinite
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) (s : Set Ω) :
    ((μ : Measure Ω).restrict s).IsFiniteMeasure := by
  sorry
