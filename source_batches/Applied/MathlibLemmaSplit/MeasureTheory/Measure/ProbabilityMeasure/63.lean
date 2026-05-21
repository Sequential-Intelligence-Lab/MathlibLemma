import Mathlib

/-- If `μ` is a probability measure and `A` is measurable with positive probability, then the
conditional measure `μ[|A]` normalized is a probability measure. -/
lemma ProbabilityMeasure.cond_isProbability
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {A : Set Ω} (hA : MeasurableSet A) (hpos : (μ : Measure Ω) A ≠ 0) :
    IsProbabilityMeasure ((μ : Measure Ω).restrict A) := by
  sorry
