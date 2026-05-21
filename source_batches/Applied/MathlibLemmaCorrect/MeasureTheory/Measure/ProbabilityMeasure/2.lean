import Mathlib

/-- A probability measure with support contained in `{x}` is the Dirac measure at `x`. -/
lemma ProbabilityMeasure.eq_dirac_of_support_subset_singleton
    {Ω : Type*} [MeasurableSpace Ω] [T1Space Ω] {x : Ω}
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (h : Measure.support (μ : Measure Ω) ⊆ {x}) :
    (μ : Measure Ω) = Measure.dirac x := by
  sorry
