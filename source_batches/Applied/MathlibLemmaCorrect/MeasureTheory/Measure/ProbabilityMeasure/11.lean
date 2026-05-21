import Mathlib

/-- If a probability measure assigns mass zero to the union of two measurable sets, then each
of them has mass zero. -/
lemma ProbabilityMeasure.measure_union_eq_zero_iff
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {s t : Set Ω} (hs : MeasurableSet s) (ht : MeasurableSet t) :
    (μ : Measure Ω) (s ∪ t) = 0 ↔
      (μ : Measure Ω) s = 0 ∧ (μ : Measure Ω) t = 0 := by
  sorry
