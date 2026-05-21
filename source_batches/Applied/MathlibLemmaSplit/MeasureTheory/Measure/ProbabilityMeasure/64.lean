import Mathlib

/-- The image of a probability measure under a measurable bijection with measurable inverse
is a probability measure equivalent to the original one. -/
lemma ProbabilityMeasure.map_equiv_measurePreserving
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (e : Ω ≃ Ω')
    (hmeas : Measurable e) (hmeas' : Measurable e.symm) :
    (μ : Measure Ω).map e ≪≫ (μ : Measure Ω) := by
  sorry
