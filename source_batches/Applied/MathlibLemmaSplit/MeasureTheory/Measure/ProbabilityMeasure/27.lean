import Mathlib

/-- A Dirac probability measure at `x` evaluated on a measurable set. -/
lemma ProbabilityMeasure.dirac_apply
    {Ω : Type*} [MeasurableSpace Ω] [DecidableEq Ω]
    (x : Ω) (s : Set Ω) :
    (⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩
      : MeasureTheory.ProbabilityMeasure Ω) s
      = (if x ∈ s then 1 else 0) := by
  sorry
