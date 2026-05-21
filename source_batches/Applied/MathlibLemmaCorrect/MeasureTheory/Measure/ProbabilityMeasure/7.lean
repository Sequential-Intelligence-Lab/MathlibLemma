import Mathlib

/-- A probability measure on a measurable space is σ-finite. -/
lemma ProbabilityMeasure.sigmaFinite
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    SigmaFinite (μ : Measure Ω) := by
  sorry
