import Mathlib

/-- If two probability measures are equivalent, then they agree on null sets. -/
lemma ProbabilityMeasure.null_sets_eq_of_equiv
    {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : MeasureTheory.ProbabilityMeasure Ω}
    (h : (μ : Measure Ω) ≪≫ (ν : Measure Ω)) :
    {s : Set Ω | (μ : Measure Ω) s = 0}
      = {s : Set Ω | (ν : Measure Ω) s = 0} := by
  sorry
